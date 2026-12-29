defmodule YearbookWeb.ErrorHTMLTest do
  use YearbookWeb.ConnCase, async: true

  # Bring render_to_string/4 for testing custom views
  import Phoenix.Template, only: [render_to_string: 4]

  test "renders 404.html" do
    Gettext.put_locale(YearbookWeb.Gettext, "pt")

    html = render_to_string(YearbookWeb.ErrorHTML, "404", "html", [])
    doc = LazyHTML.from_document(html)

    assert doc |> LazyHTML.query("h1") |> LazyHTML.text() |> String.trim() ==
             "Página não encontrada"

    assert html =~
             "Não foi possível encontrar a página que procuras. Pode ter sido movida ou eliminada."

    assert html =~ "Visita a nossa página inicial para explorares outros conteúdos."

    links =
      doc
      |> LazyHTML.query("a")
      |> Enum.map(fn link ->
        {
          link |> LazyHTML.attribute("href") |> List.first(),
          link |> LazyHTML.text() |> String.trim()
        }
      end)

    assert {"/", "Voltar ao início"} in links
    assert {"mailto:contact@example.com", "Contactar suporte"} in links

    assert doc
           |> LazyHTML.query("link[rel='stylesheet']")
           |> LazyHTML.attribute("href") == ["/assets/css/app.css"]
  end

  test "renders 404.html in English" do
    Gettext.put_locale(YearbookWeb.Gettext, "en")

    html = render_to_string(YearbookWeb.ErrorHTML, "404", "html", [])
    doc = LazyHTML.from_document(html)

    assert doc |> LazyHTML.query("html") |> LazyHTML.attribute("lang") == ["en"]
    assert doc |> LazyHTML.query("h1") |> LazyHTML.text() |> String.trim() == "Page not found"

    page_text = LazyHTML.text(doc)

    assert page_text =~
             "We couldn't find the page you're looking for. It may have been moved or deleted."

    assert page_text =~ "Visit our home page to explore other content."

    links =
      doc
      |> LazyHTML.query("a")
      |> Enum.map(fn link ->
        {
          link |> LazyHTML.attribute("href") |> List.first(),
          link |> LazyHTML.text() |> String.trim()
        }
      end)

    assert {"/", "Back to home"} in links
    assert {"mailto:contact@example.com", "Contact support"} in links
  end

  test "renders 500.html" do
    assert render_to_string(YearbookWeb.ErrorHTML, "500", "html", []) == "Internal Server Error"
  end

  test "returns HTTP 404 HTML page for unknown route", %{conn: conn} do
    Gettext.put_locale(YearbookWeb.Gettext, "pt")

    conn = get(conn, "/yearboook/2026")
    body = html_response(conn, 404)

    assert body =~ "Página não encontrada"
    assert body =~ ~s(href="/")
    assert body =~ ~s(href="mailto:contact@example.com")
    refute body =~ "NoRouteError"
    refute body =~ "Phoenix.Router"
  end

  test "returns HTTP 404 JSON response for JSON requests", %{conn: conn} do
    conn =
      conn
      |> put_req_header("accept", "application/json")
      |> get("/yearboook/2026")

    assert json_response(conn, 404) == %{"errors" => %{"detail" => "Not Found"}}
  end
end

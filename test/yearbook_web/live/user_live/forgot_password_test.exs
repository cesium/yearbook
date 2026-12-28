defmodule YearbookWeb.UserLive.ForgotPasswordTest do
  use YearbookWeb.ConnCase, async: true

  import Phoenix.LiveViewTest

  test "renders the forgot password page using the new design", %{conn: conn} do
    {:ok, _lv, html} = live(conn, ~p"/users/forgot-password")

    assert html =~ "FORGOT PASSWORD"
    assert html =~ "Introduz o teu email"
    assert html =~ "Yearbook — Engenharia Informática"
    assert html =~ "Introduza o seu email"
    assert html =~ ~s(action="/users/forgot-password")
  end
end

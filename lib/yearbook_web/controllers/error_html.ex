defmodule YearbookWeb.ErrorHTML do
  @moduledoc """
  This module is invoked by your endpoint in case of errors on HTML requests.

  See config/config.exs.
  """
  use YearbookWeb, :html

  embed_templates "error_html/*"

  # The default is to render a plain text page based on
  # the template name. For example, "404.html" becomes
  # "Not Found".
  def render(template, _assigns) do
    Phoenix.Controller.status_message_from_template(template)
  end

  attr :status_code, :string, required: true
  attr :title, :string, required: true
  attr :description_lines, :list, required: true
  attr :primary_action, :map, required: true
  attr :secondary_action, :map, default: nil

  defp error_page(assigns) do
    ~H"""
    <!DOCTYPE html>
    <html lang={Gettext.get_locale(YearbookWeb.Gettext)}>
      <head>
        <meta charset="utf-8" />
        <meta name="viewport" content="width=device-width, initial-scale=1" />
        <title>{@status_code} · {@title} · Yearbook</title>
        <link rel="icon" type="image/x-icon" href={~p"/images/favicon.png"} />
        <link rel="stylesheet" href={~p"/assets/css/app.css"} />
      </head>
      <body class="m-0 min-h-screen bg-app-bg font-inter antialiased">
        <main class="relative flex min-h-screen w-full items-center overflow-hidden">
          <div
            aria-hidden="true"
            class="pointer-events-none absolute inset-0 bg-repeat opacity-90"
            style={"background-image: url('#{~p"/images/geometric-pattern.svg"}')"}
          >
          </div>

          <div
            aria-hidden="true"
            class="pointer-events-none absolute inset-0 bg-linear-to-r from-white/80 via-white/35 to-neutral-600/80"
          >
          </div>

          <div
            aria-hidden="true"
            class="pointer-events-none select-none absolute -right-4 bottom-4 font-orbitron text-[8rem] font-bold leading-none tracking-tight text-neutral-900/10 sm:text-[12rem] md:top-1/2 md:bottom-auto md:-right-10 md:-translate-y-1/2 lg:text-[17rem]"
          >
            {@status_code}
          </div>

          <section class="relative z-10 w-full max-w-2xl px-6 py-16 sm:px-12 lg:ml-16 lg:px-16">
            <h1 class="font-orbitron text-3xl font-bold tracking-tight text-slate-900 sm:text-4xl">
              {@title}
            </h1>

            <div class="mt-4 space-y-1 text-sm leading-relaxed text-slate-500 sm:text-base">
              <p :for={line <- @description_lines}>
                {line}
              </p>
            </div>

            <div class="mt-8 flex flex-wrap items-center gap-3">
              <.link
                href={@primary_action.href}
                class="inline-flex items-center justify-center rounded-xl bg-main px-6 py-3 text-sm font-semibold text-white shadow-xs transition hover:bg-main/90 focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-main"
              >
                {@primary_action.label}
              </.link>

              <.link
                :if={@secondary_action}
                href={@secondary_action.href}
                class="inline-flex items-center justify-center rounded-xl bg-white/95 px-6 py-3 text-sm font-semibold text-slate-800 shadow-xs ring-1 ring-slate-200/80 transition hover:bg-white focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-slate-400"
              >
                {@secondary_action.label}
              </.link>
            </div>
          </section>
        </main>
      </body>
    </html>
    """
  end
end

defmodule YearbookWeb.UserLive.ForgotPassword do
  @moduledoc """
  Forgot Password Page
  """
  use YearbookWeb, :forgot_password_view

  @impl true
  @spec render(any()) :: Phoenix.LiveView.Rendered.t()
  def render(assigns) do
    ~H"""
    <div class="grid min-h-[calc(100svh-1rem)] w-full overflow-hidden rounded-lg bg-white md:grid-cols-2">
      <section
        aria-label={gettext("Logótipo Yearbook")}
        class="flex min-h-56 items-center justify-center bg-white p-8 md:min-h-full"
        style="background-image: url('/images/geometric-pattern.svg'); background-repeat: repeat; background-size: 1349px 189px;"
      >
        <img
          src={~p"/images/Logo.svg"}
          alt={gettext("Yearbook — Engenharia Informática")}
          class="h-auto w-64 max-w-full sm:w-72"
        />
      </section>

      <main class="flex items-center justify-center px-6 py-12 sm:px-10 lg:px-16">
        <div class="w-full max-w-sm">
          <h1 class="font-orbitron text-2xl font-bold tracking-tight text-main sm:text-3xl">
            FORGOT PASSWORD
          </h1>
          <p class="mt-4 text-xs leading-relaxed text-gray-600">
            {gettext(
              "Não te preocupes. Introduz o teu email e enviaremos um link para redefinires a tua palavra-passe."
            )}
          </p>

          <.form
            :let={f}
            for={@form}
            id="forgot_password"
            action={~p"/users/forgot-password"}
            phx-submit="submit_email"
            phx-trigger-action={@trigger_submit}
            class="mt-5"
          >
            <.input
              field={f[:email]}
              type="email"
              label={gettext("Email")}
              placeholder={gettext("Introduza o seu email")}
              autocomplete="username"
              required
              class="h-11 rounded-md border-gray-300 px-3 text-sm focus:border-main focus:ring-main/20"
            />

            <button
              type="submit"
              class="mt-1 h-11 w-full cursor-pointer rounded-md bg-main text-sm font-semibold text-white transition hover:bg-red-800 focus:outline-none focus:ring-2 focus:ring-main focus:ring-offset-2"
            >
              {gettext("Enviar")}
            </button>
          </.form>
        </div>
      </main>
    </div>
    """
  end

  @impl true
  def mount(_params, _session, socket) do
    form = to_form(%{}, as: "user")
    {:ok, assign(socket, form: form, trigger_submit: false)}
  end

  @impl true
  def handle_event("submit_email", _params, socket) do
    {:noreply, assign(socket, :trigger_submit, true)}
  end
end

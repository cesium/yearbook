defmodule YearbookWeb do
  @moduledoc """
  The entrypoint for defining your web interface, such
  as controllers, components, channels, and so on.

  This can be used in your application as:

      use YearbookWeb, :controller
      use YearbookWeb, :html

  The definitions below will be executed for every controller,
  component, etc, so keep them short and clean, focused
  on imports, uses and aliases.

  Do NOT define functions inside the quoted expressions
  below. Instead, define additional modules and import
  those modules here.
  """

  def static_paths, do: ~w(assets fonts images favicon.ico robots.txt)

  def router do
    quote do
      use Phoenix.Router, helpers: false

      # Import common connection and controller functions to use in pipelines
      import Plug.Conn
      import Phoenix.Controller
      import Phoenix.LiveView.Router
    end
  end

  def channel do
    quote do
      use Phoenix.Channel
    end
  end

  def controller do
    quote do
      use Phoenix.Controller, formats: [:html, :json]

      use Gettext, backend: YearbookWeb.Gettext

      import Plug.Conn

      unquote(verified_routes())
    end
  end

  def live_view do
    quote do
      use Phoenix.LiveView

      unquote(html_helpers())
    end
  end

  def live_component do
    quote do
      use Phoenix.LiveComponent

      unquote(html_helpers())
    end
  end

  def component do
    quote do
      use Phoenix.Component

      unquote(html_helpers())
    end
  end

  def auth_view do
    quote do
      use Phoenix.LiveView,
        layout: {YearbookWeb.Layouts, :auth}

      unquote(html_helpers())
    end
  end

  def forgot_password_view do
    quote do
      use Phoenix.LiveView,
        layout: {YearbookWeb.Layouts, :forgot_password}

      unquote(html_helpers())
    end
  end

  def landing_view do
    quote do
      use Phoenix.LiveView,
        layout: {YearbookWeb.Layouts, :landing}

      unquote(html_helpers())
    end
  end

  def navbar do
    quote do
      use Phoenix.LiveView,
        layout: {YearbookWeb.Layouts, :navbar}

      unquote(html_helpers())
    end
  end

  def html do
    quote do
      use Phoenix.Component

      # Import convenience functions from controllers
      import Phoenix.Controller,
        only: [get_csrf_token: 0, view_module: 1, view_template: 1]

      # Include general helpers for rendering HTML
      unquote(html_helpers())
    end
  end

  defp html_helpers do
    quote do
      # Translation
      use Gettext, backend: YearbookWeb.Gettext

      # HTML escaping functionality
      import Phoenix.HTML
      # Core UI components
      import YearbookWeb.CoreComponents

      # Common modules used in templates
      alias Phoenix.LiveView.JS
      alias YearbookWeb.Layouts

      # Routes generation with the ~p sigil
      unquote(verified_routes())

      alias Yearbook.Uploaders
    end
  end

  def verified_routes do
    quote do
      use Phoenix.VerifiedRoutes,
        endpoint: YearbookWeb.Endpoint,
        router: YearbookWeb.Router,
        statics: YearbookWeb.static_paths()
    end
  end

  @doc """
  When used, dispatch to the appropriate controller/live_view/etc.
  """
  defmacro __using__(which) when is_atom(which) do
    apply(__MODULE__, which, [])
  end
end

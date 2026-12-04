defmodule YearbookWeb.Components.Searchbar do
  @moduledoc """
  Search Bar component with filtering and sorting functionality.
  """

  use Phoenix.Component
  use Gettext, backend: YearbookWeb.Gettext
  import Flop.Phoenix, only: [filter_fields: 1]
  import YearbookWeb.CoreComponents

  attr :meta, Flop.Meta, required: true
  attr :id, :string, default: "searchbar"
  attr :placeholder, :string, default: "Pesquisar"
  attr :on_change, :string, default: "filter_changed"
  attr :target, :string, default: nil

  def searchbar(assigns) do
    assigns = assign(assigns, form: Phoenix.Component.to_form(assigns.meta))

    ~H"""
    <.form
      for={@form}
      id={@id}
      phx-target={@target}
      phx-change={@on_change}
      phx-submit={@on_change}
    >
      <.filter_fields :let={i} form={@form} fields={[name: [op: :ilike_and, type: "search"]]}>
        <div class="relative [&>div]:mb-0">
          <.input
            field={i.field}
            label={i.label}
            type={i.type}
            phx-debounce={200}
            placeholder={@placeholder}
            class="w-full rounded-lg border border-gray-300 bg-white py-2.5 pl-10 pr-4 text-sm text-gray-900 placeholder:text-gray-400 transition focus:border-red-500 focus:ring-1 focus:ring-red-500 focus:outline-none"
            {i.rest}
          />
          <.icon
            name="hero-magnifying-glass"
            class="pointer-events-none absolute left-3 top-1/2 size-5 -translate-y-1/2 text-red-600"
          />
        </div>
      </.filter_fields>
    </.form>
    """
  end
end

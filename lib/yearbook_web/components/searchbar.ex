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
        <div class="w-full max-w-sm min-w-[200px]">
          <div class="relative">
            <.input
              field={i.field}
              label={i.label}
              type={i.type}
              phx-debounce={200}
              placeholder={@placeholder}
              class="w-full pl-3 pr-10 py-2 bg-transparent placeholder:text-slate-400 text-slate-600 text-sm border border-slate-200 rounded-md transition duration-300 ease focus:outline-none focus:border-slate-400 hover:border-slate-300 shadow-sm focus:shadow"
              {i.rest}
            />
            <.icon
              name="hero-magnifying-glass"
              class="absolute w-5 h-5 top-2.5 left-2.5 text-red-600"
            />
          </div>
        </div>
      </.filter_fields>
    </.form>
    """
  end
end

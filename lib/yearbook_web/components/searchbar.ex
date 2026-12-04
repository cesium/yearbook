defmodule YearbookWeb.Components.Searchbar do
  @moduledoc """
  Search Bar component with filtering and sorting functionality.
  """

  use Phoenix.Component
  use Gettext, backend: YearbookWeb.Gettext
  import Flop.Phoenix, only: [filter_fields: 1]
  import YearbookWeb.CoreComponents

  attr :meta, Flop.Meta, required: true
  attr :placeholder, :string, default: "Pesquisar"
  attr :on_change, :string, default: "filter_changed"
  attr :target, :string, default: nil

  def searchbar(assigns) do
    assigns = assign(assigns, form: Phoenix.Component.to_form(assigns.meta))

    ~H"""
    <.form
      for={@form}
      id="searchbar"
      phx-target={@target}
      phx-change={@on_change}
      phx-submit={@on_change}
    >
      <.filter_fields :let={i} form={@form} fields={[name: [op: :ilike_and, type: "search"]]}>
        <.input field={i.field} label={i.label} type={i.type} phx-debounce={200} {i.rest} />
      </.filter_fields>
    </.form>
    """
  end
end

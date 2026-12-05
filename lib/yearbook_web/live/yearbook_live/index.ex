defmodule YearbookWeb.YearbookLive.Index do
  @moduledoc """
    Yearbook Page
  """
  use YearbookWeb, :landing_view
  alias Yearbook.Entries
  import YearbookWeb.Components.AcademicYear
  import YearbookWeb.Components.EntryCard
  import YearbookWeb.Components.Pagination

  @page_size 10

  def mount(_params, _session, socket) do
    {:ok,
     socket
     |> assign(page_title: "Home | Yearbook")
     |> assign(filters: %{"masters" => "", "year" => ""})
     |> assign(page_size: @page_size)}
  end

  def handle_params(params, _url, socket) do
    new_filters = Map.take(params, ["masters", "year"])
    current_filters = Map.merge(socket.assigns.filters, new_filters)

    {entries, meta} = Entries.list_accepted_entries(params)

    socket =
      socket
      |> assign(entries: entries)
      |> assign(meta: meta)
      |> assign(filters: current_filters)
      |> assign(params: params)
      |> assign(current_page_num: meta.current_page)
      |> assign(total_pages: meta.total_pages)
      |> assign(total_count: meta.total_count)

    {:noreply, socket}
  end

  def handle_event("filter_changed", params, socket) do
    new_params =
      socket.assigns.params
      |> Map.merge(Map.delete(params, "_target"))
      |> Map.put("page", "1")

    {:noreply, push_patch(socket, to: ~p"/yearbook?#{new_params}")}
  end

  defp format_academic_year(year) do
    "#{year - 1}/#{rem(year, 100)}"
  end
end

defmodule YearbookWeb.Components.EntryCard do
  @moduledoc """
  Entry Card Component.
  """
  use Phoenix.Component
  import YearbookWeb.Components.Avatar

  attr :src, :string, default: nil, doc: "The URL of the image to display."
  attr :name, :string, doc: "The name of the user."
  attr :text, :string, default: nil, doc: "Text."
  attr :pinned, :boolean, default: false, doc: "The pin on top of the card."

  attr :rotation, :string,
    default: nil,
    doc: "Tailwind rotation classes applied to the card, e.g. \"-rotate-3\"."

  def entry_card(assigns) do
    ~H"""
    <div class={["relative w-full h-full transition-transform", @rotation]}>
      <div
        :if={@pinned}
        aria-hidden="true"
        class="absolute -top-4 left-1/2 -translate-x-1/2 z-10 flex flex-col items-center"
      >
        <img src="/images/map-pin.svg" alt="" class="size-7 lg:size-9" />
      </div>
      <div class="flex flex-col items-center gap-3 p-1 bg-gray-50/85 rounded-2xl border border-border w-full h-full transition-all">
        <div class="w-full aspect-square overflow-hidden rounded-md border border-border">
          <%= if @src do %>
            <img src={@src} alt={@name} class="w-full h-full object-cover" />
          <% else %>
            <div class="flex items-center justify-center w-full h-full bg-gray-100 text-gray-400 font-bold text-xl">
              {get_initials(@name)}
            </div>
          <% end %>
        </div>

        <div class="text-center w-full pb-3 pt-2">
          <h1 class="font-bold text-gray-900 font-orbitron text-sm md:text-base leading-tight">
            {@name}
          </h1>
          <p class="italic text-xs md:text-sm text-gray-500 mt-1 line-clamp-3 leading-relaxed">
            "{@text}"
          </p>
        </div>
      </div>
    </div>
    """
  end
end

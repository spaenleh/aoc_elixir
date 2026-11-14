defmodule AocElixir.Navigation do
  defmodule Position do
    defstruct x: 0, y: 0
  end

  defmodule PositionCounter do
    defstruct position: %AocElixir.Navigation.Position{}, visited: Map.new()

    def store_current(%PositionCounter{position: position, visited: visited}) do
      visited = visited |> Map.update(position, 1, fn c -> c + 1 end)
      %PositionCounter{position: position, visited: visited}
    end

    def advance(%PositionCounter{position: pos, visited: visited}, new_pos) do
      visited = visited |> Map.update(pos, 1, fn c -> c + 1 end)
      %PositionCounter{position: new_pos, visited: visited}
    end

    def location_count(counter), do: counter.visited |> map_size
  end

  alias AocElixir.Navigation.Position

  @north "^"
  @south "v"
  @east ">"
  @west "<"

  def directions do
    [@north, @south, @east, @west]
  end

  def move_to(position, @north), do: %Position{x: position.x, y: position.y + 1}
  def move_to(position, @south), do: %Position{x: position.x, y: position.y - 1}
  def move_to(position, @east), do: %Position{x: position.x + 1, y: position.y}
  def move_to(position, @west), do: %Position{x: position.x - 1, y: position.y}

  def trace([], counter) do
    counter |> PositionCounter.store_current()
  end

  def trace([direction | rest_itinerary], counter) when is_list(rest_itinerary) do
    new_pos = move_to(counter.position, direction)
    counter = counter |> PositionCounter.advance(new_pos)
    trace(rest_itinerary, counter)
  end
end

defmodule AocElixir.Navigation do
  defmodule Position do
    defstruct x: 0, y: 0
  end

  defimpl Inspect, for: Position do
    def inspect(%Position{x: x, y: y}, _) do
      "{#{x}, #{y}}"
    end
  end

  defmodule PositionCounter do
    defstruct position: %AocElixir.Navigation.Position{},
              visited: MapSet.put(MapSet.new(), %Position{})

    def record(%PositionCounter{visited: visited}, new_pos) do
      %PositionCounter{position: new_pos, visited: MapSet.put(visited, new_pos)}
    end

    def location_count(counter) do
      counter.visited
      |> MapSet.size()
    end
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

  def walk(path) do
    path
    |> Enum.reduce(%PositionCounter{}, fn dir, store ->
      PositionCounter.record(store, move_to(store.position, dir))
    end)
  end
end

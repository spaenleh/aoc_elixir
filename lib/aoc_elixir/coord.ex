defmodule AocElixir.Coords do
  alias AocElixir.Point
  alias AocElixir.Vector
  defstruct [:x, :y]

  def distance_vec(%Point{} = a, %Point{} = b) do
    %Vector{x: b.x - a.x, y: b.y - a.y}
  end
end

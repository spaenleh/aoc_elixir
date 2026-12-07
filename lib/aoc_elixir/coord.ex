defmodule AocElixir.Coords do
  alias AocElixir.Point
  alias AocElixir.Vector

  @derive JSON.Encoder
  defstruct [:x, :y]

  def new([x, y]) do
    %__MODULE__{x: x, y: y}
  end

  def distance_vec(%Point{} = a, %Point{} = b) do
    %Vector{x: b.x - a.x, y: b.y - a.y}
  end

  def add(%__MODULE__{} = a, b) do
    %__MODULE__{x: round(a.x + b.x), y: round(a.y + b.y)}
  end

  def div(%Vector{} = vec, factor) do
    %Vector{x: vec.x / factor, y: vec.y / factor}
  end

  def middle(%__MODULE__{} = a, %__MODULE__{} = b) do
    vec = distance_vec(%Point{x: a.x, y: a.y}, %Point{x: b.x, y: b.y}) |> __MODULE__.div(2)
    __MODULE__.add(a, vec)
  end

  def to_string(%__MODULE__{} = coord) do
    "#{coord.x},#{coord.y}"
  end
end

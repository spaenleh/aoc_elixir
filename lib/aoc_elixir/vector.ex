defmodule AocElixir.Vector do
  alias AocElixir.Coords

  defstruct x: 0, y: 0

  def from(%Coords{} = a) do
    %__MODULE__{x: a.x, y: a.y}
  end

  def norm(%__MODULE__{} = v) do
    :math.sqrt(v.x * v.x + v.y * v.y)
  end
end

defmodule AocElixir.Vector do
  defstruct x: 0, y: 0

  def norm(%__MODULE__{} = v) do
    :math.sqrt(v.x * v.x + v.y * v.y)
  end
end

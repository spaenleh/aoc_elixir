defmodule AocElixir.HatInstructor do
  alias AocElixir.Coords

  def get_coords(instrs, node) do
    case instrs |> Map.get(node) do
      {:location, %Coords{} = coords} ->
        coords

      {:offset, source_node, %Coords{} = coords} ->
        Coords.add(get_coords(instrs, source_node), coords)

      {:between, [a, b]} ->
        a_coords = get_coords(instrs, a)
        b_coords = get_coords(instrs, b)
        Coords.middle(a_coords, b_coords)
    end
  end
end

defmodule AocElixir.HatInstructor do
  alias AocElixir.Coords

  def get_coords(instrs, node, visited \\ MapSet.new()) do
    node |> IO.inspect()

    if MapSet.member?(visited, node) do
      :error
    else
      visited = MapSet.put(visited, node)

      instrs
      |> Map.get(node, [])
      |> IO.inspect()
      |> Enum.find_value(:error, fn instr ->
        case eval(instrs, instr, visited) do
          {:ok, _} = ok -> ok
          :error -> nil
        end
      end)
    end
  end

  defp eval(_, {:location, %Coords{} = coords}, _visited), do: {:ok, coords}

  defp eval(instrs, {:offset, source_node, %Coords{} = coords}, visited) do
    with {:ok, source_coords} <- get_coords(instrs, source_node, visited) do
      {:ok, Coords.add(source_coords, coords)}
    end
  end

  defp eval(
         instrs,
         {:between, [a, b]},
         visited
       ) do
    with {:ok, a_coords} <- get_coords(instrs, a, visited),
         {:ok, b_coords} <- get_coords(instrs, b, visited) do
      {:ok, Coords.middle(a_coords, b_coords)}
    end
  end
end

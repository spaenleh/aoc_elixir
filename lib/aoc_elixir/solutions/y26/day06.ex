defmodule AocElixir.Solutions.Y26.Day06 do
  alias AoC.Input
  alias AocElixir.Graph

  def parse(input, _part) do
    Input.stream_file_lines(input, trim: true)
    |> Stream.map(&String.split(&1, "-"))
    |> Enum.reduce(Map.new(), fn [from, to], acc ->
      to
      |> String.split(",")
      |> Enum.reduce(acc, fn to_edge, a_c ->
        Graph.connect(a_c, from, to_edge)
      end)
    end)
  end

  defp reduce(graph) do
    new_graph = Graph.delete_nodes_of_degree(graph, 3)

    # graph_stats(new_graph)
    full_node = Graph.nodes_with_degree(graph, 4)

    if full_node |> Enum.count() == 1 do
      [{node, _}] = full_node
      node
    else
      reduce(new_graph)
    end
  end

  defp graph_stats(graph) do
    graph |> Enum.count() |> IO.inspect(label: "total edges")

    graph
    |> Enum.reduce(Map.new(), fn {_n, edges}, acc ->
      degree = edges |> MapSet.size()
      Map.update(acc, degree, 1, fn v -> v + 1 end)
    end)
    |> IO.inspect(label: "degrees")
  end

  def part_one(graph) do
    graph_stats(graph)

    reduce(graph)
  end

  # defp walk(%{}, grid, _, _), do: grid

  # defp walk(graph, grid, current_node, current_coord) when is_map(grid) do
  #   {node_key, neigh} = current_node
  #
  #   next =
  #     neigh
  #     |> IO.inspect(label: "candid")
  #     |> Enum.find(fn v ->
  #       v |> IO.inspect(label: "cand")
  #       # is_border = Enum.member?(border, v) |> IO.inspect(label: "is_border")
  #       # node_size = Map.get(graph, v) |> MapSet.size() |> IO.inspect(label: "node_size")
  #       # !is_border and node_size <= 3
  #     end)
  #     |> IO.inspect(label: "next")
  #
  #   # elem(Enum.at(border, 0), 0) |> IO.inspect(label: "first border")
  #
  #   Graph.delete(graph, current_node)
  # end
  #
  # defp next_coord({x, y, :east}, turn: false), do: {x + 1, y, :east}
  # defp next_coord({x, y, :east = heading}, turn: true), do: {x + 1, y, turn(heading)}
  # defp next_coord({x, y, :south}, turn: false), do: {x, y + 1, :south}
  # defp next_coord({x, y, :south = heading}, turn: true), do: {x, y + 1, turn(heading)}
  # defp next_coord({x, y, :west}, turn: false), do: {x - 1, y, :west}
  # defp next_coord({x, y, :west = heading}, turn: true), do: {x - 1, y, turn(heading)}
  # defp next_coord({x, y, :north}, turn: false), do: {x, y - 1, :north}
  # defp next_coord({x, y, :north = heading}, turn: true), do: {x, y - 1, turn(heading)}

  # defp turn(:north), do: :east
  # defp turn(:east), do: :south
  # defp turn(:south), do: :west
  # defp turn(:west), do: :north
  #
  # defp place(graph, grid, key, coord) do
  #   graph = Graph.delete(graph, key)
  #   grid = Map.put(grid, key, coord)
  #   {graph, grid}
  # end
  #
  # def part_two(graph) do
  #   corners = graph |> Enum.filter(fn {_, edges} -> MapSet.size(edges) == 2 end)
  #   {corner_1, neigh_corner_1} = corners |> Enum.at(0) |> IO.inspect(label: "corner 1")
  #
  #   {graph, grid} = place(graph, Map.new(), corner_1, {0, 0, :east})
  #   grid = walk(graph, grid, neigh_corner_1 |> Enum.at(0), next_coord({0, 0, :east}, turn: false))
  #   grid |> IO.inspect(label: "grid")
  # end
end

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

  def part_two(graph) do
    Map.get(graph, "1") |> IO.inspect(label: "1")
    Map.get(graph, "2") |> IO.inspect(label: "2")
    Map.get(graph, "3") |> IO.inspect(label: "3")
  end
end

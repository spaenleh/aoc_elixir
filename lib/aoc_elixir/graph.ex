defmodule AocElixir.Graph do
  alias AocElixir.Grid

  defdelegate get(graph, node), to: Map

  def connect(graph, from_edge, to_edge) do
    Map.update(graph, from_edge, MapSet.new([to_edge]), fn v -> MapSet.put(v, to_edge) end)
    |> Map.update(to_edge, MapSet.new([from_edge]), fn v -> MapSet.put(v, from_edge) end)
  end

  def edge_degree(graph) do
    graph |> Enum.map(fn e -> MapSet.size(e) end)
  end

  def delete(graph, node) do
    node |> IO.inspect(label: "node")

    neigh =
      get(graph, node)
      |> IO.inspect(label: "neigh")

    graph =
      case neigh do
        nil ->
          graph

        _ ->
          neigh
          |> Enum.reduce(graph, fn n, g ->
            Map.put(g, n, MapSet.delete(get(g, n), node))
          end)
      end

    # remove the node itself
    Map.delete(graph, node)
  end

  def nodes_with_degree(graph, degree) do
    graph |> Enum.reject(fn {_, nodes} -> MapSet.size(nodes) != degree end)
  end

  def delete_nodes_of_degree(graph, degree) do
    to_delete =
      graph |> Enum.filter(fn {_, nodes} -> MapSet.size(nodes) <= degree end)

    to_delete
    |> Enum.reduce(graph, fn {edge, _}, acc -> drop_node(acc, edge) end)
  end

  defp drop_node(graph, node) do
    neigh =
      get(graph, node)

    graph =
      case neigh do
        nil ->
          graph

        _ ->
          neigh
          |> Enum.reduce(graph, fn n, g ->
            Map.put(g, n, MapSet.delete(get(g, n), node))
          end)
      end

    # remove the node itself
    Map.delete(graph, node)
  end

  def display(graph) do
    graph
    |> Grid.from_graph("@")
    |> Grid.display()
  end
end

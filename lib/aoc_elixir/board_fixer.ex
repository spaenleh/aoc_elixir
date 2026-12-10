defmodule AocElixir.BoardFixer do
  @neigh_offsets [
    # left
    {-1, 0},
    # top
    {0, -1},
    # right
    {1, 0},
    # bottom
    {0, 1}
  ]

  defp factor(x, y) do
    y + x * 1000 + 1
  end

  defp part_cost("|"), do: 2
  defp part_cost("-"), do: 3
  defp part_cost("F"), do: 5
  defp part_cost("7"), do: 7
  defp part_cost("L"), do: 11
  defp part_cost("J"), do: 13
  defp part_cost(_), do: 0

  def compute_print_cost(board) do
    for(
      {row, y} <- board |> Enum.with_index(),
      {cell, x} <- row |> Enum.with_index(),
      do: factor(x, y) * part_cost(cell)
    )
    |> Enum.sum()
  end

  def to_board(board) when is_binary(board) do
    board |> String.split("\n") |> Enum.map(fn line -> line |> String.graphemes() end)
  end

  def from_board(board) do
    board |> Enum.map(&(&1 |> Enum.join(""))) |> Enum.join("\n")
  end

  def display(board) do
    board |> from_board |> IO.puts()
    board
  end

  def fix(board) do
    board
    |> Enum.with_index()
    |> Enum.map(fn {line, y} ->
      line
      |> Enum.with_index()
      |> Enum.map(fn {v, x} ->
        v |> IO.inspect()

        if v == "#" do
          v
        else
          @neigh_offsets
          |> Enum.map(fn {x_off, y_off} ->
            Enum.at(board, y + y_off) |> Enum.at(x + x_off)
          end)
          |> IO.inspect()
        end
      end)
    end)
  end

  # defp candidate(["-", _, "-", _]), do: "-"
  # defp candidate([nil, nil, ".", "."]), do: "F"
end

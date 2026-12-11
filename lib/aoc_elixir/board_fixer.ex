defmodule AocElixir.BoardFixer do
  alias AocElixir.Grid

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
    {new_board, changed} =
      board
      |> Enum.with_index()
      |> Enum.reduce({[], 0}, fn {line, y}, {rows, changed_count} ->
        {new_line, count} =
          line
          |> Enum.with_index()
          |> Enum.reduce({[], 0}, fn {v, x}, {row, modified} ->
            new_v =
              if v == "." do
                @neigh_offsets
                |> Enum.with_index()
                |> Enum.map(fn {{x_off, y_off}, idx} ->
                  cell = Grid.at(board, y + y_off, x + x_off)
                  connects(cell, idx)
                end)
                |> IO.inspect()
                |> case do
                  [a, a, false, false] when a == :weak or a == :strong ->
                    "J"

                  [a, false, a, false] when a == :weak or :strong ->
                    "-"

                  [a, false, false, a] when a == :weak or a == :strong ->
                    "7"

                  [false, a, a, false] when a == :weak or a == :strong ->
                    "L"

                  [false, a, false, a] when a == :weak or a == :strong ->
                    "|"

                  [false, false, a, a] when a == :weak or a == :strong ->
                    "F"

                  [:strong, a, b, :strong] when a != :strong and b != :strong ->
                    "7"

                  [a, :strong, :strong, b] when a != :strong and b != :strong ->
                    "L"

                  [:strong, :strong, a, b] when a != :strong and b != :strong ->
                    "J"

                  [:strong, a, :strong, b] when a != :strong and b != :strong ->
                    "-"

                  [a, :strong, b, :strong] when a != :strong and b != :strong ->
                    "|"

                  [a, b, :strong, :strong] when a != :strong and b != :strong ->
                    "F"

                  _ ->
                    "."
                end
              else
                v
              end
              |> IO.inspect(label: "new")

            modified =
              if v != new_v do
                modified + 1
              else
                modified
              end
              |> IO.inspect(label: "modified")

            {row ++ [new_v], modified}
          end)

        {rows ++ [new_line], changed_count + count}
      end)

    display(new_board)
    changed |> IO.inspect(label: "chagned")

    if changed == 0 do
      new_board
    else
      fix(new_board)
    end
  end

  defp connects(v, idx) do
    if v == "." do
      :weak
    else
      case idx do
        # left
        0 ->
          conn_type(["L", "F", "-"], v)

        # top
        1 ->
          conn_type(["|", "7", "F"], v)

        # right 
        2 ->
          conn_type(["7", "-", "J"], v)

        # bottom 
        3 ->
          conn_type(["L", "|", "J"], v)

        _ ->
          false
      end
    end
  end

  defp conn_type(elems, v) do
    if Enum.member?(elems, v) do
      :strong
    else
      weak?(v)
    end
  end

  defp weak?("."), do: :weak
  defp weak?(_), do: false

  # defp candidate(["-", _, "-", _]), do: "-"
  # defp candidate([nil, nil, ".", "."]), do: "F"
end

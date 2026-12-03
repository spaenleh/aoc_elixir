defmodule AocElixir.Solutions.Y26.Day03 do
  alias AocElixir.Grid
  alias AoC.Input

  @tree "#"

  def parse(input, _part) do
    Input.stream_file_lines(input, trim: true)
    |> Enum.map(&String.graphemes/1)
    |> Grid.where(@tree)
  end

  defp square?(p1, p2), do: elem(p1, 0) - elem(p2, 0) == elem(p1, 1) - elem(p2, 1)

  def part_one(grid) do
    grid
    |> Enum.map(fn p1 ->
      row_candidates =
        grid
        |> Enum.filter(fn p -> elem(p, 1) == elem(p1, 1) and elem(p, 0) > elem(p1, 0) end)

      col_candidates =
        grid
        |> Enum.filter(fn p -> elem(p, 0) == elem(p1, 0) and elem(p, 1) > elem(p1, 1) end)

      for(
        c1 <- row_candidates,
        c2 <- col_candidates,
        do: {elem(c1, 0), elem(c2, 1)}
      )
      |> Enum.filter(fn c3 -> square?(p1, c3) and Enum.member?(grid, c3) end)
      |> Enum.count()
    end)
    |> Enum.sum()
  end

  defp inside_bounds?(coords) do
    elem(coords, 0) >= 0 and elem(coords, 1) >= 0
  end

  def part_two(grid) do
    grid
    |> Enum.map(fn p1 ->
      # find the candidates that are in the lower right quadrant
      grid
      |> Enum.filter(fn c ->
        elem(c, 0) > elem(p1, 0) and elem(c, 1) >= elem(p1, 1) and c != p1
      end)
      # |> IO.inspect(label: "candidate 1")
      |> Enum.map(fn c ->
        y_diff =
          elem(c, 0) - elem(p1, 0)

        # |> IO.inspect(label: "y_diff")

        x_diff =
          elem(c, 1) - elem(p1, 1)

        # |> IO.inspect(label: "x_diff")

        c2_coords =
          {elem(p1, 0) + x_diff, elem(p1, 1) - y_diff}

        # |> IO.inspect(label: "c2_coords")

        if inside_bounds?(c2_coords) and Enum.member?(grid, c2_coords) do
          c3_coords = {elem(c2_coords, 0) + y_diff, elem(c2_coords, 1) + x_diff}

          if Enum.member?(grid, c3_coords) do
            # "found" |> IO.inspect()
            1
          else
            0
          end
        else
          0
        end
      end)
      # |> IO.inspect()
      |> Enum.sum()
    end)
    |> Enum.sum()
  end
end

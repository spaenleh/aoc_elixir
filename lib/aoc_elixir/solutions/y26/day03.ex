defmodule AocElixir.Solutions.Y26.Day03 do
  alias AocElixir.Grid
  alias AocElixir.Point
  alias AoC.Input

  def parse(input, _part) do
    Input.stream_file_lines(input, trim: true)
    |> Enum.map(&String.graphemes/1)
    |> Grid.to_point_where("#")
  end

  defp square?(p1, p2), do: p1.x - p2.x == p1.y - p2.y

  def part_one(grid) do
    grid
    |> Enum.map(fn p1 ->
      row_candidates =
        grid
        |> Enum.filter(fn p -> p.y == p1.y and p.x > p1.x end)

      col_candidates =
        grid
        |> Enum.filter(fn p -> p.x == p1.x and p.y > p1.y end)

      for(
        c1 <- row_candidates,
        c2 <- col_candidates,
        do: %Point{x: c1.x, y: c2.y}
      )
      |> Enum.filter(fn c3 -> square?(p1, c3) and Enum.member?(grid, c3) end)
      |> Enum.count()
    end)
    |> Enum.sum()
  end

  defp inside_bounds?(%Point{} = coords) do
    coords.x >= 0 and coords.y >= 0
  end

  def part_two(grid) do
    grid
    |> Enum.map(fn p1 ->
      # find the candidates that are in the lower right quadrant
      grid
      |> Enum.filter(fn c ->
        c.x > p1.x and c.y >= p1.y and c != p1
      end)
      |> Enum.map(fn c ->
        x_diff =
          c.x - p1.x

        y_diff =
          c.y - p1.y

        c2_coords =
          %Point{x: p1.x - y_diff, y: p1.y + x_diff}

        if inside_bounds?(c2_coords) and Enum.member?(grid, c2_coords) do
          c3_coords = %Point{x: c2_coords.x + x_diff, y: c2_coords.y + y_diff}

          if Enum.member?(grid, c3_coords) do
            1
          else
            0
          end
        else
          0
        end
      end)
      |> Enum.sum()
    end)
    |> Enum.sum()
  end
end

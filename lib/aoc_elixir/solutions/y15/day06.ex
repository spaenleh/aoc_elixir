defmodule AocElixir.Solutions.Y15.Day06 do
  alias AoC.Input

  def parse(input, _part) do
    Input.stream_file_lines(input, trim: true)
    |> Enum.map(fn line ->
      case line do
        "turn on " <> rest ->
          {:on, rest}

        "turn off " <> rest ->
          {:off, rest}

        "toggle " <> rest ->
          {:toggle, rest}
      end
      |> map_coords()
    end)
  end

  defp map_coords({verb, coord_text}) do
    coords =
      coord_text
      |> String.split([",", " through "])
      |> Enum.map(&String.to_integer(&1))

    {verb, coords}
  end

  defp compute(instructions) do
    index = fn x, y -> y * 1000 + x + 1 end

    grid = :atomics.new(1000 * 1000, [])

    for {op, [s_x, s_y, e_x, e_y]} <- instructions do
      for y <- s_y..e_y, x <- s_x..e_x do
        case op do
          :on ->
            :atomics.put(grid, index.(x, y), 1)

          :off ->
            :atomics.put(grid, index.(x, y), 0)

          :toggle ->
            v = :atomics.get(grid, index.(x, y))
            :atomics.put(grid, index.(x, y), toggle(v))
        end
      end
    end

    for(y <- 0..999, x <- 0..999, do: :atomics.get(grid, index.(x, y))) |> Enum.sum()
  end

  defp toggle(0), do: 1
  defp toggle(1), do: 0

  def part_one(problem) do
    problem |> compute()
  end

  # def part_two(problem) do
  #   problem
  # end
end

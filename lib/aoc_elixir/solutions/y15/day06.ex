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
    Stream.flat_map(0..999, fn y ->
      Stream.map(0..999, fn x ->
        instructions
        |> Enum.reduce(:off, fn {inst, coords}, status ->
          if inside?(coords, x, y) do
            to_status(inst, status)
          else
            status
          end
        end)
      end)
    end)
    |> Enum.count(&(&1 == :on))
  end

  defp inside?([start_x, start_y, end_x, end_y], x, y) do
    x >= start_x && x <= end_x && y >= start_y && y <= end_y
  end

  defp to_status(:toggle, status), do: toggle(status)
  defp to_status(status, _), do: status

  defp toggle(:on), do: :off
  defp toggle(:off), do: :on

  def part_one(problem) do
    problem |> compute()
  end

  # def part_two(problem) do
  #   problem
  # end
end

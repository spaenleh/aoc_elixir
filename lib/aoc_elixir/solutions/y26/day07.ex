defmodule AocElixir.Solutions.Y26.Day07 do
  alias AoC.Input
  alias AocElixir.HatInstructor
  alias AocElixir.Coords

  def parse(input, _part) do
    Input.stream_file_lines(input, trim: true)
    |> Enum.reduce(Map.new(), fn line, acc ->
      {name, value} = parse_line(line)
      Map.put(acc, name, value)
    end)
  end

  defp parse_line(line) do
    [name, instr] = line |> String.split(" is ", parts: 2)

    value =
      case instr do
        "at " <> str ->
          {:location,
           String.replace(str, "at ", "")
           |> String.split(",", parts: 2)
           |> Enum.map(&String.to_integer/1)
           |> Coords.new()}

        "between " <> str ->
          {:between, String.replace(str, "between ", "") |> String.split(" and ", parts: 2)}

        str ->
          [offsets, node] = String.split(str, " from ", parts: 2)
          offsets = offsets |> String.split(",") |> Enum.map(&String.to_integer/1) |> Coords.new()
          {:offset, node, offsets}
      end

    {name, value}
  end

  def part_one(instructions) do
    instructions |> HatInstructor.get_coords("SHOVEL") |> Coords.to_string()
  end

  # def part_two(problem) do
  #   problem
  # end
end

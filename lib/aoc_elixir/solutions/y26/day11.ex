defmodule AocElixir.Solutions.Y26.Day11 do
  alias AoC.Input

  def parse(input, _part) do
    Input.stream_file_lines(input, trim: true)
  end

  def part_one(problem) do
    problem
    |> Enum.reduce(2026, fn line, acc ->
      line = line |> String.replace("acc = ", "")

      if String.contains?(line, "if") do
        [op, condition] = line |> String.split(" if ", parts: 2)
        only_if(condition, op, acc)
      else
        compute(line, acc)
      end
    end)
  end

  defp only_if(condition, op, acc) do
    case String.replace(condition, "acc ", "") do
      "> " <> number ->
        if acc > String.to_integer(number) do
          compute(op, acc)
        else
          acc
        end

      "< " <> number ->
        if acc < String.to_integer(number) do
          compute(op, acc)
        else
          acc
        end
    end
  end

  defp compute(line, acc) do
    case line do
      "acc + " <> number ->
        acc + String.to_integer(number)

      _ ->
        number = String.replace(line, " - acc", "") |> String.to_integer()
        number - acc
    end
  end

  # def part_two(problem) do
  #   problem
  # end
end

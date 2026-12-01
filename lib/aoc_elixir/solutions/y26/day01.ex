defmodule AocElixir.Solutions.Y26.Day01 do
  alias AoC.Input

  def parse(input, _part) do
    Input.stream!(input, trim: true)
    |> Input.stream_to_integers()
  end

  defp get_counts(list, sorter) do
    list
    |> Enum.frequencies()
    |> Enum.sort_by(&elem(&1, 1), sorter)
    |> Enum.take(3)
    |> Enum.reduce(1, fn v, acc -> acc * elem(v, 0) end)
  end

  def part_one(problem) do
    problem
    |> get_counts(&(&1 >= &2))
  end

  def part_two(problem) do
    problem
    |> get_counts(&(&1 <= &2))
  end
end

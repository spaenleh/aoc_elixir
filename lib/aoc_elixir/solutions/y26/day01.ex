defmodule AocElixir.Solutions.Y26.Day01 do
  alias AoC.Input

  def parse(input, _part) do
    Input.stream!(input, trim: true)
    |> Input.stream_to_integers()
  end

  def part_one(problem) do
    problem
    |> Enum.frequencies()
    |> Enum.sort(&(elem(&1, 1) >= elem(&2, 1)))
    |> Enum.take(3)
    |> Enum.map(&elem(&1, 0))
    |> Enum.reduce(1, fn acc, v -> acc * v end)
  end

  def part_two(problem) do
    problem
    |> Enum.frequencies()
    |> Enum.sort(&(elem(&1, 1) <= elem(&2, 1)))
    |> Enum.take(3)
    |> Enum.map(&elem(&1, 0))
    |> Enum.reduce(1, fn acc, v -> acc * v end)
  end
end

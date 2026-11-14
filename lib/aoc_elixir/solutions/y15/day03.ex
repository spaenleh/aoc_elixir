defmodule AocElixir.Solutions.Y15.Day03 do
  alias AoC.Input
  alias AocElixir.{Navigation, Navigation.PositionCounter}

  def parse(input, _part) do
    Input.read!(input)
    |> String.trim()
    |> String.graphemes()
  end

  def part_one(problem) do
    problem
    |> Navigation.walk()
    |> PositionCounter.location_count()
  end

  def part_two(problem) do
    santa_houses = problem |> Enum.drop_every(2) |> Navigation.walk()
    robot_houses = ["" | problem] |> Enum.drop_every(2) |> Navigation.walk()

    MapSet.union(santa_houses.visited, robot_houses.visited)
    |> MapSet.size()
  end
end

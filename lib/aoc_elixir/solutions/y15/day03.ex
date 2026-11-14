defmodule AocElixir.Solutions.Y15.Day03 do
  alias AoC.Input
  alias AocElixir.{Navigation, Navigation.PositionCounter}

  def parse(input, _part) do
    Input.read!(input)
    |> String.trim()
    |> String.split("")
    |> Enum.reject(fn char -> char == "" end)
  end

  def part_one(problem) do
    problem
    |> house_count()
  end

  def part_two(problem) do
    santa =
      problem
      |> Enum.drop_every(2)

    santa_houses = santa |> Navigation.trace(%PositionCounter{})
    robot = ["" | problem] |> Enum.drop_every(2)
    robot_houses = robot |> Navigation.trace(%PositionCounter{})

    Map.merge(santa_houses.visited, robot_houses.visited, fn _, v1, v2 -> v1 + v2 end)
    |> map_size()
  end

  defp house_count(path) do
    path
    |> Navigation.trace(%PositionCounter{})
    |> PositionCounter.location_count()
  end
end

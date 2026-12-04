defmodule AocElixir.Solutions.Y25.Day10 do
  alias AoC.Input
  import Bitwise

  defp parse_lights(light_string) do
    light_string
    |> String.slice(1..-2//1)
    |> String.graphemes()
    |> Enum.map(fn char ->
      case char do
        "." -> 0
        "#" -> 1
        _ -> 0
      end
    end)
    |> Integer.undigits(2)
  end

  def parse_buttons(buttons) do
    buttons
    |> Enum.map(fn button ->
      button
      |> String.slice(1..-2//1)
      |> String.split(",")
      |> Enum.reduce(0, fn conn, acc ->
        acc + (1 <<< String.to_integer(conn))
      end)
    end)
  end

  def all_combinations(buttons) do
    buttons
    |> Enum.reduce([[]], fn elem, acc ->
      acc ++ Enum.map(acc, fn subset -> [elem | subset] end)
    end)
    |> Enum.reject(&(&1 == []))
    |> Enum.sort_by(&length(&1))
  end

  def parse(input, _part) do
    Input.stream_file_lines(input, trim: true)
    |> Enum.map(fn line ->
      parts = line |> String.split(" ")
      {[target_light], parts} = parts |> Enum.split(1)
      {buttons, [joltage]} = parts |> Enum.split(-1)

      target_light =
        parse_lights(target_light)

      buttons = parse_buttons(buttons)
      {target_light, buttons, joltage}
    end)
  end

  def part_one(problem) do
    problem
    |> Enum.map(fn {target_light, buttons, _} ->
      # target_light |> IO.inspect(label: "target", charlists: false)

      buttons
      |> all_combinations()
      # |> IO.inspect(label: "combinations", charlists: false)
      |> Enum.reduce_while(0, fn combination, _ ->
        result_lights =
          combination
          # |> IO.inspect(label: "comb", charlists: false)
          |> Enum.reduce(0, fn num, acc ->
            bxor(acc, num)
          end)

        # |> IO.inspect(label: "res")

        case target_light == result_lights do
          true ->
            # combination
            # |> IO.inspect(label: "found", charlists: false)

            {:halt, length(combination)}

          false ->
            {:cont, 0}
        end
      end)

      # |> IO.inspect()
    end)
    |> Enum.sum()
  end

  # def part_two(problem) do
  #   problem
  # end
end

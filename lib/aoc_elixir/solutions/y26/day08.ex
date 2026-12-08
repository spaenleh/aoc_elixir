defmodule AocElixir.Solutions.Y26.Day08 do
  alias AoC.Input

  def parse(input, _part) do
    [seed_str, start_str, length_str] =
      Input.read!(input) |> String.trim() |> String.split("\n", parts: 3)

    seed = seed_str |> String.replace("Seed: ", "")
    start_pos = start_str |> String.replace("Password start: ", "") |> String.to_integer()
    pass_length = length_str |> String.replace("Password length: ", "") |> String.to_integer()
    {seed, start_pos, pass_length}
  end

  def part_one({seed, start_pos, pass_length}) do
    pass =
      generate_pass(seed, 0, start_pos + pass_length)

    pass
    |> String.slice((start_pos - 1)..(start_pos + pass_length - 2))
  end

  defp generate_pass(seed, step, target_length) do
    # step |> IO.inspect(label: "step")
    range = step..(2 * step)
    # |> IO.inspect(label: "range")
    new_part = String.slice(seed, range)

    seed =
      seed <> String.reverse(new_part)

    # |> IO.inspect(label: "new")

    if String.length(seed) > target_length do
      seed
    else
      generate_pass(seed, step + 1, target_length)
    end
  end

  def part_two({seed, start_pos, pass_length}) do
    pass =
      generate_pass(seed, 0, start_pos + pass_length + 100_000_000_000_000)

    pass
    |> String.slice(
      (start_pos - 1 + 100_000_000_000_000)..(start_pos + pass_length - 2 + 100_000_000_000_000)
    )
  end
end

defmodule AocElixir.Solutions.Y26.Day05Test do
  alias AoC.Input, warn: false
  alias AocElixir.Solutions.Y26.Day05, as: Solution, warn: false
  use ExUnit.Case, async: true

  defp solve(input, part) do
    problem =
      input
      |> Input.as_file()
      |> Solution.parse(part)

    apply(Solution, part, [problem])
  end

  test "part one example" do
    input = ~S"""
    [9] [*9] [/2] [1->9] [oct] [bksp]
    """

    assert 4268 == solve(input, :part_one)
  end

  @part_one_solution 27045
  @tag :solution

  test "part one solution" do
    assert {:ok, @part_one_solution} == AoC.run(2026, 5, :part_one)
  end

  # test "part two example" do
  #   input = ~S"""
  #   This is an
  #   example input.
  #   replace with
  #   an example from
  #   the AoC website.
  #   """
  #
  #   assert CHANGE_ME == solve(input, :part_two)
  # end

  # @part_two_solution CHANGE_ME
  #
  # test "part two solution" do
  #   assert {:ok, @part_two_solution} == AoC.run(2026, 5, :part_two)
  # end
end

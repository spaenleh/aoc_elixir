defmodule AocElixir.Solutions.Y15.Day04Test do
  alias AoC.Input, warn: false
  alias AocElixir.Solutions.Y15.Day04, as: Solution, warn: false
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
    abcdef
    """

    assert 609_043 == solve(input, :part_one)
  end

  test "part one example other" do
    input = ~S"""
    pqrstuv
    """

    assert 1_048_970 == solve(input, :part_one)
  end

  @part_one_solution 346_386

  test "part one solution" do
    assert {:ok, @part_one_solution} == AoC.run(2015, 4, :part_one)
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

  @part_two_solution 9_958_218

  test "part two solution" do
    assert {:ok, @part_two_solution} == AoC.run(2015, 4, :part_two)
  end
end

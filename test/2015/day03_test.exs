defmodule AocElixir.Solutions.Y15.Day03Test do
  alias AoC.Input, warn: false
  alias AocElixir.Solutions.Y15.Day03, as: Solution, warn: false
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
    >
    """

    assert 2 == solve(input, :part_one)
  end

  test "part one long input" do
    input = ~S"""
    ^>v<
    """

    assert 4 == solve(input, :part_one)
  end

  test "part one sily back and forth" do
    input = ~S"""
    ^v^v^v^v^v
    """

    assert 2 == solve(input, :part_one)
  end

  @tag :solution
  @part_one_solution 2081
  test "part one solution" do
    assert {:ok, @part_one_solution} == AoC.run(2015, 3, :part_one)
  end

  test "simple robot" do
    assert 3 ==
             solve(
               ~S"""
               ^v
               """,
               :part_two
             )
  end

  @tag :solution
  @part_two_solution 2341
  test "part two solution" do
    assert {:ok, @part_two_solution} == AoC.run(2015, 3, :part_two)
  end
end

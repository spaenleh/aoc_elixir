defmodule AocElixir.Solutions.Y26.Day02Test do
  alias AoC.Input, warn: false
  alias AocElixir.Solutions.Y26.Day02, as: Solution, warn: false
  use ExUnit.Case, async: true

  defp solve(input, part) do
    problem =
      input
      |> Input.as_file()
      |> Solution.parse(part)

    apply(Solution, part, [problem])
  end

  test "part one example1" do
    input = ~S"""
    roygbv
    """

    assert 11 == solve(input, :part_one)
  end

  test "part one example2" do
    input = ~S"""
    vbgyor
    """

    assert 30 == solve(input, :part_one)
  end

  test "part one example3" do
    input = ~S"""
    vvvvvv
    """

    assert 35 == solve(input, :part_one)
  end

  @part_one_solution 3505
  @tag :solution

  test "part one solution" do
    assert {:ok, @part_one_solution} == AoC.run(2026, 2, :part_one)
  end

  test "part two example" do
    input = ~S"""
    vrvbvg
    """

    assert 33 == solve(input, :part_two)
  end

  test "part two rv" do
    assert 11 ==
             solve(
               ~S"""
               vr
               """,
               :part_two
             )

    assert 10 ==
             solve(
               ~S"""
               br
               """,
               :part_two
             )
  end

  test "part two example2" do
    input = ~S"""
    groovyyoyo
    """

    assert 55 == solve(input, :part_two)
  end

  test "part two example3" do
    input = ~S"""
    roygbvroygbvroygbv
    """

    assert 103 == solve(input, :part_two)
  end

  @part_two_solution 5869
  @tag :solution

  test "part two solution" do
    assert {:ok, @part_two_solution} == AoC.run(2026, 2, :part_two)
  end
end

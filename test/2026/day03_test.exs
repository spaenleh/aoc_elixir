defmodule AocElixir.Solutions.Y26.Day03Test do
  alias AoC.Input, warn: false
  alias AocElixir.Solutions.Y26.Day03, as: Solution, warn: false
  use ExUnit.Case, async: true

  defp solve(input, part) do
    problem =
      input
      |> Input.as_file()
      |> Solution.parse(part)

    apply(Solution, part, [problem])
  end

  test "part one example" do
    assert 1 ==
             solve(
               ~S"""
               #...#
               .....
               .....
               .....
               #...#
               """,
               :part_one
             )

    assert 1 ==
             solve(
               ~S"""
               .#..#
               .....
               .....
               .#..#
               .....
               """,
               :part_one
             )

    assert 1 ==
             solve(
               ~S"""
               .....
               .....
               .##..
               .##..
               .....
               """,
               :part_one
             )

    assert 1 ==
             solve(
               ~S"""
               #.###
               .##.#
               ##.##
               .#.#.
               .##.#
               """,
               :part_one
             )
  end

  test "part one example with 2" do
    assert 2 ==
             solve(
               ~S"""
               #..#
               .##.
               .##.
               #..#
               """,
               :part_one
             )

    assert 2 ==
             solve(
               ~S"""
               #...#
               .....
               ..#.#
               .....
               #.#.#
               """,
               :part_one
             )

    assert 2 ==
             solve(
               ~S"""
               #...#..
               .......
               ..#...#
               .......
               #...#..
               .......
               ..#...#
               """,
               :part_one
             )
  end

  test "part one 5" do
    input = ~S"""
    #.#.#
    .....
    #.#.#
    .....
    #.#.#
    """

    assert 5 == solve(input, :part_one)
  end

  test "part one 30" do
    input = ~S"""
    #####
    #####
    #####
    #####
    #####
    """

    assert 30 == solve(input, :part_one)
  end

  @part_one_solution 285
  @tag :solution

  test "part one solution" do
    assert {:ok, @part_one_solution} == AoC.run(2026, 3, :part_one)
  end

  test "part two example" do
    assert 1 ==
             solve(
               ~S"""
               .#...
               ....#
               .....
               #....
               ...#.
               """,
               :part_two
             )

    assert 1 ==
             solve(
               ~S"""
               ..#..
               .....
               #...#
               .....
               ..#..
               """,
               :part_two
             )

    assert 6 ==
             solve(
               ~S"""
               #..#..#
               .......
               .......
               #..#..#
               .......
               .......
               #..#..#
               """,
               :part_two
             )

    assert 6 ==
             solve(
               ~S"""
               ..#....
               ....#..
               .#....#
               ...#...
               #....#.
               ..#....
               ....#..
               """,
               :part_two
             )
  end

  @part_two_solution 912
  @tag :solution

  test "part two solution" do
    assert {:ok, @part_two_solution} == AoC.run(2026, 3, :part_two)
  end
end

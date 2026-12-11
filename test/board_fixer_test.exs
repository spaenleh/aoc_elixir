defmodule AocElixir.BoardFixerTest do
  use ExUnit.Case, async: true

  alias AocElixir.BoardFixer

  @moduletag :board
  describe "compute_cost" do
    test "message" do
      board =
        BoardFixer.to_board(~S"""
        F-7
        |#|
        L-J
        """)

      assert 50104 ==
               BoardFixer.compute_print_cost(board)
    end
  end

  describe "fixer" do
    @tag :skip
    test "fix example" do
      input = ~S"""
      ...#..
      ......
      F...F.
      L..7..
      ......
      ...#..
      """

      sol = ~S"""
      F-7#F7
      L.....
      F..JF.
      L..7..
      F.....
      L-J#LJ
      """

      fixed_board = BoardFixer.fix(BoardFixer.to_board(input)) |> BoardFixer.from_board()

      assert sol == fixed_board
    end

    test "fix large example" do
      input = ~S"""
      ..........
      .|.F..|...
      ..|....-..
      ...L.F-..J
      L...#...-.
      .....-...|
      ..7#L..|..
      |.........
      ..||..-.-.
      ..........
      """

      sol = ~S"""
      F7F-.....7
      |||F..|L..
      ..||FJL-..
      ...LJF-..J
      L..7#L..-7
      F..JF-.F7|
      |F7#L..|||
      |||F...JLJ
      ||||..---7
      LJLJL----J
      """

      fixed_board = BoardFixer.fix(BoardFixer.to_board(input)) |> BoardFixer.from_board()

      assert sol == fixed_board
    end
  end
end

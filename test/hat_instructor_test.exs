defmodule AocElixir.HatInstructorTest do
  use ExUnit.Case, async: true
  alias AocElixir.HatInstructor
  alias AocElixir.Coords

  @moduletag :hat
  describe "get_coords" do
    test "from location" do
      assert %Coords{x: 1, y: 2} =
               HatInstructor.get_coords(
                 Map.new()
                 |> Map.put(
                   "A",
                   {:location, %Coords{x: 1, y: 2}}
                 ),
                 "A"
               )
    end

    test "from offset" do
      assert %Coords{x: 0, y: -2} =
               HatInstructor.get_coords(
                 Map.new()
                 |> Map.put(
                   "A",
                   {:location, %Coords{x: 1, y: 2}}
                 )
                 |> Map.put("B", {:offset, "A", %Coords{x: -1, y: -4}}),
                 "B"
               )
    end

    test "in middle" do
      assert %Coords{x: 2, y: 2} =
               HatInstructor.get_coords(
                 Map.new()
                 |> Map.put("A", {:location, %Coords{x: 0, y: 0}})
                 |> Map.put("B", {:between, ["A", "C"]})
                 |> Map.put("C", {:location, %Coords{x: 4, y: 4}}),
                 "B"
               )

      assert %Coords{x: 2, y: 2} =
               HatInstructor.get_coords(
                 Map.new()
                 |> Map.put("A", {:location, %Coords{x: 0, y: 0}})
                 |> Map.put("B", {:between, ["A", "C"]})
                 |> Map.put("C", {:offset, "A", %Coords{x: 4, y: 4}}),
                 "B"
               )
    end
  end
end

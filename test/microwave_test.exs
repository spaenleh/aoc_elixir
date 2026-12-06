defmodule AocElixir.MicrowaveText do
  use ExUnit.Case, async: true
  alias AocElixir.Microwave

  @moduletag :microwave
  describe "parse" do
    test "number" do
      assert {:push, 9} == Microwave.parse("[9]")
    end

    test "multiply" do
      assert {:multiply, 9} == Microwave.parse("[*9]")
    end

    test "divide" do
      assert {:divide, 9} == Microwave.parse("[/9]")
    end

    test "oct" do
      assert :oct == Microwave.parse("[oct]")
    end

    test "backspace" do
      assert :bksp == Microwave.parse("[bksp]")
    end

    test "replace" do
      assert {:replace, 1, 9} == Microwave.parse("[1->9]")
    end
  end

  describe "compute" do
    test "simple operations" do
      assert 4 == Microwave.compute([{:push, 4}])
      assert 0 == Microwave.compute([{:replace, 1, 9}])
      assert 9 == Microwave.compute([{:push, 1}, {:replace, 1, 9}])
      assert 4 == Microwave.compute([{:push, 8}, {:divide, 2}])
      assert 4 == Microwave.compute([{:push, 9}, {:divide, 2}])
      assert 8 == Microwave.compute([{:push, 4}, {:multiply, 2}])
    end

    test "complex operations" do
      assert 1 == Microwave.compute([{:push, 9}, :oct, :bksp])
    end
  end
end

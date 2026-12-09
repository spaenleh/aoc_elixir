defmodule AocElixir.PasswordWordTest do
  use ExUnit.Case, async: true

  alias AocElixir.PasswordWord
  @moduletag :password

  describe "in_slice" do
    test "simple" do
      assert 4 = PasswordWord.in_slice(11, 5)
    end
  end

  describe "group_offset" do
    test "simple" do
      assert 0 = PasswordWord.group_offset(11, 4, 5)
      assert 2 = PasswordWord.group_offset(10, 3, 5)
    end
  end

  test "letter_at" do
    assert "a" = PasswordWord.letter_at(12, "abcde")
  end
end

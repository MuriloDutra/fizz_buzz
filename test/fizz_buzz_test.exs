defmodule FizzBuzzTest do
  use ExUnit.Case

  describe "FizzBuzz.build/1" do
    test "when a VALID file is providaded, returns the converted list" do
      expected_response = {:ok, [1, 2, :fizz, 4, :buzz, :buzz, :fizzbuzz, :buzz]}
      assert FizzBuzz.build("numbers.txt") == expected_response
    end

    test "when an INVALID file is providaded, returns an error" do
      expected_response = {:error, "Error reading the file: enoent"}
      assert FizzBuzz.build("numbers.tx") == expected_response
    end
  end
end

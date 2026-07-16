module CalculatorSpec (spec) where

import Test.Hspec
import Calculator

spec :: Spec
spec = do
  describe "add" $ do
    it "adds two positive numbers" $
      add 3.0 4.0 `shouldBe` 7.0
    it "adds a positive and negative number" $
      add 10.0 (-3.0) `shouldBe` 7.0

  describe "subtract'" $ do
    it "subtracts the second from the first" $
      subtract' 10.0 3.0 `shouldBe` 7.0
    it "subtracts a larger from a smaller, producing negative" $
      subtract' 3.0 10.0 `shouldBe` (-7.0)

  describe "multiply" $ do
    it "multiplies two positive numbers" $
      multiply 3.0 4.0 `shouldBe` 12.0
    it "multiplies by zero" $
      multiply 5.0 0.0 `shouldBe` 0.0

  describe "divide" $ do
    it "divides two positive numbers" $
      divide 10.0 2.0 `shouldBe` Right 5.0
    it "returns Left on division by zero" $
      divide 10.0 0.0 `shouldBe` Left "division by zero"

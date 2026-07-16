-- | Calculator module providing basic arithmetic operations.
module Calculator where

-- | Add two numbers.
-- >>> add 3.0 4.0
-- 7.0
add :: Double -> Double -> Double
add x y = x + y

-- | Subtract the second number from the first.
-- >>> subtract' 10.0 3.0
-- 7.0
subtract' :: Double -> Double -> Double
subtract' x y = x - y

-- | Multiply two numbers.
-- >>> multiply 3.0 4.0
-- 12.0
multiply :: Double -> Double -> Double
multiply x y = x * y

-- | Divide the first number by the second.
-- Returns 'Left "division by zero"' if the divisor is zero,
-- otherwise returns 'Right result'.
-- >>> divide 10.0 2.0
-- Right 5.0
-- >>> divide 10.0 0.0
-- Left "division by zero"
divide :: Double -> Double -> Either String Double
divide _ 0 = Left "division by zero"
divide x y = Right (x / y)

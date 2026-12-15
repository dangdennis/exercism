module CollatzConjecture (collatz) where

collatz :: Integer -> Maybe Integer
collatz n = go n 0
  where
    go n step
      | n == 1 = Just step
      | n <= 0 = Nothing
      | even n = go (div n 2) (step + 1)
      | odd n = go (n * 3 + 1) (step + 1)
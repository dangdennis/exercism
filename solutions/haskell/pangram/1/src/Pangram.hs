module Pangram (isPangram) where

import Data.Char (toLower)

isPangram :: String -> Bool
isPangram text = all (\c -> c `elem` map toLower text) ['a' .. 'z']

module Bob (responseFor) where

import Data.Char
import Data.List

trim :: String -> String
trim = dropWhileEnd isSpace . dropWhile isSpace

isSilent :: String -> Bool
isSilent = null

isAsking :: String -> Bool
isAsking x = not (null x) && last x == '?' 

isYelling :: String -> Bool
isYelling x = not (any isLower x) && (any isAlpha x)

responseFor :: String -> String
responseFor xs 
    | silence      = "Fine. Be that way!"
    | loudQuestion = "Calm down, I know what I'm doing!"
    | yell         = "Whoa, chill out!"
    | question     = "Sure."
    | otherwise    = "Whatever."
    where 
        phrase       = trim xs
        silence      = isSilent phrase
        yell         = isYelling phrase
        question     = isAsking phrase
        loudQuestion = question && yell
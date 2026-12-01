{- |
Module      : AoC.Y2015.Day01
Description : 2015 day 1, "Not Quite Lisp".

<https://adventofcode.com/2015/day/1>

Santa moves one floor up for every @(@ and one floor down for every @)@.
This module is a worked example. Copy it as a template for new days.
-}
module AoC.Y2015.Day01
  ( solution
  ) where

import AoC.Solution

-- | Both parts, with the examples from the puzzle text.
solution :: Solution
solution = Solution
  { part1 = Part
      { solve = show . sum . map step
      , examples =
          [ ("(())", "0"), ("()()", "0")
          , ("(((", "3"), ("))(((((", "3")
          , ("())", "-1"), (")())())", "-3")
          ]
      }
  , part2 = Just Part
      { solve = show . length . takeWhile (/= -1) . scanl (+) 0 . map step
      , examples = [(")", "1"), ("()())", "5")]
      }
  }

-- | The floor change for one character. Anything else, such as the trailing
-- newline, is ignored.
step :: Char -> Int
step '(' = 1
step ')' = -1
step _ = 0

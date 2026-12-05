{- |
Module      : AoC.Solutions
Description : Registry of all solutions.

Both the @aoc@ executable and the test suite read this list. A solution that
is not registered here is neither run nor tested.
-}
module AoC.Solutions
  ( solutions
  ) where

import AoC.Solution (Solution)
import qualified AoC.Y2015.Day01
import qualified AoC.Y2026.Day01
import qualified AoC.Y2026.Day02
import qualified AoC.Y2026.Day03
import qualified AoC.Y2026.Day04
import qualified AoC.Y2026.Day05

-- | Every solution, keyed by @(year, day)@.
solutions :: [((Int, Int), Solution)]
solutions =
  [ ((2015, 1), AoC.Y2015.Day01.solution),
    ((2026, 1), AoC.Y2026.Day01.solution),
    ((2026, 2), AoC.Y2026.Day02.solution),
    ((2026, 3), AoC.Y2026.Day03.solution),
    ((2026, 4), AoC.Y2026.Day04.solution),
    ((2026, 5), AoC.Y2026.Day05.solution)
  ]

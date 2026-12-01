{- |
Module      : AoC.Solution
Description : The shape every puzzle solution takes.

A puzzle has two parts. Each part pairs its solver with the examples from
the puzzle text, so a solution and its tests are always defined together.
-}
module AoC.Solution
  ( Solution (..)
  , Part (..)
  , Example
  ) where

-- | An example from the puzzle text: @(input, expected answer)@.
type Example = (String, String)

-- | One part of a puzzle.
data Part = Part
  { solve :: String -> String
    -- ^ Turns the raw puzzle input into the answer, exactly as you would
    -- type it on the website.
  , examples :: [Example]
    -- ^ Examples the solver must pass. The test suite requires at least one.
  }

-- | A complete puzzle solution.
data Solution = Solution
  { part1 :: Part
    -- ^ The first part. A solution is only registered once part 1 exists.
  , part2 :: Maybe Part
    -- ^ The second part, or 'Nothing' while it is unsolved. Its tests then
    -- show as pending rather than failing.
  }

{- |
Module      : Main
Description : The @aoc@ executable.

Usage: @stack run -- YEAR DAY@

Fetches (or reads the cached) input for the puzzle and prints the answer to
each part. It never submits them: enter them on the website yourself.
-}
module Main (main) where

import AoC
import System.Environment (getArgs)
import System.Exit (die)
import Text.Read (readMaybe)

-- | Parses @YEAR DAY@ from the command line and runs that solution.
main :: IO ()
main = do
  args <- getArgs
  case mapM readMaybe args of
    Just [year, day] -> run year day
    _ -> die "usage: aoc YEAR DAY"

-- | Runs the registered solution for a year and day on the real input.
run :: Int -> Int -> IO ()
run year day = case lookup (year, day) solutions of
  Nothing -> die ("No solution registered for " ++ show year ++ " day " ++ show day)
  Just s -> do
    input <- getInput year day
    putStrLn ("Part 1: " ++ solve (part1 s) input)
    putStrLn ("Part 2: " ++ maybe "not solved yet" (`solve` input) (part2 s))

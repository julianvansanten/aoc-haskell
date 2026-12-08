{- |
Module      : AoC
Description : Entry point and overview of the Advent of Code framework.

This module re-exports the whole framework and explains how the project
is laid out and used.

= Project structure

@
stack.yaml, package.yaml   Stack build configuration (hpack)
app\/Main.hs                the @aoc@ executable: runs a solution on your puzzle input
src\/AoC.hs                 this overview and re-exports
src\/AoC\/Solution.hs        the t'Solution' and t'Part' types
src\/AoC\/Input.hs           downloads and caches puzzle input ('getInput')
src\/AoC\/Solutions.hs       the registry of all solutions ('solutions'), generated
discover\/Main.hs           @aoc-discover@, the preprocessor that generates it
src\/AoC\/Y\<year\>\/Day\<dd\>.hs   one module per puzzle
test\/                      hspec-discover test suite; examples come from the registry
inputs\/\<year\>\/\<dd\>.txt    cached puzzle inputs (git-ignored)
.aoc-token                 your session token (git-ignored, optional)
@

= Adding a solution

1. Create @src\/AoC\/Y2026\/Day01.hs@ exporting a t'Solution'
   (copy "AoC.Y2015.Day01" as a template).
2. Fill in 'part1' with its solver and the examples from the puzzle text.
   Leave 'part2' as 'Nothing' until you solve it.
Nothing needs registering: @aoc-discover@ adds every
@src\/AoC\/Y\<year\>\/Day\<dd\>.hs@ to 'solutions' at compile time, and hpack
picks up new modules, so neither "AoC.Solutions" nor @package.yaml@ needs editing.

= Testing

Tests are not written by hand. The suite in @test\/AoC\/ExamplesSpec.hs@ checks every
registered solution against its examples:

* A solved part with no examples fails, so every solution has tests.
* An unsolved part 2 ('Nothing') shows as /pending/, so you can check
  part 1 on its own before part 2 is written.

@
stack test                                        # all solutions
stack test --ta \'--match \"2015\/01\"\'                # one day
stack test --ta \'--match \"2015\/01\/part 1\"\'         # one part
@

= Running on real input

Provide your session token, either in the @AOC_TOKEN@ environment variable or
in a file @.aoc-token@ in the project root. It is the value of the
@session@ cookie on <https://adventofcode.com> after you log in. Then:

@
stack run -- 2015 1
@

The input is downloaded once and cached under @inputs\/@.

= Submitting answers

The framework deliberately has no way to submit answers. Advent of Code
does not allow automated submission, so you enter answers on the website
yourself.
-}
module AoC
  ( module AoC.Solution
  , module AoC.Input
  , module AoC.Solutions
  ) where

import AoC.Input
import AoC.Solution
import AoC.Solutions

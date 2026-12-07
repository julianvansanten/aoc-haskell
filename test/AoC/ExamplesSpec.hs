{- |
Module      : AoC.ExamplesSpec
Description : Test suite generated from the solution registry.

Every registered solution is checked against the examples in its t'Part's.
A solved part without examples fails. An unsolved part 2 is pending, so part
1 can be checked on its own.

Run a subset with hspec's @--match@, e.g.
@stack test --ta \'--match \"2015\/01\/part 1\"\'@.
-}
module AoC.ExamplesSpec (spec) where

import AoC
import Control.Monad (forM_)
import Test.Hspec
import Text.Printf (printf)

-- | Runs the tests for every solution in 'solutions'.
spec :: Spec
spec =
  forM_ solutions $ \((year, day), s) ->
    describe (printf "%d/%02d" year day) $ do
      describe "part 1" (partSpec (Just (part1 s)))
      describe "part 2" (partSpec (part2 s))

-- | Tests one part against its examples. 'Nothing' means unsolved.
partSpec :: Maybe Part -> Spec
partSpec Nothing = it "is solved" (pendingWith "not solved yet")
partSpec (Just p)
  | null (examples p) =
      it "has examples" (expectationFailure "every solved part needs at least one example")
  | otherwise =
      forM_ (zip [1 :: Int ..] (examples p)) $ \(n, (input, expected)) ->
        it ("example " ++ show n) (solve p input `shouldBe` expected)


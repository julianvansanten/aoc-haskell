module AoC.Y2026.Day01 (
    solution
) where

import AoC.Solution
import Data.List
import Data.List.NonEmpty (NonEmpty)
import qualified Data.List.NonEmpty as NE

-- Original solutions:
--
-- part1 solve = \input -> show $ product . map ((read :: String -> Int) . snd) $ take 3 (sortOn Down ((sort . map (\g -> (length g, head g)) . group . sort) (lines input)))
-- part2 solve = \input -> show $ product . map ((read :: String -> Int) . snd) $ take 3 (sort ((sort . map (\g -> (length g, head g)) . group . sort) (lines input)))

solution :: Solution
solution = Solution
    {
        part1 = Part {
            solve = top3 reverse
        , examples = [(example, "186276")]
        },
        part2 = Just Part {
            solve = top3 id
        , examples = [(example, "193050")]
        }
    }

-- | Product of the first 3 groups after f; groups come sorted by count, ties by line.
top3 :: ([NonEmpty String] -> [NonEmpty String]) -> String -> String
top3 f = show . product . map ((read :: String -> Int) . NE.head) . take 3 . f . sortOn length . NE.group . sort . lines


example :: String
example = "57\n57\n55\n57\n76\n78\n57\n45\n43\n78\n43\n76\n43\n78\n57\n45\n57\n76\n43\n43\n76"

module AoC.Y2026.Day01 (
    solution
) where

import AoC.Solution
import Data.List
import Data.Ord (Down (..))

solution :: Solution
solution = Solution
    {
        part1 = Part {
            solve = \input -> show $ product . map ((read :: String -> Int) . snd) $ take 3 (sortOn Down ((sort . map (\g -> (length g, head g)) . group . sort) (lines input)))
        , examples = [(example, "186276")]
        },
        part2 = Just Part {
            solve = \input -> show $ product . map ((read :: String -> Int) . snd) $ take 3 (sort ((sort . map (\g -> (length g, head g)) . group . sort) (lines input)))
        , examples = [(example, "193050")]
        }
    }


example :: String
example = "57\n57\n55\n57\n76\n78\n57\n45\n43\n78\n43\n76\n43\n78\n57\n45\n57\n76\n43\n43\n76"
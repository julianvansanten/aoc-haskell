module AoC.Y2026.Day02 (
    solution,
    numbers,
    crazySort
)
where

import AoC.Solution
import Data.List (sortBy)
import Data.Ord (comparing, Down (Down))

solution :: Solution
solution = Solution {
    part1 = Part {
        solve = solve1 id . concat . words
        , examples = [("obbvb", "16")
            , ("roygbv", "11")
            , ("vbgyor", "30")
            , ("vvvvvv", "35")
            ]
    }
    , part2 = Just Part {
        solve = solve1 crazySort . concat . words
        , examples = [
            ("vrvbvg", "33")
            , ("groovyyoyo", "55")
            , ("roygbvroygbvroygbv", "103")
        ]
    }
}

solve1 :: ([Int] -> [Int]) -> String -> String
solve1 f = show . sum . map snd . scanl (\(p, _) c -> (c, let z = (c - p) `mod` 6 in if c == p then 6 else z)) (0, 0) . f . numbers

crazySort :: [Int] -> [Int]
crazySort xs = filter (== 0) xs ++ sortBy (comparing Data.Ord.Down) (filter (/= 0) xs)

numbers :: String -> [Int]
numbers = map number

-- | Order: roygbv
number :: Char -> Int
number 'r' = 0
number 'o' = 1
number 'y' = 2
number 'g' = 3
number 'b' = 4
number 'v' = 5
number _ = undefined

module AoC.Y2026.Day04 where


import AoC.Solution
import Data.List

solution :: Solution
solution = Solution {
    part1 = Part {
        solve = solve1
        , examples = [
              ("rgbrgbrgbr", "3")
            , ("?rv", "2")
            , ("o??v???y", "5")
            , ("??bg?v??", "4")
            , ("??b?????", "1")
            , ("???", "1")
            , ("rgbrgbrgbr\n?rv\no??v???y\n??bg?v??\n??b?????\n???", "16")
            , ("", "")
        ]
    }
    , part2 = Just Part {
          solve = maybe "" show . patLength . filter (/= '\n')
        , examples = [("rro???g?g?????r???????g???yy?v?o???vb?g???y??v?or????r?o????????r??v?r", "16"), ("", "")]
    }
}

-- | Sum of the pattern lengths of all lines; empty if there are no lines or one is empty.
solve1 :: String -> String
solve1 input = case traverse patLength (lines input) of
    Just ls@(_ : _) -> show (sum ls)
    _ -> ""

-- | Length of the shortest repeating pattern; Nothing for an empty line.
patLength :: String -> Maybe Int
patLength line = find (`fits` line) [1 .. length line]

fits :: Int -> String -> Bool
fits p line = all consistent [0 .. p - 1]
    where
        consistent r = length (nub [c | (i, c) <- zip [0 ..] line, i `mod` p == r, c /= '?']) <= 1

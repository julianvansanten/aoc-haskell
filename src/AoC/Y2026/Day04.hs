module AoC.Y2026.Day04 where


import AoC.Solution
import Data.List

solution :: Solution
solution = Solution {
    part1 = Part {
        solve = show . sum . map patLength . lines
        , examples = [
              ("rgbrgbrgbr", "3")
            , ("?rv", "2")
            , ("o??v???y", "5")
            , ("??bg?v??", "4")
            , ("??b?????", "1")
            , ("???", "1")
            , ("rgbrgbrgbr\n?rv\no??v???y\n??bg?v??\n??b?????\n???", "16")
        ]
    }
    , part2 = Just Part {
          solve = show . patLength . filter (/= '\n')
        , examples = [("rro???g?g?????r???????g???yy?v?o???vb?g???y??v?or????r?o????????r??v?r", "16")]
    }
}

patLength :: String -> Int
patLength line = head [p | p <- [1..], fits p line]

fits :: Int -> String -> Bool
fits p line = all consistent [0 .. p - 1]
    where
        consistent r = length (nub [c | (i, c) <- zip [0 ..] line, i `mod` p == r, c /= '?']) <= 1

module AoC.Y2026.Day03 (
    solution,
    coordinates,
)
where

import AoC.Solution ( Solution(..), Part(..) )

solution :: Solution
solution = Solution {
    part1 = Part {
        solve = solve1
        , examples =[
              ("#...#\n.....\n.....\n.....\n#...#", "1")
            , (".#..#\n.....\n.....\n.#..#\n.....", "1")
            , (".....\n.....\n.##..\n.##..\n.....", "1")
            , ("#.###\n.##.#\n##.##\n.#.#.\n.##.#", "1")
            , ("#..#\n.##.\n.##.\n#..#", "2")
            , ("#...#\n.....\n..#.#\n.....\n#.#.#", "2")
            , ("#...#..\n.......\n..#...#\n.......\n#...#..\n.......\n..#...#", "2")
            , (".##..\n.##.#\n.....\n#.##.\n..##.", "2")
            , ("#.#.#\n.....\n#.#.#\n.....\n#.#.#", "5")
            , ("#####\n#####\n#####\n#####\n#####", "30")
        ]
    }
    , part2 = Nothing
}

solve1 :: String -> String
solve1 = show . squares . coordinates 0 0

coordinates :: Int -> Int -> String -> [(Int, Int)]
coordinates _ _ [] = []
coordinates col line (c:cs) | c == '#' = (col, line) : coordinates (col + 1) line cs
                       | c == '.' = coordinates (col + 1) line cs
                       | c == '\n' = coordinates 0 (line + 1) cs
                       | otherwise = undefined

squares :: [(Int, Int)] -> Int
squares [] = 0
squares [_] = 0
squares l@(_: xs) = length (filter id $ map (squareDist l) [1 .. maxD]) + squares xs
    where
        (mx, my) = last xs
        maxD = min mx my

squareDist :: [(Int, Int)] -> Int -> Bool
squareDist [] _ = False
squareDist ((x,y):xs) d = (x + d, y) `elem` xs && (x, y + d) `elem` xs && (x + d, y + d) `elem` xs

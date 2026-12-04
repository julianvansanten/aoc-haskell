module AoC.Y2026.Day03 where

import AoC.Solution ( Solution(..), Part(..) )
import qualified Data.Set as Set
import Data.Set (Set)

type Point = (Int, Int)
type Square = Set Point
type Squares = Set Square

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
    , part2 = Just Part {
        solve = solve2
        , examples = [
              ("#...#\n.....\n.....\n.....\n#...#", "1")
            , (".#...\n....#\n.....\n#....\n...#.", "1")
            , ("..#..\n.....\n#...#\n.....\n..#..", "1")
            , ("....#..\n.......\n#......\n.......\n......#\n.......\n..#....", "1")
            , ("#..#..#\n.......\n.......\n#..#..#\n.......\n.......\n#..#..#", "6")
            , ("..#....\n....#..\n.#....#\n...#...\n#....#.\n..#....\n....#..\n", "6")
            , ("#.###\n.##.#\n##.##\n.#.#.\n.##.#", "5")
            , ("#######\n#######\n#######\n#######\n#######\n#######\n#######", "196")
        ]
    }
}

solve1 :: String -> String
solve1 = show . squares . coordinates 0 0

coordinates :: Int -> Int -> String -> [Point]
coordinates _ _ [] = []
coordinates col line (c:cs) | c == '#' = (col, line) : coordinates (col + 1) line cs
                       | c == '.' = coordinates (col + 1) line cs
                       | c == '\n' = coordinates 0 (line + 1) cs
                       | otherwise = undefined

squares :: [Point] -> Int
squares [] = 0
squares [_] = 0
squares l@(_: xs) = length (filter id $ map (pointSquareDist l) [1 .. maxD]) + squares xs
    where
        (mx, my) = last xs
        maxD = min mx my

pointSquareDist :: [Point] -> Int -> Bool
pointSquareDist [] _ = False
pointSquareDist ((x,y):xs) d = (x + d, y) `elem` xs && (x, y + d) `elem` xs && (x + d, y + d) `elem` xs

-- pointDist :: Point -> Point -> Maybe Int
-- pointDist (x0, y0) (x1, y1)
--     | r * r == d2 = Just r
--     | otherwise = Nothing
--     where
--         d2 = (x1 - x0) ^ (2 :: Int) + (y1 - y0) ^ (2 :: Int)
--         -- shortcut: Double sqrt is exact for d2 < 2^52, fine for grid sizes
--         r = round (sqrt (fromIntegral d2 :: Double))

solve2 :: String -> String
solve2 = show . Set.size . squares2 . coordinates 0 0

squares2 :: [Point] -> Squares
squares2 ps = Set.fromList [sq | p <- ps, q <- ps, p < q, sq <- lineSquares pts p q]
    where pts = Set.fromList ps

lineSquares :: Set Point -> Point -> Point -> [Square]
lineSquares pts p@(x0, y0) q@(x1, y1) =
    [ mkSquare p q r s
    | (dx, dy) <- [right edgeVec, left edgeVec]
    , let r = (x1 + dx, y1 + dy)
          s = (x0 + dx, y0 + dy)
    , r `Set.member` pts, s `Set.member` pts ]
    where edgeVec = (x1 - x0, y1 - y0)

left :: Point -> Point
left (x, y) = (y, -x)

right :: Point -> Point
right (x, y) = (-y, x)

mkSquare :: Point -> Point -> Point -> Point -> Square
mkSquare a b c d = Set.fromList [a, b, c, d]

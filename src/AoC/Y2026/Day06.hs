module AoC.Y2026.Day06 where


import AoC.Solution


solution :: Solution
solution = Solution {
    part1 = Part {
        solve = solve1,
        examples = [
              ("7-8\n6-9,8\n1-4,6\n5-7,6,2\n9-2,4\n3-1\n8-3", "6")
        ]
    },
    part2 = Nothing
}

solve1 :: String -> String
solve1 = undefined

module AoC.Y2026.Day05 where


import AoC.Solution


solution :: Solution
solution = Solution {
    part1 = Part {
        solve = undefined,
        examples = [
            ("[9] [*9] [/2] [1->9] [oct] [bksp]", "4268")
        ]
    }
}

data Button = 
      Value Int
    | Mult Int
    | Div Int
    | Replace Int Int
    | Oct
    | Bksp
    deriving Eq

instance Show Button where
    show Value i = "[" ++ show i ++ "]"
    show Mult i = "[*" ++ show i ++ "]"
    show Div i = "[/" ++ show i ++ "]"
    show Replace i j = "[" ++ show i ++ "->" ++ show j ++ "]"
    show Oct = "[oct]"
    show Bksp = "[bksp]"

module AoC.Y2026.Day05 where


import AoC.Solution
import Data.Char (isDigit)
import Text.ParserCombinators.ReadP (ReadP, between, char, choice, eof, munch1, readP_to_S, string)
import Control.Monad (replicateM)
import Data.List (nub)
import Data.Set (Set)
import qualified Data.Set as Set

solution :: Solution
solution = Solution {
    part1 = Part {
        solve = solve1,
        examples = [
            ("[9] [*9] [/2] [1->9] [oct] [bksp]", "4268")
        ]
    },
    part2 = Just Part {
        solve = solve2
        , examples = [
            ("[9] [*9] [/2] [1->9] [oct] [bksp]", "35332647")
        ]
    }
}

-- | A Button can be a value append, multiplication, division, digit replacement, octal numbering or a div by 10.
data Button = 
      Value Int
    | Mult Int
    | Div Int
    | Replace Int Int
    | Oct
    | Bksp
    deriving Eq

-- | Show a button exactly how it is parsed.
instance Show Button where
    show (Value i) = "[" ++ show i ++ "]"
    show (Mult i) = "[*" ++ show i ++ "]"
    show (Div i) = "[/" ++ show i ++ "]"
    show (Replace i j) = "[" ++ show i ++ "->" ++ show j ++ "]"
    show Oct = "[oct]"
    show Bksp = "[bksp]"

-- | Parse the buttons, compute their sequences and sum them, then show the button press.
-- Return an empty string if parsing fails.
solve1 :: String -> String
solve1 str = maybe "" (show . sumNumbers (computeSequence update) <$> upToX 3) (parseButtons str)

solve2 :: String -> String
solve2 str = maybe "" (show . sum . (\bs -> bfs bs (Set.fromList [0]))) (parseButtons str)

-- | From a list of numbers, compute all sequences, get all unique numbers and sum them.
sumNumbers :: ([Button] -> Int) -> [[Button]] -> Int
sumNumbers f options = sum $ nub $ map f options

-- | Traverse the list and try to parse all the buttons
-- Returns Nothing if at least one button cannot be parsed.
parseButtons :: String -> Maybe [Button]
parseButtons = traverse parseButton . words

-- | Parse one button such as "[1->9]"; Nothing if the text is not exactly one button.
parseButton :: String -> Maybe Button
parseButton str = case readP_to_S (button <* eof) str of
    [(b, "")] -> Just b
    _ -> Nothing
    where
        button :: ReadP Button
        button = between (char '[') (char ']') $ choice
            [ Bksp <$ string "bksp"
            , Oct <$ string "oct"
            , Mult <$> (char '*' *> int)
            , Div <$> (char '/' *> int)
            , Replace <$> int <* string "->" <*> int
            , Value <$> int
            ]
        int :: ReadP Int
        int = read <$> munch1 isDigit

-- | Press a button and update the number.
update :: Button -> Int -> Int
update (Value j) i = i * 10 + j
update (Mult j) i = i * j
update (Div j) i = i `div` j
update (Replace x y) 0 = if x == 0 then y else 0
update (Replace x y) i
    | i < 0 = negate (update (Replace x y) (negate i))
    | otherwise = let (q, r) = i `divMod` 10 in (if r == x then y else r) + 10 * update' x y q
    where
        update' _ _ 0 = 0
        update' x' y' q = update (Replace x' y') q
update Oct 0 = 0
update Oct i
    | i < 0 = negate (update Oct (negate i))
    | otherwise = let (q, r) = i `divMod` 8 in r + 10 * update Oct q
update Bksp i = i `div` 10

-- | Do not apply the update if the number becomes too large.
updateLimited :: Button -> Int -> Int
updateLimited b i | update b i <= 9999 = update b i
                  | otherwise = i

-- | Compute a sequence of button presses, starting from 0.
-- Use the given update function
computeSequence :: (Button -> Int -> Int) -> [Button] -> Int
computeSequence f = foldl (flip f) 0

-- | Make all possible combinations of button presses.
upToX :: Int -> [a] -> [[a]]
upToX x xs = concatMap (`replicateM` xs) [0..x]

-- | Compute a single step, given all possible button presses.
step :: [Button] -> Set Int -> Set Int
step buttons seen = mconcat $ map (\b -> Set.map (updateLimited b) seen) buttons

-- | Find all reachable numbers.
bfs :: [Button] -> Set Int -> Set Int
bfs buttons seen
    | Set.size next == Set.size seen = seen
    | otherwise = bfs buttons next
    where
        next = Set.union seen (step buttons seen)

module AoC.Y2026.Day06 where


import AoC.Solution
import Data.List
import Data.List.Split (splitOn)
import Data.Map (Map)
import Data.Set (Set)
import qualified Data.Map as Map
import qualified Data.Set as Set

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

-- | Solve the first exercise.
solve1 :: String -> String
solve1 = maybe "" show . middle . undirected . buildGraph . map parseInstr . lines

-- | A graph is an adjacency map
data Instr = Instr Int [Int]
    deriving (Eq)

instance Show Instr where
    show (Instr from to) = show from ++ "-" ++ intercalate "," (map show to)

parseInstr :: String -> Instr
parseInstr str = Instr (read f) (map read (splitOn "," (drop 1 t)))
    where
        (f, t) = break (== '-') str

-- | A graph is an adjacency map
type Graph a = Map a (Set a)

-- | Create an empty graph
emptyGraph :: Graph a
emptyGraph = Map.empty

-- | Add a node to the graph
addNode :: Ord a => a -> Graph a -> Graph a
addNode n = Map.insertWith Set.union n Set.empty


-- | Add an edge from one place to another
addEdge :: Ord a => a -> a -> Graph a -> Graph a
addEdge from to = addNode to . Map.insertWith Set.union from (Set.singleton to)


-- | Find the successors of a.
successors :: Ord a => a -> Graph a -> Set a
successors = Map.findWithDefault Set.empty


-- | Update a graph from an instruction
updateGraph :: Graph Int -> Instr -> Graph Int
updateGraph g (Instr from to) = foldl (flip (addEdge from)) (addNode from g) to


-- | Build a graph from given instructions
buildGraph :: [Instr] -> Graph Int
buildGraph = foldl updateGraph emptyGraph


-- | Turn a directed graph into an undirected graph, where any connection means a 2-way connection.
undirected :: Ord a => Graph a -> Graph a
undirected g = Map.unionWith Set.union g reversed
    where
        reversed = Map.fromListWith Set.union
            [(to, Set.singleton from) | (from, tos) <- Map.toList g, to <- Set.toList tos]


-- | Compute the distances from a single light.
distances :: Ord a => Graph a -> a -> Map a Int
distances g start = go 0 (Map.singleton start 0) [start]
    where
        go _ seen [] = seen
        go d seen frontier = go (d + 1) seen' next
            where
                next = Set.toList $ Set.fromList [n | f <- frontier, n <- Set.toList (successors f g), Map.notMember n seen]
                seen' = foldr (\n -> Map.insert n (d + 1)) seen next


middle :: Ord a => Graph a -> Maybe a
middle g = find sameDistances (Map.keys g)
    where
        corners = Map.keys (Map.filter ((== 2) . Set.size) g)
        dists = map (distances g) corners
        sameDistances n = length (nub [d Map.! n | d <- dists]) == 1

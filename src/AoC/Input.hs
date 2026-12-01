{-# LANGUAGE OverloadedStrings #-}

{- |
Module      : AoC.Input
Description : Downloads and caches puzzle input from adventofcode.com.

Inputs are fetched once with your session token and cached under
@inputs\/\<year\>\/\<dd\>.txt@, so the site is never asked for the same
input twice.

This module only reads from the site. It cannot submit answers:
Advent of Code does not allow automated submission.
-}
module AoC.Input
  ( getInput
  , inputPath
  ) where

import Control.Monad (unless)
import qualified Data.ByteString.Char8 as BS
import Data.Char (isSpace)
import Network.HTTP.Simple
import System.Directory (createDirectoryIfMissing, doesFileExist)
import System.Environment (lookupEnv)
import System.FilePath (takeDirectory, (<.>), (</>))
import Text.Printf (printf)

-- | Where the input for a year and day is cached, e.g. @inputs\/2015\/01.txt@.
inputPath :: Int -> Int -> FilePath
inputPath year day = "inputs" </> show year </> printf "%02d" day <.> "txt"

-- | The puzzle input for a year and day. Uses the cached copy if one exists,
-- otherwise downloads it and caches it.
--
-- Fails if no token is found, or if the site does not answer with HTTP 200,
-- for example because the puzzle is not unlocked yet or the token has
-- expired. A failed download is never cached.
getInput :: Int -> Int -> IO String
getInput year day = do
  let path = inputPath year day
  cached <- doesFileExist path
  if cached
    then readFile path
    else do
      token <- getToken
      req <- parseRequest (printf "https://adventofcode.com/%d/day/%d/input" year day)
      resp <- httpBS
        . setRequestHeader "Cookie" ["session=" <> token]
        . setRequestHeader "User-Agent" [userAgent]
        $ req
      let status = getResponseStatusCode resp
          body = getResponseBody resp
      unless (status == 200) $
        fail (printf "Fetching input for %d day %d failed (HTTP %d): %s"
                year day status (BS.unpack body))
      createDirectoryIfMissing True (takeDirectory path)
      BS.writeFile path body
      pure (BS.unpack body)

-- | The session token, taken from @AOC_TOKEN@ or else from the file
-- @.aoc-token@. Surrounding whitespace is removed.
getToken :: IO BS.ByteString
getToken = do
  env <- lookupEnv "AOC_TOKEN"
  hasFile <- doesFileExist tokenFile
  raw <- case env of
    Just t -> pure (BS.pack t)
    Nothing
      | hasFile -> BS.readFile tokenFile
      | otherwise -> fail "No session token: set AOC_TOKEN or create .aoc-token"
  let token = BS.dropWhileEnd isSpace (BS.dropWhile isSpace raw)
  -- Stops a malformed token from producing a broken or injected header.
  unless (not (BS.null token) && BS.all (\c -> not (isSpace c) && c /= ';') token) $
    fail "Session token is empty or contains whitespace or ';'"
  pure token

-- | The file the token is read from when @AOC_TOKEN@ is not set.
tokenFile :: FilePath
tokenFile = ".aoc-token"

-- | Sent with every request. Advent of Code asks automated tools to identify
-- themselves. Add a way to contact you (such as your repository URL) here.
userAgent :: BS.ByteString
userAgent = "aoc-haskell (input download only, cached)"

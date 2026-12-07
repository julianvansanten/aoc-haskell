module AoC.Y2026.Day05Spec (spec) where

import AoC.Y2026.Day05 (Button (..), parseButtons)
import Test.Hspec
import Test.QuickCheck

spec :: Spec
spec = describe "2026/05 buttons" $
  it "parse . show round-trips" $ property $ \bs ->
    parseButtons (unwords (map show bs)) === Just (bs :: [Button])

-- | Only non-negative numbers: the button parser reads digits, no sign.
instance Arbitrary Button where
  arbitrary = oneof
    [ Value <$> n, Mult <$> n, Div . getPositive <$> arbitrary, Replace <$> n <*> n, pure Oct, pure Bksp ]
    where n = getNonNegative <$> arbitrary

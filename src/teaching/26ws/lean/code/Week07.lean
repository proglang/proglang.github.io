-- Week07: test data generators, all code from the slides (plus how Gen.frequency works).

/- Setup ----------------------------------------------------------------- -/

import Plausible
open Plausible

/- An example ------------------------------------------------------------ -/

#test ∀ a b : Int, (a + b) ^ 2 = a ^ 2 + 2 * a * b + b ^ 2

/- A failing test -------------------------------------------------------- -/

-- deliberate error on the slide; uncomment to see it
-- #test ∀ xs : List Nat, xs.reverse = xs

/- Type class Shrinkable ------------------------------------------------- -/

#eval Shrinkable.shrink [3, 1, 2]

/- Sampling test data ---------------------------------------------------- -/

#sample Unit

#sample Bool

#sample Int

#sample Int

/- Generating a Suit ----------------------------------------------------- -/

inductive Suit where
  | spades | hearts | diamonds | clubs
  deriving Repr, BEq, Shrinkable

instance : Arbitrary Suit where
  arbitrary := Gen.elements [.spades, .hearts, .diamonds, .clubs] (by decide)

#sample Suit

/- Generating a Rank ----------------------------------------------------- -/

inductive Rank where
  | number (n : Nat) | jack | queen | king | ace
  deriving Repr, BEq, Shrinkable

def rRank : Gen Rank := Gen.frequency (pure .ace)
  [ (4, Gen.elements [.jack, .queen, .king, .ace] (by decide))
  , (9, Gen.choose Nat 2 10 (by decide) >>= fun n => pure (.number n.val)) ]

instance : Arbitrary Rank := ⟨rRank⟩

#sample Rank

/- How Gen.frequency works ------------------------------------------- -/

namespace Own

-- walk the list: take the generator whose weight is still larger than n,
-- otherwise subtract its weight and go on; fall back to default at the end
def pick (default : Gen α) : List (Nat × Gen α) → Nat → Gen α
  | [],           _ => default
  | (k, g) :: gs, n => if n < k then g else pick default gs (n - k)

-- draw n below the total weight, then pick
def frequency (default : Gen α) (gs : List (Nat × Gen α)) : Gen α := do
  let total := (gs.map Prod.fst).sum
  let n ← Gen.choose Nat 0 (total - 1) (by omega)
  pick default gs n.val

end Own

-- weights 4 and 9: n = 0 … 3 gives a face, n = 4 … 12 a number
#sample Own.frequency (pure Rank.ace)
  [ (4, Gen.elements [.jack, .queen, .king, .ace] (by decide))
  , (9, Gen.choose Nat 2 10 (by decide) >>= fun n => pure (.number n.val)) ]

-- an empty list or only zero weights: the default is used
#sample Own.frequency (pure Rank.ace) []

/- Generating a card ----------------------------------------------------- -/

structure Card where
  rank : Rank
  suit : Suit
  deriving Repr, Shrinkable

/- Under the hood: Gen --------------------------------------------------- -/

structure MyGen (α : Type) where
  run : Nat → StdGen → α × StdGen       -- size, seed ↦ value, new seed

instance : Monad MyGen where
  pure x := ⟨fun _ g => (x, g)⟩
  bind x f := ⟨fun size g =>
    let (a, g1) := x.run size g
    (f a).run size g1⟩
def MyGen.chooseNat (lo hi : Nat) : MyGen Nat := ⟨fun _ g => randNat g lo hi⟩

#eval (do let n ← MyGen.chooseNat 1 6
          let m ← MyGen.chooseNat 1 6
          pure (n, m) : MyGen _).run 10 (mkStdGen 42) |>.1   -- (6, 4)

/- Examples: cards ------------------------------------------------------- -/

instance : Arbitrary Card where
  arbitrary := do
    let r ← Arbitrary.arbitrary
    let s ← Arbitrary.arbitrary
    pure ⟨r, s⟩

#sample Card

abbrev Hand := List Card

#sample Hand

/- Examples: constant, pairs, even, fixed length ------------------------- -/

def genConst : Gen Nat := pure 42

instance [Arbitrary α] [Arbitrary β] :
    Arbitrary (α × β) where
  arbitrary := do
    let a ← Arbitrary.arbitrary
    let b ← Arbitrary.arbitrary
    pure (a, b)

#sample Nat × Int

def genEven : Gen Int :=
  Arbitrary.arbitrary >>= fun i =>
    pure (2 * i)

-- lists of exactly n elements
def vectorOf : Nat → Gen α → Gen (List α)
  | 0,     _ => pure []
  | n + 1, g => List.cons <$> g <*> vectorOf n g

#sample vectorOf 3 genEven

/- Task: Check the generator --------------------------------------------- -/

def validRank : Rank → Bool
  | .number n => 2 ≤ n && n ≤ 10
  | _         => true

#test ∀ r : Rank, validRank r

/- Testing properties of insert ------------------------------------------ -/

def insert [LE α] [DecidableLE α] (x : α) : List α → List α
  | []      => [x]
  | y :: ys => if x ≤ y then x :: y :: ys else y :: insert x ys

def isOrdered [LE α] [DecidableLE α] : List α → Bool
  | x :: y :: xs => x ≤ y && isOrdered (y :: xs)
  | _            => true

/- First attempt --------------------------------------------------------- -/

-- deliberate error on the slide; uncomment to see it
-- #test ∀ (x : Int) (xs : List Int), isOrdered (insert x xs)

/- Second attempt -------------------------------------------------------- -/

#test ∀ (x : Int) (xs : List Int), isOrdered xs → isOrdered (insert x xs)

/- Third attempt --------------------------------------------------------- -/

def orderedList [Arbitrary α] [LE α] [DecidableLE α] : Gen (List α) := do
  let xs ← Arbitrary.arbitrary
  pure (List.mergeSort xs)

#sample (orderedList : Gen (List Int))

/- Fourth attempt -------------------------------------------------------- -/

structure Ordered (α : Type) where
  xs : List α
  deriving Repr

instance [Arbitrary α] [LE α] [DecidableLE α] : Arbitrary (Ordered α) where
  arbitrary := orderedList >>= fun xs => pure (Ordered.mk xs)
instance : Shrinkable (Ordered α) where   -- no shrinking

#test ∀ (x : Int) (o : Ordered Int), isOrdered (insert x o.xs)
-- Unable to find a counter-example

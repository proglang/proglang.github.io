import Plausible
open Plausible

namespace Sheet05

-- Exercise 1: Generators ------------------------------------------------------
-- Replace each `sorry` by a definition. Write the declarations that are only
-- listed as comments yourself, with the types from the exercise sheet.

inductive Token where
  | X
  | O
  | E
  deriving BEq, Shrinkable

open Token

/-- Prints a token as `X` instead of `Sheet05.Token.X`. -/
instance : Repr Token where
  reprPrec t _ :=
    match t with
    | X => "X"
    | O => "O"
    | E => "E"

abbrev Board := List (List Token)

instance : Arbitrary Token where
  arbitrary := sorry

-- def vectorOf ...

-- def genBoard ...

-- def genMostlyEmpty ...

-- From the solution of Sheet 02 ------------------------------------------------

def emptyBoard (n : Nat) : Board :=
  List.replicate n (List.replicate n E)

def mapAtM : Nat → (α → Option α) → List α → Option (List α)
  | _, _, [] => none
  | 0, f, x :: xs => Option.map (fun y => y :: xs) (f x)
  | i + 1, f, x :: xs => Option.map (fun ys => x :: ys) (mapAtM i f xs)

-- Puts `t` on the free cell in column `x` and row `y`.
def setToken : Nat × Nat → Token → Board → Option Board
  | (x, y), t, b => mapAtM y (mapAtM x (fun old => if old == E then some t else none)) b

-- The winner of a single row, column, or diagonal.
def lineWinner : List Token → Token
  | [] => E
  | t :: ts => if t != E && ts.all (fun s => s == t) then t else E

def column (b : Board) (i : Nat) : List Token :=
  b.map (fun row => row.getD i E)

def diagonal (b : Board) : List Token :=
  (List.range b.length).map (fun i => (b.getD i []).getD i E)

-- This function contains a bug. Do not fix it before Plausible has found it.
def winner (b : Board) : Token :=
  let columns := (List.range b.length).map (column b)
  let lines := b ++ columns ++ [diagonal b]
  (lines.map lineWinner).foldr (fun t acc => if t != E then t else acc) E

-- Exercise 2: Testing ---------------------------------------------------------

/-- A position in which `player` has just won with their third token. -/
structure Won where
  board : Board
  player : Token
  deriving Repr

/-- Plausible cannot make a won position smaller and keep it won, so this
instance does no shrinking, like `Ordered` in the lecture. -/
instance : Shrinkable Won where

-- def lineCells ...

-- instance : Arbitrary Won ...

-- Examples from the exercise sheet --------------------------------------------
-- `#sample g` prints ten values of the generator `g`. They are random, so your
-- samples differ from the ones on the sheet. `#guard b` reports an error if the
-- `Bool` expression `b` is `false`. `#test p` tests the property `p` on random
-- inputs. Uncomment each line once the function is defined.

-- #sample Token
-- #sample genBoard 3 Arbitrary.arbitrary
-- #sample genBoard 3 genMostlyEmpty

-- #guard lineCells 1 == [(0, 1), (1, 1), (2, 1)]
-- #guard lineCells 3 == [(0, 0), (0, 1), (0, 2)]
-- #guard lineCells 7 == [(2, 0), (1, 1), (0, 2)]
-- #sample Won
-- #test ∀ w : Won, winner w.board == w.player

end Sheet05

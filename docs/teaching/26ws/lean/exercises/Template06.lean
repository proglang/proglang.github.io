namespace Sheet06

-- Exercise 1: Parsers ---------------------------------------------------------
-- Replace each `sorry` by a definition. Write the declarations that are only
-- listed as comments yourself, with the types from the exercise sheet.

-- The parsers from the lecture (Week08_2.lean). Step 1 asks you to replace the
-- `sorry`s.

abbrev Parser (α : Type) := List Char → Option (α × List Char)
def succeed (a : α) : Parser α := fun input => some (a, input)
def failure (α : Type) : Parser α := fun _ => none
def msatisfy (p : Char → Option α) : Parser α
  | [] => none
  | c :: cs => (p c).map (fun x => (x, cs))

def satisfy (p : Char → Bool) : Parser Char :=
  msatisfy (fun c => if p c then some c else none)
def character (wanted : Char) : Parser Char :=
  satisfy (· == wanted)

def mapParser (f : α → β) (p : Parser α) : Parser β :=
  sorry

def sequence (pf : Parser (α → β)) (pa : Parser α) : Parser β :=
  sorry

def altParser (p q : Parser α) : Parser α :=
  sorry

partial def repParser (p : Parser α) : Parser (List α) :=
  sorry

def runParser (p : Parser α) (input : List Char) : Option (α × List Char) :=
  p input

instance : Monad Parser where
  pure := succeed
  bind p f := fun input => do
    let (a, rest) ← p input
    f a rest

instance : Alternative Parser where
  failure := fun _ => none
  orElse p q := altParser p (q ())

-- Step 1

def runParserEnd (p : Parser α) (input : List Char) : Option α :=
  sorry

-- Step 2

inductive Expr1 where
  | nat (n : Nat)
  | add (e₁ e₂ : Expr1)
  deriving Repr, BEq

def digit : Parser Nat :=
  msatisfy fun c => if c.isDigit then some (c.toNat - '0'.toNat) else none

def nat : Parser Nat := do
  let d ← digit
  let ds ← repParser digit
  pure ((d :: ds).foldl (fun n d => 10 * n + d) 0)

-- partial def expr1 ...

-- Step 3

def many1 (p : Parser α) : Parser (List α) :=
  sorry

def sepBy1 (p : Parser α) (sep : Parser β) : Parser (List α) :=
  sorry

def sepBy (p : Parser α) (sep : Parser β) : Parser (List α) :=
  sorry

-- Exercise 2: JSON ------------------------------------------------------------

inductive JSON where
  | int (i : Int)
  | bool (b : Bool)
  | null
  | str (s : String)
  | list (xs : List JSON)
  | object (items : List (String × JSON))
  deriving Repr, BEq

-- partial def json ...

-- def json' ...

def exampleJson : String :=
"{
    \"foo\": 42,
    \"bar\": [1, 2, false, null],
    \"baz\": \"boo\"
}"

-- Examples from the exercise sheet --------------------------------------------
-- `#eval e` shows the value of `e`. `#guard b` evaluates the `Bool` expression
-- `b` and reports an error if it is `false`.
-- Uncomment each line once the function is defined.

-- #eval runParser (character 'a') "aha".toList
-- #eval runParserEnd (character 'a') "a".toList
-- #eval runParserEnd (character 'a') "aha".toList

-- #guard runParserEnd expr1 "(2+(3+5))".toList == some (.add (.nat 2) (.add (.nat 3) (.nat 5)))

-- #eval runParserEnd (many1 (character 'a')) "".toList
-- #eval runParserEnd (many1 (character 'a')) "aaa".toList
-- #eval runParserEnd (sepBy (character 'a') (character ',')) "".toList
-- #eval runParserEnd (sepBy (character 'a') (character ',')) "a,a,a".toList
-- #eval runParserEnd (sepBy (character 'a') (character ',')) "a,a,a,".toList

-- #guard runParserEnd json' exampleJson.toList ==
--   some (.object [("foo", .int 42),
--                  ("bar", .list [.int 1, .int 2, .bool false, .null]),
--                  ("baz", .str "boo")])
-- #guard runParserEnd json' "[1 , -2,[ ], {}, \"\"]".toList ==
--   some (.list [.int 1, .int (-2), .list [], .object [], .str ""])

end Sheet06

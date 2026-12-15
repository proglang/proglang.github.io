namespace Sheet07

-- Exercise 1: Applicative Instances -------------------------------------------
-- Replace each `sorry` by a definition. Write the declarations that are only
-- listed as comments yourself, with the types from the exercise sheet.

structure ND (α : Type) where
  run : List α

-- instance : Applicative ND ...

structure State (σ : Type) (α : Type) where
  state ::
  run : σ → σ × α

-- instance : Applicative (State σ) ...

class Monoid (α : Type) where
  op : α → α → α
  id : α

instance : Monoid String where
  op := (· ++ ·)
  id := ""

structure Output (β : Type) (α : Type) where
  out ::
  log : β
  val : α

-- instance [Monoid β] : Applicative (Output β) ...

structure Comp (f g : Type → Type) (α : Type) where
  run : f (g α)

-- instance [Applicative f] [Applicative g] : Applicative (Comp f g) ...

-- Exercise 2: Applicative Parsers ---------------------------------------------

-- The parsers from the lecture and from Sheet 06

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
  fun input => (p input).map (fun (a, rest) => (f a, rest))

def altParser (p q : Parser α) : Parser α :=
  fun input => (p input).orElse (fun _ => q input)

def runParser (p : Parser α) (input : List Char) : Option (α × List Char) :=
  p input

def runParserEnd (p : Parser α) (input : List Char) : Option α :=
  match p input with
  | some (a, []) => some a
  | _ => none

-- Step 1

def seqParser (pf : Parser (α → β)) (pa : Unit → Parser α) : Parser β :=
  sorry

instance : Applicative Parser where
  pure := succeed
  map := mapParser
  seq := seqParser

instance : Alternative Parser where
  failure := fun _ => none
  orElse p q := altParser p (q ())

partial def repParser (p : Parser α) : Parser (List α) :=
  List.cons <$> p <*> repParser p <|> pure []

def many1 (p : Parser α) : Parser (List α) :=
  List.cons <$> p <*> repParser p

def sepBy1 (p : Parser α) (sep : Parser β) : Parser (List α) :=
  List.cons <$> p <*> repParser (sep *> p)

def sepBy (p : Parser α) (sep : Parser β) : Parser (List α) :=
  sepBy1 p sep <|> pure []

def digit : Parser Nat :=
  msatisfy fun c => if c.isDigit then some (c.toNat - '0'.toNat) else none

def nat : Parser Nat :=
  (fun ds => ds.foldl (fun n d => 10 * n + d) 0) <$> many1 digit

-- Step 2

inductive JSON where
  | int (i : Int)
  | bool (b : Bool)
  | null
  | str (s : String)
  | list (xs : List JSON)
  | object (items : List (String × JSON))
  deriving Repr, BEq

def ws : Parser (List Char) :=
  repParser (satisfy fun c => c == ' ' || c == '\n' || c == '\t' || c == '\r')

def pstring (s : String) : Parser String :=
  sorry

def int : Parser Int :=
  sorry

def bool : Parser Bool :=
  sorry

def str : Parser String :=
  sorry

def comma : Parser Char :=
  sorry

partial def json : Parser JSON :=
  sorry

def json' : Parser JSON :=
  sorry

def exampleJson : String :=
"{
    \"foo\": 42,
    \"bar\": [1, 2, false, null],
    \"baz\": \"boo\"
}"

-- Exercise 3: Categories ------------------------------------------------------

class Category (Obj : Type 1) where
  Hom : Obj → Obj → Type
  id : (a : Obj) → Hom a a
  comp : Hom a b → Hom b c → Hom a c

open Category in
class LawfulCategory (Obj : Type 1) [Category Obj] : Prop where
  id_comp : ∀ {a b : Obj} (f : Hom a b), comp (id a) f = f
  comp_id : ∀ {a b : Obj} (f : Hom a b), comp f (id b) = f
  comp_assoc : ∀ {a b c d : Obj} (f : Hom a b) (g : Hom b c)
      (h : Hom c d), comp (comp f g) h = comp f (comp g h)

-- instance : Category Type ...

structure Kleisli (m : Type → Type) where
  obj : Type

-- instance [Monad m] : Category (Kleisli m) ...

-- Bonus

-- instance : LawfulCategory Type ...

-- instance [Monad m] [LawfulMonad m] : LawfulCategory (Kleisli m) ...

-- Examples from the exercise sheet --------------------------------------------
-- `#eval e` shows the value of `e`. `#guard b` evaluates the `Bool` expression
-- `b` and reports an error if it is `false`.
-- Uncomment each line once the function is defined.

-- #guard (pure (· + ·) <*> ⟨[1, 2]⟩ <*> ⟨[10, 20]⟩ : ND Nat).run == [11, 21, 12, 22]
-- #guard (pure Prod.mk <*> ⟨fun s => (s + 1, s)⟩ <*> ⟨fun s => (s * 2, s)⟩ : State Nat (Nat × Nat)).run 5
--   == (12, (5, 6))
-- #guard (pure (· + ·) <*> Output.out "a" 1 <*> Output.out "b" 2 : Output String Nat).log == "ab"
-- #guard (pure (· + ·) <*> ⟨⟨[some 1, none]⟩⟩ <*> ⟨⟨[some 10, some 20]⟩⟩ : Comp ND Option Nat).run.run
--   == [some 11, some 21, none, none]

-- #eval runParserEnd (many1 digit) "123".toList
-- #eval runParserEnd int "-42".toList
-- #eval runParserEnd str "\"foo\"".toList

-- #guard runParserEnd json' exampleJson.toList ==
--   some (.object [("foo", .int 42),
--                  ("bar", .list [.int 1, .int 2, .bool false, .null]),
--                  ("baz", .str "boo")])
-- #guard runParserEnd json' "[1 , -2,[ ], {}, \"\"]".toList ==
--   some (.list [.int 1, .int (-2), .list [], .object [], .str ""])

end Sheet07

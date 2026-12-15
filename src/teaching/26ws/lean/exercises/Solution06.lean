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
  fun input => (p input).map (fun (a, rest) => (f a, rest))

def sequence (pf : Parser (α → β)) (pa : Parser α) : Parser β :=
  fun input => do
    let (f, rest) ← pf input
    let (a, rest') ← pa rest
    some (f a, rest')

def altParser (p q : Parser α) : Parser α :=
  fun input => (p input).orElse (fun _ => q input)

partial def repParser (p : Parser α) : Parser (List α) :=
  altParser (sequence (mapParser (fun x => (fun xs => x :: xs)) p) (repParser p))
            (succeed [])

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
  match p input with
    | some (a, []) => some a
    | _ => none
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

partial def expr1 : Parser Expr1 := enat <|> eadd
where
  enat := do
    let n ← nat
    return .nat n
  eadd := do
    let _ ← character '('
    let e₁ ← expr1
    let _ ← character '+'
    let e₂ ← expr1
    let _ ← character ')'
    return .add e₁ e₂

-- Step 3

def many1 (p : Parser α) : Parser (List α) := do
  let x ← p
  let xs ← repParser p
  return x :: xs

def sepBy1 (p : Parser α) (sep : Parser β) : Parser (List α) := do
  let x ← p
  let xs ← repParser sepParser
  return x :: xs
where
 sepParser := do
  let _ ← sep
  p

def sepBy (p : Parser α) (sep : Parser β) : Parser (List α) :=
  sepBy1 p sep <|> pure []

-- Exercise 2: JSON ------------------------------------------------------------

inductive JSON where
  | int (i : Int)
  | bool (b : Bool)
  | null
  | str (s : String)
  | list (xs : List JSON)
  | object (items : List (String × JSON))
  deriving Repr, BEq

def pstring (s : String) : Parser String := do
  let cs ← go (s.toList)
  return String.ofList cs
where go : _
  | [] => return []
  | c :: cs => do
    let _ ← character c
    let rest ← go cs
    return (c :: rest)

def int : Parser Int := nint <|> pint
where
  pint := do
    let n ← nat
    return (n : Int)
  nint := do
    let _ ← character '-'
    let n ← pint
    return -n

def bool : Parser Bool := btrue <|> bfalse
where
  btrue := do
    let _ ← pstring "true";
    return true
  bfalse := do
    let _ ← pstring "false";
    return false

def str : Parser String := do
  let _ ← character '"'
  let s ← pstr
  let _ ← character '"'
  return String.ofList s
where pstr := repParser (satisfy (· != '"'))

def ws : Parser (List Char) :=
  repParser (character ' ' <|> character '\n' <|> character '\t' <|> character '\r')

partial def json : Parser JSON :=
  (do let i ← int; return .int i)   <|>
  (do let b ← bool; return .bool b) <|>
  (do let _ ← pstring "null"; return .null) <|>
  (do let s ← str; return .str s) <|>
  (do let l ← list; return .list l) <|>
  (do let o ← object; return .object o)
where
  list : Parser (List JSON) := do
    let _ ← character '['
    let _ ← ws
    let xs ← sepBy json (do let _ ← ws; let _ ← character ','; let _ ← ws)
    let _ ← ws
    let _ ← character ']'
    return xs
  object : Parser (List (String × JSON)) := do
    let _ ← character '{'
    let _ ← ws
    let xs ← sepBy (do
      let s ← str
      let _ ← ws
      let _ ← character ':'
      let _ ← ws
      let j ← json
      return (s, j)
    ) (do let _ ← ws; let _ ← character ','; let _ ← ws)
    let _ ← ws
    let _ ← character '}'
    return xs

def json' : Parser JSON := do
  let _ ← ws
  let j ← json
  let _ ← ws
  return j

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

#guard runParserEnd json' exampleJson.toList ==
  some (.object [("foo", .int 42),
                 ("bar", .list [.int 1, .int 2, .bool false, .null]),
                 ("baz", .str "boo")])
-- #guard runParserEnd json' "[1 , -2,[ ], {}, \"\"]".toList ==
--   some (.list [.int 1, .int (-2), .list [], .object [], .str ""])

end Sheet06

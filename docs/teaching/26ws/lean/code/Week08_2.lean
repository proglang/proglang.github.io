import Std
namespace Course.Template08

abbrev Parser (α : Type) := List Char → Option (α × List Char)
def succeed (a : α) : Parser α := fun input => some (a, input)
def failure (α : Type) : Parser α := fun _ => none
def msatisfy (p : Char → Option α) : Parser α
  | [] => none
  | c :: cs => (p c).map (fun x => (x, cs))

-- derived

def satisfy (p : Char → Bool) : Parser Char :=
  msatisfy (fun c => if p c then some c else none)
def character (wanted : Char) : Parser Char :=
  satisfy (· == wanted)

-- LIVE: Preserve the unconsumed input.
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


def oldSeq (p : Parser α) (q : Parser β) : Parser (α × β) := sorry
partial def oldRep (p : Parser α) : Parser (List α) :=
  altParser (mapParser (fun (x, xs) => x :: xs) (oldSeq p (oldRep p)))
            (succeed [])

/- application -/

inductive Op where
  | add  | sub  | mul | div
deriving Repr

inductive Term where
  | con : Int → Term
  | bin : Term → Op → Term → Term
deriving Repr










def decodeDigit (c : Char) : Int :=
  c.toNat - '0'.toNat

def digitsToNum (digits : List Int) :=
  digits.foldl (fun n d => n * 10 + d) 0

def digitsToNum' (d : Int) (ds : List Int) :=
  digitsToNum (d :: ds)

def decodeOp (c : Char) : Option Op :=
  match c with
  | '+' => some Op.add
  | '-' => some Op.sub
  | '*' => some Op.mul
  | '/' => some Op.div
  | _ => none

def opParser : Parser Op :=
  msatisfy decodeOp

def runParser (p : Parser α) (input : List Char) : Option (α × List Char) :=
  p input

#eval runParser opParser ['+' ,'0', '.']


def numDigitParser : Parser Int :=
  mapParser decodeDigit (satisfy Char.isDigit)

#eval runParser numDigitParser ['1', '2', '3']

-- num ::= digit digit*


def numParser : Parser Int :=
  mapParser digitsToNum
    (sequence (mapParser (fun d => fun digits => d :: digits) numDigitParser)
      (repParser numDigitParser))

#eval runParser numParser ['1', '2', '3', '+']

def conParser : Parser Term :=
  mapParser Term.con numParser

#eval runParser conParser ['1', '2', '3', '+', '4']

-- term ::= con num | term op term
-- instead of left-recursive grammar, we use a list of (op, term) pairs to represent binary operations

partial def binParser  : Parser (List (Op × Term)) :=
  repParser (sequence (mapParser (fun op => (op, ·)) opParser) conParser)
partial def termParser : Parser (Term × List (Op × Term)) :=
  sequence (mapParser (fun term => (term, ·)) conParser)
           binParser

#eval runParser termParser ['1', '2', '3', '+', '4', '-', '5']







instance : Monad Parser where
  pure := succeed
  bind p f := fun input => do
    let (a, rest) ← p input
    f a rest

instance : Alternative Parser where
  failure := fun _ => none
  orElse p q := altParser p (q ())
  -- infix <|> for orElse

instance : LawfulMonad Parser :=
  LawfulMonad.mk' Parser
    (by intro α p; funext input; dsimp [Functor.map, succeed]; cases (p input) <;> rfl)
    (by intro α β x f; dsimp[pure, bind, succeed])
    (by intros α β γ p f g; funext input; dsimp [bind]; cases (p input) <;> rfl)

/- using do notation for parsers -/

def opParser' : Parser Op :=
  msatisfy decodeOp

def numDigitParser' : Parser Int := do
  let c ← satisfy Char.isDigit
  pure (decodeDigit c)

def numParser' : Parser Int := do
  let d ← numDigitParser'
  let ds ← repParser numDigitParser'
  pure (digitsToNum' d ds)

def conParser' : Parser Term :=
  Term.con <$> numParser'

partial def binParser' : Parser (List (Op × Term)) :=
  repParser (do
    let op ← opParser'
    let term ← conParser'
    pure (op, term))

partial def termParser' : Parser (Term × List (Op × Term)) := do
  let term ← conParser'
  let rest ← binParser'
  pure (term, rest)

#eval runParser termParser' ['1', '2', '3', '+', '4', '-', '5']

/- using applicative notation for the parser -/

def numDigitParser'' : Parser Int :=
  pure decodeDigit <*> satisfy Char.isDigit

def numParser'' : Parser Int :=
  pure digitsToNum' <*> numDigitParser'' <*> repParser numDigitParser''


end Course.Template08

import Std
namespace Course.Template06

inductive Op where
  | add : Op
  | sub : Op
  | mul : Op
  | div : Op
  deriving Repr, DecidableEq

instance : ToString Op where
  toString
    | .add => "+"
    | .sub => "-"
    | .mul => "*"
    | .div => "/"

inductive Term where
  | con : Nat → Term
  | bin : Term → Op → Term → Term
  deriving Repr, DecidableEq

def opEval : Op → Nat → Nat → Nat
  | .add, x, y => x + y
  | .sub, x, y => x - y
  | .mul, x, y => x * y
  | .div, x, y => x / y

def eval : Term → Nat
  | .con n => n
  | .bin t1 op t2 => opEval op (eval t1) (eval t2)

-- error handling
inductive Exc α where
  | return : α → Exc α
  | raise : String → Exc α

abbrev Exception' α := String ⊕ α

def evalExc : Term → Exc Nat
  | .con n => Exc.return n
  | .bin t1 op t2 =>
    match evalExc t1, evalExc t2 with
    | Exc.raise msg, _ => Exc.raise msg
    | _, Exc.raise msg => Exc.raise msg
    | Exc.return v1, Exc.return v2 =>
      if op == .div && v2 == 0 then
        Exc.raise "division by zero"
      else
        Exc.return (opEval op v1 v2)

-- tracing

structure Trace α where
  trace ::
  val : α
  log : String
open Trace
def trace' : α → String → Trace α
  | val, log => { val := val, log := log }
def trace'' : α → String → Trace α
  | val, log => ⟨ val, log ⟩

def evalTrace : Term → Trace Nat
  | .con n => trace n s!"con {n}"
  | .bin t1 op t2 =>
    match evalTrace t1, evalTrace t2 with
    | r1, r2 =>
      let v := opEval op r1.val r2.val
      let log := r1.log ++ r2.log ++ s!"evaluated {r1.val} {op} {r2.val} = {v}"
      trace v log

-- step counting

structure Count α where
  count ::
  exCount : Nat → α × Nat
open Count

def tick : Count Unit := ⟨ fun n => ((), n+1) ⟩

def evalCount : Term → Count Nat
  | .con n => ⟨ fun c => (n, c) ⟩
  | .bin t1 op t2 =>
    let r1 := evalCount t1
    let r2 := evalCount t2
    ⟨ fun c =>
      let (v1, c1) := r1.exCount c
      let (v2, c2) := r2.exCount c1
      let v := opEval op v1 v2
      (v, c2 + 1) ⟩

#print Monad
namespace Experiment
class Monad (m : Type → Type) extends Pure m, Bind m
-- where
--  map' (f : α → β) (x : m α) := x >>= fun a => pure (f a)
end Experiment

-- blank monadic evaluator
def evalM [Monad m] : Term → m Nat
  | .con n => pure n
  | .bin t1 op t2 =>
    evalM t1 >>= fun v1 =>
    evalM t2 >>= fun v2 =>
    pure (opEval op v1 v2)

def evalM' [Monad m] : Term → m Nat
  | .con n => pure n
  | .bin t1 op t2 => do
    let v1 ← evalM' t1
    let v2 ← evalM' t2
    pure (opEval op v1 v2)

abbrev Id (α :Type) := α

instance : Monad Id where
  pure x := x
  bind x f := f x

instance : Monad Exc where
  pure x := Exc.return x
  bind x f :=
    match x with
    | Exc.return v => f v
    | Exc.raise msg => Exc.raise msg

def evalExcM : Term → Exc Nat
  | .con n => pure n
  | .bin t1 op t2 => do
    let v1 ← evalExcM t1
    let v2 ← evalExcM t2
    if op == .div && v2 == 0 then
      Exc.raise "division by zero"
    else
      pure (opEval op v1 v2)





instance : Monad Trace where
  pure x := trace x ""
  bind x f :=
    let r := f (x.val)
    trace r.val (x.log ++ r.log)

def output (msg : String) : Trace Unit :=
  trace () msg





def evalTraceM : Term → Trace Nat
  | .con n => do
    output s!"con {n}"
    pure n
  | .bin t1 op t2 => do
    let v1 ← evalTraceM t1
    let v2 ← evalTraceM t2
    let v := opEval op v1 v2
    output s!"evaluated {v1} {op} {v2} = {v}"
    pure v

-- counting

instance : Monad Count where
  pure x := ⟨ fun c => (x, c) ⟩
  bind x f :=
    ⟨ fun c =>
      let (v1, c1) := x.exCount c
      (f v1).exCount c1 ⟩

def evalCountM : Term → Count Nat
  | .con n => pure n
  | .bin t1 op t2 => do
    let v1 ← evalCountM t1
    let v2 ← evalCountM t2
    tick
    pure (opEval op v1 v2)

-- standard monads

-- could be imported from mathlib, but we define them here for completeness
class Semigroup (α : Type) where
  op : α → α → α

class Monoid (α : Type) extends Semigroup α where
  id : α

-- Output monad
structure Output (β : Type) (α : Type)  where
  out ::
  log : β
  val : α
open Output


-- Reader monad
structure Reader (ρ : Type) (α : Type) where
  reader ::
  run : ρ → α
open Reader


-- State monad
structure State (σ : Type) (α : Type) where
  state ::
  run : σ → σ × α
open State

-- count is a special case of the state monad, where the state is a natural number

#print LawfulMonad
#print LawfulMonad.pure_bind
#print LawfulMonad.bind_assoc
#print LawfulMonad.bind_pure_comp
#print LawfulFunctor.id_map
#print LawfulFunctor.comp_map

instance : LawfulMonad Id :=
  LawfulMonad.mk' Id
    (id_map := fun x => rfl)
    (pure_bind := fun x f => rfl)
    (bind_assoc := fun x f g => rfl)

theorem id_map_Id {α : Type _} (x : Id α) : id <$> x = x := by
  unfold Functor.map; rfl

theorem id_map_Exc {α : Type _} (x : Exc α) : id <$> x = x := by
  unfold Functor.map; cases x <;> rfl

instance : LawfulMonad Exc :=
  LawfulMonad.mk' Exc
    (id_map := id_map_Exc)
    (pure_bind := fun x f => rfl)
    (bind_assoc := fun x f g =>
      match x with
      | Exc.return v => rfl
      | Exc.raise msg => rfl)

theorem id_map_Trace {α : Type _} (x : Trace α) : id <$> x = x := by
  cases x with
  | trace val log =>
    change Trace.trace val (log ++ "") = Trace.trace val log
    simp [String.append_empty]

theorem id_map_Trace' {α : Type _} (x : Trace α) : id <$> x = x := by
  cases x with
  | trace val log =>
    dsimp [Functor.map]
    rw [String.append_empty]


theorem bind_assoc_Trace {α β γ : Type _} (x : Trace α) (f : α → Trace β) (g : β → Trace γ) :
  (x >>= f) >>= g = x >>= fun a => f a >>= g := by
  cases x with
  | trace val log =>
    change
      Trace.trace (g (f val).val).val
        ((log ++ (f val).log) ++ (g (f val).val).log) =
      Trace.trace (g (f val).val).val
        (log ++ ((f val).log ++ (g (f val).val).log))
    simp [String.append_assoc]

theorem bind_assoc_Trace' {α β γ : Type _} (x : Trace α) (f : α → Trace β) (g : β → Trace γ) :
  (x >>= f) >>= g = x >>= fun a => f a >>= g := by
  cases x with
  | trace val log =>
    dsimp [Bind.bind]
    rw [ String.append_assoc]


instance : LawfulMonad Trace :=
  LawfulMonad.mk' Trace
    (id_map := id_map_Trace)
    (pure_bind := fun x f => by
      unfold Bind.bind; unfold Pure.pure; rfl)
    (bind_assoc := bind_assoc_Trace)

namespace Experiment

-- options
inductive Option (α : Type) where
  | none : Option α
  | some : α → Option α

instance : Monad Option where
  pure x := Option.some x
  bind x f :=
    match x with
    | Option.none => Option.none
    | Option.some v => f v

-- lists
inductive List (α : Type) where
  | nil : List α
  | cons : α → List α → List α

def listPure : α → List α
  | x => List.cons x List.nil

def listAppend : List α → List α → List α
  | List.nil, ys => ys
  | List.cons x xs, ys => List.cons x (listAppend xs ys)

def listBind : List α → (α → List β) → List β
  | List.nil, _ => List.nil
  | List.cons v vs, f => listAppend (f v) (listBind vs f)

def listMap : (α → β) → List α → List β
  | _, List.nil => List.nil
  | g, List.cons x xs => List.cons (g x) (listMap g xs)

def listSeq : List (α → β) → List α → List β
  | List.nil, _ => List.nil
  | List.cons g gs, ys => listAppend (listMap g ys) (listSeq gs ys)

instance : Applicative List where
  pure := listPure
  seq  := fun fs ta => listSeq fs (ta ())

instance : Monad List where
  pure x := List.cons x List.nil
  bind x f := listBind x f
open Functor
theorem functor_id {α : Type} {f : Type → Type}
   [Functor f] [LawfulFunctor f]  :
   ∀ (x : f α), map id x = x := by
   intro x
   exact LawfulFunctor.id_map x

theorem functor_comp {α β γ : Type} {f : Type → Type}
   [Functor f] [LawfulFunctor f] :
   ∀ (g : β → γ) (h : α → β) (x : f α),
     map (g ∘ h) x = map g (map h x) := by
   intro g h x
   exact LawfulFunctor.comp_map h g x

#check Int
#check Nat
#check Bool

#print Functor

def listMap (f : α → β) : List α → List β
  | List.nil => List.nil
  | List.cons x xs => List.cons (f x) (listMap f xs)

instance : Functor List where
  map := listMap

theorem listMap_id {α : Type} (xs : List α) : listMap id xs = xs := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    dsimp [listMap]
    rw [ih]

theorem listMap_comp {α β γ : Type} (g : β → γ) (h : α → β) (xs : List α) :
    listMap (g ∘ h) xs = listMap g (listMap h xs) := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    dsimp [listMap]
    rw [ih]

instance : LawfulFunctor List where
  id_map := by
    intro α xs
    dsimp [Functor.map]
    exact listMap_id xs
  comp_map := by
    intro α β γ g h xs
    dsimp [Functor.map]
    exact listMap_comp h g xs
  map_const := by
    exact rfl

#check LawfulFunctor.mk

def mapOption (f : α → β) : Option α → Option β
  | .none => .none
  | .some x => .some (f x)

instance : Functor Option where
  map := mapOption

theorem mapOption_id {α : Type} :
  ∀ (x : Option α), mapOption id x = x := by
  intro x
  cases x <;> rfl

theorem mapOption_comp {α β γ : Type} (g : β → γ) (h : α → β) :
  ∀ (x : Option α), mapOption (g ∘ h) x = mapOption g (mapOption h x) := by
  intro x
  cases x <;> rfl

instance : LawfulFunctor Option where
  id_map := by
    intro α x
    dsimp [Functor.map]
    exact mapOption_id x
  comp_map := by
    intro α β γ g h x
    dsimp [Functor.map]
    exact mapOption_comp h g x
  map_const := by
    exact rfl

inductive BTree (α : Type) where
  | leaf : BTree α
  | node : BTree α → α → BTree α → BTree α

def mapBTree (f : α → β) : BTree α → BTree β
  | .leaf => .leaf
  | .node left x right => .node (mapBTree f left) (f x) (mapBTree f right)

instance : Functor BTree where
  map := mapBTree

theorem mapBTree_id {α : Type} :
  ∀ (t : BTree α), mapBTree id t = t := by
  intro t
  induction t with
  | leaf => rfl
  | node left x right ih_left ih_right =>
    dsimp [mapBTree]
    rw [ih_left, ih_right]

theorem mapBTree_comp {α β γ : Type} (g : β → γ) (h : α → β) :
  ∀ (t : BTree α), mapBTree (g ∘ h) t = mapBTree g (mapBTree h t) := by
  intro t
  induction t with
  | leaf => rfl
  | node left x right ih_left ih_right =>
    dsimp [mapBTree]
    rw [ih_left, ih_right]

instance : LawfulFunctor BTree where
  id_map := by
    intro α t
    dsimp [Functor.map]
    exact mapBTree_id t
  comp_map := by
    intro α β γ g h t
    dsimp [Functor.map]
    exact mapBTree_comp h g t
  map_const := by
    exact rfl

#print Prod
#print Prod.map
#print Sum
#print Sum.map

end Experiment

namespace IO_Experiment

def seqIO : List (IO α) → IO (List α)
  | [] => pure []
  | action :: actions => do
    let x ← action
    let xs ← seqIO actions
    pure (x :: xs)

def apIO : IO (α → β) → (Unit → IO α) → IO β := fun mf mx => do
  let f ← mf
  let x ← mx ()
  pure (f x)

notation mf " <*>' " mx => apIO mf mx

#eval (pure List.cons <*> pure (1 : Nat)) <*> pure []

def seqIO' : List (IO α) → IO (List α)
  | [] => pure []
  | action :: actions => pure List.cons <*> action <*> seqIO' actions

instance : Applicative IO where
  pure := pure
  seq := apIO

#print LawfulApplicative

end IO_Experiment

theorem eval_exc_eq (t : Term) : (evalExc t) = evalExcM t := by
  induction t with
  | con n =>
    unfold evalExc evalExcM
    rfl
  | bin t1 op t2 =>
    rename_i ih_t1 ih_t2
    unfold evalExc evalExcM
    rw [ih_t1, ih_t2]
    dsimp [Bind.bind, Pure.pure]
    cases evalExcM t1 <;> cases evalExcM t2 <;> rfl

theorem eval_trace_eq (t : Term) : (evalTrace t) = evalTraceM t := by
  induction t with
  | con n =>
    unfold evalTrace evalTraceM
    dsimp [output, Pure.pure, Bind.bind]
    rw [String.append_empty]
  | bin t1 op t2 =>
    rename_i ih_t1 ih_t2
    unfold evalTrace evalTraceM
    dsimp [output, Pure.pure, Bind.bind]
    rw [ih_t1, ih_t2]
    simp [String.append_assoc]

theorem eval_count_eq (t : Term) : (evalCount t) = evalCountM t := by
  induction t with
  | con n =>
    unfold evalCount evalCountM
    dsimp [Pure.pure, Bind.bind]
  | bin t1 op t2 =>
    rename_i ih_t1 ih_t2
    unfold evalCount evalCountM
    dsimp [tick, Pure.pure, Bind.bind]
    rw [ih_t1, ih_t2]

namespace instopt

instance : Applicative Option where
  pure x := .some x
  seq og oa :=
    match og, oa () with
    | .some g, .some a => .some (g a)
    | _, _ => .none

local instance [Pure m] [Bind m] : Seq m where
  seq mf ma :=
    Bind.bind mf (fun f =>
    Bind.bind (ma ()) (fun a =>
    Pure.pure (f a)))

end instopt

namespace functor_vs_applicative_vs_monad

-- This namespace is intended for exploring the differences and relationships between functors, applicatives, and monads.
-- give a concrete example of how functors, applicatives, and monads differ in their usage

-- not a functor
abbrev Negator (α : Type) : Type :=
  α → Empty

-- map with the expected type is not definable for Negator because there is no way to produce a value of type α from a Negator α.
def mapNegator {α β : Type} (g : α → β) (n : Negator α) : Negator β := by sorry

-- The type `Negator` has a *negative* occurrence of α because α appears to the left of an arrow in α → Empty
-- which causes the type not to be covariant in α, making it impossible to define a lawful Functor instance.

-- However `Negator` is a contravariant functor in α, as shown by the definition of `comapNegator`.
def comapNegator {α β : Type} (g : α → β) : (n : Negator β) → Negator α :=
  fun n =>fun a => n (g a)

-- The dual functorial laws for contravariant functors would involve `comapNegator` instead of `mapNegator`.
-- For example, the identity law would state that `comapNegator id n = n` for any `Negator α`.
-- The composition law would state that `comapNegator (g ∘ f) n = comapNegator f (comapNegator g n)`.

theorem comapNegator_id {α : Type} (n : Negator α) : comapNegator id n = n := by
  funext x; rfl

theorem comapNegator_comp {α β γ : Type} (f : α → β) (g : β → γ) (n : Negator γ) :
    comapNegator (g ∘ f) n = comapNegator f (comapNegator g n) := by
  funext a; rfl

-- The `Negator` type cannot have a lawful Functor instance, but it can have a lawful Contravariant instance using `comapNegator`.
-- We leave the definition of a suitable Contravariant instance for `Negator` as an exercise.

-- every parameterized type where the parameter appears only positively can be made into a lawful Functor.

-- Now we construct a concrete example of a type that is a lawful Functor but not an Applicative.
-- `Foo β` is an example of a type constructor that is a lawful Functor but cannot have a lawful Applicative instance because we cannot produce a value of type `β` for the `support` field.

structure Foo β α where
  support : β
  value : α

instance {β : Type} : Functor (Foo β) where
  map f x := ⟨x.support, f x.value⟩

instance {β : Type} : LawfulFunctor (Foo β) where
  id_map    := by intros; rfl
  comp_map  := by intros; rfl
  map_const := by intros; rfl

-- pure instance for Foo β would require a value of type β to fill the support field.
-- Since we cannot produce a value of type β from nothing, Foo β cannot have a lawful Applicative instance.

-- Construct a concrete example of an Applicative that is not a Monad.
structure Validated (ε α : Type) where
  errors : List ε
  value : Option α

instance : Functor (Validated ε) where
  map f x := ⟨x.errors, Option.map f x.value⟩

instance : Applicative (Validated ε) where
  pure a := ⟨[], some a⟩
  seq f tx :=
    let x := tx ()
    ⟨f.errors ++ x.errors, f.value <*> x.value⟩

instance : LawfulApplicative (Validated ε) where
  id_map := by
    intro _ x
    dsimp [Functor.map, Option.map]
    cases x with
    | mk errors val =>
      cases val
      case none => simp
      case some a => simp
  pure_seq := by
    intro _ _ g x
    dsimp [Seq.seq, Functor.map, pure, Option.map, Option.bind]
    cases x.value
    case none => rfl
    case some a => rfl
  seq_pure := by
    intro _ _ x
    dsimp [Functor.map, Option.map, pure, Option.bind, Seq.seq]
    -- rw [List.append_nil x.errors]
    cases x.value
    case none => simp
    case some a => simp
  seq_assoc := by
    intro _ _ _ x y z
    dsimp [Seq.seq, Functor.map, Option.map, Option.bind]
    rw [List.append_assoc z.errors y.errors x.errors]
    cases z.value
    case none => simp
    case some a =>
      cases y.value
      case none => simp
      case some b =>
        cases x.value
        case none => simp
        case some c => simp
  map_const := by
    intro _ _
    funext f x
    dsimp [Functor.map, Functor.mapConst]
  map_pure := by
    intro _ _ g x
    dsimp [Functor.map, pure]
  seqLeft_eq := by
    intro _ _ x y
    dsimp [Seq.seq, Option.bind, Functor.map, SeqLeft.seqLeft]
  seqRight_eq := by
    intro _ _ x y
    dsimp [Seq.seq, Option.bind, Functor.map, SeqRight.seqRight]

-- but Validated cannot have a lawful Monad instance because
-- we cannot define `bind` in a way that satisfies the monad laws
-- for all possible error lists and optional values.

def bindVal {ε α β : Type} (x : Validated ε α) (f : α → Validated ε β) : Validated ε β :=
  match x.value with
  | none => ⟨x.errors, none⟩
    -- omits calling `f` since there is no value to pass
    -- therefore the errors from `x` are preserved and no further computation is done
  | some a =>
    let y := f a
    ⟨x.errors ++ y.errors, y.value⟩

instance : Monad (Validated ε) where
  toApplicative := inferInstance
  bind := bindVal

theorem validated_bind_map :
  ¬ ∀ {ε α β : Type} (f : Validated ε (α → β)) (x : Validated ε α),
  (do
      let x_1 ← f
      x_1 <$> x) =
    f <*> x := by
    intro h
    have hEq : [1] = [1, 2] :=
      congrArg
        Validated.errors (@h Nat Nat Nat ⟨ [1], none⟩ ⟨ [2], none⟩)
    contradiction


instance : LawfulMonad (Validated ε) where
  bind_pure_comp := by
    intro _ _ g x
    dsimp [pure, Functor.map, Option.map, Bind.bind, bindVal]
    cases x.value
    case none => simp
    case some a => simp
  pure_bind := by
    intro _ _ a g
    dsimp [pure, Bind.bind, bindVal]
  bind_map := by
    intro _ _ x y
    dsimp [Bind.bind, bindVal, Functor.map, Option.map, Seq.seq]
    cases x.value
    case some a =>
      cases y.value
      case none => simp
      case some b => simp
    case none =>
      cases y.value
      case none => sorry
      case some b => sorry
  bind_assoc := by sorry

-- a simpler example

structure Const (a : Type) where
  stuff : String

instance : Functor Const where
  map _ x := ⟨ x.stuff ⟩

instance : Applicative Const where
  pure _ := ⟨ "" ⟩
  seq x y := ⟨ x.stuff ++ (y ()).stuff ⟩

instance : LawfulApplicative Const where
  pure_seq := by
    intro _ _ g x
    dsimp [pure, Seq.seq, Functor.map]
    simp
  id_map := by
    intro _ x
    dsimp [Functor.map]
  map_pure := by
    intro _ _ g x
    dsimp [Functor.map, pure]
  map_const := by
    intro _ _
    funext f x
    dsimp [Functor.map, Functor.mapConst]
  seq_pure := by
    intro _ _ g x
    simp [Seq.seq, pure, Functor.map]
  seq_assoc := by
    intro _ _ _ x g h
    simp [Seq.seq, Functor.map]
    rw [String.append_assoc]
  seqLeft_eq := by
    intro _ _ x y
    simp [Seq.seq, Functor.map, SeqLeft.seqLeft]
  seqRight_eq := by
    intro _ _ x y
    simp [Seq.seq, Functor.map, SeqRight.seqRight]

namespace try1
-- the definition of bindConst cannot invoke the function `f` to extract a value of type `a`
-- because `Const` does not actually contain a value of type `a`
def bindConst (x : Const a) (f : a → Const b) : Const b :=
  ⟨ x.stuff ⟩

theorem const_bind_map :
  ¬ ∀ {α β : Type} (f : Const (α → β)) (x : Const α),
    (bindConst f (fun x_1 => x_1 <$> x) = f <*> x) := by
    intro h
    have hEq : "x" = "xy" :=
      congrArg Const.stuff (@h Nat Nat ⟨ "x" ⟩ ⟨ "y" ⟩)
    contradiction
end try1

namespace try2

def bindConst (x : Const a) (f : a → Const b) : Const b :=
  ⟨ "" ⟩

theorem const_pure_bind :
  ¬ ∀ {α β : Type} (x : α) (f : α → Const β),
  bindConst (pure x) f = f x  := by
    intro h
    dsimp [bindConst, pure] at h
    have hEq : "" = "x" :=
      congrArg Const.stuff (@h Nat Nat 1 (fun _ => ⟨ "x" ⟩))
    contradiction

end try2

end functor_vs_applicative_vs_monad

end Course.Template06

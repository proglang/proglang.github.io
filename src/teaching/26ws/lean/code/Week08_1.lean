import Std
namespace Course.Template07

structure Creature where
  large : Bool
deriving Repr

#check Creature

structure Monster extends Creature where
  vulnerability : String
deriving Repr

#check Monster

def troll : Monster where
  large := true
  vulnerability := "sunlight"

-- or

def troll1 : Monster := { large := true, vulnerability := "sunlight" }
def troll2 : Monster := ⟨ ⟨ true ⟩, "sunlight" ⟩

#eval troll.toCreature

#eval troll.large
#eval troll.toCreature.large
#eval troll.vulnerability

def Creature.small(c : Creature) := !c.large

#eval troll.small
#eval troll.toCreature.small

structure Servant extends Creature where
  assistance : String
  payment : String
deriving Repr

structure MonsterServant extends Monster, Servant where
deriving Repr

def nisse : Servant where
  large := false
  assistance := "helping with chores"
  payment := "porridge"

#eval nisse.small

def tameTroll : MonsterServant where
  large := true
  vulnerability := "sunlight"
  assistance := "heavy lifting"
  payment := "baby goats"

#check MonsterServant.mk

#eval MonsterServant.toMonster tameTroll
#print MonsterServant.toMonster
#print MonsterServant.toServant


inductive Size where
  | small
  | medium
  | large
deriving BEq, Repr

structure SizedCreature extends Creature where
  size : Size
  large := size == Size.large
deriving Repr

def confusedCreature : SizedCreature where
  large := false
  size := Size.large

abbrev SizesMatch (c : SizedCreature) : Prop :=
  c.large = (c.size == Size.large)

#eval decide (SizesMatch confusedCreature)

def huldre : SizedCreature where
  size := .medium

theorem huldreOK : SizesMatch huldre := by
  rfl

theorem confusedCreatureNotOK : ¬ SizesMatch confusedCreature := by
  decide

end Course.Template07

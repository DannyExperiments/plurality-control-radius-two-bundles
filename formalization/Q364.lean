import Std

namespace PluralityPath
def ranking (i : Fin 5) : List Nat := [[3,1,0,2,4],[1,0,3,2,4],[0,1,2,3,4],[2,0,1,3,4],[2,0,1,4,3]][i.val]!
def pairs : List (Nat × Nat) := [(0,1),(0,2),(0,3),(0,4),(1,2),(1,3),(1,4),(2,3),(2,4),(3,4)]
def distance (i j : Fin 5) : Nat := (pairs.filter fun (a,b) =>
  decide ((ranking i).idxOf a < (ranking i).idxOf b) != decide ((ranking j).idxOf a < (ranking j).idxOf b)).length
def bundle (i : Fin 5) := (List.finRange 5).filter fun j => decide (distance i j ≤ 2)
theorem radius_two_path : ∀ i j : Fin 5, distance i j ≤ 2 ↔
    i.val ≤ j.val+1 ∧ j.val ≤ i.val+1 := by decide
/-- Every choice leading to the sole p-voter pays exactly the listed
opponents. The numbers use the ranking table's labels p=0, z=1, x=2, y=3. -/
theorem effective_choices : ∀ i : Fin 5, (2 : Fin 5) ∈ bundle i ↔
    ((bundle i).map fun j => (ranking j).headD 5) ∈ [[3,1,0],[1,0,2],[0,2,2]] := by decide
#print axioms radius_two_path
#print axioms effective_choices
end PluralityPath

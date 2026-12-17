import Mathlib.Combinatorics.SimpleGraph.Bipartite
import Mathlib.Combinatorics.SimpleGraph.Finite
import Mathlib.Data.Nat.Find
import Mathlib.Basic.Real.Basic

/-- Four distinct vertices cannot form a cycle of length four. -/
def BresarNoFourCycle {Vertex : Type} (adjacency : Vertex → Vertex → Prop) : Prop :=
  ∀ first second left right, first ≠ second → left ≠ right →
    first ≠ left → first ≠ right → second ≠ left → second ≠ right →
    adjacency first left → adjacency first right →
    adjacency second left → adjacency second right → False

variable {V : Type} (G : SimpleGraph V) {m : ℕ}

/-- The paper explicitly requires freshness at indices 2 through m. -/
def BresarPaperLegal (v : Fin m → V) : Prop :=
  Function.Injective v ∧
    ∀ i, 0 < i.val → ∃ w, G.Adj (v i) w ∧ ∀ j, j < i → ¬ G.Adj (v j) w

def BresarPaperTotal (v : Fin m → V) : Prop :=
  BresarPaperLegal G v ∧ ∀ w, ∃ i, G.Adj (v i) w

noncomputable def bresarGrundyTotal {V : Type} [Fintype V] (G : SimpleGraph V) : ℕ := by
  classical
  exact Nat.findGreatest (fun m => ∃ v : Fin m → V, BresarPaperTotal G v) (Fintype.card V)

/-- The uniform lower bound asked for in Brešar, Henning and Rall's Question 1. -/
noncomputable def wishpool_target_prop : Prop :=
  ∃ c : ℝ, 0 < c ∧
    ∀ (V : Type) [Fintype V] (G : SimpleGraph V) [DecidableRel G.Adj],
      G.IsBipartite → BresarNoFourCycle G.Adj → (∀ x, 2 ≤ G.degree x) →
      c * (Fintype.card V : ℝ) ≤ (bresarGrundyTotal G : ℝ)

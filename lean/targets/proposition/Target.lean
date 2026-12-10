import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Connectivity.Connected
import Mathlib.Combinatorics.SimpleGraph.Bipartite
import Mathlib.Data.Set.Card
import Mathlib.Order.Lattice.Nat
import Mathlib.Tactic

open scoped BigOperators

/-- A set dominates if every vertex belongs to it or has a neighbor in it. -/
def KochNarayan.isDominating {V : Type} (G : SimpleGraph V) (D : Set V) : Prop :=
  ∀ v, v ∈ D ∨ ∃ w ∈ D, G.Adj v w

/-- The least cardinality of a finite dominating set. -/
noncomputable def KochNarayan.dominationNumber {V : Type} (G : SimpleGraph V) : ℕ :=
  sInf {n : ℕ | ∃ D : Finset V, KochNarayan.isDominating G (D : Set V) ∧ D.card = n}

noncomputable def KochNarayan.halfCeil (k : ℕ) : ℤ := ⌈(k : ℚ) / 2⌉

noncomputable def KochNarayan.halfFloor (k : ℕ) : ℤ := ⌊(k : ℚ) / 2⌋

/-- The summation limit printed in Conjecture 1. -/
noncomputable def KochNarayan.phi (n gamma : ℕ) : ℤ :=
  max 0 ((n : ℤ) - 3 * gamma - 2 * KochNarayan.halfCeil gamma -
    KochNarayan.halfFloor gamma + 1)

/-- The proposed edge bound with the inclusive sum over integers. -/
noncomputable def KochNarayan.bound (n gamma : ℕ) : ℤ :=
  2 * gamma + 2 * KochNarayan.halfCeil gamma * KochNarayan.halfFloor gamma +
    min ((n : ℤ) - 3 * gamma)
      (2 * KochNarayan.halfCeil gamma - KochNarayan.halfFloor gamma + 1) *
      (2 * KochNarayan.halfCeil gamma + 1) +
    ∑ i ∈ Finset.Icc (1 : ℤ) (KochNarayan.phi n gamma),
      ((2 * KochNarayan.halfCeil gamma + 1) + ⌈(i : ℚ) / 2⌉)

/-- Koch and Narayan, arXiv 2511.01719v1, Conjecture 1. -/
def wishpool_target_prop : Prop := by
  classical
  exact ∀ (V : Type) [Fintype V] (G : SimpleGraph V),
    G.IsBipartite → (∀ v, ¬ G.IsIsolated v) →
    (∃! D : Set V, KochNarayan.isDominating G D ∧
      D.ncard = KochNarayan.dominationNumber G) →
    2 ≤ KochNarayan.dominationNumber G →
    3 * KochNarayan.dominationNumber G ≤ Fintype.card V →
    (G.edgeFinset.card : ℤ) ≤ KochNarayan.bound (Fintype.card V)
      (KochNarayan.dominationNumber G)

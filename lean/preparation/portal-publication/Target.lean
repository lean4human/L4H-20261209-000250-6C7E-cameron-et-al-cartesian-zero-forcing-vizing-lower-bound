import Mathlib.Combinatorics.SimpleGraph.Prod
import Mathlib.Data.Fintype.Prod
import Mathlib.Order.Lattice.Nat

universe u v

/-- A nonempty vertex set that no outside vertex can enter by a first force. -/
def CartesianZeroForcing.IsFort {V : Type u} (G : SimpleGraph V) (F : Finset V) : Prop :=
  F.Nonempty ∧ ∀ x ∉ F, ¬ ∃! y, y ∈ F ∧ G.Adj x y

/-- A zero forcing set meets every fort, by Theorem 1.3 of the source paper. -/
def CartesianZeroForcing.IsZeroForcingSet {V : Type u}
    (G : SimpleGraph V) (S : Finset V) : Prop :=
  ∀ F, CartesianZeroForcing.IsFort G F → ∃ x ∈ F, x ∈ S

/-- The least size of a zero forcing set. The full vertex set is feasible. -/
noncomputable def CartesianZeroForcing.number {V : Type u} [Fintype V]
    (G : SimpleGraph V) : ℕ :=
  sInf {n : ℕ | ∃ S : Finset V, CartesianZeroForcing.IsZeroForcingSet G S ∧ S.card = n}

/-- Cameron, Hogben, Kenter, Mojallal and Schuerger, Conjecture 1.2 in arXiv:2310.17904v3. -/
def wishpool_target_prop : Prop :=
  ∀ (V : Type u) (W : Type v) [Fintype V] [Fintype W]
    (G : SimpleGraph V) (H : SimpleGraph W),
    (∃ x y, G.Adj x y) → (∃ x y, H.Adj x y) →
      CartesianZeroForcing.number G * CartesianZeroForcing.number H + 1 ≤
        CartesianZeroForcing.number (G.boxProd H)

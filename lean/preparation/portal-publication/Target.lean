import Mathlib.Dynamics.SymbolicDynamics.Basic
import Mathlib.Topology.MetricSpace.PiNat
import Mathlib.Topology.Instances.Nat
import Mathlib.Topology.UniformSpace.DiscreteUniformity

open Function SymbolicDynamics.FullShift

/-- Definition 2.1 for forward-time pseudo-orbits. -/
def MeddaughStephens.NeighborhoodShadowing (N : ℕ) {X : Type*} [MetricSpace X]
    (f : X → X) : Prop :=
  ∀ ε > 0, ∃ δ > 0, ∀ z : ℕ → X,
    (∀ i : ℕ, dist (f (z i)) (z (i + 1)) < δ) →
    ∃ A : Finset X, A.Nonempty ∧ A.card ≤ N ∧ Metric.diam (A : Set X) < ε ∧
      ∀ i : ℕ, Metric.infDist (z i) (f^[i] '' (A : Set X)) < ε

/-- The restriction of the left shift by one to a two-sided subshift. -/
def MeddaughStephens.shift {A : Type*} [TopologicalSpace A] (X : Subshift A ℤ)
    (x : X.carrier) : X.carrier :=
  ⟨SymbolicDynamics.FullShift.shift 1 x.1, X.mapsTo 1 x.2⟩

/-- The levels at which strict inclusion is witnessed by a finite-alphabet subshift. -/
def MeddaughStephens.StrictLevel (N : ℕ) : Prop :=
  ∃ k : ℕ,
    letI : MetricSpace (ℤ → ↥(Finset.range k)) := PiCountable.metricSpace
    ∃ X : Subshift (↥(Finset.range k)) ℤ,
      X.carrier.Nonempty ∧ NeighborhoodShadowing (N + 1) (shift X) ∧
        ¬ NeighborhoodShadowing N (shift X)

/-- Question 5.2 with the proposed classification of all adjacent levels. -/
def wishpool_target_prop : Prop :=
  ∀ N : ℕ, 1 ≤ N → MeddaughStephens.StrictLevel N

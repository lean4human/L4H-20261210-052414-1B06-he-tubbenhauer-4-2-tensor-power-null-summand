import Mathlib.FieldTheory.IsAlgClosed.Basic
import Mathlib.LinearAlgebra.TensorPower.Basic
import Mathlib.LinearAlgebra.DirectSum.Finite
import Mathlib.LinearAlgebra.PiTensorProduct.Basis
import Mathlib.LinearAlgebra.PiTensorProduct.Finite
import Mathlib.Analysis.SpecificLimits.Basic

universe u v w

variable {k : Type u} {S : Type v} {W : Type w}
  [Field k] [AddCommGroup W] [Module k W] in
def HeTubbenhauer42.HasNullSummand (a : S → Module.End k W) : Prop :=
  ∃ L U : Submodule k W,
    Module.finrank k L = 1 ∧ IsCompl L U ∧
      (∀ s : S, ∀ x : W, x ∈ L → a s x = 0) ∧
      (∀ s : S, U ∈ (a s).invtSubmodule)

variable {k : Type u} {S : Type v} {W : Type w}
  [Field k] [AddCommGroup W] [Module k W] in
def HeTubbenhauer42.IsIndecomposableSummand (a : S → Module.End k W) (P : Submodule k W) : Prop :=
  P ≠ ⊥ ∧ (∀ s : S, P ∈ (a s).invtSubmodule) ∧
    ∀ Q R : Submodule k W, Q ≤ P → R ≤ P →
      (∀ s : S, Q ∈ (a s).invtSubmodule) →
      (∀ s : S, R ∈ (a s).invtSubmodule) →
      Disjoint Q R → Q ⊔ R = P → Q = ⊥ ∨ R = ⊥

variable {k : Type u} {S : Type v} {W : Type w}
  [Field k] [AddCommGroup W] [Module k W] in
def HeTubbenhauer42.IsSummandCount (a : S → Module.End k W) (b : ℕ) : Prop :=
  ∃ P : Fin b → Submodule k W,
    DirectSum.IsInternal P ∧ ∀ i : Fin b, HeTubbenhauer42.IsIndecomposableSummand a (P i)

variable {k : Type u} {S : Type v} {W : Type w}
  [Field k] [Semigroup S] [AddCommGroup W] [Module k W] in
def HeTubbenhauer42.tensorAction (ρ : S →ₙ* Module.End k W) (n : ℕ) :
    S → Module.End k (TensorPower k n W) :=
  fun s => PiTensorProduct.map (fun _ : Fin n => ρ s)

def wishpool_target_prop : Prop :=
  ∀ (k : Type u) (S : Type v) (V : Type w)
    [Field k] [IsAlgClosed k] [Semigroup S] [Fintype S] [Nonempty S]
    [AddCommGroup V] [Module k V] [FiniteDimensional k V]
    (ρ : S →ₙ* Module.End k V),
    (¬ ∃ e : S, ∀ s : S, e * s = s ∧ s * e = s) →
    (∀ s : S, ¬ IsUnit (ρ s)) →
      (∃ m : ℕ, 1 ≤ m ∧ HeTubbenhauer42.HasNullSummand (HeTubbenhauer42.tensorAction ρ m)) ∧
      (∃ b : ℕ → ℕ, ∀ n : ℕ, HeTubbenhauer42.IsSummandCount (HeTubbenhauer42.tensorAction ρ n) (b n)) ∧
      ∀ b : ℕ → ℕ, (∀ n : ℕ, HeTubbenhauer42.IsSummandCount (HeTubbenhauer42.tensorAction ρ n) (b n)) →
        Filter.Tendsto (fun n : ℕ => (b n : ℝ) / (Module.finrank k V : ℝ) ^ n)
          Filter.atTop (nhds 1)

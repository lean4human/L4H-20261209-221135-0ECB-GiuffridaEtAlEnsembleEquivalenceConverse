import Mathlib

open Filter Topology
open scoped BigOperators

abbrev EnsembleEquivalenceConverse.BinaryMatrix (n : ℕ) := Fin n → Fin n → Bool

open EnsembleEquivalenceConverse

noncomputable def EnsembleEquivalenceConverse.omega {n : ℕ}
    (stat : BinaryMatrix n → ℝ) (c : ℝ) : ℕ := by
  classical
  exact (Finset.univ.filter fun G : BinaryMatrix n => stat G = c).card

noncomputable def EnsembleEquivalenceConverse.pMic {n : ℕ}
    (stat : BinaryMatrix n → ℝ) (c : ℝ) (G : BinaryMatrix n) : ℝ := by
  classical
  exact if stat G = c then 1 / (omega stat c : ℝ) else 0

noncomputable def EnsembleEquivalenceConverse.pCan {n : ℕ}
    (stat : BinaryMatrix n → ℝ) (θ : ℝ) (G : BinaryMatrix n) : ℝ :=
  Real.exp (-θ * stat G) / ∑ H : BinaryMatrix n, Real.exp (-θ * stat H)

def EnsembleEquivalenceConverse.IsMatched {n : ℕ}
    (stat : BinaryMatrix n → ℝ) (θ : ℝ) (G : BinaryMatrix n) : Prop :=
  (∑ H : BinaryMatrix n, pCan stat θ H * stat H) = stat G

noncomputable def EnsembleEquivalenceConverse.klDivergence {n : ℕ}
    (p q : BinaryMatrix n → ℝ) : ℝ :=
  ∑ G : BinaryMatrix n, p G * Real.log (p G / q G)

noncomputable def EnsembleEquivalenceConverse.measureDiv {n : ℕ}
    (stat : BinaryMatrix n → ℝ) (G : BinaryMatrix n) (θ : ℝ) : ℝ :=
  klDivergence (pMic stat (stat G)) (pCan stat θ)

noncomputable def EnsembleEquivalenceConverse.lMic {n : ℕ}
    (stat : BinaryMatrix n → ℝ) (G : BinaryMatrix n) : ℝ :=
  1 / (omega stat (stat G) : ℝ)

noncomputable def EnsembleEquivalenceConverse.lCan {n : ℕ}
    (stat : BinaryMatrix n → ℝ) (G : BinaryMatrix n) : ℝ :=
  ⨆ θ : ℝ, pCan stat θ G

noncomputable def EnsembleEquivalenceConverse.nmlMic {n : ℕ}
    (stat : BinaryMatrix n → ℝ) (G : BinaryMatrix n) : ℝ :=
  lMic stat G / ∑ H : BinaryMatrix n, lMic stat H

noncomputable def EnsembleEquivalenceConverse.nmlCan {n : ℕ}
    (stat : BinaryMatrix n → ℝ) (G : BinaryMatrix n) : ℝ :=
  lCan stat G / ∑ H : BinaryMatrix n, lCan stat H

noncomputable def EnsembleEquivalenceConverse.modelDiv {n : ℕ}
    (stat : BinaryMatrix n → ℝ) : ℝ :=
  klDivergence (nmlMic stat) (nmlCan stat)

/-- The converse of (71) for scalar statistics on binary square matrices. -/
def wishpool_target_prop : Prop :=
  ∀ stat : ∀ n : ℕ, BinaryMatrix n → ℝ,
    Tendsto (fun n : ℕ => modelDiv (stat n) / n) atTop (𝓝 0) →
      ∀ (obs : ∀ n : ℕ, BinaryMatrix n) (θ : ℕ → ℝ),
        (∀ᶠ n in atTop, IsMatched (stat n) (θ n) (obs n)) →
          Tendsto (fun n : ℕ => measureDiv (stat n) (obs n) (θ n) / n) atTop (𝓝 0)

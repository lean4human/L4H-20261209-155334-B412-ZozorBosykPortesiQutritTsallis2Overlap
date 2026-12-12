import Mathlib

open Matrix Complex
open scoped ComplexConjugate ComplexOrder

/-- The three outcome probabilities in the first measurement basis. -/
def qutritProbA (ρ : Matrix (Fin 3) (Fin 3) ℂ) : Fin 3 → ℝ :=
  fun i => (ρ i i).re

/-- The three outcome probabilities after changing to the second measurement basis. -/
noncomputable def qutritProbB (T ρ : Matrix (Fin 3) (Fin 3) ℂ) : Fin 3 → ℝ :=
  fun j => ((T * ρ * Tᴴ) j j).re

/-- The admissibility conditions from the paper's definition of generalized entropy. -/
def qutritAdmissibleEntropy (h φ : ℝ → ℝ) : Prop :=
  Continuous h ∧ ContinuousOn φ (Set.Icc 0 1) ∧ φ 0 = 0 ∧ h (φ 1) = 0 ∧
    ((StrictConcaveOn ℝ (Set.Icc 0 1) φ ∧ StrictMono h) ∨
      (StrictConvexOn ℝ (Set.Icc 0 1) φ ∧ StrictAnti h))

/-- The generalized entropy of a three-outcome probability vector. -/
def qutritEntropy (h φ : ℝ → ℝ) (p : Fin 3 → ℝ) : ℝ :=
  h (φ (p 0) + φ (p 1) + φ (p 2))

/-- The angle function of Equation Nineteen for a single entropy. -/
noncomputable def qutritEntropyD (h φ : ℝ → ℝ) (θ : ℝ) : ℝ :=
  let m : ℝ := ⌊1 / Real.cos θ ^ 2⌋
  h (m * φ (Real.cos θ ^ 2) + φ (1 - m * Real.cos θ ^ 2))

/-- The lower bound of Equation Twenty-Two for the given pair of entropies. -/
noncomputable def qutritOverlapBound (hA φA hB φB : ℝ → ℝ) (c : ℝ) : ℝ :=
  sInf ((fun θ => qutritEntropyD hA φA θ + qutritEntropyD hB φB (Real.arccos c - θ)) ''
    Set.Icc 0 (Real.arccos c))

/-- The proposed extension of Corollary Two to three dimensions. -/
def wishpool_target_prop : Prop :=
  ∀ (hA φA hB φB : ℝ → ℝ),
    qutritAdmissibleEntropy hA φA → qutritAdmissibleEntropy hB φB →
    ∀ c : ℝ, 1 / Real.sqrt 2 < c → c ≤ 1 →
      ∃ T ∈ Matrix.unitaryGroup (Fin 3) ℂ,
        (∀ i j, ‖T i j‖ ≤ c) ∧ (∃ i j, ‖T i j‖ = c) ∧
        ∃ ρ : Matrix (Fin 3) (Fin 3) ℂ, ρ.PosSemidef ∧ ρ.trace = 1 ∧
          qutritEntropy hA φA (qutritProbA ρ) + qutritEntropy hB φB (qutritProbB T ρ) =
            qutritOverlapBound hA φA hB φB c

import Mathlib

open Matrix Complex
open scoped ComplexConjugate ComplexOrder

/-- The three outcome probabilities in the first measurement basis. -/
def qutritProbA (ρ : Matrix (Fin 3) (Fin 3) ℂ) : Fin 3 → ℝ :=
  fun i => (ρ i i).re

/-- The three outcome probabilities after changing to the second measurement basis. -/
noncomputable def qutritProbB (T ρ : Matrix (Fin 3) (Fin 3) ℂ) : Fin 3 → ℝ :=
  fun j => ((T * ρ * Tᴴ) j j).re

/-- Tsallis entropy of order two on three outcomes (Eq. (4)). -/
noncomputable def qutritTsallisTwo (p : Fin 3 → ℝ) : ℝ :=
  1 - (p 0 ^ 2 + p 1 ^ 2 + p 2 ^ 2)

/-- The Tsallis-2 specialization of D from Eq. (19). -/
noncomputable def qutritTsallisTwoD (θ : ℝ) : ℝ :=
  let m : ℝ := ⌊1 / Real.cos θ ^ 2⌋
  1 - (m * (Real.cos θ ^ 2) ^ 2 + (1 - m * Real.cos θ ^ 2) ^ 2)

/-- The common lower bound from Eq. (22) for the Tsallis-2 pair. -/
noncomputable def qutritTsallisTwoOverlapBound (c : ℝ) : ℝ :=
  sInf ((fun θ => qutritTsallisTwoD θ + qutritTsallisTwoD (Real.arccos c - θ)) ''
    Set.Icc 0 (Real.arccos c))

/-- The proposed attainment of the overlap bound for qutrits at every allowed overlap. -/
def wishpool_target_prop : Prop :=
  ∀ c : ℝ, 1 / Real.sqrt 2 < c → c ≤ 1 →
    ∃ T ∈ Matrix.unitaryGroup (Fin 3) ℂ,
      (∀ i j, ‖T i j‖ ≤ c) ∧ (∃ i j, ‖T i j‖ = c) ∧
      ∃ ρ : Matrix (Fin 3) (Fin 3) ℂ, ρ.PosSemidef ∧ ρ.trace = 1 ∧
        qutritTsallisTwo (qutritProbA ρ) + qutritTsallisTwo (qutritProbB T ρ) =
          qutritTsallisTwoOverlapBound c

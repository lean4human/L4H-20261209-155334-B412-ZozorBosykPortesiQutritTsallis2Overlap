-- trureturing-ref: 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5
import Target
import D5.S3.Quantum.Information.QutritOverlapBoundNonOptimality

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro h
  have hTsallis : qutritAdmissibleEntropy (fun x => 1 - x) (fun x => x ^ 2) := by
    refine ⟨continuous_const.sub continuous_id, (continuous_id.pow 2).continuousOn,
      by norm_num, by norm_num, Or.inr ⟨⟨convex_Icc 0 1, ?_⟩, ?_⟩⟩
    · intro x _ y _ hxy a b ha hb hab
      have hsq : 0 < (x - y) ^ 2 := sq_pos_of_ne_zero (sub_ne_zero.mpr hxy)
      have hpos := mul_pos (mul_pos ha hb) hsq
      change (a * x + b * y) ^ 2 < a * x ^ 2 + b * y ^ 2
      calc
        (a * x + b * y) ^ 2 =
            (a + b) * (a * x ^ 2 + b * y ^ 2) - a * b * (x - y) ^ 2 := by ring
        _ < a * x ^ 2 + b * y ^ 2 := by
          rw [hab, one_mul]
          linarith
    · intro x y hxy
      change 1 - y < 1 - x
      linarith
  have hAttain := h _ _ _ _ hTsallis hTsallis
  change D5.S3.Quantum.Information.QutritOverlapBoundNonOptimality.claim at hAttain
  exact D5.S3.Quantum.Information.QutritOverlapBoundNonOptimality.result hAttain

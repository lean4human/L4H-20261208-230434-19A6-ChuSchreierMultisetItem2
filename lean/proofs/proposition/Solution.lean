-- trureturing-ref: 28ebd83de70cc263bb273b1f5140cffafc25301c
import Target
import D5.S1.Recurrence.SchreierMultisets.ChuSchreierMultisetProblemTwo

open D5.S1.Recurrence.SchreierMultisets.ChuSchreierMultisetProblemTwo

private theorem chuSchreierItemTwoCount_eq_family_card (n : ℕ) :
    chuSchreierItemTwoCount n = (family 2 1 3 n).card := by
  unfold chuSchreierItemTwoCount family
  rw [show chuSchreierItemTwoGround n = ground 2 n from rfl]
  simp only [one_mul]

theorem wishpool_solution : wishpool_target_prop := by
  refine ⟨by decide +kernel, by decide +kernel, by decide +kernel, by decide +kernel,
    by decide +kernel, ?_⟩
  intro n hn
  simp only [chuSchreierItemTwoCount_eq_family_card]
  exact item2_positive n hn

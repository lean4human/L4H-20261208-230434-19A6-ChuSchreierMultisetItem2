import Mathlib.Data.Multiset.Interval

/-- Two copies of each positive integer less than `n`, and one copy of `n`. -/
def chuSchreierItemTwoGround (n : ℕ) : Multiset ℕ :=
  ((Finset.Icc 1 (n - 1)).val.bind fun i => Multiset.replicate 2 i) + {n}

/-- Count distinct submultisets that contain `n` and satisfy `|F| ≤ 3 * min F`. -/
def chuSchreierItemTwoCount (n : ℕ) : ℤ :=
  ((chuSchreierItemTwoGround n).powerset.toFinset.filter fun F =>
    ∃ h : n ∈ F, F.card ≤ 3 * F.toFinset.min' ⟨n, Multiset.mem_toFinset.2 h⟩).card

def wishpool_target_prop : Prop :=
  chuSchreierItemTwoCount 1 = 1 ∧
  chuSchreierItemTwoCount 2 = 3 ∧
  chuSchreierItemTwoCount 3 = 6 ∧
  chuSchreierItemTwoCount 4 = 13 ∧
  chuSchreierItemTwoCount 5 = 31 ∧
  ∀ n : ℕ, 6 ≤ n →
    chuSchreierItemTwoCount n =
      3 * chuSchreierItemTwoCount (n - 1) - 3 * chuSchreierItemTwoCount (n - 2) +
      4 * chuSchreierItemTwoCount (n - 3) - 2 * chuSchreierItemTwoCount (n - 4) +
      chuSchreierItemTwoCount (n - 5)

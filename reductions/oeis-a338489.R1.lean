import OMAStatements.S_oeis_a338489

/-!
# Triangular factorials: the large-`n` case and the six small ones

`oma/oeis-a338489` asks that `n! = k (k + 1) / 2` has a solution exactly for `n = 0, 1, 3, 5`.

This reduction splits the statement into the part that carries all the number theory and a
finite check:

* `H1` — for every `n ≥ 6` there is no triangular `n!`.  This is where a proof would need a
  genuine argument (for instance on the prime power decomposition of `2 * n!` into the two
  coprime factors `k` and `k + 1`).
* `H2` — the six values `0!, 1!, …, 5!` checked one by one: the four witnesses `k = 1, 1, 3, 15`
  and the two non-values `2! = 2`, `4! = 24`.

Nothing else is needed: once `H1` is available the classification follows by a case split at
`n < 6`, and `H2` closes both directions there.
-/

namespace OMA.R_oeis_a338489_R1

/-- No factorial from `6!` on is triangular. -/
def H1 : Prop := ∀ n k : ℕ, 6 ≤ n → n.factorial ≠ k * (k + 1) / 2

/-- The six factorials below `6!`: four are triangular, two are not. -/
def H2 : Prop :=
  (∃ k : ℕ, Nat.factorial 0 = k * (k + 1) / 2) ∧
  (∃ k : ℕ, Nat.factorial 1 = k * (k + 1) / 2) ∧
  (¬ ∃ k : ℕ, Nat.factorial 2 = k * (k + 1) / 2) ∧
  (∃ k : ℕ, Nat.factorial 3 = k * (k + 1) / 2) ∧
  (¬ ∃ k : ℕ, Nat.factorial 4 = k * (k + 1) / 2) ∧
  (∃ k : ℕ, Nat.factorial 5 = k * (k + 1) / 2)

theorem main : H1 → H2 → type_of% @OMA.S_oeis_a338489.main := by
  intro h1 h2 n
  obtain ⟨h0, h1f, h2f, h3f, h4f, h5f⟩ := h2
  constructor
  · rintro ⟨k, hk⟩
    by_cases hn : 6 ≤ n
    · exact absurd hk (h1 n k hn)
    · interval_cases n
      · exact Or.inl rfl
      · exact Or.inr (Or.inl rfl)
      · exact absurd ⟨k, hk⟩ h2f
      · exact Or.inr (Or.inr (Or.inl rfl))
      · exact absurd ⟨k, hk⟩ h4f
      · exact Or.inr (Or.inr (Or.inr rfl))
  · intro hn
    rcases hn with rfl | rfl | rfl | rfl
    · exact h0
    · exact h1f
    · exact h3f
    · exact h5f

end OMA.R_oeis_a338489_R1

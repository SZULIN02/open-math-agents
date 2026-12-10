import OMAReductions.R_oeis_a053599_R1
import Mathlib

theorem OMA.solution : OMA.R_oeis_a053599_R1.H1 := by
  unfold OMA.R_oeis_a053599_R1.H1
  unfold OMA.S_oeis_a053599.b OMA.S_oeis_a053599.bset
  have h : (Finset.Icc 1 0 : Finset ℕ) = ∅ := by simp
  rw [h]
  simp [OMA.S_oeis_a053599.raised]

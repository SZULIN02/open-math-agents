import OMAReductions.R_oeis_a053599_R1
import Mathlib

theorem OMA.solution : OMA.R_oeis_a053599_R1.H2 := by
  unfold OMA.R_oeis_a053599_R1.H2
  unfold OMA.S_oeis_a053599.b OMA.S_oeis_a053599.bset
  simp [OMA.S_oeis_a053599.raised]

import OMAReductions.R_oeis_a290198_R1
import Mathlib

theorem OMA.solution : OMA.R_oeis_a290198_R1.H1 := by
  intro n hn
  interval_cases n <;> decide

-- trureturing-ref: 5c944556f920f3b2806b458e82866ad0544e7b5b
import Target
import D5.S1.Recurrence.Parity.DyadicPowerRowClosedForm

open D5.S1.Digit.DyadicRowPolynomialRecurrence (D R R_zero T wt)
open D5.S1.Recurrence.Parity.DyadicPowerRowClosedForm
  (KurkovRowRecurrence b kurkovSum not_kurkovRowRecurrence)

private theorem a329369Row_eq_upstream (n : Nat) : a329369Row n = R n := by
  induction n using Nat.strong_induction_on with
  | h n ih =>
    by_cases hzero : n = 0
    · subst n
      rw [a329369Row, R_zero] <;> simp
    · have hhalf := ih (n / 2) (Nat.div_lt_self (Nat.pos_of_ne_zero hzero) (by decide))
      rw [a329369Row, R] <;>
        simp only [dif_neg hzero, hhalf, a329369Difference, D]

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro printed
  unfold wishpool_target_prop at printed
  apply not_kurkovRowRecurrence
  unfold KurkovRowRecurrence
  intro n m q
  simpa only [a329369Term, a329369Coefficient, a329369Weight, a329369Row_eq_upstream,
    b, T, wt, kurkovSum] using printed n m q

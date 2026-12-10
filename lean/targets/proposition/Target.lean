import Mathlib

open Polynomial
open scoped BigOperators

-- Row definitions adapted from Trureturing's DyadicRowPolynomialRecurrence.lean.
noncomputable def a329369Difference (P : Polynomial Int) : Polynomial Int :=
  X * (P.comp (X + 1) - P)

noncomputable def a329369Row (n : Nat) : Polynomial Int :=
  if h : n = 0 then X
  else if n % 2 = 0 then a329369Difference (a329369Row (n / 2))
  else X * a329369Row (n / 2)
termination_by n
decreasing_by all_goals exact Nat.div_lt_self (Nat.pos_of_ne_zero h) (by decide)

def a329369Weight (n : Nat) : Nat := (Nat.digits 2 n).sum

noncomputable def a329369Coefficient (n i : Nat) : Int :=
  (a329369Row n).coeff i

noncomputable def a329369Term (n : Nat) : Int := (a329369Row n).eval 1

def wishpool_target_prop : Prop :=
  ∀ n m q : Nat,
    a329369Term (2 ^ m * n + q) =
      ∑ i ∈ Finset.Icc (1 + padicValNat 2 (n + 1)) (a329369Weight n + 1),
        a329369Coefficient n i * a329369Term (2 ^ m * (2 ^ (i - 1) - 1) + q)

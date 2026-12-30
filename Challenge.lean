module

public import Mathlib

@[expose] public section

/-!
# OEIS A113010: fixed points of length raised to digit sum

a(n) = (number of decimal digits of n)^(digit sum of n). The OEIS entry asks for the fixed
points a(n) = n (besides 1 and 32). The statements below settle all lengths below 10 and
reduce the question for lengths d >= 10 to a finite check.
-/

namespace OeisA113010

-- Definition from FormalConjectures/OEIS/113010.lean.
def a (n : ℕ) : ℕ :=
  ((10).digits n).length ^ (List.sum ((10).digits n))

def candidateExponent (d : ℕ) : ℕ := Nat.log d (10 ^ d - 1)

theorem fixed_iff_candidate {d n : ℕ} (hd : 10 ≤ d)
    (hlen : (Nat.digits 10 n).length = d) :
    a n = n ↔ n = d ^ candidateExponent d ∧
      (Nat.digits 10 n).sum = candidateExponent d := by
  sorry

theorem unique_at_length {d m n : ℕ} (hd : 10 ≤ d)
    (hm : (Nat.digits 10 m).length = d) (hn : (Nat.digits 10 n).length = d)
    (hfm : a m = m) (hfn : a n = n) : m = n := by
  sorry

theorem small_length {n : ℕ} (hlen : (Nat.digits 10 n).length < 10)
    (hfix : a n = n) : n = 1 ∨ n = 32 := by
  sorry

theorem question_iff_lengths :
    (∃ n : ℕ, a n = n ∧ n ≠ 1 ∧ n ≠ 32) ↔
      ∃ d : ℕ, 10 ≤ d ∧
        (Nat.digits 10 (d ^ candidateExponent d)).length = d ∧
        (Nat.digits 10 (d ^ candidateExponent d)).sum = candidateExponent d := by
  sorry

end OeisA113010

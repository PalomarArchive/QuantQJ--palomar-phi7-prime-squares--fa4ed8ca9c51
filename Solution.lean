module

public import Mathlib
public import CandidateUnconditional

/-!
# Large prime-square divisors of the seventh cyclotomic polynomial

Let Φ₇(x) = x⁶ + x⁵ + x⁴ + x³ + x² + x + 1 be the seventh cyclotomic polynomial. For a natural
number H let T(H) be the number of pairs (x, p) of natural numbers with

  H < x ≤ 2H,   p prime,   p > H^(5/2 - 1/100000),   p² ∣ Φ₇(x).

The theorem `Phi7PrimeSquares.large_prime_square_divisors` states that there are a real constant
C > 0 and a natural number H₀ with

  T(H) ≤ C · H^(1 - 1/20000)   for every natural number H ≥ H₀.

This is Theorem 1.1 of James Campbell Ross Stuart Kerr, *Large Prime-Square Divisors of the
Seventh Cyclotomic Polynomial: A proof with a Lean-checked counting chain* (Zenodo, 2026,
doi:10.5281/zenodo.24875142), where the count is written T(H). The paper states the theorem with
H₀ ≥ 8; that restriction is not part of the statement here and can be had by enlarging H₀.

In Lean, T(H) is `largePrimeCount H`: the sum over the integers x of the interval `Finset.Ioc H (2 * H)`
(that is, H < x ≤ 2H) of the number of elements of `largePrimes H x`, the set of primes p with
p > H^(5/2 - 1/100000) and p² ∣ Φ₇(x). The exponents are real numbers and the powers of H are
`Real.rpow`. Since Φ₇(x) ≥ 1, the primes p with p² ∣ Φ₇(x) are divisors of Φ₇(x), so `largePrimes H x`
is defined as a subset of the finite set `(phiSeven x).divisors`.

This file is `Challenge.lean` with the proof filled in. The proof is
`CandidateUnconditional.candidatePowerSaving` of the module `CandidateUnconditional`, a proof of
the proposition `CandidateTarget.CandidatePowerSaving` (module `CandidateTarget`), which is stated
for definitions with the same bodies in the namespace `CandidateTarget`.
-/

@[expose] public section

namespace Phi7PrimeSquares

/-- Φ₇(x) = 1 + x + x² + x³ + x⁴ + x⁵ + x⁶ for a natural number x: the value at x of the seventh
cyclotomic polynomial (Mathlib's `Polynomial.cyclotomic 7 ℤ`). -/
def phiSeven (x : ℕ) : ℕ := ∑ i ∈ Finset.range 7, x ^ i

/-- The set of primes p with p > H^(5/2 - 1/100000) and p² ∣ Φ₇(x). It is taken inside the finite
set of divisors of Φ₇(x); this loses nothing, because Φ₇(x) ≠ 0 and p ∣ p². The power of H is a
real power (`Real.rpow`) with the real exponent 5/2 - 1/100000. -/
noncomputable def largePrimes (H x : ℕ) : Finset ℕ := by
  classical
  exact (phiSeven x).divisors.filter fun p =>
    Nat.Prime p ∧ (H : ℝ) ^ (5 / 2 - 1 / 100000 : ℝ) < (p : ℝ) ∧ p ^ 2 ∣ phiSeven x

/-- T(H): the number of pairs (x, p) with H < x ≤ 2H, p prime, p > H^(5/2 - 1/100000) and
p² ∣ Φ₇(x). -/
noncomputable def largePrimeCount (H : ℕ) : ℕ :=
  ∑ x ∈ Finset.Ioc H (2 * H), (largePrimes H x).card

/-- **Theorem 1.1 of the paper** (doi:10.5281/zenodo.24875142). There are a real number C > 0 and a
natural number H₀ such that, for every natural number H ≥ H₀, the number T(H) of pairs (x, p) with
H < x ≤ 2H, p prime, p > H^(5/2 - 1/100000) and p² ∣ Φ₇(x) satisfies T(H) ≤ C · H^(1 - 1/20000).
The exponent 1 - 1/20000 is a real number and the power is `Real.rpow`. The constants C and H₀ are
not made explicit. -/
theorem large_prime_square_divisors :
    ∃ C : ℝ, 0 < C ∧ ∃ H₀ : ℕ, ∀ H : ℕ, H₀ ≤ H →
      (largePrimeCount H : ℝ) ≤ C * (H : ℝ) ^ (1 - 1 / 20000 : ℝ) := by
  exact CandidateUnconditional.candidatePowerSaving

end Phi7PrimeSquares

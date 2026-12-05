module

public import Mathlib

/-!
# Statements

The claims of this repository, isolated from their proofs. This file imports only Mathlib and
contains no proofs. `Verify.lean` proves each `Prop` below from the proof modules, proves
`Statements.PowerSaving` also from `Solution.lean`, and prints the axioms used.

"Paper" means James Campbell Ross Stuart Kerr, *Large Prime-Square Divisors of the Seventh
Cyclotomic Polynomial: A proof with a Lean-checked counting chain*, Zenodo, 2026,
doi:10.5281/zenodo.24875142.
-/

@[expose] public section

namespace Statements

/-- Φ₇(x) = 1 + x + … + x⁶ for a natural number x.
(Proof module `CandidateTarget`, `CandidateTarget.phiSeven`.) -/
def phiSeven (x : ℕ) : ℕ := ∑ i ∈ Finset.range 7, x ^ i

/-- The primes p > H^(5/2 - 1/100000) with p² ∣ Φ₇(x), as a subset of the divisors of Φ₇(x).
(Proof module `CandidateTarget`, `CandidateTarget.largePrimes`.) -/
noncomputable def largePrimes (H x : ℕ) : Finset ℕ := by
  classical
  exact (phiSeven x).divisors.filter fun p =>
    Nat.Prime p ∧ (H : ℝ) ^ (5 / 2 - 1 / 100000 : ℝ) < (p : ℝ) ∧ p ^ 2 ∣ phiSeven x

/-- T(H): the number of pairs (x, p) with H < x ≤ 2H, p prime, p > H^(5/2 - 1/100000),
p² ∣ Φ₇(x). (Proof module `CandidateTarget`, `CandidateTarget.largePrimeCount`.) -/
noncomputable def largePrimeCount (H : ℕ) : ℕ :=
  ∑ x ∈ Finset.Ioc H (2 * H), (largePrimes H x).card

/-- Paper, Theorem 1.1: there are C > 0 and H₀ with T(H) ≤ C · H^(1 - 1/20000) for all natural
H ≥ H₀. Source repository: `PROOF_SCOPE.md`, "Formal endpoint"; proof:
`lean-additions/CandidateUnconditional.lean`, `CandidateUnconditional.candidatePowerSaving`, a
proof of `CandidateTarget.CandidatePowerSaving` (`phi7-lean-artifact/CandidateTarget.lean`,
lines 43-45). -/
def PowerSaving : Prop :=
  ∃ C : ℝ, 0 < C ∧ ∃ H₀ : ℕ, ∀ H : ℕ, H₀ ≤ H →
    (largePrimeCount H : ℝ) ≤ C * (H : ℝ) ^ (1 - 1 / 20000 : ℝ)

/-- Meaning of `phiSeven`: its value at x is the value at x of Mathlib's seventh cyclotomic
polynomial over ℤ. Proof: `phi7-lean-artifact/CandidateTarget.lean`,
`CandidateTarget.phiSeven_eq_cyclotomic_eval`. -/
def PhiSevenEqCyclotomicEval : Prop :=
  ∀ x : ℕ, (phiSeven x : ℤ) = (Polynomial.cyclotomic 7 ℤ).eval (x : ℤ)

/-- Meaning of `largePrimes`: p belongs to `largePrimes H x` if and only if p is prime,
p > H^(5/2 - 1/100000) and p² ∣ Φ₇(x). Proof: `phi7-lean-artifact/CandidateTarget.lean`,
`CandidateTarget.mem_largePrimes`. -/
def MemLargePrimes : Prop :=
  ∀ H x p : ℕ, p ∈ largePrimes H x ↔
    Nat.Prime p ∧ (H : ℝ) ^ (5 / 2 - 1 / 100000 : ℝ) < (p : ℝ) ∧ p ^ 2 ∣ phiSeven x

end Statements

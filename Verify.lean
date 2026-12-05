module

public import Statements
public import Solution
public import CandidateUnconditional

/-!
# Verify

Proves the statements of `Statements.lean` from the proof modules and from `Solution.lean`, proves
that the definitions of `Statements.lean` are those used there, and prints the axioms.
-/

@[expose] public section

namespace Verify

/-! ## Bridges: `Statements` and the proof modules (namespace `CandidateTarget`) -/

theorem phiSeven_eq : Statements.phiSeven = CandidateTarget.phiSeven := rfl

theorem largePrimes_eq : Statements.largePrimes = CandidateTarget.largePrimes := rfl

theorem largePrimeCount_eq : Statements.largePrimeCount = CandidateTarget.largePrimeCount := rfl

theorem powerSaving_eq : Statements.PowerSaving = CandidateTarget.CandidatePowerSaving := rfl

/-! ## Bridges: `Statements` and `Solution` (namespace `Phi7PrimeSquares`) -/

theorem solution_phiSeven_eq : Statements.phiSeven = Phi7PrimeSquares.phiSeven := rfl

theorem solution_largePrimes_eq : Statements.largePrimes = Phi7PrimeSquares.largePrimes := rfl

theorem solution_largePrimeCount_eq :
    Statements.largePrimeCount = Phi7PrimeSquares.largePrimeCount := rfl

/-! ## The statements -/

theorem powerSaving : Statements.PowerSaving :=
  CandidateUnconditional.candidatePowerSaving

/-- The theorem of `Solution.lean` has the type recorded in `Statements.lean`. -/
theorem solution_powerSaving : Statements.PowerSaving :=
  Phi7PrimeSquares.large_prime_square_divisors

theorem phiSevenEqCyclotomicEval : Statements.PhiSevenEqCyclotomicEval :=
  CandidateTarget.phiSeven_eq_cyclotomic_eval

theorem memLargePrimes : Statements.MemLargePrimes :=
  CandidateTarget.mem_largePrimes

end Verify

#print axioms Verify.powerSaving
#print axioms Verify.solution_powerSaving
#print axioms Verify.phiSevenEqCyclotomicEval
#print axioms Verify.memLargePrimes
#print axioms Phi7PrimeSquares.large_prime_square_divisors

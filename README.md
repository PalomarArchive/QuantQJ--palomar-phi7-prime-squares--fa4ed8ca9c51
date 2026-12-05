# Large prime-square divisors of the seventh cyclotomic polynomial

Lean 4 / Mathlib proof of a power-saving bound for the number of large primes whose square divides
a value of Φ₇(x) = x⁶ + x⁵ + x⁴ + x³ + x² + x + 1.

For a natural number H let

    T(H) = #{ (x, p) : H < x ≤ 2H, p prime, p > H^(5/2 − 1/100000), p² ∣ Φ₇(x) }.

**Theorem** (`Phi7PrimeSquares.large_prime_square_divisors`). There are a constant C > 0 and H₀
such that T(H) ≤ C · H^(1 − 1/20000) for every natural number H ≥ H₀.

The theorem has no hypotheses. It is Theorem 1.1 of James Campbell Ross Stuart Kerr, *Large
Prime-Square Divisors of the Seventh Cyclotomic Polynomial: A proof with a Lean-checked counting
chain*, Zenodo, 2026, [doi:10.5281/zenodo.24875142](https://doi.org/10.5281/zenodo.24875142), which
gives the same proof in ordinary mathematical form. The paper is not refereed.

The constants C and H₀ are not computed. Other exponents, other thresholds for p and other
polynomials are not addressed.

## Files

- `Challenge.lean`: the definitions and the statement, with `sorry` in place of the proof. Imports only Mathlib.
- `Solution.lean`: the same text with the proof, which is `CandidateUnconditional.candidatePowerSaving`.
- `CandidateUnconditional.lean` and 94 further modules `Candidate*.lean`: the proof, ported to Lean's
  module system from the directories `phi7-lean-artifact` and `lean-additions` of
  [QuantQJ/phi7-prime-squares](https://github.com/QuantQJ/phi7-prime-squares/tree/b19bc7ee3bcc5e8b5857600cfb4298425ff7be1b)
  (release v0.3.0) with no change to statements or proofs (`PORTING.md`).
- `Statements.lean`: the claim as a `Prop`, importing only Mathlib, with no proofs; also the two
  statements that fix the meaning of the definitions (Φ₇ is Mathlib's `Polynomial.cyclotomic 7 ℤ`;
  membership in the set of counted primes).
- `Verify.lean`: proves the statements of `Statements.lean` from the proof modules and from
  `Solution.lean`, and prints the axioms.
- `comparator.json`, `formalization.yaml`: Palomar registry metadata. `formalization.yaml` lists the
  differences between the Lean statement and the wording of the paper (`fidelity.divergences`).
- `verification/`: record of the local build and checks.

## Outline of the proof

The paper has the full argument. Let ζ be a primitive seventh root of unity. From a counted pair
(x, p) the proof derives a factorization x − ζ = αβ² with α, β in ℤ[ζ] and bounds on the sizes of
both. The pairs are then sorted by a chart (one of 36) and by α. The number of labels (chart, α)
that occur is bounded through occupied boxes and admissible centers, independent auxiliary forms
of degree 19, a uniform eliminant of bounded degree, and radial and cone estimates. For a fixed α
at most one x in (H, 2H] has such a factorization
(`CandidateFixedAlphaUniqueness.fixed_alpha_unique`). `CandidateCompletedAssembly` and
`CandidateUnconditional` put the counts together.

## Building

Lean 4.35.0 (`lean-toolchain`), Mathlib v4.35.0 (`lake-manifest.json`, revision
56a005855ea17e0b0958f73ec801ae140b0a1679); no other dependency.

    lake exe cache get
    lake build

Axioms of `Phi7PrimeSquares.large_prime_square_divisors`: `propext`, `Classical.choice`, `Quot.sound`.

## How this was made

The Lean proof was written by AI coding agents directed by the author, James Campbell Ross Stuart Kerr, and compiled
locally. Neither the paper nor the Lean statement has been reviewed by a third party.

## Licence

Apache-2.0 (`LICENSE`).

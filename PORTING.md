# Port to Lean's module system

Source: https://github.com/QuantQJ/phi7-prime-squares at commit
`b19bc7ee3bcc5e8b5857600cfb4298425ff7be1b` (release v0.3.0), directories `phi7-lean-artifact` and
`lean-additions`, Lean `v4.35.0`, Mathlib `v4.35.0` (revision
`56a005855ea17e0b0958f73ec801ae140b0a1679`). Lean and Mathlib versions are unchanged here.

## What was copied

The 95 files below (9886 lines), which are `lean-additions/CandidateUnconditional.lean` and every
project file it imports, directly or through other files. Each is placed at the root of this
repository under its own name, because the source files import each other by bare module name
(`import CandidateTarget`). The Lean files of the source repository that are not in this import
closure are not included.

| Source file | Lines in source | File here |
|---|---|---|
| `lean-additions/CandidateActualPairData.lean` | 81 | `CandidateActualPairData.lean` |
| `lean-additions/CandidateArithmeticBlock.lean` | 45 | `CandidateArithmeticBlock.lean` |
| `lean-additions/CandidateArithmeticRadial.lean` | 135 | `CandidateArithmeticRadial.lean` |
| `lean-additions/CandidateArithmeticSize.lean` | 365 | `CandidateArithmeticSize.lean` |
| `phi7-lean-artifact/CandidateAuxiliaries.lean` | 66 | `CandidateAuxiliaries.lean` |
| `phi7-lean-artifact/CandidateBalancedCoefficients.lean` | 86 | `CandidateBalancedCoefficients.lean` |
| `phi7-lean-artifact/CandidateBalancedNormRegion.lean` | 95 | `CandidateBalancedNormRegion.lean` |
| `lean-additions/CandidateBoxAssignment.lean` | 73 | `CandidateBoxAssignment.lean` |
| `lean-additions/CandidateBoxAuxiliaries.lean` | 66 | `CandidateBoxAuxiliaries.lean` |
| `lean-additions/CandidateBoxConeCount.lean` | 60 | `CandidateBoxConeCount.lean` |
| `lean-additions/CandidateBoxEliminantCount.lean` | 63 | `CandidateBoxEliminantCount.lean` |
| `phi7-lean-artifact/CandidateChartArithmeticCoordinates.lean` | 41 | `CandidateChartArithmeticCoordinates.lean` |
| `phi7-lean-artifact/CandidateChartCenterTransfer.lean` | 97 | `CandidateChartCenterTransfer.lean` |
| `lean-additions/CandidateChartConeGeometry.lean` | 93 | `CandidateChartConeGeometry.lean` |
| `phi7-lean-artifact/CandidateChartUniformSize.lean` | 87 | `CandidateChartUniformSize.lean` |
| `phi7-lean-artifact/CandidateCoefficientDenominators.lean` | 102 | `CandidateCoefficientDenominators.lean` |
| `phi7-lean-artifact/CandidateCompactCoefficientDeterminant.lean` | 99 | `CandidateCompactCoefficientDeterminant.lean` |
| `phi7-lean-artifact/CandidateCompactDenominator.lean` | 70 | `CandidateCompactDenominator.lean` |
| `phi7-lean-artifact/CandidateCompactPolynomialDeterminant.lean` | 53 | `CandidateCompactPolynomialDeterminant.lean` |
| `phi7-lean-artifact/CandidateCompactRationalDeterminant.lean` | 48 | `CandidateCompactRationalDeterminant.lean` |
| `phi7-lean-artifact/CandidateCompactRationalSelections.lean` | 48 | `CandidateCompactRationalSelections.lean` |
| `lean-additions/CandidateCompletedAssembly.lean` | 112 | `CandidateCompletedAssembly.lean` |
| `phi7-lean-artifact/CandidateCone.lean` | 99 | `CandidateCone.lean` |
| `lean-additions/CandidateConjugateEquations.lean` | 83 | `CandidateConjugateEquations.lean` |
| `lean-additions/CandidateConstructBlock.lean` | 151 | `CandidateConstructBlock.lean` |
| `lean-additions/CandidateCountingChartPoint.lean` | 53 | `CandidateCountingChartPoint.lean` |
| `phi7-lean-artifact/CandidateCyclotomicArithmeticChartBridge.lean` | 100 | `CandidateCyclotomicArithmeticChartBridge.lean` |
| `phi7-lean-artifact/CandidateCyclotomicArithmeticDeterminant.lean` | 73 | `CandidateCyclotomicArithmeticDeterminant.lean` |
| `phi7-lean-artifact/CandidateCyclotomicArithmeticPoint.lean` | 68 | `CandidateCyclotomicArithmeticPoint.lean` |
| `phi7-lean-artifact/CandidateCyclotomicBalancedFactorization.lean` | 37 | `CandidateCyclotomicBalancedFactorization.lean` |
| `phi7-lean-artifact/CandidateCyclotomicChartEvaluation.lean` | 77 | `CandidateCyclotomicChartEvaluation.lean` |
| `phi7-lean-artifact/CandidateCyclotomicChartFormulas.lean` | 155 | `CandidateCyclotomicChartFormulas.lean` |
| `phi7-lean-artifact/CandidateCyclotomicChartInstantiation.lean` | 131 | `CandidateCyclotomicChartInstantiation.lean` |
| `phi7-lean-artifact/CandidateCyclotomicFieldReduction.lean` | 57 | `CandidateCyclotomicFieldReduction.lean` |
| `phi7-lean-artifact/CandidateCyclotomicFieldStructure.lean` | 61 | `CandidateCyclotomicFieldStructure.lean` |
| `phi7-lean-artifact/CandidateCyclotomicFreyFactorization.lean` | 64 | `CandidateCyclotomicFreyFactorization.lean` |
| `lean-additions/CandidateCyclotomicHeightCount.lean` | 41 | `CandidateCyclotomicHeightCount.lean` |
| `phi7-lean-artifact/CandidateCyclotomicIdealGenerator.lean` | 69 | `CandidateCyclotomicIdealGenerator.lean` |
| `phi7-lean-artifact/CandidateCyclotomicNormalizedReduction.lean` | 54 | `CandidateCyclotomicNormalizedReduction.lean` |
| `phi7-lean-artifact/CandidateCyclotomicPowerBasis.lean` | 73 | `CandidateCyclotomicPowerBasis.lean` |
| `phi7-lean-artifact/CandidateCyclotomicPrimeIdeal.lean` | 98 | `CandidateCyclotomicPrimeIdeal.lean` |
| `phi7-lean-artifact/CandidateCyclotomicSevenPID.lean` | 93 | `CandidateCyclotomicSevenPID.lean` |
| `phi7-lean-artifact/CandidateCyclotomicSquareDivisibility.lean` | 103 | `CandidateCyclotomicSquareDivisibility.lean` |
| `phi7-lean-artifact/CandidateCyclotomicUniformCharts.lean` | 64 | `CandidateCyclotomicUniformCharts.lean` |
| `phi7-lean-artifact/CandidateDenominator.lean` | 49 | `CandidateDenominator.lean` |
| `phi7-lean-artifact/CandidateDimension.lean` | 144 | `CandidateDimension.lean` |
| `lean-additions/CandidateEliminantNonvanishing.lean` | 182 | `CandidateEliminantNonvanishing.lean` |
| `lean-additions/CandidateEliminantPolynomial.lean` | 158 | `CandidateEliminantPolynomial.lean` |
| `lean-additions/CandidateEliminationDeterminant.lean` | 131 | `CandidateEliminationDeterminant.lean` |
| `phi7-lean-artifact/CandidateEmbeddingCoefficientBound.lean` | 48 | `CandidateEmbeddingCoefficientBound.lean` |
| `phi7-lean-artifact/CandidateEvaluation.lean` | 55 | `CandidateEvaluation.lean` |
| `lean-additions/CandidateFinalAssembly.lean` | 79 | `CandidateFinalAssembly.lean` |
| `lean-additions/CandidateFixedAlphaUniqueness.lean` | 291 | `CandidateFixedAlphaUniqueness.lean` |
| `phi7-lean-artifact/CandidateFixedSupportEvaluation.lean` | 52 | `CandidateFixedSupportEvaluation.lean` |
| `lean-additions/CandidateGenericEliminant.lean` | 223 | `CandidateGenericEliminant.lean` |
| `phi7-lean-artifact/CandidateGrid.lean` | 98 | `CandidateGrid.lean` |
| `phi7-lean-artifact/CandidateHomogeneous.lean` | 184 | `CandidateHomogeneous.lean` |
| `phi7-lean-artifact/CandidateHomogeneousGrid.lean` | 37 | `CandidateHomogeneousGrid.lean` |
| `phi7-lean-artifact/CandidateHomogeneousRationalColumns.lean` | 78 | `CandidateHomogeneousRationalColumns.lean` |
| `lean-additions/CandidateIndexSixteenDegree.lean` | 150 | `CandidateIndexSixteenDegree.lean` |
| `lean-additions/CandidateIndexSixteenExtension.lean` | 100 | `CandidateIndexSixteenExtension.lean` |
| `lean-additions/CandidateIndexSixteenValuation.lean` | 274 | `CandidateIndexSixteenValuation.lean` |
| `lean-additions/CandidateIntegerConeCount.lean` | 138 | `CandidateIntegerConeCount.lean` |
| `lean-additions/CandidateLeadingChart.lean` | 33 | `CandidateLeadingChart.lean` |
| `lean-additions/CandidateLexValuation.lean` | 172 | `CandidateLexValuation.lean` |
| `lean-additions/CandidateMinorVanishing.lean` | 265 | `CandidateMinorVanishing.lean` |
| `phi7-lean-artifact/CandidateMinors.lean` | 107 | `CandidateMinors.lean` |
| `lean-additions/CandidateNormBezout.lean` | 253 | `CandidateNormBezout.lean` |
| `lean-additions/CandidateNormMatrix.lean` | 252 | `CandidateNormMatrix.lean` |
| `phi7-lean-artifact/CandidateNormalization.lean` | 57 | `CandidateNormalization.lean` |
| `lean-additions/CandidateOccupiedBoxRows.lean` | 94 | `CandidateOccupiedBoxRows.lean` |
| `lean-additions/CandidateOccupiedBoxes.lean` | 88 | `CandidateOccupiedBoxes.lean` |
| `lean-additions/CandidatePermutedConeCount.lean` | 47 | `CandidatePermutedConeCount.lean` |
| `phi7-lean-artifact/CandidatePolynomialTranslation.lean` | 101 | `CandidatePolynomialTranslation.lean` |
| `phi7-lean-artifact/CandidatePowerBasisMatrix.lean` | 98 | `CandidatePowerBasisMatrix.lean` |
| `phi7-lean-artifact/CandidatePrimeSquareChartReduction.lean` | 65 | `CandidatePrimeSquareChartReduction.lean` |
| `phi7-lean-artifact/CandidateProjectiveAuxiliaries.lean` | 129 | `CandidateProjectiveAuxiliaries.lean` |
| `phi7-lean-artifact/CandidateRationalChartAnalytic.lean` | 51 | `CandidateRationalChartAnalytic.lean` |
| `phi7-lean-artifact/CandidateRationalChartCoordinates.lean` | 69 | `CandidateRationalChartCoordinates.lean` |
| `phi7-lean-artifact/CandidateRationalDeterminant.lean` | 40 | `CandidateRationalDeterminant.lean` |
| `lean-additions/CandidateRationalEliminant.lean` | 289 | `CandidateRationalEliminant.lean` |
| `lean-additions/CandidateRoundedBoxCount.lean` | 88 | `CandidateRoundedBoxCount.lean` |
| `phi7-lean-artifact/CandidateTarget.lean` | 52 | `CandidateTarget.lean` |
| `phi7-lean-artifact/CandidateTaylorFinite.lean` | 107 | `CandidateTaylorFinite.lean` |
| `phi7-lean-artifact/CandidateTaylorMatrix.lean` | 87 | `CandidateTaylorMatrix.lean` |
| `phi7-lean-artifact/CandidateTaylorPolynomial.lean` | 95 | `CandidateTaylorPolynomial.lean` |
| `lean-additions/CandidateTotalRows.lean` | 44 | `CandidateTotalRows.lean` |
| `lean-additions/CandidateTwoHyperplanes.lean` | 221 | `CandidateTwoHyperplanes.lean` |
| `lean-additions/CandidateUnconditional.lean` | 16 | `CandidateUnconditional.lean` |
| `lean-additions/CandidateUniformConeGeometry.lean` | 38 | `CandidateUniformConeGeometry.lean` |
| `lean-additions/CandidateUniformGeneration.lean` | 289 | `CandidateUniformGeneration.lean` |
| `phi7-lean-artifact/CandidateUnitBalancing.lean` | 67 | `CandidateUnitBalancing.lean` |
| `phi7-lean-artifact/CandidateWeightSelection.lean` | 193 | `CandidateWeightSelection.lean` |
| `lean-additions/CandidateWeightedArithmeticCone.lean` | 57 | `CandidateWeightedArithmeticCone.lean` |
| `phi7-lean-artifact/CandidateWeightedDeterminant.lean` | 62 | `CandidateWeightedDeterminant.lean` |

## Mechanical changes (by script, `verification/port.py`)

1. The leading comment of the file, if there is one, stays first. After it, a line `module` and a
   blank line are inserted.
2. Every `import X` becomes `public import X`.
3. A blank line and the line `@[expose] public section` are inserted after the last import.

Nothing else differs. Undoing these edits gives back each source file byte for byte
(`verification/port_check.py`, `verification/port_check.txt`). No declaration, statement, proof,
attribute, option, comment or docstring was edited, and no `private` modifier was added or removed.

## Non-mechanical changes

None in the ported files. The mechanical port compiled without further edits.

## Things a reader should know

- `@[expose] public section` makes every declaration of a file public and exposes every definition
  body, including helpers that a hand-written port might keep private. This was chosen because it
  changes no declaration.
- The comments and docstrings of the ported files are those of the source. Some describe an earlier
  state of the source project. In particular the docstring of
  `CandidateActualPairData.FixedAlphaMultiplicity` calls that proposition an assumption, and a
  docstring of `CandidateTarget` says that no file asserts `CandidatePowerSaving`; in release
  v0.3.0 the first is the theorem `CandidateFixedAlphaUniqueness.fixedAlphaMultiplicity` and the
  second is the theorem `CandidateUnconditional.candidatePowerSaving`, and both are compiled here.
- The `#print axioms` commands of the source are kept; their output is in `verification/build.log`.
- The Lake file of the source (`phi7-lean-artifact/lakefile.lean`) names the Mathlib dependency
  and declares no library and no Lean option; the source's release script compiles the files in
  import order. Here they are the modules of one Lake library (`lakefile.toml`), with no Lean
  option set; `lake-manifest.json` pins the same Mathlib revision and the same revisions of
  Mathlib's dependencies.

## New files (not in the source repository)

`Challenge.lean`, `Solution.lean`, `Statements.lean`, `Verify.lean`, `comparator.json`,
`formalization.yaml`, `lakefile.toml`, `lake-manifest.json`, `lean-toolchain`, `README.md`,
`PORTING.md`, `.github/workflows/palomar-preflight.yml`, `verification/`. The definitions and the
statement in `Challenge.lean`, `Solution.lean` and `Statements.lean` are those of
`phi7-lean-artifact/CandidateTarget.lean` of the source repository (`phiSeven`, `largePrimes`,
`largePrimeCount`, `CandidatePowerSaving`), in a new namespace and with new docstrings;
`Verify.lean` proves that they are equal to the originals. `LICENSE` is the Apache-2.0 text, as in
the source repository.

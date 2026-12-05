module

import Challenge

/-! Prints, fully elaborated, the definitions and the type of the theorem of `Challenge.lean`.
Run: `lake env lean verification/PrintChallenge.lean`. The two printouts are compared in
`verification/README.md`. -/

set_option pp.all true
#print Phi7PrimeSquares.phiSeven
#print Phi7PrimeSquares.largePrimes
#print Phi7PrimeSquares.largePrimeCount
#check @Phi7PrimeSquares.large_prime_square_divisors

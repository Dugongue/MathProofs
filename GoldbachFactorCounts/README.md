# Factor counts in the binary Goldbach problem

For an even integer $n$, take primes $p$ in a central interval and an admissible progression. Set $m=n-p$ and let $\Omega(m)$ count prime factors with multiplicity. At the cutoff $y=n^{1/4-\delta}$ with $\delta=(\log n)^{-1/4}$, retain the $S$ complements having all prime factors at least $y$. For sufficiently large $n$ there are at most four factors. Let $C$ count the retained complements with $\Omega(m)\equiv1\bmod3$, and $U$ those with four factors. The number of prime pairs in this selection is exactly $R=C-U$.

**The lower bound for every even target remains open.** The [local sieve](LocalFactors.md) gives $U/S\le(256/9+o(1))\delta^2$. It would suffice to show $C/S>29\delta^2$ in just one allowed selection at each sufficiently large even target. One would also need to handle the finite initial range.

## What can be proved

| Question | Result | Limitation |
|---|---|---|
| How large is $C/S$? | [Overlapping progressions](Overlap.md) give a limiting share of about 44.53% for almost all even targets, simultaneously across intervals and most classes for most moduli up to $X/(\log X)^B$. | At an individual failure the small share forced by the local sieve would persist for most of these progressions. |
| Can one bound the cubic exponential sum at every target? | [Cubic cancellation](Cubic.md) gives a uniform gap from full alignment and positive proportions in at least two residues. | The cutoff is smaller. The desired residue could be missing. |
| What would the composite products have to do? | [Bilinear estimates](Bilinear.md) force simultaneous excesses above two reference levels, even for many individual fixed factors, at the sixth-root cutoff. | The estimates allow both excesses at one target. |
| Can a different statistic certify a prime pair? | [Concentration of prime-factor sizes](Model.md) gives a sufficient mean-square test for actual primes at the near-fourth-root cutoff. | A lower bound on that mean at every target is missing. |

## Why the estimates do not yet combine into a proof

The [simultaneous construction](Joint.md) uses one set of substitute first summands for a fixed target. The complements are real integers with their full factorizations. Their factor counts are always even. The same set satisfies the stated pointwise tests for cubic cancellation, bilinear excess and overlapping progressions, together with a prime-like distribution estimate up to nearly square-root moduli. It has no prime complement.

The substitute first summands can be composite and the set depends on the target. The construction is a limitation on deductions from these estimates. It gives no counterexample for primes. A proof using the actual first summands could exploit arithmetic information absent from the construction.

## Verification

[Finite checks](Checks.md) cover the Fourier identities, progression measures and a sampled parity construction. The [bilinear note](Bilinear.md) includes outward-rounded integer bounds for the constants. The [prescribed divisor estimate](ForcedFactors.md) supplies the earlier sieve input to the cubic bound. The analytic arguments are written proofs. The programs do not verify the asymptotic theorems or produce a threshold for Goldbach.

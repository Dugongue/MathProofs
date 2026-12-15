# Repeated digits, Pell orbits, shared powers and tensor bounds

Four proof notes use results from [OpenAI’s December 14 release](https://github.com/openai/math/pull/9) together with earlier work on weighted Goormaghtigh equations, powerful values, variable exponents and tensor networks. Each note states its inputs. These are informal mathematical arguments. The computations check particular finite steps. No claim of formal verification or literature priority is made.

| Note | Main results | Hypotheses |
|---|---|---|
| [Three simultaneous repdigits](Repdigits.md) | The only triple of dependent bases with pairwise perfect-power digit ratios is 3, 9, 243. A path cover bounds how many primes must enter a multiplier. A repunit gcd in a generalized Fermat equation has length at most eleven. | The stated prime-order and repunit results in Sections 8–9 of the Beal paper. The effective extension to independent bases also uses an abc inequality. |
| [Powerful values along progressions and Pell orbits](Powerful.md) | A counting bound for moving polynomials, a cutoff of 43 for powerful first coordinates and 86 for even-index powerful second coordinates, and exponentially large products of simple primitive factors on a set of lower density greater than one sixth. | The simple-prime inequalities in the powerful progressions paper. The sharper index bound includes a reproducible finite check. |
| [Shared shapes and shared terms](Beal.md) | Sharp obstruction sizes of three and five rows, two different probability laws, and a polynomial-time algorithm when rows with variable exponents 3 and 5 must share a solution shape. | The signed rational Catalan theorem for the general classification and probability laws. The binary choice of exponents uses earlier published results. |
| [Precision levels and synchronized tensor labels](Heights.md) | A joint bound across precisions at one prime, a strict gain without any loss of flattening rank, and a fractional matching bound on the cost of synchronized blocks. | Simultaneous adelic comparison and first-order loss. The matching bound also uses the two-layer spectral height theorem. |

The final section of the repdigit note connects the first and third problems. At every prime, the least valuation in an additive triple must occur twice. This forces two square columns whenever the common factor has a prime of order two. Those columns in turn force the entire common factor to be a square.

The Lean proofs in the upstream release concern Beal’s conjecture and Fermat’s Last Theorem. They do not certify the auxiliary inputs or the deductions in these notes.

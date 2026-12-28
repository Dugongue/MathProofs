# Stabilizer orders, sparse tensors and forms

Research proofs for independent review. The main counting theorem concerns finite-field tensor comparison with an unrestricted number of Sylow subgroups and a fixed set of prime divisors of the stabilizer order. Separate results concern exact ordinary rank and arithmetic forms. No priority claim is made.

## Removing the known multiplier

For every fixed finite set $S$ of primes, consider inputs for which the stabilizer order on positive instances has the form
$$
                  |H|=\prod_{p\in S}p^{a_p}.
$$
The exponents can be unknown, independent and arbitrarily large. [The arithmetic note](counting.md) gives a verifier with no witnesses on negative inputs and a power of two on positive ones. This is EP acceptance and applies also with simultaneous determinant constraints. It is a promise result unless the input family ensures the order condition.

The count from [the earlier comparison proof](../PowerCountsAndWitnessSeparation/structure.md) has a known multiplier. The task is to remove it. At a prime $p$, the flags from [*Exact signed counting for tensor isomorphism over finite fields*](https://hexagonmath.org/pdf/2612.09926v1) give the index of a Sylow subgroup as a signed count in the correct valuation row, with zero in the other rows. Keep all those rows. A binomial polynomial can detect where the digits of two hypothetical vectors of indices differ. Bézout coefficients combine these differences into an exact zero or one over the integers. A bound of [Kunrui Yu](https://matwbn.icm.edu.pl/ksiazki/aa/aa89/aa8944.pdf#page=2) on $p$-adic logarithms keeps the degree polynomial for fixed $S$. This provides the missing exponent information for the earlier scale-removal lemma.

The [pairwise interpolation degree](counting.md#3-exact-interpolation-of-integer-valued-observations) is sharp in the specified model. A two-element list of candidate orders can already require exponential degree when the primes vary. This limits that particular recovery method. It says nothing against an unrelated verifier for the same instances.

### How far the order test goes

* $\mathrm{GL}_3(\mathbb F_2)$ has order $168$. The proof covers arbitrary powers of this group and indeed every stabilizer of order $2^a3^b7^c$. Group simplicity plays no role. Even $\mathrm{GL}_3(\mathbb F_2)^r$ has $8^r$ Sylow seven-subgroups.
* For one possibly varying odd prime, simply maximize the order exponent of a single decorated odd prime-power subgroup. Its top count is the square of a power of two.
* [The Hall construction](counting.md#5-a-hall-subgroup-construction-with-varying-prime-support) handles a different family with arbitrarily many primes. After the indicated defining-characteristic step, a simultaneous abelian odd Hall subgroup replaces the separate prime tests.
* [The quotient theorems](algebra.md) give a unique optimal witness when $H/O_p(H)$ has an abelian subgroup of polynomial index, and EP when the quotient has polynomially many Sylow subgroups per prime. Here $p$ is the field characteristic. These hypotheses allow a large hidden normal $p$-subgroup.

## Three other results

| Note | Main result | Important scope condition |
|---|---|---|
| [Classical forms and nilpotent structures](algebra.md) | Transport of form constraints including quadratic forms in characteristic two. Explicit equivalence of ordinary three-tensors, the indicated compact class-two groups and commutative cube-zero algebras, with an exact forward lift factor. | Nilpotence of the object gives no corresponding guarantee on its automorphism group. Multiplication tables and compact presentations charge size differently. |
| [Three entries per slice](circuits.md) | In a private-row family of binary tensors, width two admits polynomial-time ordinary rank and width three realizes arbitrary polynomial systems. Normalized optimal kernels preserve witness counts and prefixes. All ordered decompositions have a common explicit multiplier over finite fields. | The width counts entries per slice in one specified direction. A shorter degeneration shows that ordinary and border ranks can differ on the construction. |
| [Prescribing local–global fibres](structure.md) | Arbitrary compatible diagrams of finite abelian groups and maps on a Boolean lattice occur as entire groups of locally trivial forms of one curve over composita of cyclic extensions. A sharp common degree bound is given. | The realization is existential. The algorithmic conclusions require explicit splitting data. No extraction from arbitrary equations for a variety is assumed. |

The sparse construction addresses the ordinary rank portion of [*Changing the Domain of a Mathematical Problem*, Section 28.6, question 1](https://hexagonmath.org/pdf/2612.03193v1#page=127). The arithmetic realization uses the curve existence theorem of [Bragg](https://arxiv.org/pdf/2304.02778#page=1). Both notes distinguish the primary sources from the arguments added here.

## Boundaries

The public-coin upper bound $\mathsf{NP}\cap\mathsf{coAM}$ follows by hashing orbit elements decorated with stabilizers, as shown in [Section 6](counting.md#6-the-public-coin-upper-bound). It is independent of the EP argument. A common counting upper bound does not furnish a deterministic reduction between ordinary and special-linear tensor comparison.

The Diophantine class denoted by D and the supported signed class $\mathcal D$ are different definitions. In the latter the equation on positives is $a-b=1$. Replacing it by $ab=1$ gives exactly UP under the same zero-on-negatives condition. The sparse construction preserves the difficulty of prefix extension for its specified verifier. It gives no separation of ordinary complexity classes. The earlier oracle with strict inclusions obstructs universal relativizing proofs of equality. Relativizing separations are obstructed in the other direction by an oracle complete for PSPACE, relative to which P and NP both equal PSPACE. Indeed a polynomial-space oracle can be simulated in polynomial space, even inside nondeterministic polynomial time by traversing all branches in polynomial space, and polynomial time with the oracle already decides PSPACE by completeness.

Unrestricted tensor comparison in EP, deterministic reduction of special-linear to general-linear comparison, the optimal degeneration requirement at width three and P versus NP remain open here.

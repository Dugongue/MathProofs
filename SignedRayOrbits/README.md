# Density, normal bases and ramification of signed ray values

Let $K$ be a number field with a fixed embedding in $\mathbf C$. At a nonzero integral ideal $m$, include all real places and take the **identity ray class**. Write $\alpha_m$ for the resulting division value of Will Howe, Grant Huffman, Jensen Kohlmeyer and Liam Kruer, [*Division Points and Arithmetic Frobenius for Signed Ray Class Fields*](https://hexagonmath.org/2612.02201v1), December 2026, version 1.

**Every nonempty open disk contains enough of these values to generate $K^{\mathrm{ab}}$ over $K$.** In fact the values in the disk can be taken on a single increasing chain of ray fields whose union is the entire abelian closure. One can prescribe several conjugates simultaneously, even if all those conjugates must agree on a given lower field.

The reason is that adding large primes to a modulus has two effects of very different sizes. The new Fourier coefficients contribute a tail that can be made arbitrarily small. The old coefficients accumulate finite changes governed by divergent sums of reciprocal prime norms. Choosing the prime classes independently controls the old multipliers. The arithmetic of inertia then supplies the real-linear independence needed to approximate complex targets.

## The analytic results

1. [Dense normal generators and boundary limits](Analytic.md). Identity values are dense even above any prescribed level. The single analytic line through the reciprocal integers has an unbounded continuum of finite cluster values and satisfies no algebraic equation over meromorphic germs at zero.
2. [Simultaneous approximation](Joint.md). A single orbit approximates arbitrary finite tuples at prescribed distinct abelian automorphisms, subject exactly to conjugation symmetry for a real embedding. Distinct fixed integral ideal labels also suffice.
3. [Uniform and mean limits](Limits.md). Without rescaling, the mean absolute value diverges along every cofinal chain. After positive rescaling, Fourier symmetry and positivity describe exactly all uniform limits and all limits in finite $L^p$ norms. One chain can alternate arbitrary finite approximation with uniform escape of every conjugate.
4. [Completely normal traces](Traces.md). Simultaneous approximation survives additional conditions on the traces down to any finite list of lower fields. The required powers of the traces and their dual generators can all be made completely normal.

## The arithmetic results

5. [The extensions missed by pairs](Torsion.md). Local unit ranks determine the full group missed by all two-place moduli. When the primary component is nonzero, every cyclic order permitted by the roots of unity occurs with infinite multiplicity alongside the free part.
6. [Sharp costs of auxiliary primes](Auxiliary.md). For unit rank $r\ge3$ and $t\ge r+1$ there are squarefree examples requiring exactly $\lceil(r+1-b)(t-r)/(b-2)\rceil$ fresh places when each generating modulus can use at most $b$ places. The same examples work simultaneously for $3\le b\le r+1$.
7. [One-prime interpolation](Interpolation.md). A single fresh tame prime permits simultaneous local character prescriptions, with an explicit allowance for the order.
8. [Separating splitting conditions](Splitting.md). The invariant factors of a finite intersection of decomposition groups determine the exact remaining degree for every budget of fresh squarefree primes.
9. [Two primes and one fixed signed period](Stark.md). Over a totally real field of degree $n$, two split Brumer–Stark towers require a correction of exactly degree $2^{n-1}$. A fixed signed period and monomials in Brumer–Stark values give completely normal generators in those towers, with the same property for traces and positive powers.

## Mathematical dependencies

The analytic conclusions use the cited preprint's Fourier expansion, summability, reciprocity and normal-basis assertions. The articles state the precise inputs and derive the consequences. The field-theoretic classifications and ramification bounds use classical class field theory independently of that construction. Their special-value formulations additionally use its generation theorem. The last article uses [Dasgupta and Kakde](https://arxiv.org/abs/2103.02516) and the [integral Brumer–Stark theorem](https://arxiv.org/abs/2310.16399).

These are written proofs. They do not independently establish all the inputs of the December preprint or settle the choice of formulation of Hilbert's twelfth problem. No priority claim is made.

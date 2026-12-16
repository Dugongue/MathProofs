# How many places does explicit class field theory need?

For every number field, **three places suffice** to generate the maximal abelian extension by signed ray class fields. Two suffice exactly when the unit rank is at most one. A place here means a finite prime with any positive exponent or one real sign. The bound counts places in each modulus. The family of moduli can be infinite.

There are two different questions. If a target field has been specified, may a construction use primes outside its modulus? Over $\mathbf Q(\sqrt5)$, three specified primes can give a quadratic extension even though every pair gives only the base field. Allowing a common auxiliary prime recovers that extension using pairs.

## Results and proofs

1. [Three places suffice globally](Global.md). A Kummer construction realizes a given character of the global units at a fresh prime. For each odd prime $\ell$ away from the roots of unity, the part missed by pairs has pro-$\ell$ group either trivial or a countable product of $\mathbf Z_\ell$. Local unit ranks decide which.
2. [A quadratic extension invisible to pairs of its own primes](Example.md). Over $\mathbf Q(\sqrt5)$ the element $\sqrt{229+36\sqrt5}$ exhibits the distinction between the two questions.
3. [Sharp bounds using only divisors](Conductors.md). For unit rank $r$, at most $r+2$ blocks suffice, sharply for every field. The primary bound is $r+1+\mathbf1_{\ell\mid |\mu(K)|}$. Exact conductor projections convert character selection into a single element of the target field.
4. [Counting smaller fields](Coverings.md). For fixed positive rank and fixed allowed width $k\ge r+2$, the worst-case number for $t$ blocks is asymptotic to $\binom{t}{r+1}/\binom{k}{r+1}$. Distinct rational primes force different subsets in the same target.
5. [Trace correction](Trace.md). A positive rational combination of the marked conjugates removes the local Euler multipliers and gives a canonical ordinary-trace family on all finite abelian extensions.
6. [Complete normality and duality](Normal.md). A further rational perturbation makes the bases and their trace duals completely normal simultaneously, with a finite denominator bound and arbitrarily small uniform change of Fourier multipliers.
7. [The remaining quadratic layer over CM fields](Kummer.md). Sign vectors determine the residual subgroup. One list of cyclic quotients minimizes the number of fields above every degree threshold simultaneously. Differences of orbit sums give optimal radical generators.

## Scope and sources

These are written mathematical proofs. The field generation bounds use classical class field theory. The marked-value consequences use the special-value and normal-basis statements of Will Howe, Grant Huffman, Jensen Kohlmeyer and Liam Kruer, [*Division Points and Arithmetic Frobenius for Signed Ray Class Fields*](https://hexagonmath.org/2612.02201v1), Theorem 1 and Proposition 5.1. The trace correction additionally uses their formula (37) and §5.4. The other constructions with normal elements work with any supplied normal basis. The CM application uses Wei's theorem as stated by [Oishi-Tomiyasu, Theorem 2.2](https://arxiv.org/abs/1004.0224).

The analytic input is used as stated in the preprint. The arguments here do not independently verify its analytic construction, settle competing formulations of Hilbert's twelfth problem, or provide polynomial running times. No priority claim is made.

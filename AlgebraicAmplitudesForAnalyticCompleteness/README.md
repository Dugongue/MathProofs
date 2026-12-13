# Algebraic amplitudes and unknown constant shifts

The theorem of *Analytic completeness for finite sums of linear exponentials* extends to

$$
F(z)=c+\sum_{j=1}^N a_j e^{\ell_j(z)}
$$

where $c$ is any complex constant and the $\ell_j$ are distinct nonzero homogeneous complex linear forms on $\mathbb C^2$ of complex rank two and rational rank at least three. We assume $a_j\ne0$ and that at some point $z_0$ the numbers $a_j e^{\ell_j(z_0)}$ are all algebraic. In particular, arbitrary nonzero algebraic amplitudes work.

**Theorem.** Under these hypotheses, solvability of finite polynomial systems over $\mathbb Z[F]$ in $\mathcal O(\mathbb C^2)$ is $\Sigma^1_1$-hard, with a single fixed template and one varying integer. Computable Taylor coefficients of $F$ give completeness. The statement is again for each fixed list. No name or algorithm for $z_0$ is required.

## The finite family of normalizations

Translate by $z_0$ in the proof so all $a_j$ are algebraic. Require an unknown complex constant $C$ by the Picard test and $N$ unknown units $U_j$ with

$$
C+\sum_{j=1}^N U_j=F.
$$

If $C\ne c$, the right side after subtracting $C$ has $N+1$ distinct proportionality classes, impossible by [Borel's independence theorem](https://doi.org/10.4153/CJM-1976-094-9). Thus $C=c$, and the units are a permutation of the weighted summands.

Take a nonzero integral polynomial with distinct nonzero roots containing all the $a_j$, for instance the product of their distinct primitive minimal polynomials. Require as many distinct roots as its degree by equations and inverses of differences. Their values are constant by connectedness, and together they list the entire finite set $E$ of roots.

Use the same integer matrix and unimodular row changes as in the unweighted proof. Run the chosen system of that proof in conjunction for every tuple $(b_1,\ldots,b_N)\in E^N$, using the units $U_j/b_j$. All copies share the recovered units, so the ordering of the frequencies is common to all copies. All auxiliary variables after normalization are independent. At least one copy is correctly normalized, hence a solution forces an infinite branch by the unweighted proof.

## Why the conjunction is soluble for a positive instance

Choose the permutation used for completeness in the unweighted proof. In each copy the three transformed units $p,q,r$ are scalar multiples of the same unweighted exponentials, and the first two linear forms are independent. A mark means $p=q=r=1$. If a mark exists, translation to that point normalizes all three units at once. Every equation in this copy after the monomial step uses only these three units and the integer input. The unweighted completeness argument therefore supplies a solution for this copy.

If no mark exists, the grid still has the same interpolation property, by an affine coordinate change normalizing $p,q$. Thus $I=(p-1,q-1)$ gives the full grid quotient and $J=I+(r-1)$ is the unit ideal. The following choices cover both systems in the notation of the unweighted proof.

* In the zero-period system take $a=h=1$, $A=1$, $B=0$, $D=1$. The factors and the constant-sequence equations hold. Both transition ideals $I+(A-B)$ and $I+(A-2B)$ are unit ideals. Take the natural sequences zero. The integer tests can realize every ordinary integer even with the vanishing ideal replaced by the unit ideal, since this only drops conditions.
* In the rank-one-period system take $H=0$, $V=1$, $D=-1$, $B=f(0)=0$ and any square root of $pq$. The ideal $I+(S+1,D)$ is the unit ideal. On the horizontal quotient the test ideal $(p-1,r-1)$ is the unit ideal, so choose zero for the signed parts of $H,B$ and supply the witnesses for the true graph relation. Both $J$ and $I+(V-B)$ are unit ideals, so all remaining sequences can be zero.

There are finitely many copies and no consistency requirements on their auxiliary variables. This proves completeness of the reduction. The Taylor-array upper bound for computable $F$ is unchanged.

The same argument works whenever a fixed triple-producing matrix satisfying the simultaneous rank conditions of the unweighted proof can be chosen so that **for every permutation** the three resulting monomial units simultaneously take algebraic values at some point. In that case normalize the three monomials directly, using a finite union of root sets for all permutations. The algebraicity of each individual amplitude at a common point is a sufficient condition.

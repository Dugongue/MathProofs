# Substitution in bounded degree and powers of generic forms

Let $S=k[x_1,\ldots,x_n]$ over an infinite field of arbitrary characteristic. Let $d\ge2$, $A\ge1$ be integers. Suppose one of the following holds.

* $r\le\binom{\lfloor n/m\rfloor}{d}$ with $m=\binom{Ad-1}{d-1}$.
* $n\ge64A^2$, $d\ge\lfloor n/(64A^2)\rfloor$ and $r\le2^{\lfloor n/(64A^2)\rfloor}$.

Let $p_i$ be arbitrary positive integers, $p=\min_i p_i$ and $T=Apd$. For general degree-$d$ forms $f_1,\ldots,f_r$, set $F_i=f_i^{p_i}$. Then **every sublist** has zero positive Koszul homology in degrees through $T$. In particular
$$
H_{S/(F_1,\ldots,F_r)}(z)
\equiv\frac{\prod_i(1-z^{p_i d})}{(1-z)^n}
\pmod {z^{T+1}}.
$$
The same formula holds for general forms of the resulting degrees. For common exponent this gives the comparison in [Nicklasson's conjecture on powers](https://arxiv.org/abs/1502.06762) through any prescribed multiple of the generator degree, subject to the displayed counts. For fixed $A,d$ this includes $r=o(n^d)$ for sufficiently large $n$, with the numerical bound independent of the exponent. The generic open set can depend on the exponents.

**Proof.** Take block supports from [the strand construction](Girth.md) for horizon $Ad$ and degree $d$. In its notation the block degrees $a_i$ have weight $d$, with some entries possibly exceeding one. Restrict each base form $f_i$ to multidegree $a_i$. At a block multidegree $\alpha$ of weight at most $T$, any active index satisfies
$$
p_i a_i\le\alpha,\qquad a_i\le\lfloor\alpha/p\rfloor,
$$
coordinatewise. The last vector has weight at most $Ad$. Thus the local assignment of disjoint variables works for the active base forms. Their powers remain pairwise coprime monomials and give exactness in positive homological degrees. Intersect the finitely many open conditions on the base coefficients and pass to total degrees as in the strand proof. Unrestricted forms of the resulting degrees admit this same witness. Euler characteristics give the claim, including agreement after truncation since vanishing persists.

A single special tuple even works for **all** exponent vectors at once. For every vector of weight through $Ad$, require the corresponding active base forms to be a regular sequence in the full ring. This is a finite intersection of nonempty opens within the block spaces. Indeed the disjoint monomials are witnesses, and the condition is that the ideal have height the number of equations, open by upper semicontinuity of projective fiber dimension and equivalent by Cohen–Macaulayness. Every sublist of every list of positive powers then has the same height as its length for these active sets, by taking radicals. Applying the preceding argument to each strand gives the assertion.

## Arbitrary homogeneous relations

For the same tuple and any fixed exponent vector, let $P=k[u_1,\ldots,u_r]$ with $\deg u_i=p_i d$. Use the substitution $u_i\mapsto F_i$. For **every** homogeneous ideal $J$ of $P$, including ideals chosen after the tuple, write $J(F)$ for its extension in $S$. Then
$$
H_{S/J(F)}(z)\equiv
\frac{\prod_i(1-z^{p_i d})}{(1-z)^n} H_{P/J}(z)
\pmod {z^{T+1}}.
$$
Moreover a minimal graded free resolution of $P/J$ over $P$ gives the minimal resolution over $S$ through internal degree $T$ by substitution. In particular all graded Betti numbers agree in this range.

To prove this, lift a homogeneous vector space basis of $S/(F_i)$ to $S$. Multiplication gives a graded $P$-linear surjection
$$
\bigoplus_b P(-\deg b)\longrightarrow S
$$
over the lifts $b$, by induction on degree. The two sides have the same Hilbert function through $T$ by the proved formula. The map is therefore an isomorphism in that range. Tensor the resolution with this map over $P$. All shifts are nonnegative, so the resulting map of complexes is still an isomorphism through $T$. The left complex is exact in positive homological degrees by freeness. Its zeroth homology gives the Hilbert formula. On the right all differential entries stay in the homogeneous maximal ideal. To see the Betti assertion directly, discard shifts above $T$, which leaves a subcomplex by homogeneity. Starting at degree zero these generators minimally generate each successive kernel through degree $T$ by exactness and the absence of constant entries in the next map. Completing each step with any missing minimal generators above $T$ does not change lower degrees. This gives the claimed resolution in range.

Thus, for instance, **all powers of the ideal** $I=(F_1,\ldots,F_r)$ are covered simultaneously by taking $J=(u_1,\ldots,u_r)^b$. For common exponent $p$ the last factor in the formula becomes
$$
\sum_{j=0}^{b-1}\binom{r+j-1}{j}z^{jpd}.
$$
Taking $J=0$ and the lift of $1$ shows that products of the $F_i$ indexed by distinct monomials of any given weight through $T$ are linearly independent. No global flatness is asserted.


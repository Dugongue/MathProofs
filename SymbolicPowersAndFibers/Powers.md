# Powers of the symplectic nullcone and the unrestricted product ideal

**Working theorem for independent review.** Let $S$ be the polynomial ring in all the indicated entries over a field. Consider either of the following ideals $I$.

* The entries of $X^t J X$ for a generic $2t$ by $n$ matrix $X$ and a nonsingular alternating form $J$.
* The entries of $YZ$ for independent generic matrices of sizes $m$ by $t$ and $t$ by $n$, with no extra rank equations.

For every integer $f\ge1$,

```math
 I^f=I^{(f)}:=\bigcap_{\mathfrak p\in\operatorname{Min}(I)}
       (\mathfrak p^f S_{\mathfrak p}\cap S).
```

In particular the first ideal has primary powers. In the second assertion symbolic powers refer to the **whole reduced union**. Individual rank components can behave differently, as shown in [Complementary ranks](Complexes.md).

Consequently these symbolic Rees algebras are generated in degree one over $S$ and are normal. Their associated graded rings are reduced, and the symplectic one is a domain. No assumption on the characteristic, stable range or relative sizes is used.

## Context

[Pandey, Tarasova and Walther, Question 3.8](https://arxiv.org/pdf/2310.01816) asks about Noetherianity for the first ideal. Their Question 5.9 concerns ideals with individual rank conditions, a different issue from the second assertion above. [Hoang and Tam, section 6](https://arxiv.org/abs/2612.20514) report finite generation using initial ideals. The issue here is generation in degree one. The proof below is independent of that preprint. It relies on the good-filtration and tensor results specified below, especially [Hu, Lemma 3.1 and Theorem 3.13](https://arxiv.org/pdf/0908.2266). No priority claim is made.

## 1. Vanishing on linear spaces bounds all weights

First work over an algebraically closed field. Both ideals are radical, by the symplectic nullcone and variety-of-complexes results recalled in [Pandey, Tarasova and Walther](https://arxiv.org/abs/2310.01816). The first is prime. We actually need just the following elementary implication for the upper bound.

If $L$ is a linear subspace of the common zero set and $g\in I^{(f)}$, then $g\in I(L)^f$. Indeed $L$ lies in a component with prime $\mathfrak p$. Choose $s\notin\mathfrak p$ with $sg\in\mathfrak p^f$. Taylor coefficients of total orders below $f$ of $sg$ vanish modulo $\mathfrak p$. Induct on order using the product formula and cancel $s$ modulo the prime. Thus those coefficients of $g$ vanish on $L$, giving the assertion by using linear coordinates adapted to $L$. Taylor coefficients here are Hasse derivatives, so there is no characteristic restriction.

Let $G$ be $\operatorname{Sp}_{2t}$ or $\operatorname{GL}_t$ acting on the intermediate space. Use the induced action on coordinate functions. In both cases the linear variables have torus weights $\pm\varepsilon_i$. For the symplectic case choose dual coordinates in a symplectic basis. In the second case take the action $(Y,Z)\mapsto(Yg^{-1},gZ)$ on points, so $Y$ variables are natural copies and $Z$ variables dual copies.

Fix any sign vector $\epsilon\in\{\pm1\}^t$. Set to zero all variables of negative pairing with $\epsilon$. The remaining coordinate space lies in the zero set in either problem: every quadratic generator pairs opposite weights. Thus every monomial of a degree-$d$ symbolic element has at least $f$ negative variables for each sign choice. A monomial of weight $\mu$ satisfies

```math
 \sum_i|\mu_i|=\max_\epsilon\langle\epsilon,\mu\rangle\le d-2f .
```

This applies to the entire $G$-submodule, since the symbolic ideal is stable. It is also an ideal homogeneous in each column of $X$, or each row of $Y$ and column of $Z$, by independent torus scaling. If $d<2f$ there is nothing left.

In a fixed such multidegree write $M$ for the polynomial space. Write $O_\pi M$ for its largest submodule with simple constituent highest weights in the saturated set $\pi$ of dominant weights satisfying this bound. For symplectic weights require also size congruent to $d$ modulo two, automatic here. For the linear group restrict to the fixed central character $p-q$ where $p,q$ are the respective total degrees in $Y,Z$. Saturation follows from dominance: in type C, size decreases by an even number or stays fixed on descending. In type A at fixed sum, the sum of positive entries is the maximum of the initial partial sums including the empty sum. We have proved

```math
 (I^{(f)})_{\rm multi}\subseteq O_\pi M.
```


## 2. The passage from tensors to polynomials

We detail this step because in small characteristic one cannot average over permutations of repeated variables.

Use the standard good-filtration facts for reductive groups: costandards $\nabla(\lambda)$ have simple socle $L(\lambda)$, tensor products of good-filtration modules have good filtrations (Donkin–Mathieu), and extensions of a Weyl-filtered module by a good-filtration module split. The last assertion follows from the vanishing of $\operatorname{Ext}^1(\Delta(\lambda),\nabla(\mu))$ and induction. For a saturated set, $O_\pi$ is left exact and on good-filtration modules retains precisely the costandard multiplicities in $\pi$; see Jantzen, Representations of Algebraic Groups, II, Appendix A, and [Hu, Lemma 3.1](https://arxiv.org/pdf/0908.2266). Consequently it takes a short exact sequence of three good-filtration modules to a short exact sequence: the dimensions left after truncation add by the character formula for the multiplicities.

Let $V$ be the natural module and let $T$ be the ordered tensor product of all the linear slots of the given multidegree, before imposing symmetry. The multiplication map $T\to M$ is surjective with **good-filtration kernel**. To prove it, first consider a single slot type $W$ equal to $V$ or $V^*$. Each $\operatorname{Sym}^j W$ is the costandard for $j$ times the highest weight of $W$, by the realization on projective space (every line is isotropic for an alternating form). For the multiplication

```math
 W\otimes\operatorname{Sym}^{j-1}W\longrightarrow\operatorname{Sym}^j W
```

the top dominant weight occurs once, and every other highest weight is strictly smaller. Truncate the source to the lower ideal of those strictly smaller weights within its finite saturated weight range. This submodule maps to zero since the target has simple socle of top weight. By the truncation multiplicity rule its codimension is exactly the target dimension. It is therefore the kernel, and has a good filtration. Iterating these surjections and tensoring with the other factors proves the assertion by tensor product closure and the extension property of good filtrations. The rank-one linear group case is immediate.

In particular

```math
 O_\pi T\twoheadrightarrow O_\pi M .
```

This is a quotient argument. There is no assertion that symmetric powers embed into tensor powers by symmetrization.

## 3. Symplectic case

Identify $V^*$ with $V$ by the alternating form. Hu's Theorem 3.13 identifies $O_\pi(V^{\otimes d})$ with the image of the Brauer ideal generated by the diagram with $f$ disjoint contraction pairs. The set of weights used there is exactly the partitions of lengths at most $t$ and sizes $d-2f,d-2f-2,\ldots$. In each contributing diagram there are at least $f$ horizontal output pairs: concatenation cannot increase the number of propagating strands. Each such pair inserts the invariant tensor for the alternating form. Under multiplication to the designated polynomial slots it gives a column pairing, or zero if the two slots use the same column. Thus the whole image is in $I^f$. Together with Sections 1 and 2 and the automatic inclusion of ordinary powers in symbolic powers, this proves the first equality.

## 4. Mixed linear case

Here $T=V^{\otimes p}\otimes(V^*)^{\otimes q}$ up to reordering. We give the needed mixed-tensor truncation argument. Filter $O_\pi T$ by costandards. For a successive quotient of highest weight $\lambda$, write $p'$ for the sum of the positive entries and $q'$ for the sum of the absolute negative entries. Then $p-p'=q-q'=g\ge f$.

There is a surjection

```math
 V^{\otimes p'}\otimes(V^*)^{\otimes q'}\twoheadrightarrow\nabla(\lambda).
```

Indeed take the column lengths of the partition of positive entries and of the reversed, negated negative entries. Map the corresponding groups of tensor slots onto exterior powers of $V$ and $V^*$. The product of these fundamental modules maps onto the indicated costandard by multiplication of flag minors. Explicitly replace each $\bigwedge^j V^*$ by $\bigwedge^{t-j}V\otimes\det^{-1}$. After removing determinant twists the remaining column lengths, sorted, describe the polynomial highest weight obtained by adding the same integer to every entry of $\lambda$. The usual Schur module construction of the costandard is the image of the product of these column exterior powers under column alternation followed by row multiplication. This works integrally by the semistandard tableau basis, without any factorial division.

The source of this surjection is tilting, in particular Weyl-filtered. Hence the map lifts to the filtration step, since the preceding step has a good filtration. By induction the sum of such lifted images spans $O_\pi T$. Each lift, composed with inclusion into $T$, is an equivariant map between mixed tensor spaces. By the multilinear first fundamental theorem for $\mathrm{GL}$ (equivalently ordinary Schur–Weyl surjectivity over an infinite field after moving dual slots across), these maps are spanned by pairing diagrams. Indeed the corresponding invariant tensor has equal counts of natural and dual slots and is a linear combination of permutation contractions. At most $p'+q'$ output slots can connect to inputs. At least $g$ output pairs therefore insert the identity tensor between a natural and a dual variable. Multiplication to the polynomial space turns each into an entry of $YZ$. The image lies in $I^f$, proving the second equality.

## 5. Descent and consequences

For a field extension to the algebraic closure, each minimal prime upstairs contracts to a minimal prime downstairs by flat going-down. Thus an element of the downstairs symbolic power maps into the upstairs symbolic power, clearing a denominator separately for each such prime. The proved equality and faithful flatness descend ordinary membership. Radicality also descends.

For each minimal prime the order function of the regular local ring $S_{\mathfrak p}$ is a discrete valuation on the fraction field when the height is positive, because its associated graded is polynomial over a field. The symbolic Rees algebra is the intersection of $S[t]$ with the Gauss valuation rings obtained by giving the new variable value $-1$ for each such order. This proves normality. The associated graded injects into the product of the corresponding local graded polynomial rings by the symbolic formula, hence is reduced, and is a domain for one prime. The zero ideal case is immediate.

For the symplectic prime, the lowest possible degree in its $f$th power is $2f$ if at least one pairing exists. In that degree the weight bound leaves only the trivial symplectic representation, giving precisely the degree-$f$ Pfaffian coordinate piece in pairing variables. More generally Sections 1–4 identify the whole multigraded power filtration with the indicated weight truncations.

# Gaussian descent for Artin twists of abelian varieties

Let $A/k$ be principally polarized over a number field and $T/k$ finite Galois of group $G$, with semistable reduction at every finite prime ramified in $T$. Write $E=\mathbb Q(i)$. Use the ordinary BSD, finiteness and Artin order results cited in [Individual quartic twists](Arithmetic45.md), including over intermediate fields, and the functional equations with the specified epsilon factors there for each cyclic quartic subquotient used. These are hypotheses throughout. We use no equivariant leading-coefficient conjecture.

For an $E[G]$-module $V$ form
$$
M_V=\operatorname{Res}_{k/\mathbb Q}(H^1(A)\otimes V^\vee)
$$
with the dual referring to arithmetic Galois action. Let $P(V)=c^+(M_V(1))$ and $C(V)$ be the pair of first nonzero Taylor coefficients of the finite functions at one. All determinants are simultaneous in the two embeddings and are taken modulo the diagonal $E^\times$.

**Theorem.** If $G$ is nilpotent, the critical-value assertion holds for every $V$. More precisely,
$$
C(V)/(P(V)R(V))=1\quad\text{in }(\mathbb C^\times)^2/E^\times
$$
with the projected regulator below. For arbitrary $G$ this class is killed by $|G|$, and more sharply by every integer $m$ for which $m$ times the trivial character is an integral combination of permutation characters on cosets of nilpotent subgroups. Thus even without nilpotence each normalized central value is algebraic. The power assertion alone does not imply descent to $E$.

## A multiplicative class even at zeros

Put $U=A(T)\otimes_{\mathbb Z} E$. Use the Poincaré height pairing via the polarization, summed over $T$, extended bilinearly at each embedding. Define $R(V)$ as the determinant on
$$
\operatorname{Hom}_G(V,U)\times\operatorname{Hom}_G(V^\vee,U)
$$
of $(f,f')\mapsto\sum_j h_T(f(v_j),f'(v_j^*))$ for dual bases. This contraction is basis independent. The full pairing on maps before taking invariants is perfect by the height theorem. Averaging the opposite argument proves perfection on invariants. The empty determinant is one. By the Artin order comparison (OpenAI, *Artin twists*, Theorem 1.1, using the synthetic cohomology comparison of §§8–9), the first dimension is the order at either embedding. Indeed the point representation is rational and self-dual, so the two conjugate multiplicities agree. Thus a positive order gives simultaneous zero and order zero removes the regulator.

The displayed class defines a homomorphism from the additive representation group. All three quantities multiply on sums, using block bases, and leading terms multiply even at zeros. For $H\le G$ its value on induction from $H$ equals the class over $T^H$ before induction. For periods this follows from transitivity of induction and the projection formula on realizations, which identify the Betti and filtered de Rham spaces over their coefficient fields. For finite functions use Artin formalism with inertia invariants, hence also equality of orders and leading terms. For heights take bases indexed by coset representatives in the induction and its dual. Each coset contributes the same pairing under Frobenius reciprocity by invariance of the height. The factor $[G:H]$ disappears modulo rational units. For inflation from $H/N$, trace identifies $U^N$ with the point space over $T^N$ and heights change by $|N|$. This proves the corresponding compatibility with quotients.

The class is trivial for linear characters with values in $\mu_4$ on any subgroup. For order four pass to the cyclic quotient and apply [the quartic comparison](Arithmetic45.md), including its semistable extension. In its notation let $J$ be the action of the generator with character value $i$. From a Gaussian basis $x_j$ the two eigenspace bases are $x_j-iJx_j$ and $x_j+iJx_j$. Their bilinear contraction is twice the Hermitian matrix in that calculation, transposed at the other embedding. Hence $R$ is represented by $(D,D)$ up to rational factors. For a quadratic character use the quadratic twist by inversion, and for the trivial character the original variety. Over the field of the subgroup the points of the twist identify rationally with the character space by Galois descent. The polarized heights agree up to the extension degree. The ordinary BSD regulator therefore represents $R$. The ordinary period agrees up to rational factors with the critical determinant by the real and complex stack calculation in the quartic comparison with trivial Artin line. In detail the discriminant determinant cancels the archimedean phase since each complex pair swaps two blocks of size $\dim A$ and two rows of the field basis determinant raised to that same power. Finite differential factors are rational. Ordinary BSD now gives the assertion in every rank.

## Integral induction for nilpotent groups

We include the representation argument to keep track of multiplicities. We use the character and induction conventions of Serre, *Linear Representations of Finite Groups*, Chapters 7–10. For a finite $p$-group $P$, each sum of a Galois orbit of complex irreducible characters over $E$ is an integral combination of inductions of linear characters valued in $\mu_4$. For odd $p$ only trivial inducing characters are needed.

Proceed by induction on order, factoring out the common kernel first. Inflation of an induced character is induction from the preimage. We may therefore take a faithful irreducible character $\theta$, so the center is cyclic by Schur's lemma. In a cyclic group of odd prime power order the faithful orbit is the regular character minus the inflated regular character of the quotient by the order-$p$ subgroup, since the cyclotomic field is disjoint from $E$. In a cyclic group of order $2^a$ for $a\ge2$ it is the induction of the restriction to the order-four subgroup, since all extensions have exponents congruent to one modulo four relative to $\theta$. The smaller cases are immediate.

If a normal abelian subgroup is noncyclic, its subgroup $B$ killed by $p$ has rank at least two and is noncentral. For $p=2$ we can equally use any noncentral normal cyclic subgroup $B$ of order four. Take a weight $\lambda$ of $B$ in $\theta$. Its stabilizer $I$ is proper since otherwise $B$ acts by scalars and faithfulness makes it central. Its weight space affords an irreducible character $\eta$ of $I$ inducing $\theta$, since translates form the direct sum of the weight spaces and any proper subrepresentation would similarly give a proper subrepresentation upstairs.

Induction maps the orbit of $\eta$ bijectively onto that of $\theta$. Indeed if an automorphism over $E$ fixes $\theta$, it fixes $\lambda$ for $p=2$. For odd $p$ the subgroup $B$ meets the center nontrivially by the class equation. The central character there is faithful and forces this automorphism to fix $\mu_p$, hence $\lambda$. The $\lambda$-space then forces it to fix $\eta$ as well, by projection with the character idempotent of $\lambda$. This proves bijectivity and permits induction without a multiplicity.

To see that these cases suffice, suppose all normal abelian subgroups are cyclic and for $p=2$ all normal order-four cyclic subgroups are central. Choose a maximal normal abelian subgroup $C=\langle x\rangle$ of order $p^a$. Its centralizer is $C$, since otherwise the centralizer modulo $C$ contains a subgroup of order $p$ central in $P/C$, whose preimage is larger, abelian and normal. Thus $P/C$ embeds in the units modulo $p^a$, acting trivially modulo four for $p=2$ when $a\ge2$. If nontrivial take an element of order $p$ with lift $b$ and action $r$. Here $a\ge2$ for odd $p$ and $a\ge3$ for $p=2$. We have
$$
r=1+u p^{a-1}\pmod {p^a},\qquad p\nmid u.
$$
Indeed the $p$-valuation of $r^p-1$ is one more than that of $r-1$ by binomial expansion, using $r\equiv1\bmod4$ for two. Since $b^p$ is fixed by $b$, it lies in $C^p$. The sum $1+r+\cdots+r^{p-1}$ has valuation one. Hence adjusting $b$ by a power of $x$ makes $b^p=1$. The elements killed by $p$ in $bC$ are then exactly $bC[p]$. All conjugates of $b$ lie there since $P/C$ is abelian. Thus $\langle b,C[p]\rangle$ is normal elementary abelian of rank two, a contradiction. This completes the induction.

For a nilpotent group the irreducibles are external tensor products over the Sylow subgroups. The orbits are products of their respective orbits by the Chinese remainder theorem on cyclotomic exponents, imposing identity modulo four. Tensoring the integral expressions gives integral expressions of the required kind on the product, since induction from product subgroups commutes with external products. Any character defined over $E$ is a sum of these orbit sums with integral multiplicities. Each inducing expression is defined over $E$, and character equality detects equality in the representation group over $E$ by semisimplicity and extension of scalars. This proves the nilpotent assertion.

## The general power and a test for smaller powers

Multiply a permutation relation for $m$ by the character of $V$. The projection formula gives an integral sum of inductions of restrictions to nilpotent subgroups, proving the assertion. For an explicit universal relation let $C$ run over all cyclic subgroups, including the trivial one, and define integers $b_C$ by descending recursion $\sum_{D\supseteq C} b_D=1$ over cyclic overgroups. Then
$$
|G|\,1_G=\sum_C |C| b_C\,\operatorname{Ind}_C^G 1.
$$
At $g$ the right side counts each $x\in G$ with weight $\sum_{C\supseteq\langle x^{-1}gx\rangle}b_C=1$. One can combine conjugate terms and divide out common factors. For instance in $S_3$ one has
$$
2\,1_G=2\operatorname{Ind}_{C_2}^G1+\operatorname{Ind}_{C_3}^G1-\operatorname{Ind}_{1}^G1
$$
by evaluation on the three conjugacy classes. For any finite group the least power supplied by this permutation argument is the order of the trivial character modulo the lattice of these permutation columns on conjugacy classes. This is an upper bound on the order of the arithmetic obstruction. Additional comparisons could decrease it.

In rank zero a power in the diagonal field gives algebraic coordinates by taking roots. Even for a conjugate pair, $(\sqrt2,\sqrt2)$ shows why a square in the diagonal Gaussian field does not suffice. No general root choice or arbitrary-motive period law follows from this proof.

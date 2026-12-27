# The conjugate comparison and the remaining factor of two

Use the conventions and hypotheses of [Separating the two primitive values](Quadratic.md), now for an arbitrary finite Galois extension $T/k$ with group $G$. Assume the linear-twist functional equations there over intermediate fields for all cyclic subquotients. Keep semistability at ramified finite primes, a principal polarization and the ordinary and projected BSD inputs there. In particular the projected orders used below are consequences of the synthetic comparison in [OpenAI, Artin twists](https://github.com/openai/math/tree/main/preprints/Artin-twists-and-the-equivariant-Birch-and-Swinnerton-Dyer-conjecture-December-25-2026), §§8–9 and Theorem 1.1. We treat these results as inputs.

For a representation $V$ over a number field $E$ write $Z(V)$ for the class of the first nonzero coefficient divided by period and projected regulator as in that note, now modulo diagonal $E^\times$ across all embeddings. We prove the following.

1. For any $E$, $Z(V)=Z(V^\vee)$. Thus the quotient of the two normalized leading terms is a simultaneous coefficient unit.
2. For **every imaginary quadratic field** and **every finite group**, $Z(V)^2=1$.
3. For imaginary quadratic coefficients, $Z(V)=1$ whenever $G$ has odd order. More generally this holds if all its 2-quasi-elementary subgroups are abelian. It also holds if a Sylow 2-subgroup is elementary abelian and the absolute discriminant of $E$ is either even or an odd prime.

In each case of trivial class this gives individual coefficient descent for the central values, with simultaneous zeros allowed. For example this applies to the order-21 semidirect product acting on seven letters over $\mathbb Q(\sqrt{-7})$.

## A comparison with the dual

Extend coefficients to a sufficiently large cyclotomic splitting field composited with a normal closure of $E$. Extension of the group of classes is injective. Indeed if the extended vector is a diagonal unit, its coordinates agree over every embedding of $E$, so the element upstairs is fixed by the subgroup over $E$. By Brauer induction (Serre, *Linear Representations of Finite Groups*, Chapter 10), it suffices to prove the first claim for linear characters on subgroups. Here induction commutes with duality and preserves $Z$, and integral differences are legitimate because the first nonzero coefficients and the pairing determinants are units even in positive rank.

Let $\psi$ be such a character over the field of a subgroup. Pass to its cyclic quotient. The projected regulator for the inverse character is the transposed pairing in reversed bases. In the period formula of the companion note the factors $\delta^{-g}P_0$ agree exactly because the two characters agree at infinity. Thus the quotient of normalized terms is represented at this embedding by
$$
(-1)^{d+r+s}\psi(\mathfrak N')
(\tau_\psi/\sqrt a)^{2g}
(R_\psi/R_{\psi^{-1}})^g.
$$
Here $r$ is the base rank, $d$ the projected order, $s$ the sum of split toric ranks at character ramification, $a$ the conductor norm, and $\mathfrak N'$ the conductor away from those primes. This follows by the same local functional equation calculation, which used no quadratic-field hypothesis. For self-dual characters the claim is immediate.

Now $\tau_\psi\tau_{\psi^{-1}}/a$ is the product of finite local values at $-1$ by the Gauss sum identity. Hence the last two factors together equal
$$
\left(\frac{\tau_\psi R_\psi}{\tau_{\psi^{-1}}R_{\psi^{-1}}}
\frac{\tau_\psi\tau_{\psi^{-1}}}{a}\right)^g .
$$
This is coefficient-equivariant by the Frobenius calculation of the companion note for the individual resolvents. All signs are constant on the orbit, since the orders are multiplicities in a rational point representation. This proves the first assertion. In particular it does not require a functional equation for an arbitrary nonlinear representation as an extra assumption.

## Rational models and the square

For any rational representation $W$, $Z(W)=1$. Choose a stable integral lattice by taking the sum of translates of a lattice. Descend the corresponding power of $A_T$ by the integral matrices on that lattice to an abelian variety over $k$. Its rational points up to torsion and rationalization are $(A(T)_{\mathbb Q}\otimes W)^G$, and its first cohomology is the indicated twist by $W^\vee$ by contravariance. These identifications also follow by descent of the geometric product and its dual, so they respect periods, filtrations and all finite factors. In the dual point space use the dual lattice and $A^\vee(T)$ identified rationally by the polarization. The summed Poincaré pairing over $T$ is then exactly the contraction defining the regulator with the two arguments exchanged. Passing to $k$ scales it rationally. Ordinary BSD and the ordinary period calculation give the assertion. The descent is effective, for example by tensoring the conjugates of an ample line bundle to obtain an invariant polarization and using projective descent.

For imaginary quadratic $E$, the rational restriction of $V$ extends back to $V\oplus\bar V$. The latter conjugate is isomorphic to $V^\vee$ by finite character theory. The rational assertion and the dual comparison give $Z(V)^2=1$. This replaces a bound depending on the group order by a single square test.

## Reduction to 2-quasi-elementary groups

Suppose a counterexample to triviality is minimal in group order among subgroups of the given group, allowing every representation over $E$ there. If the group is not quasi-elementary, Solomon's induction theorem expresses its trivial character integrally in permutations from proper subgroups. If noncyclic and $p$-quasi-elementary for some odd prime $p$, the same is true of $p$ times the trivial character by [Dokchitser, Theorem 1](https://arxiv.org/abs/1006.5752). Tensor with the given representation and use the induction projection formula. In either case an odd power of $Z$ is trivial by minimality, hence so is $Z$ by the square assertion. Cyclic groups were handled in the companion note. The only groups left are 2-quasi-elementary, meaning here an odd cyclic normal subgroup with 2-group quotient. One can absorb the 2-part of a cyclic normal subgroup into the quotient by taking its characteristic odd part.

This proves the odd-order and abelian-subgroup criteria. For the last criterion the remaining group is $C\rtimes P$, where $C$ is odd cyclic and $P$ an elementary abelian Sylow 2-subgroup. Each complex irreducible has the form
$$
\theta=\operatorname{Ind}_{C\rtimes P_\lambda}^{C\rtimes P}(\lambda\otimes\nu),
$$
where $P_\lambda$ stabilizes a character $\lambda$ of $C$ and $\nu$ is a sign character of $P_\lambda$. Indeed the $\lambda$-space is irreducible under its stabilizer by the weight-space decomposition and hence one-dimensional because $P_\lambda$ is abelian. The values therefore lie in an odd cyclotomic field.

We record an integral fact about this group. **Every rational Galois orbit sum of such irreducibles is a virtual permutation character.** Factor out the kernel of $\lambda$ in $C$, a characteristic subgroup, and suppose $\lambda$ faithful. Then $P_\lambda$ is the kernel of the action on $C$, and $\nu$ extends to a sign character $\tilde\nu$ on $P$ by linear algebra over $\mathbb F_2$. In the representation on the cosets of $P$, identified with the regular space on $C$, the part on faithful weights has character the rational orbit sum for $\nu=1$. Indeed each faithful weight occurs once, its stabilizer acts trivially on its Fourier line, and the Galois group is transitive on faithful weights. This part is an integral combination of permutation characters by Möbius inversion on the cyclic quotients of $C$ with their induced $P$-actions. Tensor by the inflated $\tilde\nu$, itself a difference of permutations if nontrivial. Products of permutations are permutations. This proves the fact including after inflation.

If $|\operatorname{disc}E|$ is even, the odd cyclotomic field is disjoint from $E$. Every $E$-character is then a sum of rational orbit sums. The integral fact proves triviality. Suppose instead the discriminant has absolute value an odd prime $q$, so $q\equiv3\bmod4$. Again work with a faithful $\lambda$ after quotienting $C$. If $q\nmid |C|$, the same disjointness applies. Otherwise write $C=C_q\times C'$ with $C_q$ the Sylow $q$-subgroup. If some element of $P$ acts nontrivially on $C_q$, it acts by inversion there. Its action on $C$ is a cyclotomic automorphism nontrivial on $E$, since $-1$ is a nonsquare modulo $q$. It fixes $\theta$ by conjugacy and invariance of $\nu$ under $P$. The rational orbit of $\theta$ therefore remains one orbit over $E$ and again has a permutation expression.

In the remaining case $C_q$ is central and the group splits as $C_q\times(C'\rtimes P)$. An $E$-orbit sum is the external product of an $E$-orbit sum on $C_q$ with a rational orbit sum on the second factor by independence of coprime cyclotomic exponents. The latter is a virtual permutation character by the integral fact. Each product with a permutation on cosets of $J\le C'\rtimes P$ is induced from $C_q\times J$ by inflation of the cyclic representation. Its class is trivial by the cyclic result over the appropriate intermediate field. All these equalities of virtual characters hold over $E$ because the expressions are defined there and scalar extension detects character equality. This proves the last criterion.

## Recovering one complex character, without extracting a root

Let $q\equiv3\bmod4$ be prime, $C$ cyclic of order $q$, and $H$ the squares in $\mathbb F_q^\times$. Suppose an extension $T/k$ has group $C\rtimes H$ for the tautological action, and take $M=T^C$. Use an abelian variety over $k$ with the hypotheses above. For **each** nontrivial character $\psi$ of $C$, the single twist of $A_M$ by $\psi$, induced from $M$ to the rationals, satisfies coefficient descent over $\mathbb Q(\zeta_q)$, including its normalized leading term. In suitable bases the normalized leading term is already in $\mathbb Q(\sqrt{-q})$.

Indeed the group has odd order. On $K=\mathbb Q(\zeta_q)$ as a vector space over $E=\mathbb Q(\sqrt{-q})$, let a generator of $C$ act by multiplication by the corresponding value of $\psi$, and let $H$ act by field automorphisms. After extending coefficients to $K$, the representation is exactly $\operatorname{Ind}_C^{C\rtimes H}\psi$. Its $C$-weights are the distinct translates of $\psi$, permuted freely and transitively by $H$, so a single weight vector and its translates furnish the induced basis. The odd-order theorem over $k$ applies to this $E$-model. Induction compatibility identifies its scalar extension with the twist over $M$, including at bad factors and in the projected height pairing. Transporting the two determinant bases from the model gives the claimed smaller field of definition for the quotient, with the rational height scaling absorbed. Arbitrary bases over $K$ preserve the assertion over $K$.

In particular for $q=7$ this separates a single order-seven twist over the cubic intermediate field whenever the indicated symmetry and descent of the variety hold. The induction over the larger group changes the base field of the comparison. Merely knowing the product over the three square exponents over $M$ would leave a cube root. With the full multiplicative group in place of $H$, the induced character is rational as in *Artin twists*, Corollary 6.4. The square subgroup used here retains two different nonreal traces.

The same construction works for every $q^a$ with $a\ge1$ and every faithful character, replacing $K$ by $\mathbb Q(\zeta_{q^a})$ and $H$ by the squares of the units modulo $q^a$. Indeed this subgroup has odd order $q^{a-1}(q-1)/2$ and fixed field $E$, and its action on faithful characters is free.

## A simple group with nonreal coefficients

Take $G=\operatorname{PSL}_2(\mathbb F_{11})$ and $E=\mathbb Q(\sqrt{-11})$. Its order is $660$, and its Sylow 2-subgroups have order four and are elementary abelian. Indeed an element of order four would lift to an element of order eight in $\operatorname{SL}_2$, whose eigenvalues would have order eight dividing either ten or twelve. Neither is possible. Nonreal $E$-characters occur already by induction from the upper unipotent group of order eleven. Take the sum of its five nontrivial characters indexed by squares, defined over $E$ by cyclotomic restriction. A nonidentity upper unipotent fixes a unique projective point, so a conjugation taking it back to that subgroup must be upper triangular and acts by a square. Its centralizer has order eleven by direct matrix multiplication modulo the scalar center. Thus the induced trace there is five times the sum of the five corresponding eleventh roots, which is nonreal. Indeed the opposite sum uses the complementary exponents and equality would contradict the cyclotomic polynomial. Any decomposition over $E$ therefore has a constituent with nonreal trace. The theorem applies separately to **every** constituent for an extension with this group under the stated inputs.

For groups outside the criteria, the general square bound still leaves an issue. For example $(\sqrt{2},\sqrt{2})$ has diagonal square and equal conjugate entries without being diagonal over an imaginary quadratic field. This is an abstract ambiguity, with no assertion of motivic realization. For higher coefficient degree the dual comparison alone leaves several independent absolute values.

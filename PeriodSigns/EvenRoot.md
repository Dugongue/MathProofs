# Gaussian coefficient descent beyond nilpotent Galois groups

Let $A/k$ be a principally polarized abelian variety over a number field, $T/k$ finite Galois with group $G$, and $E=\mathbb Q(i)$. Suppose $A$ is semistable at each finite prime ramifying in $T$. Use the ordinary BSD leading term and finiteness inputs and the Artin order formula of [1–3] over intermediate fields. Assume the standard functional equations with local epsilon factors for the untwisted and linear twists used over these fields. We also use the cyclic quartic comparison and the nilpotent Gaussian induction theorem [4] with these hypotheses.

**Theorem.** For every $E[G]$-module $V$ the normalized leading coefficient class defined below has square one. It is trivial if a Sylow 2-subgroup is abelian of exponent dividing four. More generally it is trivial under the following local test.

For each odd cyclic $C\le G$ choose a Sylow 2-subgroup $P$ of $N_G(C)$. For each quotient $C'$ of $C$ put $P_0=\ker(P\to\operatorname{Aut}(C'))$. For each orbit $\mathcal O$ over $E$ of complex irreducible characters of $P_0$, let $S$ be the stabilizer of the orbit in $P$. Require that $\sum_{\theta\in\mathcal O}\theta$ extend to a virtual $E$-character of $S$. A sufficient condition for the test is that $P$ have exponent dividing four and its image on each $C$ be cyclic. In particular the latter conclusion holds whenever a Sylow 2-subgroup has exponent dividing four and the odd part of $|G|$ is a prime power.

Thus the full simultaneous critical-value assertion holds in these cases. For instance the nonnilpotent groups $C_p\rtimes C_4$ with faithful action for primes $p\equiv1\bmod4$ are covered, including representations with genuinely Gaussian coefficients after taking a direct product with $C_4$.

## 1. The class and its square

Use arithmetic Galois action on $V$, taking

$$
M(V)=\operatorname{Res}_{k/\mathbb Q}(H^1(A)\otimes V^\vee).
$$

Write $Z(V)=C(V)/(P(V)R(V))$ modulo diagonal coefficient units. Here $C$ denotes the first nonzero Taylor coefficient of the finite function at one, $P=c^+(M(V)(1))$ in Deligne's convention, and $R$ is the determinant on the two spaces of maps from $V,V^\vee$ to $A(T)\otimes E$ commuting with $G$, pairing the maps by contraction of dual bases against the field-summed polarized height. Each quantity is taken simultaneously over the embeddings, with empty determinant one. We use the same definitions after extending coefficients to a cyclotomic splitting field $L$ containing $E$ and all character values on subgroups.

As in [4], the class is multiplicative on sums and respects induction and inflation. Indeed leading coefficients multiply even at zeros, finite Euler factors obey Artin formalism, and the comparison determinants use transitivity of induction. Frobenius reciprocity repeats the same invariant height pairing once per coset, and passing to a quotient changes heights of descended points by the kernel order. These rational scalars disappear. The order theorem [3, Theorem 1.1] gives the dimension of the first map space at every embedding. Those dimensions agree since the point representation is rational. Thus positive order gives simultaneous zero and order zero removes $R$.

First $Z(V)Z(\bar V)=1$. Indeed $V\oplus\bar V$ is the scalar extension of the underlying rational representation $W$. For clarity, the ordinary BSD formula applies to the twist of a power of $A$ by a stable integral lattice of $W$. Such a lattice is obtained by adding the finitely many translates of an initial lattice. The integral action gives descent data on the power, effective by finite Galois descent for abelian varieties. On homology it contributes $W$ and on first cohomology $W^\vee$. The plus comparison for this twist agrees with its ordinary BSD period up to a rational factor. In the comparison over $k$, the real places use plus cycles and the complex places stack a full period matrix with its conjugate. The phase of the stack cancels that of the determinant of a rational basis of $k$ in its embeddings raised to the dimension of the twist, and the absolute values give the archimedean volumes with the discriminant factor. Finite differential factors are rational. Points on the twist and its dual identify rationally by descent with the two invariant map spaces, exchanging the two if necessary. The product Poincaré pairing contracts the lattice with its dual and heights scale by $[T:k]$. Thus the comparison determinant for heights agrees with the ordinary regulator up to a rational factor. All remaining ordinary BSD factors are rational. This proves the product assertion without taking any root.

We next show $Z(V)/Z(\bar V)=1$. By complex Brauer induction, it suffices after extension to $L$ to show that for every linear character $\psi$ over each intermediate field $K$, the quotient $Z(\psi)/Z(\psi^{-1})$ is diagonal in $L^\times$. Indeed the conjugate of the induction formula is the corresponding formula with inverse characters. Diagonal membership descends from $L$ to $E$ because the chosen original vector repeats its entries above each embedding of $E$.

Here are details of the phase computation. Put $g=\dim A$, $\mathfrak f$ the conductor of $\psi$ and $a=N\mathfrak f$. Use conjugate bases for the two opposite eigenspaces of the point module. The regulator matrices are transposes on exchange, so their determinants cancel. With matching Betti bases the real cycles selected by $\psi$ and $\psi^{-1}$ agree, since both have the same sign at real places. The complex pair stacks also agree. For a normal basis generator $y$ of the cyclic field cut out by $\psi$ over $K$, write

$$
B_\psi=\prod_{\sigma:K\hookrightarrow\mathbb C}
\sum_h\psi(h)^{-1}\tilde\sigma(hy)
$$

with fixed extensions of the embeddings. The factor of the period depending on the character beyond its sign is $B_\psi^{-g}$. Indeed the de Rham generator $\sum_h\psi(h)^{-1}hy$ evaluates on the extensions $\tilde\sigma u$ as the resolvent at $\sigma$ times $\psi(u)$, giving its inverse in Betti-to-de Rham comparison. Normal basis independence ensures nonvanishing.

Let $\tau_\psi$ be $\sqrt a$ times the product of the finite local character root numbers, for the standard additive character. The following quantities are algebraic and transform by substitution of the conjugate character under all automorphisms of the algebraic numbers:

$$
\tau_\psi B_\psi,\qquad B_\psi B_{\psi^{-1}} .
$$

For the second product the two multipliers from changing extensions cancel. For the first, use [5, §§3.4, 5.5, 8.12]. Removing the norm denominators leaves finite Gauss sums with unit variable $x$, character $\psi_v(x)^{-1}$ and additive argument $x/c$ with $c$ accounting for conductor and different. Represent an automorphism on the finite normal field of all the data by arithmetic Frobenius at a suitable rational prime $p$ by Chebotarev. For the transformed character $\psi'$ the extra Gauss multiplier is $\prod_{v\mid\mathfrak f}\psi'_v(p)$ by changing the unit variable. The resolvent multiplier is $\psi'(p\mathcal O_K)$ by following the embedding cycles, whose lengths are the residue degrees. They cancel by triviality on the positive principal idèle. This proves the stated transformation law, in particular simultaneously over embeddings.

The functional equation and equal completion factors give $C_\psi/C_{\psi^{-1}}=(-1)^d\epsilon_\psi$ with $d$ the common order. By the same twisting rules,

$$
\epsilon_\psi=\epsilon_0(-1)^{\sum_{v\mid\mathfrak f}s_v}
\psi(\mathfrak N')(\tau_\psi/\sqrt a)^{2g},
$$

where $\mathfrak N'$ removes the primes of $\mathfrak f$ from the conductor of $A/K$, and $s_v$ is the split toric dimension. At ramified primes semistability gives unramified unitary Weil part of determinant one. Twisting removes inertia invariants and the original monodromy phase is $(-1)^{s_v}$ from minus Frobenius on the toric space. At infinity twisting by sign preserves the weight-one induced parameter. The untwisted sign $\epsilon_0$ is rational. Consequently the only remaining factor besides signs and character values in the quotient of normalized coefficients is

$$
\left(\frac{(\tau_\psi B_\psi)^2}{a B_\psi B_{\psi^{-1}}}\right)^g .
$$

The transformation laws put this vector in diagonal $L^\times$. This proves the quotient assertion. Combining product and quotient proves $Z(V)^2=1$.

## 2. An odd permutation relation

For each odd cyclic $C$ up to conjugacy, let $H_C=CP$ for the chosen $P$, and $b_C=\operatorname{Ind}_{H_C}^G1$. There is an odd positive integer $m$ such that $m1_G$ is an integral combination of permutation characters induced from subgroups of conjugates of the $H_C$, allowing also the $H_C$ themselves.

Indeed for an element $g$ write $g=g_o g_2$ with commuting odd and 2-primary parts. On the cosets fixed by $g_o$, the permutation $g_2$ has orbits of 2-power size, so $b_C(g)\equiv b_C(g_o)\pmod 2$. At an odd generator of $D$ the value can be nonzero only if $D$ is conjugate into $C$, since all odd-order elements of $H_C$ belong to $C$. For $D=C$ the value is $[N_G(C):H_C]$, odd. Thus ordering by size gives a triangular matrix invertible modulo two. Some integral combination $b$ of these characters has odd value on every element. The polynomial with roots the distinct values of $b$ has odd constant term and vanishes on $b$. Its positive powers are integral sums of permutation characters from intersections of conjugates by the coset product rule. Moving the constant term to the other side proves the assertion.

Therefore it suffices to prove the result for restrictions to each $H_C$, and also for the subgroups involved in the intersections. In fact only the $H_C$ must be treated. Before applying the polynomial relation, multiply each positive power $b^j$ by $V$. In each monomial use the projection formula on just its first permutation factor. The remaining factors times $V$ restrict to a virtual $E$-module of that $H_C$. Triviality for all modules there gives $Z(V)^m=1$, which suffices by the square assertion.

## 3. Separating the odd part without an even denominator

Write $H=C\rtimes P$. We will express each sum of a Gaussian Galois orbit of complex irreducible characters of $H$ as an integral combination of inductions of virtual Gaussian representations inflated from 2-group quotients. In doing so we may pass to $C'$ as in the theorem by factoring out the kernel on $C$. All the weights of $C$ in an irreducible form one $P$-orbit, and a cyclic group has a unique subgroup of each order, so this kernel is common to the weights and their Galois conjugates. After quotienting the weights are faithful. Inflating an induced expression to $H$ replaces each inducing subgroup by its preimage. We handle this point explicitly below.

Work now with $H'=C'\rtimes P$. Fix a faithful weight $\lambda$ of $C'$. Its stabilizer in $P$ is $P_0$, acting trivially on $C'$. The weight space is irreducible for $P_0$ and the representation is
$$
\operatorname{Ind}_{C'\times P_0}^{H'}(\lambda\otimes\theta)
$$
for that irreducible $\theta$. This follows by translating the weight space and using irreducibility. Conversely these induced characters are irreducible since any submodule is a sum of its weight spaces and has to contain every translate if it contains one. Two pairs give the same character exactly when related by $P$-conjugacy.

The Galois action over $E$ on faithful weights of $C'$ is transitive and independent of its action on the irreducibles of $P_0$. Indeed the cyclotomic exponents at odd order and at 2-power order are independent by the Chinese remainder theorem, with the latter constrained to fix $i$. Thus the desired orbit consists of the pairs with arbitrary faithful weight and $\theta$ in its Gaussian orbit $\mathcal O$, modulo identification by $S$. Every equivalence class of such pairs has size $[S:P_0]$, since the faithful weight alone has stabilizer $P_0$.

On $D=C'\rtimes S$ let $W$ be the permutation module on $C'$ for left translations and automorphisms, projected onto the faithful weight spaces. It is rational. More explicitly it is the following virtual permutation expression:
$$
W=\sum_{J\le C'}\mu(|J|)\operatorname{Ind}_{J\rtimes S}^{D}1.
$$
Indeed the coset module for $J\rtimes S$ is the permutation module on $C'/J$, embedded by taking sums on fibers. Each weight occurs once exactly when trivial on $J$, and the subspaces split by $S$-orbits of weights. Möbius inversion proves the identity on the full semidirect product.

Let $X$ be the virtual $E$-representation of $S$ supplied by the test. Inflate it to $D$. The desired orbit sum is precisely
$$
\operatorname{Ind}_{D}^{H'}(W\otimes X).
$$
To check multiplicities, at each faithful weight the $P_0$-module in $W\otimes X$ has character $\sum_{\theta\in\mathcal O}\theta$, since $P_0$ acts trivially on $W$. Hence each $S$-orbit of pairs occurs exactly once in $D$, and induction gives the stated $H'$ characters by transitivity. Distinct $S$-orbits in this list cannot merge in $H'$ since any merging element must stabilize $\mathcal O$.

Expanding the permutation expression and inflating back to $H$ now yields precisely inductions from $\widetilde J\rtimes S$, where $\widetilde J$ is the preimage of $J$ in $C$, of modules **inflated from $S$**. The odd subgroup acts trivially on each inducing module. Thus by inflation compatibility their arithmetic classes are the classes for 2-groups over the corresponding intermediate fields, trivial by [4]. This proves the assertion for each orbit sum by an integral expression over $E$, with no assumption about its prior realizability. Every actual $E$-character is a sum of these with integer multiplicities, and equality after scalar extension detects equality of virtual $E$-modules by semisimplicity. This finishes the proof under the local test.

## 4. Checking the test

When $P$ is abelian of exponent dividing four, every character of $P_0$ is linear and Gaussian, and extends to a character of $P$ by divisibility of the complex multiplicative group. The extension automatically has values in $E$.

Suppose instead that $P$ has exponent dividing four and $P/P_0$ is cyclic. The orbit $\mathcal O$ is a singleton since all eigenvalues of every element are fourth roots of unity. Thus $S$ stabilizes $\theta$ itself and $S/P_0$ is cyclic. A complex extension exists. In fact let $b$ lift a generator of order $q$ in the quotient and choose an intertwiner implementing its conjugation on an irreducible representation $\rho$ of character $\theta$. Its $q$-th power differs from $\rho(b^q)$ by a scalar by Schur's lemma. Rescaling by a $q$-th root makes the relation exact. The resulting extension has Gaussian values and is realizable over $E$ by the integral orbit-sum argument for 2-groups in [4]. Finally the automorphism group of a cyclic group of odd prime-power order is cyclic, yielding the claimed special case.

The test also holds for arbitrary abelian Sylow 2-subgroups if every relevant $P_0$ splits off as a direct summand of $P$. Extend each orbit sum by projection onto $P_0$, using its Gaussian realization by [4]. The argument makes no assertion of necessity. In particular, an extension failure for the representation on a stabilizer does not by itself produce a failure of coefficient descent.

## References

1. OpenAI, [The Birch and Swinnerton-Dyer conjecture for abelian varieties over number fields](https://github.com/openai/math/tree/main/preprints/The-Birch-and-Swinnerton-Dyer-conjecture-for-abelian-varieties-over-number-fields-December-25-2026), Theorem 1.1.
2. OpenAI, [Finiteness of Tate–Shafarevich groups of abelian varieties over number fields](https://github.com/openai/math/tree/main/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026), Theorem 1.1.
3. OpenAI, [Artin twists and the equivariant Birch and Swinnerton-Dyer conjecture](https://github.com/openai/math/tree/main/preprints/Artin-twists-and-the-equivariant-Birch-and-Swinnerton-Dyer-conjecture-December-25-2026), Theorem 1.1 and §10.4.
4. *Individual quartic twists over number fields* and *Gaussian descent for Artin twists of abelian varieties*, especially the section on integral induction for nilpotent groups. Only the cyclic quartic comparison and the 2-group induction argument are needed.
5. P. Deligne, *Les constantes des équations fonctionnelles des fonctions L*, Lecture Notes in Mathematics 349 (1973), 501–597. For Brauer induction see J.-P. Serre, *Linear Representations of Finite Groups*, Chapters 7–10.

# Independent solubility predicates on the same linear sections

Fix $b,r\ge1$. Choose any finite list of pairwise nonisomorphic number fields $K_i$ with
$$
                         b/2<[K_i: \mathbb Q]\le b.
$$
For each field prescribe an arbitrary computably enumerable set $S_i\subseteq\mathbb P^r(K_i)$ invariant under $\operatorname{Aut}(K_i/\mathbb Q)$. Use the usual effective encoding by rational coordinates in a fixed number field basis.

**Theorem.** Assume the OpenAI height input of [the linear section theorem](Sections.md) and the integer definability input of [Jaswal and Ryan, Theorem A](https://hexagonmath.org/pdf/2612.01489v1), which uses the proposed number-field $abc$ theorem. There is one smooth projective hypersurface over $\mathbb Q$ with a linear projection giving sections $H_t$ indexed by $\mathbb P^r$. For **every** number field $E$ of degree at most $b$ and every $t\in\mathbb P^r(E)$,
$$
 H_t(E)\ne\varnothing
 \quad\Longleftrightarrow\quad
 \exists\, i,\ \exists\,\sigma:K_i\xrightarrow{\sim} E
             \quad t\in\sigma(S_i).
$$
The following properties hold as well.

* Every such member is a smooth, geometrically integral hypersurface of general type. Its geometric automorphism group is trivial. Distinct parameters give geometrically nonisomorphic smooth members after passage to a common algebraic closure.
* The common base has a zero-cycle of degree one and points everywhere locally. Every adelic point of every smooth member survives the étale Brauer–Manin obstruction.
* One can require Lefschetz pencils on any prescribed finite list of rational parameter lines. In particular for $r=1$ a single Lefschetz pencil suffices.
* For a rational parameter $t$ the **exact list** of isomorphism classes of residue fields of closed points of degree at most $b$ on $H_t$ is the list of $K_i$ with $t\in S_i$. Every field on that list occurs at infinitely many distinct closed points.

This is simultaneous over all bounded-degree number fields, including the ones outside the finite list. In particular for any fixed $b$ one can prescribe independent computably enumerable predicates on rational parameters for any finite list of degree-$b$ fields, while excluding every point of smaller degree. The degree band is used to prevent automatic extensions of witnesses to other fields in the range.

**Proof.** For each $i$, represent $S_i$ in disjoint affine coordinate charts according to the first nonzero projective coordinate. Encode the coefficients in a rational basis of $K_i$ by integer numerators and nonzero integer denominators. The corresponding computably enumerable sets of integer tuples are Diophantine over the integers by the Davis–Putnam–Robinson–Matiyasevich theorem. Use the cited integer definition in $K_i$ on the integer variables. Inverse variables express nonzero denominators. This gives a finite union of affine varieties over $K_i$ with maps to the parameter space whose combined image on $K_i$-points is precisely $S_i$.

Take projective closures of their graphs. For each use [Poonen, Theorem 1.3](https://arxiv.org/pdf/0712.1782#page=2) on the open graph in its closure. The resulting projective variety maps to the closure with image on $K_i$-points exactly the rational points of the open graph. We use reduced structures, which suffice for point sets. Taking the disjoint union and multiplying by a copy of $\mathbb P^1$ gives $Y_i\to\mathbb P^r_{K_i}$ with image $S_i$ and infinitely many $K_i$-points above each such parameter. Empty predicates require no component.

Regard each $Y_i$ as a projective $\mathbb Q$-scheme by composition with $\operatorname{Spec} K_i\to\operatorname{Spec}\mathbb Q$. Its map to $\mathbb P^r_{\mathbb Q}$ is projective. Let $Y$ be their disjoint union. A point of $Y(E)$ chooses an embedding $K_i\hookrightarrow E$. Since $[E: \mathbb Q]\le b<2[K_i: \mathbb Q]$, that embedding is an isomorphism. Conversely any indicated embedding and parameter witness gives a point. Apply [the linear section theorem](Sections.md) to this $Y$. At rational parameters every witness over $K_i$ has exact degree $[K_i: \mathbb Q]$ since it lies on the embedded component with that constant field. A closed point accounts for only finitely many geometric representatives, proving the assertion of infinitude. $\square$

**An example of independent Galois behaviour.** Fix any finite list of degree-$b$ fields and take one parameter coordinate for each. Prescribe that the $i$-th field occurs precisely when a fixed universal machine halts on the integer in that coordinate, excluding nonintegral or missing coordinates. The statement at rational parameters now prescribes the Galois closures of all degree-$b$ residue fields simultaneously, with no other such fields. In particular a requirement involving their intersection or their compositum can distinguish the choices even though the underlying degree test is the same for each field. This construction concerns predetermined fields. It does not construct a number field with an arbitrary specified Galois group.

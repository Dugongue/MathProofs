# Demanding determinant values and determinant motion together

Fix a finite field $F=\mathbf F_q$ and write its multiplicative group additively as $C_m$, $m=q-1$, using a fixed generator. All reductions below are deterministic polynomial-time many-one reductions over $F$, on explicit arrays. A value in $C_s$ for $s\mid m$ always means reduction modulo $s$. A profile is the set of values of a specified determinant character on all transporters between two inputs. It is empty or a translate $x+L$ of the image $L$ on source automorphisms.

We allow bounded-order tensor systems with named based spaces and one simultaneous comparison throughout a list. We use the theorem in *One three-tensor carrying three arbitrary determinant characters*. Given up to three products of powers of the named determinants one can realize their entire simultaneous profile as the corresponding output coordinates of a pair of ordinary covariant three-tensors. A target basis change with prescribed determinant adds a constant to the corresponding coordinate. Independent named systems can be used together. In particular any decision using one character can use just the first determinant of an ordinary tensor pair. For self-comparisons the construction on the two identical sides is identical.

## 1. Two kinds of restrictions

Write $P_{s_1,\ldots,s_k}$ for the problem of requiring the respective first $k\le3$ determinants to vanish modulo $s_1,\ldots,s_k$. Thus $P_1$ is ordinary tensor isomorphism.

For each $p^e\parallel m$ and $1\le a\le e$, consider the following direction test on **one** tensor.

* $A_{p,a}$ asks whether the first determinant of its automorphisms is ever nonzero modulo $p^a$.

For $0\le j<e$ consider the following test on a **pair**.

* $W_{p,j}$ asks whether the first determinant profile contains the entire subgroup $p^j C_{p^e}$ after reduction modulo $p^e$.

For example $W_{p,0}$ requires every primary value to occur. In general $W_{p,j}$ requires both a value and sufficient freedom to vary it.

**Theorem 1.** These problems satisfy
$$
 P_1\le A_{p,j+1}\le W_{p,j}\le P_{p^{j+1},p^j},
 \qquad
 P_{p^j}\le W_{p,j},
 \qquad
 A_{p,j+1}\le P_{p^{j+1}} .
 \tag{1}
$$
Both $A_{p,a}$ and $W_{p,j}$ are nondecreasing in their indices under reduction. At the bottom $W_{p,0}$ is equivalent to the conjunction of $A_{p,1}$ and an independent ordinary comparison.

Indeed a subgroup $L$ of $C_{p^e}$ is $p^b C_{p^e}$ for some $0\le b\le e$. Its projection modulo $p^{j+1}$ is nonzero precisely for $b\le j$. This means both that the projection contains $p^j$ and that $L$ itself contains $p^j C_{p^e}$. Thus the desired coverage is equivalent to two conditions.

1. Some comparison has value zero modulo $p^j$.
2. Some independent source automorphism has value $p^j$ modulo $p^{j+1}$.

Indeed after condition 2 the value in condition 1 can be corrected to zero modulo $p^e$ by an automorphism, since every multiple of $p^j$ is available. Conversely a profile containing the stated subgroup gives both conditions by taking differences. This proves the upper reductions with a target offset for condition 2. For the lower reduction from $A$ use two identical copies as the compared pair. For that from $P_{p^j}$ add the $p^j$-multiple of a free line determinant to the measured character. Its contribution saturates the required subgroup. To increase the index of either problem by one multiply the measured character by $p$, reducing in the new projection. For $W$ the two conditions on the old profile are exactly the two conditions on the scaled profile at the increased index.

It remains to show $P_1\le A_{p,a}$. Let $n=p^e$, choose $\zeta\in F^\times$ of order $n$, and use the point algebra $F^{C_n}$ with primitive idempotents $e_i$. Include a line with injection taking its basis vector to $\sum_i \zeta^i e_i$. Any algebra automorphism permutes the idempotents. Preserving the injected line forces the permutation to be a translation $i\mapsto i+t$, with multiplier $\zeta^{-t}$ on the line.

Given two tensors $T,S$ of the same format, use one direct sum of $n$ copies of each mode, with coordinatewise module action of the point algebra. Mark the single tensor equal to the sum of $T$ in the triple of summands at zero and $S$ in the triples at the other positions. A translation lifts precisely if every tensor at a position is ordinarily isomorphic to the one at its image. This follows by applying the idempotents, and conversely the separate maps of summands suffice. If $T,S$ are isomorphic, translation by one lifts, giving a line multiplier of order $p^e$ and hence a nonzero value modulo $p^a$. Otherwise only the identity translation lifts. Compile this one system to a tensor retaining the line determinant. This finishes (1).

The decision for $W_{p,0}$ tests condition 2 together with ordinary isomorphism. Conversely a self-comparison measuring that direction and an independent ordinary pair with zero character contribution give exactly the desired conjunction. In particular this avoids presuming that an arbitrary self-comparison test can absorb a separate ordinary comparison.

## 2. Composite orders

Choose any nonempty set $I$ of primes dividing $m$ and, for each, a level $0\le j_p<e_p=v_p(m)$. Put
$$
 M=\prod_{p\in I}p^{e_p},\quad
 u=\prod_{p\in I}p^{j_p},\quad v=u\prod_{p\in I}p.
$$
Let $W(I,j)$ ask that the first determinant profile modulo $M$ contain $uC_M$. One can equally ask for containment of any given translate by using a target offset.

**Theorem 2.** $W(I,j)$ is equivalent to the conjunction of **independent** instances of $W_{p,j_p}$ over $p\in I$. It lies between $P_u$ and $P_{v,u}$ under one-instance reductions. Adding primes and increasing levels moves upward in this order.

Indeed every subgroup of a cyclic group splits as the product of its primary parts, so a single profile covers the requested subgroup precisely when it does so in every primary projection. Conversely take independent systems. Retain their characters in one determinant with coefficients the Chinese remainder projectors onto the selected primaries. This realizes that product, with empty profile if any comparison is impossible. When adding primes one can supply free lines for them. For the upper reduction use independent copies for the comparison modulo $u$ and the source automorphism required to take value $u$ modulo $v$, just as in (1). The lower reduction uses a free line with coefficient $u$.

There is a second interpretation. Given any nonempty list of required residues in $C_m$, shift the first residue to zero. Containment of the list by a transporter profile is precisely containment of the subgroup generated by the shifted residues. Thus arbitrary lists of demanded values of **one character**, with possibly different witnesses, reduce to these cases together with ordinary zero-value tests at primes where the shifted list is identically zero. For such an additional prime include $p^{e_p}$ in each of $u,v$ and require the automorphism offset to be zero there. The same bounds hold. No simultaneous witness over the list is required.

## 3. Exact one-probe cost of coverage

The upper bound $P_{v,u}$ in Theorem 2 is optimal for a model of one affine comparison of profile data, even when translations, independent copies and arbitrary auxiliaries are allowed. This is an information restriction, with no separation claimed under unrestricted many-one reductions.

Use the profile model of *The determinant interval over every fixed finite field* on a hidden empty set or coset $D=x+L\subseteq C_m$. One probe with target finite abelian group $B$ of exponent dividing $m$ is any finite disjunction of branches
$$
 b+\sum_i f_i(d_i)+\sum_i g_i(l_i)+h(w)=0
 \quad\text{in } B.
 \tag{2}
$$
All maps are homomorphisms, $d_i\in D$, $l_i\in L$ independently, $w$ ranges freely over another finite abelian group, and the offset $b$ is arbitrary. Each branch uses at least one $d_i$, possibly with coefficient zero. Thus the answer on the empty set is negative. For $B$ a quotient of $C_m^3$ a single branch can be used as a tensor test with that quotient, since only the image of the free variable matters. It can be generated by free lines, and each homomorphism from $C_m$ lifts to three characters by choosing a preimage of the generator's image.

**Theorem 3.** One such probe decides coverage of $uC_m$ if and only if
$$
 C_v\oplus C_{u'}\ \text{embeds in } B,\qquad
 v=\prod_{p^e\parallel m}p^{\min(e,1+v_p(u))},\qquad
 u'=\prod_{p^e\parallel m,\ p^e\nmid u}p^{v_p(u)}.
$$
Here $u$ is any positive divisor of $m$. In particular if all $j_p<e_p$, then $u'=u$. For omitted primary projections in Theorem 2, apply this statement to the selected modulus $M$.

The two conditions in Section 1 give sufficiency by combining primes. Each prime where the direction test is absent uses only the first cyclic factor, of full primary order. For necessity the answers cannot be negated since the empty profile fails and the full profile passes. Choose a branch accepting $D=uC_m$. It may not accept any negative profile. Vary only one primary component at a time, fixing the others at those of $uC_m$. A branch splits into independent primary equations. Write $p^e\parallel m$, $j=v_p(u)$ and restrict to the $p$-part. Factor out $\operatorname{im}h$, keeping the notation for the induced maps and offset.

Let $T$ be the subgroup generated by the images of all $f_i,g_i$ in this quotient, and put $a=\sum_i f_i(1)$. On a profile $x+L$ the condition is
$$
 b+xa\in \sum_i f_i(L)+\sum_i g_i(L).
$$
Acceptance of $p^j C_{p^e}$ implies $b\in p^jT$. Every distinct translate of that subgroup is negative, so the order of $a$ modulo $p^j T$ is exactly $p^j$. Thus $T$ has exponent at least $p^j$, proving what is required when $j=e$.

Now $j<e$. Every singleton is negative, so $b\notin\langle a\rangle$. Hence $p^j T$ is nonzero and the exponent of $T$ is at least $p^{j+1}$. For $j>0$ at least two cyclic factors of $T$ must have order at least $p^j$. Otherwise $a$ would be a generator in projection to the only large factor, since it has order $p^j$ modulo $p^j T$. Multiplying $a$ by $p^j$ would therefore generate $p^j T$, a contradiction. This proves the requisite embedding into $T$ and hence into $B_p$, since a quotient of a finite abelian group embeds back into the group by duality. Combining primes proves Theorem 3.

All the hidden profiles used here can occur on actual tensor comparisons by a free line measured with a coefficient and an output offset. The lower bound concerns whether one can perform the test by (2). Algorithms using additional properties of the tensor entries are outside this model.

For example, at $p^2\parallel m$, coverage of $pC_{p^2}$ interpolates between demanding value zero modulo $p$ and a pair of simultaneous constraints of orders $p^2,p$. Even testing one unrestricted determinant modulo $m$ cannot perform this coverage test by one probe. At squarefree $m$ the direction tests are still defined, but the second cyclic factor in Theorem 3 disappears.

# Determinants of isomorphisms of weighted finite étale algebras

Let $K=\mathbb F_q$ be given in an explicit polynomial basis. Let $A,A'$ be finite étale $K$-algebras of the same positive dimension $r$, with fixed ordered $K$-bases, and let $\lambda,\mu$ be units of the respective algebras. The geometric points are called labels. Each set of labels has a Frobenius permutation. A weight is the value of the specified unit at a label. An admissible map is a unital $K$-algebra isomorphism $U:A\to A'$ carrying $\lambda$ to $\mu$. Equivalently it permutes the geometric primitive idempotents from the first list to the second, matching weights and commuting with Frobenius.

**Theorem 1.** In deterministic time polynomial in the input length, including $\log q$, compute the number of admissible maps, the common square of their determinants when nonempty, and the number with any prescribed nonzero determinant. When the determinant is unique its actual value is computable in the same bound. Neither a factorization algorithm for arbitrary finite-field polynomials nor the construction of a particular isomorphism is needed.

## 1. Weight orbits and matching counts

Compare the minimal polynomials of $\lambda,\mu$. They must coincide. If they do, identify $L=K[\lambda]=K[\mu]$ by the specified map. This identifies the two sets of distinct geometric weights. All isomorphisms sought are now $L$-linear.

Fix one Frobenius orbit of weights of length $e$. Over a representative weight, the return permutation after $e$ steps has $m_l$ cycles of length $l$. Each such cycle gives a single label orbit of length $el$. Require identical profiles on the two sides. This condition is sufficient. Choose a pairing of the cycles of each length, and a rotation in each pair. Extend by Frobenius to the other weights in the orbit. The count on this orbit is
$$
 \prod_{l\ge1}l^{m_l}m_l!.
$$
Multiply over weight orbits to get $M$. Empty comparisons have count zero.

These operations do not require listing geometric points. Here are implementation details.

* In any finite étale algebra $B$ write $F(x)=x^q$, a $K$-linear map. The summand with labels fixed by $F^j$ is the common annihilator of $b^{q^j}-b$ for basis elements $b$ of $B$. After splitting, these differences test equality of the two evaluations at each label. Subtract the summands for proper divisors to get exact orbit length $j$. Use sums, intersections and complementary idempotents. Only $j\le r$ is needed.
* Split $L$ by weight orbit length $e$. In each part split $A,A'$ by label orbit lengths $el$. The rank over a geometric weight of the length-$el$ summand is $lm_l$. Compute this rank as an integer, even in characteristics dividing $l$. For example, express each summand as a quotient of a free $L$-module on its $K$-basis, computing the relations by $K$-linear algebra. Row reduction over $L$ splits at zero divisors using kernel and image of multiplication. On each surviving summand an invertible pivot can be used, and one obtains a basis over that summand. This computes the ranks and decomposes $L$ into regions of constant profile. Refine simultaneously for both inputs.
* A region of $K$-dimension $b$ in $L$ contributes $b/e$ weight orbits. Only polynomially many regions can occur since they are disjoint nonzero summands of $L$. These operations also give all changes between the original bases and the adapted ones. We count at most $r!$ maps.

An algebra isomorphism preserves the trace pairing $(x,y)\mapsto\operatorname{Tr}_{A/K}(xy)$. If $G,G'$ are its nonsingular Gram matrices on the two sides then
$$
 d_U^2=\det G/\det G',\qquad d_U=\det_K U.
$$
In characteristic two this determines $d_U$ by raising the ratio to $q/2$. Assume odd characteristic below.

## 2. When both signs occur

After fixing any matching the remaining freedom on one weight orbit comes from rotating a length-$l$ cycle, simultaneously at its $e$ weights, and exchanging two such cycles. These operations generate all remaining permutations there. Their signs on geometric labels are
$$
 (-1)^{e(l-1)}\quad\text{and}\quad (-1)^{el}.
$$
A rational self-isomorphism has the same determinant as its permutation after scalar extension. It follows that both signs occur exactly when **some odd $e$** has an even $l$ present or has $m_l\ge2$ for some $l$. In this case each of the two solutions of the square equation occurs $M/2$ times. Testing a prescribed determinant needs only its square.

Otherwise there is one determinant. We compute it without choosing a square root. Decompose by the matching regions from Section 1, using the same order on both sides. For each region we give the determinant in adapted bases. If $B,B'$ have as columns those bases expressed in the original ones, the final determinant is the product of the regional answers times $\det B'/\det B$. Subsequent decompositions use the same convention.

## 3. Weight orbits of even length

On such a region all factors of $L$ have degree $e$. The two algebras are free of the same rank over this $L$. Choose bases separately over $L$, and for the resulting $K$-bases use the same ordered $K$-basis of $L$ in every coordinate on both sides. The relative trace pairings over $L$ are nonsingular, since all extensions are étale. Let $u\in L^\times$ be the ratio of their Gram determinants, source divided by target. Thus $u=v^2$ for the relative determinant $v$ of any matching, which exists by Section 1.

Put $h=(q^e-1)/(q-1)$. Since $q$ is odd and $e$ even, $h$ is even. On each field factor the norm of $v$ to $K$ is $u^{h/2}$. Therefore $u^{h/2}$ lies in $L^F$, the fixed subalgebra of the $q$-power map. The required determinant in the adapted bases is
$$
 \det_K\!\left(m_{u^{h/2}}\bigm|_{L^F}\right),
$$
where $m$ denotes multiplication. Indeed restriction of scalars takes the relative determinant to its norm, and $L^F$ has just one copy of $K$ per weight orbit. Taking the product on $L$ itself would repeat each factor $e$ times. The exponent has $O(e\log q)$ bits.

## 4. Weight orbits of odd length with a single sign

Every occurring $l$ is odd and occurs once per weight in its region. Decompose further by $l$. Write $C,C'$ for the corresponding summands of $A,A'$. There is exactly one label orbit over each weight orbit in this region and summand. Thus the inclusions from the common weight algebra identify $L^F$ with $C^F$ and $(C')^F$. In particular we know the action of any admissible map on these fixed subspaces, including the identification of their bases.

On $C$ take the alternating form
$$
 \omega(x,y)=\operatorname{Tr}_{C/K}\bigl(x(F-F^{-1})y\bigr),
$$
where $(F-F^{-1})y$ means $F(y)-F^{-1}(y)$. The trace pairing makes $F^{-1}$ adjoint to $F$. Its nondegeneracy gives radical $\ker(F-F^{-1})=C^F$, since $F$ has odd order and a vector fixed by $F^2$ is then fixed by $F$. This argument works when the characteristic divides a cycle length. The quotient by the radical has a nondegenerate alternating form. Use the identical construction on $C'$.

Use bases beginning with the same basis of $L^F$ embedded on each side and extend arbitrarily. The determinant on the initial subspace is one in these bases. If $J,J'$ are the alternating matrices on the quotients, the remaining determinant is
$$
 \operatorname{Pf}(J)/\operatorname{Pf}(J').
$$
Indeed the quotient map $V$ satisfies $J=V^{\mathsf T}J'V$ and the Pfaffian congruence identity gives the formula. The identity holds over the integers as a polynomial identity, for example by first proving it with exterior powers in characteristic zero, and hence survives reduction. The empty Pfaffian is one. Simultaneous row and column swaps and elimination of a nonsingular two-by-two alternating pivot compute the Pfaffian in polynomial time by the same identity, keeping the signs of swaps.

This finishes the determinant calculation. No trace-zero complement to the constants, no averaging by a group order and no division by a cycle length in $K$ occur.

## 5. Many potential scalings

For nonzero weights $\lambda,\lambda'$ one can perform the comparison with $\mu=a^{-1}\lambda'$ for **all** admissible $a\in K^\times$ together. Every candidate occurs among the ratios in $A\otimes_K A'$ represented by $\lambda^{-1}\otimes\lambda'$. Take the subalgebra generated by this element and quotient by $a^q-a$, with $a$ its generator. After splitting, equal ratios have coalesced and exactly the rational ratios survive. The result is a split algebra of dimension at most $r^2$.

All preceding procedures may be performed over this parameter algebra pointwise. Split by idempotents whenever a zero test differs across parameters, including for choices of bases, ranks and discrete profiles. There are at most $r^2$ leaves. Frobenius on label algebras fixes the split parameter algebra pointwise. Integer counts are kept separately on each branch, and a final branch with a common count contributes that count multiplied by the dimension of its parameter summand. This is ordinary linear algebra over explicit multiplication tables, as in [finite label calculations](../RigidTensorComparison/Algebra.md).

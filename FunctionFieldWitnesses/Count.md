# Multiplication from one comparison of branch counts

This is a reduction to a **stronger language**. Its interest is that the added predicate can be restricted to a single explicit family of elliptic curves with the same constant $j$-invariant. It isolates one possible missing step in [problem 276](https://www.proofatlas.ai/open-problems/#problem-provisional-top500-omission-waves-010-014.018). We give both directions for definability on these particular codes. We establish no equivalence between general undecidability and definability of multiplication on any prescribed representation.

## 1. Codes and four branch values

Take $K=\mathbf C(t)$,
$$
 F(X)=X^3-X+1,\quad E:y^2=F(x),\qquad D:F(t)Y^2=F(X).
$$
As in Denef's elliptic construction (J. Denef, *The Diophantine problem for polynomial rings and fields of rational functions*, Trans. AMS 242, 1978), $P=(t,1)$ corresponds to the identity of $E$ over the splitting curve. The invariant $j=-6912/23$ is rational and nonintegral, hence there is no complex multiplication. A rational point of $D$ amounts by descent and properness to an odd morphism $E\to E$, necessarily $[m]$ followed by translation by a two-torsion point. Consequently $2D(K)$ is exactly $\{C_n=[2n]P:n\in\mathbf Z\}$. The code domain, addition and constant $C_1$ are existential via the group law, with infinity handled by a separate affine chart.

Let $R_n$ be the $X$-coordinate of $C_n$ as a map on the $t$-line, with $R_0=\infty$. If $\pi:E\to\mathbf P^1$ is the $x$-coordinate, then
$$
 R_n\pi=\pi[2n].
$$
For $n\ne0$ the degree is $4n^2$. All its branch values lie in $\pi(E[2])$, by the chain rule and étaleness of multiplication. In particular every inverse image of a value outside this set consists of $4n^2$ distinct points.

Choose distinct $a,b$ satisfying $3X^4-6X^2+12X-1=0$. These are the $x$-coordinates of nonzero three-torsion, by the duplication formula. The two further values $0$ and $1/4$ come from $Q=(0,1)$ and $2Q$. Both are nontorsion since $2Q$ has nonintegral $x$-coordinate and the Nagell–Lutz theorem applies to the given integral short equation. None of these four values is in $\pi(E[2])$.

## 2. The count

Define a nonzero rational function by a fixed expression on two codes,
$$
 h(u,v)=\frac{R_u-a}{R_u-b}\,\frac{R_v}{R_v-1/4}.
$$
Each fractional linear expression has value one at infinity. A point simultaneously hitting a selected torsion value under $R_u$ and a selected nontorsion value under $R_v$ would lift to a point of $E$ with a nonzero multiple torsion and another multiple nontorsion. This is impossible. The argument includes poles and zeros, and a zero index simply contributes no points.

For $h\in K^\times$ write $B(h)$ for the number of places of bad reduction of $hY^2=F(X)$. It equals the number of places of odd order of $h$, including infinity. Indeed an even local order makes $h$ a square in the completion. At odd order the quadratic twist has nontrivial inertia acting by negation on the Tate module, impossible at good reduction. Thus the simple zeros and poles above give exactly
$$
 B(h(u,v))=8(u^2+v^2).
$$
This counts the support, with no weighting by multiplicity. For these functions it also equals the number of branch points of the associated quadratic cover, taking zero for the split case. Each such twist has a rational origin, so mere solubility of the twists themselves gives no comparison.

**Theorem.** The following equality is equivalent to $xy=p$:
$$
 B(h(x+y,p-1))=B(h(x-y,p+1)).
$$
In fact the left count minus the right count is $32(xy-p)$. The formula applies to all signs and zeros. An existential definition of equality of counts even just on pairs of this form would give an existential definition of integer multiplication. Conversely, multiplication on the codes would allow comparison of $u^2+v^2$ and $r^2+s^2$ by an existential formula for any two pairs of codes. For a predicate on functions promised to come from this family, existentially guess their representing codes, using the same $a,b$ for both. The displayed count shows that numerical equality is independent of any ambiguity. One may fix $a,b$ in the comparison problem or allow them as supplied valid parameters.

Consequently the positive existential theory with this added comparison is undecidable by the Davis–Putnam–Robinson–Matiyasevich theorem. The reduction needs no given complex coefficients. Guess $a,b$ by their equations and $a\ne b$, or use joint algebraic parameters with one primitive element if the comparison formula is for a particular conjugacy orbit. All conjugates give the same identities by automorphisms fixing $t$. Inverse variables implement inequations. After replacing a putative comparison by ordinary existential field formulas, systems combine using $f^2-tg^2=0$ and finite disjunctions by products. This would be a reduction to exactly the single-polynomial input language of the question.

**Tolerance.** An existential test which accepts equality and can accept a false comparison only within a fixed additive error $M$ also suffices on the full two-index family. Multiply all four indices in the displayed comparison by a common fixed positive integer $k$ with $32k^2>M$. Code scaling is repeated addition. This addresses additive error only.

## 3. Why this does not finish the reduction

The predicate compares two *numbers* of branch points. An isomorphism between covers, equality of their branch sets, or a point on a single twist would impose a different condition. For instance $(u,v)=(1,0)$ and $(0,1)$ give identical counts and disjoint nonempty supports.

There is an additional obstruction for an unrestricted comparison on arbitrary nonzero rational functions. By [the proper image lemma](Sections/Proof.md), such a comparison cannot be given by a proper witness over the pair of nonzero functions. On the complex line of parameters $s$ compare $t(t-s)$ to $t(t-1)$. Both counts equal two for $s\ne0$. The first drops to zero at $s=0$. Thus the success locus is $\mathbf C^\times$, contradicting that lemma. This last argument concerns the unrestricted predicate, not the coded promise or all affine witnesses.

For a comparison implemented on the indexed family by witnesses in [the growth theorem](Growth.md), the witnesses used to certify correct multiplication must themselves incur at least order $|xy|^2$ bad places away from the bounded rows and columns. This leaves a concrete gap between having a numerical invariant and expressing a comparison inside the field.

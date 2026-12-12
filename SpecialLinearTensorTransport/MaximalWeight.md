# A circuit obstruction for preprocessing with simultaneous lifts

Fix $k=\mathbb F_q$ with $q>2$. Write $\Delta=\sum_i e_i\otimes e_i\otimes e_i$ and let $\Delta_z$ have coefficient $z\in k^\times$ instead of $1$ on its first triple. We use the natural action on all three modes. A comparison partner, for instance $\Delta$, may be fixed throughout.

Let $B$ take $n$-cubes to ordered systems of tensors of bounded order, on auxiliary spaces and duals of polynomial total dimension. Let $H$ be the product of the auxiliary general linear groups. Assume

$$
 \forall g\in\mathrm{SL}_n(k)^3\quad \exists h\in H\quad
 \forall T\quad B(gT)=hB(T).
 \tag{1}
$$

The choices need not agree under composition. Suppose that for some $z$ the two outputs at $\Delta,\Delta_z$ lie in different $H$-orbits. Let $d$ be the maximum total degree of a reduced coordinate of $B$, using individual exponents below $q$. Write $\kappa=2+3/(q-1)$.

**Theorem.** For sufficiently large $n$, if
$$
                       d\le n+\frac{n}{2\kappa},
                       \tag{2}
$$
then the characteristic is two and division-free arithmetic circuits for the reduced coordinates have total size at least
$$
           \exp\left(\Omega_q\left(\frac{\log^2 n}
                                        {(\log\log n)^2}\right)\right).
           \tag{3}
$$

The same bound holds for circuits computing just the point values if each formal output monomial has at most $c_q\log n/(\log\log n)^2$ distinct variables of exponent at least $q$, for sufficiently small $c_q>0$.

The comparison matters for [Chen et al., Question 1.9](https://arxiv.org/html/2306.03135v2#S1.SS5) whenever $z\notin\{1,-1\}$. In fact the rank-one lines in the diagonal slice space are exactly its coordinate lines. Any comparison permutes these lines, forcing monomial changes in the other two modes with common permutation, and then also in the first mode. The product of the three determinants is $z$ times a permutation sign. This test family alone places no demand on an algorithm allowed to branch freely on coordinates. The restriction is on global lifts (1) and on how preprocessing is computed. The final invariant test on the output can be arbitrary.

The argument joins the local lifts of [Aligned](Aligned.md) to the matching argument of [PointCost](PointCost.md). There is no assumed scalar relative invariant among the outputs. Two issues are forcing all three weights at once and recovering enough permutation symmetry after passing to one coefficient function.

## 1. A weight from the diagonal

Expand $B$ in reduced monomials with vector coefficients. At least one monomial with nonzero coefficient supported on the triples $(i,i,i)$ has a common nonzero degree residue on all but $O(1)$ indices modulo **some** maximal prime power $m$ dividing $q-1$.

Indeed, apply Sections 1 and 2 of [Aligned](Aligned.md) to just the first mode, one such $m$ at a time. For each monomial with nonzero coefficient choose a nonzero projected piece. Its row degrees are constant modulo $m$ outside a set of bounded size. If for all monomials supported on the indicated triples this common residue were always zero, the assembled auxiliary change for $\operatorname{diag}(\zeta,1,\ldots,1)$ would agree on their coefficients with the input change, where $\zeta$ has order $m$. This follows piece by piece since any two exceptional sets have bounded union. All other monomials vanish throughout the diagonal subspace, which is preserved by the change. Composing these lifts on that subspace for the generators of all prime-power factors would identify the two outputs, a contradiction.

Let $W$ be the span over $k$ of all coordinates precomposed with $\mathrm{GL}_n(k)^3$. This is a space of point functions. By (1), precomposition by the special linear product preserves the original coordinate span. There are only $(q-1)^3$ cosets, for which we can choose diagonal representatives. Consequently $W$ has polynomial dimension, its reduced degrees stay at most $d$, and every member is a linear combination of polynomially many diagonally rescaled coordinates. This last point also preserves the monomial restriction on circuits for point values.

Decompose for the full three diagonal groups, with weights recorded as degrees modulo $q-1$ in each mode. These groups split over $k$ and have order prime to the characteristic. Every occurring weight has all but a bounded number of entries equal in each mode. Indeed its permutation orbit has size at most $\dim W$. If the most frequent value in one mode has multiplicity $b$, then $b\ge n/(q-1)$ and $\binom nb\le\dim W$, forcing $n-b=O(1)$.

The monomial above survives in some coordinate projected to its weight space. Its three degree lists agree, and their common majority modulo $q-1$ is nonzero by reduction modulo $m$. Under (2) this majority can only be $1$, since a larger representative would require degree at least $2(n-O(1))$.

## 2. Maximizing the exceptions

Among occurring weights with majority $1$ in all three modes, choose one maximizing the total number of entries different from $1$. Take any nonzero $f$ in its weight space. In each mode $f$ is invariant under the special linear group on the indices of weight $1$.

To prove this, fix two such indices $i,j$ in one mode. Take the span of the translates of $f$ by the general linear group on this pair. This span is torus stable, and on the subgroup of the full torus having equal entries at $i,j$ it retains the original character by commutation. Its possible weights therefore change only the two entries, to $1+r,1-r$ modulo $q-1$. Any nonzero $r$ contradicts maximality. Thus the full torus acts by scalars on this span. Conjugating a shear with parameter $a$ by a diagonal with ratio $t\ne1$ gives a shear with parameter $ta$ and the same action, so the shears with parameters $(t-1)a$ act trivially. The elementary generators give the assertion.

Consequently permutations of those indices transform $f$ by their sign. This follows by correcting the determinant with one diagonal entry whose weight is $1$.

## 3. Restriction

Choose a reduced monomial of $f$ with nonzero coefficient and degree $D$. In mode $i$ let $b_i=O(1)$ count the exceptional indices. Every other index occurs at least once. After reserving one occurrence for each of those indices there are $e_i=D-n+b_i$ occurrences left. Delete triples meeting any exceptional index or any repeated index in any mode. Mode $i$ costs at most $e_i+e_i/(q-1)$ deletions, since each repeated nonexceptional index consumes at least $q-1$ extra occurrences. The number $L$ of isolated triples retained satisfies
$$
 L\ge D-\frac q{q-1}\sum_i e_i
   = n-\kappa(D-n)-O(1)\ge n/2-O(1).
$$
In odd characteristic swapping two of these triples simultaneously in the three modes fixes the monomial and negates its coefficient, which is impossible.

In characteristic two set the entries crossing between the isolated block and its complement equal to zero. In degree $L$ on the free block only perfect matchings occur since every weight there is $1$. Independent permutations act transitively and fix $f$. The coefficient of this matching sum is a nonzero reduced polynomial in the complementary block by the chosen monomial. Specialize that block at a point where the coefficient survives. Extract degree $L$ by truncation in a scaling variable. This gives, up to a nonzero scalar, $I_L$ of [FormalCost](FormalCost.md) at polynomial overhead from a formal circuit for the reduced $f$.

By the projection there, [OpenAI, Theorem 1.1 on Hamiltonian cycle](https://github.com/openai/math/tree/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Circuit-lower-bounds-for-Hamiltonian-cycle-and-the-permanent-November-24-2026) gives (3). This step uses the cited circuit theorem as an input. For point circuits first take the linear combination from Section 1, then use the remainder expansion of [PointCost, Section 3](PointCost.md), costing $n^{O_q(u+1)}$ times the circuit size for at most $u$ high-exponent variables per monomial. Choosing $c_q$ sufficiently small absorbs this loss.

An adaptive procedure making invariant tests subject to these conditions must distinguish the two inputs at a first divergent node to return different answers. The theorem applies there if the hypotheses hold on the entire input space at that node. It imposes no lower bound on arbitrary oracle reductions, on enforcing equivariance only along a particular branch, or on unrestricted finite-field circuits.


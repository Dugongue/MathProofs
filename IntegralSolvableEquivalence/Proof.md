# Integral and solvable equivalence do not determine stabilizers

We answer three group questions from [Prasad, Question 1](https://www.math.iitb.ac.in/~dprasad/advances.pdf#page=3) and [Sutherland, Questions 3.6 and 4.1](https://arxiv.org/pdf/2104.01956). We use left coset actions. Passing to right actions by inversion makes no difference.

Call $H_1,H_2\le G$ integrally equivalent if the permutation lattices $\mathbb Z[G/H_i]$ are isomorphic. Call them solvably equivalent if the coset sets restrict to isomorphic sets for every solvable subgroup of $G$.

**Results.**

1. Integral equivalence need not imply solvable equivalence, even with solvable ambient group. This gives an affirmative answer to Sutherland's Question 3.6.
2. Integrally equivalent subgroups can be nonisomorphic, even inside a solvable group. Thus neither conclusion proposed in Prasad's Question 1 is forced.
3. Solvably equivalent subgroups can be nonisomorphic, giving a negative answer to Sutherland's Question 4.1. One can even impose integral equivalence simultaneously.

All three assertions allow core-free stabilizers. The first two use Hertweck's theorem on normalizers in integral group rings. We give an elementary construction for the third and use Scott's integral equivalence theorem only for the simultaneous refinement.

## 1. A unit in a group ring

Use [Hertweck's Theorem A, stated as Theorem 3.7 here](https://d-nb.info/1029460787/34#page=34). There is a finite metabelian group $E$ with a non-inner automorphism $\alpha$ implemented by a unit $u\in\mathbb Z[E]^\times$, so $\alpha(b)=ubu^{-1}$. See also [Hertweck's work on integral group rings](https://annals.math.princeton.edu/articles/10997).

Take $G=E\times E$ acting transitively on the set $E$ by
$$
(a,b)x=axb^{-1},\qquad (a,b)*x=ax\alpha(b)^{-1}.
$$
Right multiplication by $u^{-1}$ gives an integral isomorphism of the two lattices because $b^{-1}u^{-1}=u^{-1}\alpha(b)^{-1}$. The stabilizers of the identity are the diagonal and the graph $\{(\alpha(b),b)\}$. They are not conjugate, since conjugating the diagonal gives the graph of an inner automorphism. The whole group is solvable and distinguishes the two sets. If desired quotient by their common action kernel, which is common because the permutation lattices are isomorphic. The actions remain distinct and become faithful.

## 2. Turning nonconjugacy into nonisomorphism

Start with nonconjugate equal-order subgroups $H_1,H_2$ of a finite group $G$. Write $X=G/H_1$. Choose an odd prime $l$ not dividing $|G|$, and let $T$ be dihedral of order $2l$. Form
$$
L=T^X\rtimes G,\qquad J_i=T^X\rtimes H_i
$$
using the permutation of coordinates. The coset actions are precisely the original actions inflated to $L$. Thus integral equivalence is preserved, as is solvable equivalence since solvable groups have solvable images.

The number of normal subgroups of order $l$ in $J_i$ is exactly $|X^{H_i}|$. Indeed any such subgroup maps trivially to $H_i$, so is a line in the elementary abelian group of rotations of the factors. The independent reflections invert single coordinates. An invariant line must be a coordinate axis since $l$ is odd. Such an axis is normal precisely when its coordinate is fixed by $H_i$. Now $H_1$ fixes the identity coset and $H_2$ fixes none since inclusion in a conjugate of $H_1$ would be equality. Thus $J_1,J_2$ are not isomorphic.

For a faithful version embed these two subgroups in the first copy of $L$ in
$$
W=(L\times L)\rtimes C_2
$$
with the involution swapping factors. The core is trivial by conjugation to the other factor. Induction of the two coset actions from the first copy preserves integral equivalence. It also preserves solvable equivalence. Indeed for any solvable $S\le W$, decompose the induced sets over the double cosets of $S$ and that first copy. On each piece one induces a restriction to a conjugate of an intersection with $S$, which is solvable, so corresponding pieces are isomorphic.

Apply this construction to Section 1. All ambient groups remain solvable, proving the second assertion. Nonisomorphic subgroups cannot become conjugate in any common overgroup.

## 3. Solvable tests

Here is a construction requiring only that $P$ be a finite nonsolvable group, for instance $A_5$. Using the Möbius function of its subgroup lattice take the virtual $P$-set
$$
Z=\sum_{H\le P}|H|\mu(H,P)[P/H],
$$
summing over actual subgroups. At $K\le P$ its mark equals
$$
\sum_{g\in P}\sum_{g^{-1}Kg\le H\le P}\mu(H,P).
$$
This is zero for every proper $K$ and equals $|P|$ for $K=P$. Split the positive and negative terms and add a regular orbit to both sides. This gives two faithful actions of the same size $d$ which restrict isomorphically to every proper subgroup. Indeed all subgroup marks on each restriction agree, and the full mark table is triangular on transitive sets ordered by subgroup size with nonzero diagonal.

Let $\iota_i:P\to G=\mathfrak S_d$ be the two embeddings. Their images $H_i$ are nonconjugate because the numbers of common fixed points in the natural action differ. To see solvable equivalence, fix a solvable $S\le G$. For each $K\le S$, the number of fixed cosets in $G/H_i$ is
$$
\frac1{|P|}\sum_{\varphi:K\hookrightarrow P}
\#\{g\in G:g^{-1}xg=\iota_i(\varphi(x))\ \text{for every }x\in K\}.
$$
Every image of $\varphi$ is proper, so the two embeddings on that image are conjugate as permutation actions. Hence corresponding counts agree. All marks on $S$ agree, proving isomorphism of the restricted sets. Applying Section 2 proves the third assertion without an integral hypothesis.

For the simultaneous refinement use [Scott's theorem as stated by Prasad, Theorem 1](https://www.math.iitb.ac.in/~dprasad/advances.pdf#page=3), giving two nonconjugate integrally equivalent $A_5$ subgroups of $\mathrm{PSL}_2(\mathbb F_{29})$. These are also solvably equivalent. Indeed integral equivalence gives equal marks on groups with a normal $p$-subgroup and cyclic prime-to-$p$ quotient, by reduction modulo $p$ and the Brauer quotient on permutation modules as in [the modular mark argument](../EtaleNilradical/Proof.md). Every proper subgroup of $A_5$ is of this kind, since it lies in $A_4$, a dihedral group of order ten, or $S_3$. This list follows by considering the orbits on five points in the intransitive case, and the Sylow five-subgroups in the transitive case. In the latter case containing all six would give the whole group since the five-cycles generate. A solvable subgroup with any fixed coset therefore has the indicated form. The remaining solvable marks are zero on both sides. Section 2 now gives the simultaneous conclusion.

## 4. Arithmetic consequence and scope

For the solvable examples of Section 2 use the [solvable realization with cyclic decomposition groups in Sonn's proof of Theorem 2.2](https://arxiv.org/pdf/math/0612528#page=4). The two fixed fields have the same Galois closure by core-freeness and nonisomorphic groups over the respective fields in that closure. Their integral permutation modules are isomorphic. The fields are locally isomorphic everywhere since equal permutation characters give the same marks on every subgroup of each cyclic decomposition group. The group counterexample in Section 1 alone therefore does not settle whether integral equivalence always implies local isomorphism of number fields.

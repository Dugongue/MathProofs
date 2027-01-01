# Checking the affine hypothesis on arbitrary graphs

Fix a positive integer $b$. Write $\mathcal D_b$ for the class of finite simple graphs, optionally with named vertex colors, having at least two vertices and **full** automorphism group primitive affine $V\rtimes K$ with $t(K)\le b$ in the notation of [Bounded](Bounded.md). Here $t(K)$ is the largest number of summands in a direct sum decomposition of the translation space permuted by the point stabilizer.

**Theorem.** The following are ordinary languages in $\mathsf{UP}$:
$$
\begin{aligned}
 &\{X:X\in\mathcal D_b\},\\
 &\{(X,Y):X\in\mathcal D_b,\ X\cong Y\},\\
 &\{(X,Y):X,Y\in\mathcal D_b,\ X\not\cong Y\}.
\end{aligned}
$$
There is a partial unambiguous polynomial-time function with domain exactly $\mathcal D_b$ returning the full automorphism group and the translations. Its analogue on $\mathcal D_b\times\mathcal D_b$ returns the entire comparison coset or emptiness. In particular the two comparison outcomes have exact domain checks. This does not give a certificate for the complement of $\mathcal D_b$.

The proof makes two additions to Bounded. First we test the summand bound on the proposed group even in the large case. Then we exclude non-affine full groups. This second step uses that the input relations have arity at most two.

## 1. Checking the summand bound on a proposal

As in Bounded, a proposed group $H$ must itself be primitive affine with translations $V'$ and irreducible linear stabilizer $J$. Work throughout in these proposed coordinates, with $n=p^d$. We do not assume anything yet about the full group beyond $H\le G$. Enforce $t(J)\le b$ as follows. The small case is already tested by [Bounded small groups, Section 1](BoundedSmall.md).

For a large proposal use the successful systems of Bounded, Section 3. Require at least one with the following additional properties. Use $T$ from that system, a perfect normal subgroup of $J$, and the projected quasisimple groups $D_i'$. They are transported to one another by $J$, have projective orders greater than $n^{10}$ and $T$ projects onto each. Check these properties, $\dim_{\mathbb F_p}\operatorname{End}_T(V')\le 2bd$, and triviality of the fixed **space** $(V')^T$. Also require one of the following alternatives.

1. The order of the simple quotient of $D_i'$ is divisible by $p^{d+1}$.
2. $D_i'$ is certified isomorphic to $\operatorname{Alt}(l)$ with $l$ sufficiently large, say $l\ge 32$.

It is enough to use the first coordinate. In the second test we only need a procedure that is sound and succeeds on the large natural alternating actions of [Large](Large.md). On the commutant coordinates of that chapter recover the lines and stars from the rank-two three-cycles as in Section 4 there. Let the generators permute the stars, requiring this action to be defined and to have image in $\operatorname{Alt}(l)$ of order $l!/2$ equal to the group order. These are deterministic permutation group tests proving the required isomorphism. On a true repeated deleted module they succeed by the same line calculation. Failures or excess costs discard that system only.

A true large group in the family has a qualifying maximum system. Normality and irreducibility give the zero fixed space. For the natural classical groups in Large the first alternative holds. In natural dimension $m$ over the vector field of size $q$, the classical order formulas give
$$
      |D_i'/Z(D_i')|_p\ \ge\ q^{m^2/5},\qquad |D_i'|\le q^{m^2}
$$
for sufficiently large $m$, where the left side denotes the $p$-part. Indeed the exponents over $q$ are $m(m-1)/2$ for special linear, $m^2/4$ for symplectic, $m(m-1)/4$ for unitary with square vector field, and $s(s-1)$ or $s^2$ for orthogonal dimensions $2s$ or $2s+1$. The center has order prime to $p$. See [Cameron, Notes on Classical Groups](https://maths.qmul.ac.uk/~pjc/class_gps/cg.pdf). Now use the projective order bound and take the original threshold $C$ large enough for all these dimension requirements.

**Claim.** On any qualifying system, $T$ fixes every summand of every $J$-permuted decomposition setwise.

In the first alternative, $T$ has no nontrivial homomorphism to $S_d$. Its simple diagonal quotients from [Strips, Section 2](Strips.md) have $p$-part exceeding that of $d!$, and its remaining kernel is central. More explicitly, in any nontrivial image of this perfect group some quasisimple direct factor has nontrivial image and hence retains its simple quotient as a section. This is impossible in $S_d$.

In the second alternative the centerless projections make $T$ a direct product of alternating groups of degree $l$. As $l!/2>p^{10d}$,
$$
             d<\frac{l\log_2 l}{10\log_2 p}<\binom l2 .
$$
Suppose one factor moves some summand $U$ of a $J$-permuted decomposition. Its orbit is the natural $l$-point action by the small-index theorem for alternating groups (Dixon and Mortimer, *Permutation Groups*, Theorem 5.2A, also [Baumeister, Kielak and Pierro, Theorem 3.8](https://arxiv.org/pdf/1705.02885)). Indeed the index of the stabilizer is at most $d$, so the case of index strictly below $\binom l2$ applies, with $l$ beyond the exceptional degrees.

The other factors preserve this orbit. They commute with the first factor and hence act on its length-$l$ orbits, of which there are at most $d/l<l$. A nontrivial action on fewer than $l$ letters is impossible by simplicity and order. On the chosen orbit they centralize the natural alternating action, so they fix each member individually.

Write $h=\dim U\le d/l$. Then $h^2<d$ because $d<l^2$. The stabilizer of $U$ in $T$ is a product of $\operatorname{Alt}(l-1)$ and the other alternating factors. Each has order greater than $p^d$ for sufficiently large $n$, since $l\le d$ in the moving case and $l!/2>p^{10d}$. Its action on $U$ must be trivial by simplicity and $|\mathrm{GL}_h(p)|\le p^{h^2}$. A nonzero vector of $U$ can thus be transported consistently to each orbit member. Summing these vectors gives a nonzero $T$-fixed vector by directness, a contradiction. This proves the claim.

Consequently every projection onto a summand along its fellow summands lies in $\operatorname{End}_T(V')$. This algebra has at most $n^{2b}$ elements. Enumerate its idempotents. For each nonzero one take the $J$-orbit of its image, stopping above $d$, and check whether the orbit forms a direct sum decomposition. Every genuine system occurs since $J$ is irreducible and hence transitive on the summands. Reject if any has length greater than $b$. This verifies $t(J)\le b$ on every surviving proposal, with no hypothesis on $G$. The system supplying $T$ was found deterministically by trying the list in Bounded. No extra witness was used.

## 2. Detecting a non-affine overgroup

The proposed group $H=V'\rtimes J$ is primitive on the vertices, so every overgroup $G$ is primitive. For every $J$-permuted system in $V'$, including the one-summand system, view the point set as a Cartesian product using the proposed origin. Check each transposition of the values in one coordinate applied identically across all fibers, with other coordinates unchanged. In coordinate size $27$ also try every permutation of that coordinate. If any tested map preserves the graph and lies outside $H$, reject. These tests are polynomial because all systems have already been listed and $27$ is constant.

Here is the classification input. A non-affine primitive group of prime-power degree preserves a product action on $\Gamma^a$ with $|\Gamma|=m\ge5$, allowing $a=1$. Its socle acts as the product of independent copies of a nonabelian simple group acting transitively on $\Gamma$. Each coordinate simple action is doubly transitive except possibly for $m=27$. See Jones and Sezer, [Permutation groups of prime power degree and p-complements, Theorems 1.1 and 6.1 and Section 10](https://arxiv.org/pdf/2402.13672), using the classification by Guralnick. This is also related to [Li's classification with a regular abelian subgroup](https://doi.org/10.1112/S0024611503014266). We give the needed compatibility with the **particular** proposed $V'$ directly.

Suppose $G$ is non-affine. Take an orbit of $V'$ on the coordinate positions of size $k$ and project its action to those $k$ coordinates. The induced permutation group on $\Gamma^k$ is transitive abelian, hence regular of order $m^k$. Its image on the positions is also transitive abelian, hence of order $k$. The kernel of the position action thus has order $m^k/k$. An element of this kernel fixing a value in the first position has a fixed value in every position. Indeed the individual permutations are conjugate through the coordinate maps of the transitive position action by commutativity. It then fixes a tuple and is the identity by regularity. Thus the kernel acts freely on the first coordinate, giving $m^{k-1}\le k$. This forces $k=1$.

It follows that $V'$ fixes all positions. Its images on the coordinates are regular of order $m$, so $V'$ is their full product by its order. They give a direct sum decomposition of $V'$ as a prime-field space. The point stabilizer $J$ normalizes $V'$ and permutes the coordinate positions, so this decomposition is on the tested list. The Cartesian coordinates derived from the origin agree with the classified action up to independent labelings, by regularity on each position.

When the coordinate simple group is doubly transitive, the ordered-pair orbits of the product of simple groups are determined by the coordinate equality pattern. Thus every independent coordinate permutation preserves the graph, including its colors. Some tested transposition lies outside $H$. Otherwise the entire symmetric group in that position would normalize the regular abelian coordinate group, impossible for degree $m\ge5$ since the symmetric group has no nontrivial abelian normal subgroup.

For $m=27$ the tests include the entire coordinate simple group. If it lay in $H$, it would normalize the regular elementary abelian coordinate subgroup of order $27$, hence lie in $\mathrm{AGL}_3(3)$. In the exceptional case this simple group is $\mathrm{PSp}_4(3)$ of order $25920$, divisible by five, whereas $27(27-1)(27-3)(27-9)$ is not. This too gives a rejection. Therefore every surviving proposal has affine full group.

## 3. Uniqueness and the languages

The intersection argument of [Recovery](Recovery.md) now gives $V'=V$ for the true translation group. In particular $J\le K$ in the correct coordinates. Every $K$-permuted decomposition is $J$-permuted, so $t(K)\le t(J)\le b$. The hypotheses of Bounded are established and its tests force $H=G$. Conversely, $G$ itself passes all the additional tests for every input in $\mathcal D_b$. Bounded gives precisely one successful transcript. Arbitrary malformed encodings are rejected.

This proves the domain assertion. For the second language guess a comparison least modulo the uniquely recovered source subgroup. For the third, obtain the unique certificates of membership of both graphs and use the deterministic comparison stage of Bounded, accepting exactly on emptiness. Both tests have at most one successful word on **all** inputs. $\square$

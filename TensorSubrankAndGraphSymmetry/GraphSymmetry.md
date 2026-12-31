# Graph recognition by multiplicities at large prime-power orders

**Theorem.** There exists an absolute constant $N$ with the following property. Let $n>N$ be a prime power. Let $X$ be a symmetry-characterized simple graph on $n$ vertices and $Y$ any simple graph on $n$ vertices. If their full complex orbit multiplicities agree, then $Y$ is isomorphic to $X$ or to its complement.

The conclusion also holds for every sufficiently large symmetry-characterized graph with three orbits on unordered pairs, without imposing a prime-power hypothesis. The star and imprimitive cases below have no lower bound on order.

These are cases of [Grochow and Urisman, Open Question 1.8](https://arxiv.org/pdf/2606.26244v2#page=10). The full orbit module means $\mathbb C[S_n/\operatorname{Aut}(X)]$, and the multiplicities are those of its irreducible constituents. Complementation leaves this module unchanged. No degree bound or effective value of $N$ is asserted.

In fact, the proof uses only the order of the automorphism group, its numbers of orbits on vertices and on ordered pairs, the number of transpositions it contains, and one further yes-or-no datum when $3\mid n-1$. This last datum records the presence of an element having one fixed point and three cycles of length $(n-1)/3$.

The proof separates two issues. At prime-power degree the permutation rank and a few cycle statistics force an arbitrary rival into the same broad classification. In the primitive rank-three case we then distinguish the families using the order of a point stabilizer, especially the exponent of the characteristic prime in that order.

## 1. Orbits and multiplicities

Write $\Gamma=\operatorname{Aut}(X)$ and $K=\operatorname{Aut}(Y)$. Their cycle indices agree by [Grochow and Urisman, Theorem 6.5 and Corollary 6.6](https://arxiv.org/pdf/2606.26244v2#page=33). Indeed Frobenius reciprocity expresses the multiplicities as averages of irreducible characters over the subgroup. Since these characters span all class functions, the distribution of cycle types is determined. The mass of the identity recovers the group order. In particular $\Gamma$ and $K$ have the same order, the same number of transpositions, and the same numbers of orbits on vertices and ordered vertex pairs. The last two orbit counts are the first and second moments of the number of fixed vertices by Burnside's lemma. For a transitive group we call the ordered-pair orbit count its rank.

By the [definition in §1.1 of Grochow and Urisman](https://arxiv.org/pdf/2606.26244v2#page=7), every graph fixed by $\Gamma$ must be isomorphic to $X$, its complement, the complete graph or the empty graph. The last two graphs have automorphism group of order $n!$, which settles their case. Henceforth both graphs are nontrivial.

Let $r$ count the $\Gamma$-orbits on unordered pairs of distinct vertices. Their unions are exactly the invariant edge sets. Write $b\le c$ for the edge counts of $X$ and its complement in increasing order. Every nonempty proper union has size $b$ or $c$. We have $r\ge 2$. If $r\ge 3$, no single orbit can have size $c$ since $c+2b>\binom n2$. All have size $b$ and a union of two has size $2b=c$. Thus $r=3$. The three individual orbit graphs are then isomorphic to the same one of $X$ and its complement. Their automorphism groups contain $\Gamma$ and have the same order, so all equal $\Gamma$. Every isomorphism between two such graphs normalizes $\Gamma$.

If $\Gamma$ is intransitive, it has a nonsingleton vertex orbit, since otherwise $r=\binom n2\le 3$ and every nontrivial graph of order three has a nonidentity automorphism. There must be exactly two vertex orbits, since three or more give at least three pair orbits between them in addition to an internal orbit. Any one cross orbit gives a graph with no isolated vertices by transitivity on each part. An internal orbit gives a graph with isolated vertices. This rules out $r=3$, so $r=2$ and one vertex orbit is a singleton. Thus $X$ is a star or its complement. In this case $K$ has two vertex orbits and order $(n-1)!$. For orbit sizes $a,n-a$ we have $(n-1)!\le a!(n-a)!$, forcing $a=1$ or $n-1$ and the full symmetric action on the larger orbit. This proves the claim for stars.

From now on both groups are transitive. If $r=3$ then $\Gamma$ cannot preserve a nontrivial block system. If the within-block pairs form one orbit, its graph is a union of equal cliques. Its full automorphism group, which equals $\Gamma$, has just two pair orbits. If the within-block pairs form two orbits, the remaining orbit is a connected complete multipartite graph, whereas the two internal orbit graphs are disconnected. Both alternatives are impossible. We handle the three-orbit case separately in §3.

For $r=2$, an imprimitive $\Gamma$ has the within-block pairs as one orbit and the remaining pairs as the other. Thus $X$ or its complement is a union of equal cliques of size $a$, with $1<a<n$. Its rank is three and there are $n(a-1)/2$ transpositions in $\Gamma$. To see that an arbitrary rival has the same form, observe that equality or interchangeability by a transposition in $K$ is an equivalence relation, by conjugating transpositions. Its classes have equal size by transitivity, and this size is $a$ by the transposition count. The within-class and between-class pairs must exhaust the two off-diagonal ordered-pair orbits of $K$. Hence $Y$ is the same graph up to complementation.

Conversely a primitive group preserving a nontrivial graph contains no transposition, by the same equivalence relation. If $\Gamma$ is primitive of rank three then $K$ is primitive as well. Indeed, an imprimitive $K$ of rank three would make $Y$ a union of equal cliques or its complement, and its full automorphism group would contain transpositions.

## 2. Primitive groups at prime-power degree

We use a consequence of [Guralnick's theorem](https://doi.org/10.1016/0021-8693(83)90190-4), stated for permutation groups in [Bamberg, Devillers, Fawcett and Praeger, Theorem 2.22](https://arxiv.org/pdf/1908.11110#page=14). A nonabelian simple group transitive of prime-power degree other than $27$ is doubly transitive.

Let $P$ be a primitive permutation group of degree $n=p^a>27$ preserving a nontrivial graph. Then $P$ either contains a regular elementary abelian normal subgroup or preserves Hamming distance on a product of $h\ge 2$ sets of equal size $s\ge 5$.

To prove this, take a minimal nontrivial normal subgroup $U$. Its orbits form a block system, so $U$ is transitive. If abelian, it is elementary abelian by minimality and regular because any of its elements fixing one point fixes all. Otherwise $U=T_1\times\cdots\times T_h$ for isomorphic nonabelian simple factors by the structure of finite characteristically simple groups. The case $h=1$ contradicts Guralnick's theorem, since the graph excludes double transitivity. The factors are permuted transitively by $P$, by minimality, and hence by $P_x$ since $P=UP_x$.

Set $L=U_x$ and write $L_i$ for its projection onto $T_i$. Each $L_i$ is proper. Otherwise $T_i\cap L$ is normal in $T_i$ by projecting conjugations by $L$. It cannot be $T_i$ since a normal subgroup of the transitive $U$ fixing $x$ fixes every point. If trivial, $[T_iL:L]=|T_i|$ divides $[U:L]=p^a$, impossible. Now $M=\prod_i L_i$ is proper and normalized by $P_x$, with $L\le M$. Since $MP_x\cap U=M$, maximality of $P_x$ gives $MP_x=P_x$ and $M=L$. Accordingly $U/L$ is a Cartesian product of coset spaces of equal size $s=[T_i:L_i]\ge 5$, since each $T_i$ acts faithfully and $S_4$ is solvable. Both $U$ acting coordinatewise and $P_x$ permuting the factors by bijections preserve Hamming distance.

If $P$ is the full automorphism group of a graph with two orbits on unordered pairs, this dichotomy implies rank three. In the product case the $h$ positive distances force $h=2$. The graph is the Hamming graph $H(2,s)$ or its complement, and independent permutations of the symbols in the two coordinates and coordinate interchange act transitively on ordered pairs at each distance. In the elementary abelian case identify the points with the translation group $\mathbb F_p^a$. Adjacency is determined by a difference set closed under negation, so $z\mapsto u+v-z$ is an automorphism interchanging any chosen pair $u,v$. Thus every unordered orbit gives just one ordered orbit off the diagonal.

## 3. Three orbits on unordered pairs

Here the degree need not be a prime power at the outset. Let $\Sigma$ be the normalizer of $\Gamma$ in $S_n$. By §1, $\Sigma$ permutes the three orbit graphs transitively, and the stabilizer of each is exactly $\Gamma$. Thus the action on the three graphs is cyclic of order three. Moreover, every permutation preserving their partition of the edges normalizes $\Gamma$, since it conjugates each factor's full automorphism group to that of its image.

We have an edge-transitive homogeneous factorisation of the complete graph, with vertex-transitive kernel $\Gamma$. Apply [Li, Lim and Praeger, Theorem 1.1](https://emis.de/ft/43761#page=2). Outside finitely many orders the factorisation admits a two-transitive one-dimensional affine semilinear group $G$ on $\mathbb F_n$ containing all translations, with translations fixing the factors individually. Indeed the exceptional parts (1), (2c) and (2d) have bounded orders, part (2a) is cyclotomic, and part (2b) is one-dimensional semilinear. In particular $n$ is a prime power. Since $G$ preserves the partition, its induced group on the factors is the same cyclic group of order three.

We show directly why the factors must be cubic cosets. Write $n=p^a$ and label the nonzero field elements by exponents $j$ modulo $n-1$ using a primitive element. Label the factors cyclically by $\mathbb Z/3$, and write $c(j)$ for the label of the edge from zero to the point with exponent $j$. The stabilizer $B=G_0$ is transitive on the exponents and acts by maps $j\mapsto p^i j+b$. There is an epimorphism $\chi:B\to\mathbb Z/3$ with

$$
c(gj)=c(j)+\chi(g).
$$

Indeed translations are in the kernel and $G$ is transitive on factors. Each color class has equal size, so $3\mid n-1$.

The pure shifts in $B$ are generated by $S:j\mapsto j+t$ for some $t\mid n-1$, allowing $t=n-1$ for the identity. The quotient by shifts is cyclic, being a subgroup of the field automorphisms. Choose a lift $F:j\mapsto uj+b$ of a generator, with $u$ a positive power of $p$ or $1$. Its reduction modulo $t$ is a single $t$-cycle by transitivity.

If $3\mid t$, reduction of $F$ modulo three is a three-cycle, so $u\equiv1\bmod3$ and $3\nmid b$. We examine the color equation at the point zero. We have

$$
F^t(0)=b(1+u+\cdots+u^{t-1})=jt
$$

for an integer $j$ prime to three. In fact the sum has the same 3-adic valuation as $t$. For $u=1$ this is immediate. For $u\ne 1$, taking a power prime to three leaves $v_3(u-1)$ unchanged in $v_3(u^k-1)$, and each cubing increases it by one since $w^2+w+1\equiv 3\bmod9$ when $w\equiv1\bmod3$. Now $j\chi(S)=t\chi(F)=0$, so $\chi(S)=0$. The colors descend modulo $t$ and $\chi(F)\ne0$. Along the orbit of zero the color increases by $\chi(F)$ at each step and the residue modulo three by $b$. Hence the color classes are exactly the residues modulo three.

If $3\nmid t$, then $\chi(S)\ne0$, since otherwise the three equally large classes would descend to the $t$ residues. Conjugating $S$ by $F$ gives $S^u$, so $u\equiv1\bmod3$. Again $F^t(0)=jt$, with $jt\equiv bt\bmod3$, whence $t\chi(F)=j\chi(S)=b\chi(S)$. The function $c(i)-i\chi(S)/t$ modulo three is invariant under both generators, so transitivity makes it constant. This proves the same claim in the second case.

Thus, up to a scalar change of coordinates and complementation, $X$ has connection set $D=(\mathbb F_n^\times)^3$. A generator of $D$ acting by multiplication has one fixed point and three cycles of length $m=(n-1)/3$. The cycle index supplies $g\in K$ of this type. For sufficiently large $n$, $m>2\sqrt n$. A block of size $p^j$ containing the fixed point would be $g$-invariant. If $0<j<a$ we would have $m\mid p^j-1$ and $m\mid p^a-1$, hence $m\mid p^{\gcd(j,a)}-1\le\sqrt n-1$, impossible. Thus $K$ is primitive.

Apply §2. In a Hamming product of size $s^h=n$, the $h(s-1)$ neighbors at distance one from the fixed point form a nonempty $g$-invariant set avoiding it. Yet $h(s-1)\le 2\sqrt n$ since $h/s^{(h-2)/2}\le 2$ for $h\ge2$, $s\ge5$, by comparing successive terms. This contradicts the cycle lengths. So $K$ is affine, with origin at the fixed point and linear $g$. A proper nonzero invariant subspace of dimension $j$ would again imply $m\mid p^j-1$. Thus $g$ is irreducible, $\mathbb F_p[g]$ is a field of size $n$, and identifying the vector space with a line over that field makes $\langle g\rangle$ the scalar subgroup of order $m$. The graph $Y$ is invariant under translations and these scalars. Its connection set is a nonempty proper union of three available cosets, which is a single coset or its complement. Scalar multiplication identifies any single coset with $D$. This settles the three-orbit case.

## 4. Point stabilizers for the rank-three families

It remains to consider a primitive $\Gamma$ with two unordered pair orbits, at sufficiently large prime-power degree $n=p^a$. By §§1–2 both groups are primitive of rank three. Each graph is an orbital graph of its full automorphism group, which is itself 2-closed since preserving all ordered-pair orbits preserves adjacency.

By §2, if either group preserves a product decomposition it gives the square grid $H(2,s)$ up to complement, with $n=s^2$. Its order is at least $(s!)^2$. Every other case is affine, with group order at most $p^{a^2+a}\le n^{1+\log_2 n}$, by conjugation on the regular elementary abelian subgroup. The factorial lower bound eventually exceeds this uniformly, as is seen by retaining the largest half of the factors of $s!$. Thus the grid case is identified by order for large $n$.

For the remaining cases use [Skresanov, Theorem 1 and its proof](https://arxiv.org/pdf/2007.14696#page=2), including [the graph identification in Table 3](https://arxiv.org/pdf/2007.14696#page=17). This classification holds outside a finite set of degrees. An orbital graph is identified up to complement once its family and parameters are specified. In fact any nontrivial invariant graph in the rank-three case uses exactly one of the two off-diagonal orbits, so the graph preserved by the action or its complement must be the graph under consideration. The case of the bilinear forms graph on two-by-two matrices is included in the split affine polar case, since the determinant is a split quadratic form.

Write $w$ for the order of a vertex stabilizer, common to both groups by transitivity. The one-dimensional semilinear case is completely described up to complement by [Muzychuk, Propositions 1–2 and Theorem 3](https://arxiv.org/pdf/2005.05563#page=2). In this case

$$
w=a(n-1)/r_0,
$$

where $r_0=2$ for Paley, $r_0$ is an odd prime for Van Lint–Schrijver and $r_0=4$ for Peisert. Indeed Skresanov's Theorem 2 and Table 7 put the full group inside the semilinear group for all sufficiently large degrees. For the first two families the connection set is a scalar subgroup of index $r_0$, preserved by every Frobenius power, so the order follows by counting scalar choices. For Peisert the characteristic is $3\bmod4$, $a$ is even and the connection set consists of exponents $0,1\bmod4$. For each Frobenius power the action on exponents is $i\mapsto \pm i+b$ after multiplication by a scalar. Exactly one residue of $b$ preserves $\{0,1\}$ for each sign. This gives the stated order. Consequently $w$ distinguishes all these types from each other and $v_p(w)\le\log_2 a$.

All other families have $a=2d$ even. For each such family let $q=p^f$ be its field size. The parameters and characteristic valuations are as follows, where $\delta=1$ for $p=2$ and $\delta=0$ otherwise.

| Graph | Parameters | $v_p(w)$ |
|---|---|---|
| Bilinear forms $H_q(2,m)$ | $m\ge3$, $d=mf$ | $d((m-1)/2+1/m)+v_p(f)$ |
| Affine polar $\mathrm{VO}_{2m}^{\pm}(q)$ | $m\ge2$, $d=mf$ | $d(m-1)+v_p(f)+\delta$ |
| Alternating forms $A(5,q)$ | $d=5f$ | $2d+v_p(f)$ |
| Affine half-spin $\mathrm{VD}_{5,5}(q)$ | $d=8f$ | $5d/2+v_p(f)$ |
| Suzuki–Tits ovoid | $d=2f$, $p=2$, $f$ odd | $d$ |

Here are details for the table. We use [Skresanov, Propositions 7–11](https://arxiv.org/pdf/2007.14696#page=11). Write

$$
L_j(q)=|\mathrm{GL}_j(q)|=q^{j(j-1)/2}\prod_{i=1}^j(q^i-1),
$$

by counting ordered bases. In the bilinear case $w=fL_2(q)L_m(q)/(q-1)$ as the kernel on the tensor product consists of inverse scalar pairs. In the alternating case $w=fL_5(q)$ since the quotient by $\{\pm1\}$ and the scalar square-class factor cancel in order.

For the polar case the semisimilarity order is

$$
w=2f(q-1)q^{m(m-1)}(q^m-\epsilon)\prod_{i=1}^{m-1}(q^{2i}-1),
\qquad \epsilon\in\{1,-1\}.
$$

The orthogonal isometry order is given in [Cameron, *Classical Groups*, pp. 65–66](https://webspace.maths.qmul.ac.uk/p.j.cameron/class_gps/cg.pdf#page=65). Each field automorphism and each nonzero multiplier are possible because twisting or rescaling a nondegenerate even-dimensional form over a finite field preserves its dimension and Witt type, hence its isometry class. For half-spin, the simple group of type $D_5(q)$ has characteristic part $q^{20}$ by [Cameron, Theorem 6.6](https://webspace.maths.qmul.ac.uk/p.j.cameron/class_gps/cg.pdf#page=74) with $m=5$ and plus sign. Scalars and inner-diagonal extensions change this order only by factors prime to $p$, while the field automorphisms contribute $f$. For the last row $w=f(q-1)|\mathrm{Sz}(q)|$, with $|\mathrm{Sz}(q)|=q^2(q^2+1)(q-1)$ by [Huppert, §2](https://projecteuclid.org/journals/illinois-journal-of-mathematics/volume-44/issue-4/Some-simple-groups-which-are-determined-by-the-set-of/10.1215/ijm/1255984694.pdf#page=5). This gives all five valuations.

## 5. Separating the orders uniformly

Odd exponents $a$ allow only the one-dimensional family after the preceding reductions. For even $a=2d$, suppose that different types or parameters have equal $w$ along a sequence of degrees tending to infinity. Pass to a subsequence on which the pair of families is fixed and $d$ either tends to infinity or is fixed with $p$ tending to infinity. Each integer family parameter may likewise be taken constant or tending to infinity. In either case the one-dimensional family is separate. Its valuation is at most $\log_2(2d)$ and is zero for $p>2d$, whereas every table row has valuation at least $d$.

Divide the table entries by $d$. The corrections involving $v_p(f)$ and $\delta$ tend uniformly to zero, bounded by $(1+\log_2 d)/d$ when $d$ grows and eventually zero for fixed $d$. The leading values in row order are

$$
B(m)=\frac{m-1}{2}+\frac1m,\qquad
P(m)=m-1,\qquad
2,\qquad \frac52,\qquad 1.
$$

Distinct $B$-parameters are separated by at least $1/2-1/12$ by taking successive differences. Distinct $P$-parameters are separated by at least one. For bounded $m\ge3$, $B(m)$ is never a half-integer. For unbounded $m$ it tends to infinity, so it cannot be confused with the last three rows. Hence the only possible comparisons left are bilinear versus polar with unbounded parameters, polar versus the last three rows, and the two polar signs.

**Bilinear versus polar.** Let $m,k$ be the respective parameters, with $m\to\infty$. Equality of valuations would imply

$$
\frac{m-1}{2}-(k-1)\longrightarrow 0.
$$

These are half-integers, so eventually $m=2k-1$. Put $f=d/m$ and $g=d/k$. Since $m,k$ are coprime, $k\mid f$. Equality now gives

$$
f=v_p(g)-v_p(f)+\delta=v_p(m)-v_p(k)+\delta\le \log_2(2k-1)+1,
$$

contradicting $f\ge k$ as $k$ grows.

**Polar versus the three remaining rows.** Half-spin is excluded by the half-integer gap. Equality with the Suzuki–Tits row would require $m=2$ and $p=2$, but then the polar valuation is at least $d+1$. Equality with the alternating row requires $m=3$. Here use the orders themselves. In the polar formula $q=p^{d/3}$ and

$$
w\asymp (d/3)\,p^{16d/3},
$$

whereas in the alternating formula $q=p^{d/5}$ and

$$
w\asymp (d/5)\,p^{5d}.
$$

The implicit upper and lower constants are absolute, since after the leading powers are extracted only a fixed number of factors $1\pm q^{-i}$ remain. The quotient grows at least as a positive constant times $p^{d/3}=n^{1/6}$.

**Polar signs.** With the same $m$, the field size is fixed and the two order formulas differ in the factor $q^m-\epsilon$. They are unequal.

There is therefore no unbounded sequence of exceptional degrees. For every sufficiently large prime-power degree the classification identifies the orbital graph up to complementation. Together with the other cases, this proves the theorem.

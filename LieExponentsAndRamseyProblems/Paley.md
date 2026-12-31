# Multiplicities of cyclotomic graphs and large one-dimensional affine rank-three graphs

Let $q=p^e$ be a prime power. For a prime $\ell$ dividing $q-1$, put $D=(\mathbb F_q^\times)^\ell$ and $m=(q-1)/\ell$. Assume $-1\in D$. Let $X$ be the simple undirected graph on $\mathbb F_q$ in which $x$ and $y$ are adjacent exactly when $y-x\in D$.

**Theorem.** In each of the following ranges, $X$ is characterized by its symmetries. Any simple graph $Y$ on $q$ vertices with the same full complex orbit multiplicities as $X$ is isomorphic to $X$ or its complement.

1. $\ell=2$ or $\ell=3$, with no further restriction on $q$.
2. $\ell\ge 5$, $p$ generates $(\mathbb Z/\ell\mathbb Z)^\times$, and $q\ge 2^{20}$.

Together the two ranges cover all sufficiently large Van Lint–Schrijver graphs, with the index allowed to grow. Adding the Peisert family below gives the conclusion for every one-dimensional affine rank-three graph of order at least $2^{20}$. The conclusion also holds for every symmetry-characterized graph of prime order, as shown below. These are cases of [Grochow and Urisman, Open Question 1.8](https://arxiv.org/pdf/2606.26244v2#page=10) up to the unavoidable ambiguity of complementation. A graph and its complement have identical automorphism groups. The theorem concerns the full orbit module, with no fixed degree cutoff.

## Symmetry and the three-orbit case

Following [Grochow and Urisman, §1.1](https://arxiv.org/pdf/2606.26244v2#page=7), a graph $G$ is characterized by its symmetries if every graph on the same vertices whose automorphism group contains $\Gamma=\operatorname{Aut}(G)$ is isomorphic to $G$, its complement, the empty graph or the complete graph.

For a nonempty, noncomplete graph $G$, this property holds exactly when either

- $\Gamma$ has two orbits on unordered pairs of distinct vertices, or
- $\Gamma$ has three such orbits and its normalizer in the symmetric group is transitive on them.

Indeed, the invariant edge sets are precisely the unions of these orbits. Let $b$ and $c$ be the smaller and larger of the two edge counts of $G$ and its complement, so $b+c=\binom{|V(G)|}{2}$. Under the property, every nonempty proper union has size $b$ or $c$. If there are at least three orbits, none can have size $c$, since two further orbits contribute at least $2b$. Hence all have size $b$ and a union of two has size $2b=c$. There are exactly three, and the three individual orbit graphs are isomorphic, each to the sparser of $G$ and its complement. Their automorphism groups contain $\Gamma$ and have its order, so they all equal $\Gamma$. Every isomorphism between them therefore normalizes $\Gamma$. Conversely, transitivity on three orbits identifies the three individual graphs and also their complements. The two-orbit case follows directly by listing the unions.

For example, $C_7$ has dihedral automorphism group, since an automorphism is determined by one vertex and the image of a neighbor. Its three pair orbits correspond to cyclic distances $1,2,3$. Multiplication by $2$ modulo $7$ cycles these orbits. Thus $C_7$ is characterized by its symmetries, yet its permutation rank, counting the diagonal and the three distance classes on ordered pairs, is four. Thus the rank-three assertion preceding Question 1.9 fails under the definition up to isomorphism on page 7. The fixed-line condition in footnote 3 is stronger, since it concerns equality of labeled edge sets up to complementation. It is also the cubic example at $q=7$.

For $X$, translations and multiplication by $D$ are automorphisms. A graph invariant under them has a connection set at zero that is a union of cosets of $D$, with all other neighborhoods obtained by translation. When $\ell\le 3$, a nonempty proper union is a single coset or its complement in $\mathbb F_q^\times$. Scalar multiplication identifies any single coset with $D$. In the second range, Frobenius is also an automorphism and permutes all cosets other than $D$ transitively, by the generator assumption on $p$. This proves the symmetry assertion in both ranges.

## What the multiplicities supply

For a graph $G$ on $q$ vertices the multiplicities are those of the irreducible $S_q$-modules in $\mathbb C[S_q/\operatorname{Aut}(G)]$. They determine the cycle index of $\operatorname{Aut}(G)$ by [Grochow and Urisman, Theorem 6.5 and Corollary 6.6](https://arxiv.org/pdf/2606.26244v2#page=33). Indeed, by Frobenius reciprocity the multiplicity for an irreducible character is its average over the subgroup. These characters span the class functions, so the multiplicities determine the probability of each cycle type. The identity probability gives the group order.

Let $K=\operatorname{Aut}(Y)$. The averages of the fixed-point count and its square give the numbers of orbits on vertices and ordered pairs, respectively, by Burnside's lemma. Hence $K$ is transitive and has the same rank as $\operatorname{Aut}(X)$. This rank is at least three since $X$ is nontrivial, so $Y$ is neither complete nor empty. For $q=4$ the only admissible case is $\ell=3$. A nontrivial vertex-transitive graph there has degree one or two and is a matching or its complement, as required.

Assume henceforth $q>4$. Multiplication by a generator of $D$ has one fixed point and $\ell$ cycles of length $m$. The cycle index supplies an element $g\in K$ of this same type. Write $x$ for its fixed point.

In both ranges $m>\sqrt q-1$. For $\ell\le 3$ this follows from $\sqrt q+1>3$. In the second range we have the stronger bound $m>e\sqrt q$. Indeed $\ell-1$ divides $e$. With $u=\log_2 q\ge 20$, we have $e\ell\le u(u+1)<2^{u/2}-1$. The last inequality holds at $20$ and the ratio $2^{u/2}/(u(u+1)+1)$ is increasing thereafter, by logarithmic differentiation.

Now $K$ is primitive. Otherwise a nontrivial proper block containing $x$ has size $p^j$ with $0<j<e$, since block sizes divide $q$. The block is preserved by $g$, giving $m\mid p^j-1$. Also $m\mid p^e-1$, so

$$
m\mid p^{\gcd(j,e)}-1\le \sqrt q-1,
$$

a contradiction.

## Reduction to an affine action

Take a minimal nontrivial normal subgroup $N$ of $K$. Its orbits form a block system, so $N$ is transitive. An abelian $N$ is regular since an element fixing one point fixes every point by commutation with $N$. It is elementary abelian by minimality, and identifying the vertices with $N$ makes $K$ affine on $\mathbb F_p^e$, with $x$ as origin.

Suppose $N$ is nonabelian. By the structure of finite characteristically simple groups, $N=T_1\times\cdots\times T_h$ for isomorphic nonabelian simple groups $T_i$. The factors are permuted transitively by $K$, by minimality, and hence by $K_x$ since $K=NK_x$. If $h=1$, [Guralnick's prime-power index theorem](https://doi.org/10.1016/0021-8693(83)90190-4), in the form of [Bamberg, Devillers, Fawcett and Praeger, Theorem 2.22](https://arxiv.org/pdf/1908.11110#page=14), makes $N$ doubly transitive unless $q=27$. That order is excluded in the first range because $3$ does not divide $26$ and $-1$ is a nonsquare, and is below the second range. Double transitivity contradicts the rank.

Assume $h\ge 2$. Set $L=N_x$ and let $L_i$ be its projection to $T_i$. Each $L_i$ is proper. Otherwise $T_i\cap L$ is normal in $T_i$, by projecting conjugations by $L$. It cannot equal $T_i$, since a normal subgroup of the transitive $N$ fixing $x$ fixes every point. If trivial, $[T_iL:L]=|T_i|$ divides $[N:L]=q$, impossible for a nonabelian simple group.

The proper product $M=\prod_i L_i$ is normalized by $K_x$ and contains $L$. Thus $MK_x$ is a proper subgroup of $K$, as its intersection with $N$ is $M$. Primitivity makes $K_x$ maximal, giving $L=M$. The space $N/L$ is consequently a product of $h$ coset spaces of equal size $s=[T_i:L_i]\ge 5$. Indeed each simple factor acts faithfully on its cosets and $S_4$ is solvable. The group $N$ acts coordinatewise, and $K_x$ permutes coordinates and applies bijections between corresponding coset spaces. Thus $K$ preserves Hamming distance on the product.

The $h(s-1)$ points at Hamming distance one from $x$ form a nonempty $g$-invariant set avoiding $x$. Therefore

$$
m\le h(s-1),\qquad q=s^h.
$$

In the second range this is impossible since $h\le e$ and $s\le\sqrt q$. In the first range $1+s+\cdots+s^{h-1}\le 3h$. For $h\ge 3$ this fails already at $h=3$ and each next summand exceeds three. For $h=2$ we obtain $s=5$ and $\ell=3$.

At $q=25$ and $\ell=3$, the group $D$ of order eight contains $\mathbb F_5^\times$. Thus $D$ consists of the nonzero points of two distinct lines through zero over $\mathbb F_5$. Choosing these as coordinate axes identifies $X$ with the Hamming graph on a $5\times5$ grid. Its rank is three, since independent permutations of the symbols in each coordinate and coordinate interchange act transitively on each distance class. The rank of $K$ is therefore three as well. The two off-diagonal Hamming distance classes in the product for $Y$ must be its two off-diagonal orbits. Hence $Y$ is this Hamming graph or its complement. This finishes the nonabelian case.

## From an affine action to the connection set

In the affine case the element $g$ is linear at the origin. A proper nonzero invariant subspace of dimension $j$ would give $m\mid p^j-1$, already ruled out. Thus $g$ is irreducible, $\mathbb F_p[g]$ is a field of order $q$, and the vector space is one-dimensional over it. In these field coordinates $\langle g\rangle$ is the unique scalar subgroup of order $m$, namely $D$. As $N$ acts by all translations, the connection set of $Y$ is a nonempty proper union of cosets of $D$. This finishes the first range by the single-coset argument above.

For the second range we also need the size of $\operatorname{Aut}(X)$. In the original field coordinates of $X$ let $A$ be generated by translations, scalars from $D$, and Frobenius. It has rank three by the coset action and is primitive by the block argument. Its orbits on ordered pairs are the diagonal, edges and distinct nonedges. Thus its 2-closure, the largest group preserving these orbits individually, is exactly $\operatorname{Aut}(X)$. By [Skresanov, Theorem 2](https://arxiv.org/pdf/2007.14696#page=3) this 2-closure lies in $\mathrm{A}\Gamma\mathrm L_1(q)$ outside the exceptions in [Table 7](https://arxiv.org/pdf/2007.14696#page=19), whose degrees are at most $2^{16}$. A map $z\mapsto a z^{p^i}+b$ preserves $X$ precisely when $a\in D$. Consequently

$$
|K|=|\operatorname{Aut}(X)|=qem,\qquad |K_x|=em.
$$

Return to the coordinates of $Y$ and write $T=\mathbb F_q^\times$ for the group of all nonzero scalar maps. For $a\in K_x$, the two subgroups $D$ and $aDa^{-1}$ inside $K_x$ have intersection of size at least $m^2/(em)=m/e>\sqrt q$. A generator of this intersection is a scalar belonging to no proper subfield. Its centralizer in $\mathrm{GL}_e(p)$ is exactly $T$, since an endomorphism commuting with it commutes with the whole field it generates. The abelian group $aTa^{-1}$ also centralizes this element, so $aTa^{-1}=T$.

It follows that $K_x$ is semilinear. Indeed, conjugation by a linear map normalizing $T$ preserves both addition and multiplication on the field of scalar endomorphisms $T\cup\{0\}$. It induces a Frobenius power, and composing with the inverse Frobenius power leaves a scalar map. Since $[T:D]=\ell$ is prime and $K_x$ is intransitive on nonzero vectors, $K_x\cap T=D$. Its projection onto the group of field automorphisms therefore has order $e$.

Choose a generator of $\mathbb F_q^\times$ to label the cosets of $D$ by exponents in $\mathbb Z/\ell\mathbb Z$. A lift of Frobenius to $K_x$ acts on labels by $z\mapsto pz+b$ for some $b$. This generates the induced action since the kernel of the projection onto field automorphisms is $D$. As $p$ generates the units modulo $\ell\ge 5$, this affine map has a unique fixed label and is transitive on the remaining labels, by translating the fixed label to zero. The connection set of $Y$ must again be a single coset or its complement. This proves the theorem.

## All large one-dimensional affine rank-three graphs

**Corollary.** Let $G$ be a nontrivial simple undirected graph on $\mathbb F_q$, with $q\ge 2^{20}$, admitting a rank-three group of automorphisms in $\mathrm{A}\Gamma\mathrm L_1(q)$. The full orbit multiplicities of $G$ determine it up to isomorphism and complementation among all simple graphs.

Indeed, $\operatorname{Aut}(G)\cap\mathrm{A}\Gamma\mathrm L_1(q)$ has rank three since the diagonal, edges and distinct nonedges are invariant. By [Muzychuk, Propositions 1 and 2 and Theorem 3](https://arxiv.org/pdf/2005.05563#page=2), up to complementation the possibilities are the Paley, Van Lint–Schrijver and Peisert graphs. The first two families have just been treated. For the Peisert family take $q=p^e$ with $p\equiv 3\bmod 4$ and $e$ even. Choose a primitive element $w$ of $\mathbb F_q$. In this proof set $D=\langle w^4\rangle$ and $m=(q-1)/4$. The graph $G$ has connection set $D\cup wD$. Since $8\mid q-1$, it is closed under negation.

Translations, scalars from $D$ and $z\mapsto wz^p$ generate a rank-three group. Indeed, labeling cosets of $D$ modulo four, the last map acts by $i\mapsto 1-i$, with orbits $\{0,1\}$ and $\{2,3\}$. The same numerical bound as before gives $m>e\sqrt q$ since $4e\le u(u+1)$ for $u=\log_2 q\ge20$. Thus multiplication by a generator of $D$ implies primitivity by the block argument. Skresanov's theorem again places the full automorphism group in the one-dimensional affine semilinear group. For a map $z\mapsto a z^{p^j}$ with $a\in w^bD$, the labels transform by $i\mapsto b+(-1)^j i$. This preserves $\{0,1\}$ precisely when $b=0$ for even $j$ and $b=1$ for odd $j$, modulo four. Thus the full automorphism group has order $qem$.

A rival $Y$ with equal multiplicities has a transitive rank-three automorphism group $K$ of this same order, containing a permutation with one fixed point and four cycles of length $m$. The affine reduction in the large-order case used only the cycle type, the rank bound, $q\ne 27$ and the inequality $m>e\sqrt q$. It therefore applies here as well. In appropriate field coordinates the origin stabilizer $K_0$ contains $D$. Its order $em$ gives the same intersection estimate, so it normalizes the scalar group $T$ and is semilinear.

If $K_0\cap T$ strictly contains $D$, it contains all square scalars. Translation invariance then forces $Y$ to be Paley or its complement. These graphs admit at least $qe(q-1)/2=2qem$ automorphisms from translations, square scalars and field automorphisms, a contradiction. Thus $K_0\cap T=D$. It follows that $K_0$ projects onto all field automorphisms. A lift of Frobenius induces $i\mapsto b-i$ on labels and generates the induced action. Since $K$ has rank three, there must be two orbits on labels. Even $b$ would give two fixed points and a two-cycle, so $b$ is odd. The two orbits are therefore adjacent pairs modulo four. Either pair can be translated to $\{0,1\}$ by a scalar change of coordinates. This proves the corollary.

## All prime orders

Let $G$ be any symmetry-characterized graph on a prime number $p$ of vertices. If $G$ is empty or complete, equality of multiplicities forces an automorphism group of order $p!$, so a rival is also empty or complete. Assume $G$ is nontrivial.

Suppose first that $\Gamma=\operatorname{Aut}(G)$ is transitive. It is primitive since the degree is prime, and cannot be doubly transitive. The affine reduction above applies directly. The single nonabelian simple case is excluded by Guralnick's theorem and $p\ne 27$, while a product of two or more factors would make $p$ composite. Hence $\Gamma$ acts by affine maps on $\mathbb F_p$ and contains the translations. Write $B$ for its scalar stabilizer of zero. Inversion $z\mapsto -z$ is an automorphism since the graph is undirected and translation-invariant. Thus $-1\in B$, and the orbits on unordered pairs are exactly the cosets of $B$ labeling their differences. The criterion above gives index two or three. By cyclicity $B$ is the corresponding power subgroup, so $G$ is a graph from the first range or its complement. The theorem applies.

In the intransitive case at least one vertex orbit has size greater than one. Otherwise there would be $\binom p2$ orbits on pairs, which is too many for $p\ge 5$, and every nontrivial graph on three vertices has a nonidentity automorphism. One pair orbit within a nonsingleton vertex orbit gives a graph with isolated vertices. There are exactly two vertex orbits, since three or more would require at least three pair orbits between them in addition to the internal one. For three pair orbits, any single orbit of cross pairs covers every vertex by transitivity within each vertex orbit. Its graph cannot be isomorphic to that of the internal orbit, contradicting the three-orbit criterion's requirement that the individual graphs be isomorphic. Hence there are two pair orbits, forcing one vertex orbit to be a singleton. The graph is a star or its complement.

Finally, a rival with the star's multiplicities has two vertex orbits and automorphism group of order $(p-1)!$. If the orbit sizes are $a,p-a$, then

$$
(p-1)!\le a!(p-a)!,
$$

so $\binom pa\le p$ and $a=1$ or $p-1$. Equality forces the full symmetric group on the larger orbit. Its only nontrivial invariant graphs are the star and its complement, finishing the prime-order case.

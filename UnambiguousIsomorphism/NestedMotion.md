# Product actions on nested objects and graphs with a distinguished vertex set

We extend the [primitive small-motion criterion](SmallMotion.md) from explicit relations to nested sets and tuples of arbitrary depth, allowing shared subobjects. The extension yields unambiguous canonization for graph families controlled by the action on a distinguished set of vertices. These graphs can have several vertex orbits, large pointwise kernels on that set, and an unbounded number of product coordinates in the primitive action.

## 1. Statement and representation

A value is a point of a ground set $\Omega$, a fixed symbol, a finite unordered set of values, or an ordered tuple of values. Tags distinguish the four kinds. An input is a root value $X$ over an explicitly listed ground set, with references to previously defined values allowed. Equality is extensional. Sharing is an encoding convenience, so two identical subvalues can be replaced by one without effect. Write $N$ for the total encoding length, including the ground set and all references. All references used in the proof are reachable from the root.

On a labeled ground set, equality and serialization after applying a permutation take polynomial time. At increasing heights use the tags and already ranked child values, in sorted duplicate-free order for a set and in the given order for a tuple. Assign new ranks in lexicographic order to the distinct records at that height. Store the tables of records together with the root rank. For an individual subvalue use only its reachable records. This also gives a polynomial-size canonical encoding on labeled points.

**Theorem.** The condition that $\operatorname{Aut}(X)$ on $\Omega$ is primitive with motion less than $|\Omega|/3$ belongs to UP. The unique accepting computation produces the full group and a canonical form. Thus the conjunction of this condition on the source with isomorphism to any target is in UP. Nonisomorphism with the condition imposed on both sides is in UP as well.

Here motion is the least number of points moved by a nonidentity element. In particular the theorem applies to hypergraphs with unbounded edge sizes and to unordered collections of hypergraphs. The proof will also handle certain permutation subgroup labels, used in Section 6.

We use the following statement from [the product-coordinate argument](SmallMotion.md), based on [Liebeck and Saxl](https://doi.org/10.1112/plms/s3-63.2.266). For a primitive group of the stated motion on $n$ points one can use coordinates
$$
\Omega=\Delta^r,\qquad \Delta=\binom{[m]}k,\qquad
T=A_m^r\le G\le W=S_m\wr S_r,\qquad m\ge7,\quad m>4k.
$$
There is a single choice of parameters and a single coordinate identification modulo $W$. To certify the assertion for a group $G$ with efficient membership, guess the least such identification modulo $W$, check $T\le G$ on generators and compute $H=G\cap W$. Test primitivity and small motion of $H$. Finally exclude containment in $G$ of the full alternating group on $\Delta^I$ acting in parallel on all fibers, for each nonempty $I\subseteq[r]$ with $|I|\ge2$ or $k\ge2$. These tests force $G=H$. The overgroup and motion tests are proved in Sections 1–3 of the cited argument. The task here is to obtain $H$ and a canonical form under $W$, given $T\le G$, without enumerating the $r!$ coordinate permutations.

## 2. A bound on the letters that must be kept

For $L\le T$ let $B_i$ be the largest subset of letters in coordinate $i$ of size greater than $3m/4$ on which the alternating group, acting in that coordinate alone, lies in $L$. If none exists take $B_i=\varnothing$. Put $D_i=[m]\setminus B_i$.

**Support bound.** Uniformly in $m,r$,
$$
\sum_{i=1}^r |D_i|=O\big(r+\log_2[T:L]\big).
$$
The sets are intrinsic and can be found using only polynomially many membership tests in $L$.

Indeed form the hypergraph of triples whose three-cycles belong to $L$ in that coordinate. Each nonsingleton connected component generates its alternating group. To see this start with one triple and attach intersecting triples. A new triple meeting the old set in two letters supplies all cycles through its new letter and two old ones, by conjugation and inversion. If it meets in one letter, conjugate its cycle to replace that letter by another old one and multiply by the inverse of the new cycle. This gives a cycle on the two old letters and one new one, reducing to the previous case. Thus a component above the threshold is unique and gives exactly $B_i$.

First consider $J\le A_m$ of index $d<2^{m/16}$ for sufficiently large $m$. There is an orbit $B$ of size $h>3m/4$. Otherwise a union of orbits has size between $m/4$ and $3m/4$, by adding small orbits as necessary. Its set stabilizer has index at least $2^{m/4}$ by the binomial bound $\binom{m}{a}\ge2^a$ for $a\le m/2$. Likewise $m-h\le\log_2 d$.

The action on $B$ contains $A_h$. Otherwise its index in $S_h$ is at most $2d$, which is impossible as follows.

* For a transitive imprimitive action with $u$ blocks of size $v$, $u,v\ge2$, the index is at least
$$
\frac{h!}{(v!)^u u!}
 =\prod_{j=2}^{u}\frac{\binom{jv}v}{j}
 \ge (u!)^{v-1}\ge 2^{h/4}.
$$
* For primitive action not containing $A_h$, [Maróti's Theorem 1.1](https://users.renyi.hu/~maroti/primitive.pdf) gives order $2^{o(h)}$. In the product alternative with alphabet parameter $a$ and $t$ coordinates, either $t\ge2$ or the subset size, after complementation, is at least two. Thus $a=O(\sqrt h)$ and $t\le\log_2 h$, and the order is at most $(a!)^t t!=2^{o(h)}$. The other asymptotic bound in that theorem is already quasipolynomial.

The kernel of the action outside $B$ still induces $A_h$ or a group containing it, by normality, simplicity and the index bound $(m-h)!<|A_h|$. Thus $J$ contains the alternating group on $B$ acting alone.

Now let
$$
J_i^+=\operatorname{pr}_i\big(L\cap\prod_{j\ge i}A_m\big),\qquad
J_i^-=\operatorname{pr}_i\big(L\cap\prod_{j\le i}A_m\big).
$$
Writing $d_i^\pm=[A_m:J_i^\pm]$, successive kernels give $\prod_i d_i^+=\prod_i d_i^-=[T:L]$. If either index is at least $2^{m/16}$, charge all $m$ letters to $16\log_2(d_i^+d_i^-)$. Otherwise the two projections contain alternating groups omitting at most $\log_2(d_i^+d_i^-)$ letters in total. Their common letter set has size greater than $3m/4$. Take any two even permutations on this set and lift one in the suffix and the other in the prefix. Their commutator acts only in coordinate $i$. Perfectness of the alternating group on the common set therefore puts it inside $L$ in that coordinate. Summing proves the bound, with bounded $m$ absorbed by $O(r)$.

## 3. Canonical values under the product group

Assume coordinates have been supplied and $T\le\operatorname{Aut}(X)$. For each reachable subvalue $A$ its entire $T$-orbit occurs among the subvalues, hence
$$
[T:T_A]\le N.
$$
This bound also holds for all its $W$-images since $T$ is normal in $W$. Use the sets of Section 2 for $L=T_A$ and call the resulting family $B(A)=(B_i)$ the profile of $A$. It is equivariant under $W$. Standardize it by sorting the sizes and taking suffixes in each coordinate. Choose any deterministic $u\in W$ sending $B(A)$ to the standard profile $B$. All choices differ on the left by the group $U_B$ preserving this profile, allowing interchanges of equal-sized coordinates.

Write
$$
R_B=\prod_i\operatorname{Alt}(B_i),\qquad
\pi_B:U_B\longrightarrow P_B=U_B/R_B.
$$
In particular $R_B$ fixes $uA$. Represent $P_B$ by permutations on at most $3r+\sum_i|D_i|$ marks. Keep one mark per coordinate, a mark for each letter outside $B_i$ there, and a pair of marks for each nonempty $B_i$. A map transports the coordinate and the outside letters, and the pair is transported according to the sign of the bijection of the two large letter sets in their sorted orders. This is a homomorphism with kernel $R_B$. Generators and lifts are immediate from these descriptions, using a transposition for sign correction. The same conventions apply to nonstandard profiles. There are $O(\log N)$ marks by Section 2 and $r\le\log_2 n$.

We use [Schweitzer and Wiebking, Theorem 17](https://arxiv.org/pdf/1806.07466#page=23) on objects over these marks, including labeling cosets as atoms. For a prescribed permutation group of the marks and a fixed reference ordering, this gives a canonical labeling coset, hence a canonical image under that group, a transporter and generators of its stabilizer. The cost is singly exponential in the number of marks times a polynomial in the explicit object size. We use it only on objects of polynomial expanded size. Colorings can be given by an ordered tuple of color classes. Ordinary [permutation group operations](https://doi.org/10.1109/SFCS.1980.34) give images, lifts by words, point stabilizers and membership in polynomial time. We can represent $W$ faithfully on the $rm$ letters as well as on $\Omega$, retaining both actions on the given generators.

Process the subvalues in increasing order of height. We shall store for each one a canonical $W$-image, a transporter to it and generators for the stabilizer of that image in $W$. Fixed symbols are immediate. For points use transitivity and the point whose entries are the first $k$ letters in every coordinate. Its stabilizer consists of arbitrary permutations of these letters and of their complements in each coordinate, together with the coordinate permutations.

### Reusing a child under the group of the parent's profile

Let $C$ be a child of $uA$. The stored data for the original child give a map $\gamma\in W$ taking $C$ to its canonical value $C^*$, by first undoing $u$. Put
$$
J=W_{C^*},\qquad F=B(C^*),\qquad E=\gamma B.
$$
Then $R_F\le J\le U_F$. We need a canonical image of $C$ under $U_B$, and its full stabilizer there. It suffices to canonize $E$ under $J$.

To do this, color the coordinate marks for $F$ by $|E_i\cap F_i|$ and the outside letters by membership in $E_i$. Use separate fixed color types for the kinds of marks, including the unused sign marks. Equality of the colorings is exactly equality of the $R_F$-orbits of profiles. Indeed the alternating group on each nonempty $F_i$ is transitive on subsets of each size, since a permutation carrying one to the other can be corrected in parity on the subset or its complement. Canonize the coloring under $\pi_F(J)$. Lift the transporter to $J$ and use $R_F$ to move each intersection to the first specified number of letters of $F_i$. This gives a canonical $E^*$ and $\eta\in J$ with $\eta E=E^*$.

Obtain $J_{E^*}$ by lifting generators of the stabilizer of the canonical coloring in $\pi_F(J)$ and correcting by $R_F$ to preserve the actual intersections. Adjoin the kernel generators. In each $F_i$ these are generated by alternating groups on the two parts cut out by $E_i^*$ and one pair of transpositions across the two parts when both have size at least two.

Choose a fixed $v\in W$ sending $E^*$ to $B$ using sorted orders. We have found
$$
C^\#=vC^*,\qquad v\eta\gamma\in U_B,\qquad
(U_B)_{C^\#}=vJ_{E^*}v^{-1}.
$$
If $C$ is replaced by a $U_B$-image, $C^*$ is unchanged and $E$ changes only by $J$. This proves canonicity of $C^\#$. In particular this operation uses the child data once, without repeating the algorithm on its descendants under a smaller group.

### Combining the children

For each child of $uA$ use the pair
$$
\left(C^\#,\ \Lambda_C\right),\qquad
\Lambda_C=\pi_B\{w\in U_B:wC=C^\#\}.
$$
The second entry is a coset given by the preceding transporter and stabilizer. In the fixed ordering of the marks view it as a set of labelings. We compose maps right to left. Under $z\in U_B$ the second entry changes to $\Lambda_C\pi_B(z)^{-1}$, as required for labelings, and the first is unchanged.

Two children have equal pairs exactly when they differ by $R_B$. Indeed if the pairs agree, choose a common permutation in the second entry. Its two transporter lifts differ by an element of $R_B$ taking one child to the other. The converse follows from the transformation rule.

For a set, take the distinct first entries in sorted order of their labeled encodings. For each, record the set of distinct second entries, obtaining an ordered tuple of sets of labeling cosets. The sorted list of first entries is fixed throughout the orbit. Since $R_B$ fixes the parent, its children form a union of full $R_B$-orbits. Thus the code together with the fixed list determines the entire set. For a tuple use the original positions, keeping the first entries there and an ordered tuple of second entries. Here $R_B$ fixes every child separately, so the same conclusion holds. The empty cases have full stabilizer.

Canonize the object of second entries under $P_B$ by the cited theorem. Lift a transporter to $U_B$ and apply it to $uA$. The result is a canonical $W$-image because standardization was unique up to $U_B$ and the code determines the parent. Its stabilizer in $W$ preserves the standardized profile, hence is exactly the preimage of the canonical code stabilizer. Take lifted generators and $R_B$.

This completes the induction. Each stored canonical value can be encoded by relabeling the original subvalue with its transporter. There is no need to expand shared subvalues or to retain separate copies for different paths to a node. All calls on marks and all constructions of stored values cost polynomial time per node or reference, uniformly in the height.

## 4. Subgroups as individual labels

One additional type of atom is useful. A subgroup $K\le W$, given by generators, is carried to $wKw^{-1}$ by $w$. Equality on a labeled set is polynomial by mutual generator tests. A canonical labeled encoding is also polynomial. In the pointwise stabilizer of each successive prefix of the labeled ground set, list for each possible image of the next point the least permutation giving that image. The latter is obtained by greedily minimizing successive images inside a coset, using point orbits and stabilizers. The lists generate the group and depend only on it.

The argument of Section 3 still works, with the following base case for such atoms. Use the profile for $L=N_T(K)$ and conjugate to its standard profile $B$. Continue to write $K$ for the resulting subgroup. Since $T$ is normal in $W$, the profile is preserved by $N_W(K)$, in particular by $K$ itself. Thus
$$
R_B\le N_W(K),\qquad K\le U_B.
$$
For each nonempty $B_i$ write $R_i=\operatorname{Alt}(B_i)$ in that coordinate. Either $R_i\le K$ or $K$ centralizes $R_i$. To see this suppose $R_i$ is not contained in $K$. If some $x\in K$ sends $i$ elsewhere, then $xrx^{-1}r^{-1}\in K$ for all $r\in R_i$, and its commutators with $s\in R_i$ belong to $K$. They equal $[r^{-1},s]$ with convention $[a,b]=aba^{-1}b^{-1}$, since the other coordinate commutes. Perfectness would give $R_i\le K$. Thus $K$ fixes the coordinate and normalizes $R_i$, and $[K,R_i]\le K\cap R_i=1$ by simplicity. The centralizer of $R_i$ fixes its letters pointwise, as is seen using all three-cycle supports.

It follows that, given $B$, the full data are the flags specifying which nontrivial $R_i$ lie in $K$ and the subgroup $\pi_B(K)$. Indeed take the preimage of the latter with the additional requirement to fix the letters in every noncontained nontrivial factor pointwise. Each element differs from a corresponding element of $K$ by an element of the product of the contained $R_i$, proving equality.

Sort the flags within each equal-size class and conjugate accordingly. Under the remaining flag-preserving subgroup of $P_B$, canonize $\pi_B(K)$ by [Wiebking, Theorem 9](https://arxiv.org/pdf/1904.10454#page=7), which works on permutation groups by generators in time singly exponential in the number of marks. Lift the conjugator and the normalizer generators. Together with $R_B$ the latter give the full stabilizer of the canonical subgroup, by the reconstruction just proved. All steps are polynomial. The bound on the $T$-orbit size used here holds because we still assume that the whole root value is fixed by $T$.

## 5. Unambiguous recognition

For the theorem of Section 1 use the coordinate guess and tests there with $G=\operatorname{Aut}(X)$. Membership in $G$ is direct labeled equality. Section 3 computes $H$ by conjugating the final stabilizer back through the transporter. Therefore the tests are exact and force unique coordinates modulo $W$. Use fixed-length encodings and the least coordinate map in that coset, verified by pointwise minimization. There are no other guesses. The canonical value in the discovered coordinates, together with the parameters and the ground set size, is independent of all input labelings. This proves the theorem by running recognition also on the target when comparing canonical forms. If the source qualifies, an isomorphic target necessarily qualifies.

The same conclusion holds with subgroup labels given by generators on $\Omega$ if we impose the additional condition that all lie in the intrinsic $W$ of the primitive small-motion group. Check this in the guessed coordinates before applying Section 4. The condition is invariant because those coordinates are forced by $G$.

The algorithm inside known coordinates in Sections 2–4 also stands alone. It requires only $T$-invariance and the stated containment of subgroup labels. In particular the ambient automorphism group need not be primitive for that algorithm.

## 6. Graphs with a distinguished set

Consider a vertex-colored graph with a distinguished union of colors $\Omega$. Allow fixed labels on ordered pairs, including absence of edges. Let $G$ be the permutation group induced by the graph automorphisms on $\Omega$. We give two classes where primitivity and motion below $|\Omega|/3$ for $G$ yield unambiguous canonization of the **whole** graph and its full automorphism group.

Keep a signature for each vertex. Initially use the color together with the point itself as an atom for vertices in $\Omega$, and an outside tag otherwise. In each round append to the previous signature the multiset over all vertices $w$ of the two directed pair labels between the vertex and $w$ together with the previous signature of $w$. Multisets use sets of distinct values paired with their multiplicities. Use as many rounds as vertices. These final signatures $s(v)$ give a stable partition since classes only split and equality of successive partitions implies stability. They are polynomial-size nested values with sharing. Under any isomorphism the signature is transported by the induced map on $\Omega$.

### Cells of twins

Require each symmetric group on an individual final cell, acting identically elsewhere, to preserve the graph. Check this on generators. Encode a table indexed by the signatures, recording cell sizes and colors, all pair labels between distinct cells and both diagonal and distinct-point labels inside each cell when present. Use sets of records with ordered fields. This is a value over $\Omega$ of polynomial size, and its automorphism group is exactly $G$. In fact every map preserving the table lifts by any bijections of corresponding cells. On $\Omega$ the signatures specify the points themselves.

Apply Section 5. A canonical graph is obtained by allocating cells in order of their canonically labeled signatures with the prescribed sizes and relations. The full group is generated by arbitrary lifts of the computed generators of $G$ and the cell symmetric groups. The pointwise kernel on $\Omega$ can thus have unbounded order. This includes bipartite incidence graphs with one distinguished side and arbitrary repeated neighborhoods, with no relations within the other side.

### Small cells with trivial kernel

Fix $b$. Require that every final cell have size at most $b$, and that the pointwise kernel on $\Omega$ be trivial. Within this class impose the following two further conditions.

1. $G$ is primitive of motion below $|\Omega|/3$.
2. For the intrinsic $T$ in the product coordinates of $G$, let $\rho:T\to\operatorname{Aut}(X)$ be the unique lifts, where $X$ now denotes the graph. Use the names
$$
a(v)=\big(s(v),L_v\big),\qquad
L_v=\{t\in T : \rho(t)v=v\}.
$$
Require these names to be pairwise distinct.

These are invariant conditions. Their conjunction is in UP, with unique computation giving a canonical graph and full group. As before, comparison to any target is in UP with conditions imposed on the source, and so is nonisomorphism with conditions on both sides.

Indeed for any proposed permutation of $\Omega$, transform the signatures and match final cells accordingly. If the corresponding cells have equal sizes, choose arbitrary bijections and solve the remaining label transport on ordered pairs under a direct product of symmetric groups of degree at most $b$. This is polynomial by the bounded composition factor string algorithm of [Luks](https://doi.org/10.1016/0022-0000(82)90009-5). It gives membership in $G$ and a lift on success. Applied to the identity, it gives the full kernel, so triviality is checkable.

Guess coordinates and check $T\le G$. The lifts of generators give $\rho$, since the kernel is trivial. Compute each $L_v$ by point stabilizers in the lifted group and projection to $\Omega$. Check separation of the names. Encode the graph as a value on $\Omega$ using the set of names with colors and the set of all ordered pairs of names with their pair labels. Use Section 4 for the subgroup atoms.

Within $W$ the stabilizer of this value is exactly $G\cap W$. Indeed every $w\in G\cap W$ normalizes $T$, so its lift conjugates $\rho(t)$ to $\rho(wtw^{-1})$ by uniqueness. Hence the names transform correctly and the graph records are preserved. Conversely any preserving $w$ induces a graph automorphism by distinctness of names, with restriction $w$ by the individual atoms. In particular $T$ fixes the value and Sections 2–4 apply.

Finish the overgroup tests of Section 1 using membership in the actual projected graph group $G$. That step is needed because the name construction used a candidate $T$. Passing all tests forces true coordinates, so acceptance is unique. Canonical labeling of the value under $W$ gives a canonical graph by sorting the resulting names, and generators lift uniquely.

### An example with unresolved triples

Take $\Omega=[m]^r$ for $m\ge7$ with the Hamming graph on it, joining words differing in exactly one coordinate. On each coordinate line and for each three-element subset $S$ of that line add a fiber of three outside vertices $(S,x)$, $x\in S$, of one new color. Join each vertex of the fiber to all of $S$. Between fibers with $|S\cap S'|=2$ use the matching induced by the bijection $S\to S'$ fixing their intersection and taking the removed point to the inserted point. Add no other edges.

The projected group is $S_m\wr S_r$. The root graph has this group, as its maximal cliques are the lines and opposite edges in chordless squares identify parallel directions. Indeed each such square changes two coordinates alternately, and successive changes of the other coordinates connect all parallel lines. Once directions are fixed each output letter depends only on the corresponding input letter. All these symmetries lift by the indicated action on pairs $(S,x)$. The group is primitive in product action, and a transposition of letters moves the fraction $2/m<1/3$ of the words.

The fibers are exactly the final outside cells. Their root neighborhoods distinguish them, and every matching is regular in both directions. Nevertheless the pointwise kernel on $\Omega$ is trivial. Its permutations on fibers must respect every matching. For distinct $a,b,c,d$ on one line, walking along the matchings
$$
\{a,b,c\}\ \longrightarrow\ \{d,b,c\}\ \longrightarrow\
\{d,a,c\}\ \longrightarrow\ \{a,b,c\}
$$
induces the transposition of $a,b$. All transpositions occur this way, and the symmetric group on three points has trivial centralizer there. Thus each kernel permutation fixes every fiber pointwise. Finally the stabilizer of a triple in $T=A_m^r$ induces all permutations on it by parity correction outside the triple on its letter set. The three point stabilizers $L_v$ in that fiber are distinct, as required.

None of these arguments supplies the primitive small-motion projection or separated names on arbitrary graphs. The unrestricted UP question remains open here.

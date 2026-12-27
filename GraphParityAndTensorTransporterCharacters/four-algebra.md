# Determinant transport for algebras with square-zero radical

Fix $k=\mathbb F_q$ of characteristic $p$. Inputs are bilinear maps promised independently isotopic to multiplication of finite-dimensional associative unital $k$-algebras with Jacobson radical $J$ satisfying $J^2=0$. Neither units nor decompositions need be marked. The action is $h\mu(f^{-1}-,g^{-1}-)$.

**Theorem.** The full set of determinant triples of ordinary transporters has a polynomial-size coset description obtainable with a graph-isomorphism oracle in deterministic time polynomial in the dimension, $\log q$ and $p$. This gives a deterministic polynomial-time Turing reduction of special-linear equivalence to graph isomorphism, hence to ordinary tensor isomorphism, in fixed characteristic. For every fixed odd $q$, graph isomorphism reduces by a single mapping to this special-linear problem **even with an ordinary transporter supplied**. The obstruction can reside entirely in the sign of a vertex permutation. Both bounds allow unbounded matrix sizes and nonsplit semisimple quotients.

## Determinant formula

First use multiplication tables. Over an algebraic closure the semisimple quotient has matrix blocks $M_{d_i}$ indexed by vertices $i$. Frobenius permutes them by $\sigma$, and one can choose matrix units so its action is coefficient Frobenius followed by this permutation, since the rational simple blocks are matrix algebras over finite extensions. The radical as a bimodule has $m_{ij}$ copies of rectangular $d_i\times d_j$ matrices at $(i,j)$. The weighted directed graph consists of $d_i,m_{ij}$ and the distinguished permutation $\sigma$. Loops are allowed.

This graph classifies the algebras. Indeed the semisimple quotient is separable and lifts by Wedderburn–Malcev, with the remaining multiplication determined by the bimodule since $J^2=0$. On an ordered-pair orbit of length $l$ the multiplicity space is defined over $\mathbb F_{q^l}$, as one sees by taking the corner between first matrix idempotents. Choosing a basis there and transporting it by Frobenius produces compatible rectangular bases. Thus a graph isomorphism lifts by relabeling these bases, and conversely every algebra isomorphism gives such a graph map.

Set

$$
u_i=\sum_j m_{ij}d_j,\qquad v_i=\sum_j m_{ji}d_j.
$$

Let $P(e)=(k^\times)^e$ with $P(0)=1$. Form the subgroups

$$
H_L=\langle P(d_i+u_i)\rangle_i,\quad
H_R=\langle P(d_i+v_i)\rangle_i,\quad
H_0=\langle P(u_i-v_i),\ P(d_i d_j)\ (m_{ij}>0)\rangle.
$$

Here the first generators of $H_0$ range over all vertices. Let $H$ enlarge $H_0$ by the signs of all graph automorphisms on the set of **odd** $d_i$ vertices. If there is no graph isomorphism, the transporter is empty. Otherwise choose a lifted algebra isomorphism of determinant $\delta$ in the given bases. The determinant triples $(x,y,z)$ are exactly

$$
(z/y,z/x,xy/z)\in H_L\times H_R\times \delta H.
$$

To prove this, any isotopy $h(ab)=f(a)g(b)$ has form $(L_c s,R_e s,L_c R_e s)$ with $s$ an algebra isomorphism and $c,e$ arbitrary target units. Evaluate at the unit to obtain $c=f(1),e=g(1)$, whose multiplication maps are bijective, and take $s(a)=c^{-1}h(a)e^{-1}$. The three indicated coordinates isolate the three independent determinants.

On the semisimple quotient left multiplication contributes exponent $d_i$ on a block determinant, and the radical contributes $u_i$. Right multiplication similarly gives $d_i+v_i$. Multiplying around a Frobenius cycle takes the field norm, surjective over finite fields. Units of the quotient lift, proving the two unit formulas.

For automorphisms preserving the vertices, all quotient actions are inner by Skolem–Noether, contributing exponent $u_i-v_i$ by conjugation. After removing these actions the radical maps are arbitrary multiplicity changes, with exponent $d_i d_j$ on their determinants, again followed by surjective norms. Maps acting identically on both layers are triangular of determinant one. All listed actions lift in the split extension. A graph permutation on matrix units contributes the sign on the odd-size vertices. On rectangular summands it contributes no sign when all occupied $d_i d_j$ are even. If any is odd, $-1\in H_0$ already, so the further sign is immaterial. This proves the formula including nonsplit blocks, since determinants can be evaluated after field extension.

## Recovering the data

We use the finite-algebra decomposition theorem of Rónyai in the form of [Ivanyos and Qiao, Theorem 19](https://opus.lib.uts.edu.au/bitstream/10453/130877/1/main_arxiv_v2.pdf), giving the radical and explicit matrix quotient maps in time polynomial in dimension, $\log q$ and $p$. Use regular representation for tables. A multiplicative section of the quotient is obtained by linear equations correcting a linear section by radical values, because products of corrections vanish. Existence follows from separability.

For raw inputs $M:X\times Y\to Z$ form the algebra of pairs $(a,b)$ satisfying $bM(x,y)=M(ax,y)$ by linear equations. In multiplication coordinates putting $y=1$ then $x=1$ identifies this algebra with left multiplications. Thus $X$ is a regular module over it. Find a generator modulo the radical by taking, for each matrix block $M_d(E)$, an $E$-basis $w_1,\ldots,w_d$ in the first diagonal corner of the quotient module and forming $\sum_i e_{i1}w_i$. Sum over blocks and lift. Nakayama gives a generator $x_0$, hence a unit in multiplication coordinates. The other idealizer similarly gives $y_0$. With $R(x)=M(x,y_0)$ and $L(y)=M(x_0,y)$, the product $M(R^{-1}z,L^{-1}w)$ on $Z$ is associative unital. In hidden multiplication coordinates it is $z(x_0y_0)^{-1}w$. This records an ordinary transporter $(R,L,1)$ to a multiplication table. Compose the resulting determinant cosets with these known changes and their inverses at the two ends.

The graph and bases require no common splitting field of large degree. For a pair of quotient factors of field degrees $a,b$, split just those two over a degree $\operatorname{lcm}(a,b)\le ab$ extension, choosing their embeddings compatibly with the chosen vertex labels. The first-idempotent corners give the multiplicities by linear algebra. For a chosen graph map the compatible bases described above give the map on each pair separately, descending to the base field. Concretely one fixes one embedding per vertex orbit, labels the others by successive Frobenius, and embeds both fields into the pair field preserving these labels. Images of field generators can be matched by polynomial factorization. A basis fixed by the $l$-th Frobenius on a representative corner is found by base-field linear equations followed by basis selection over the fixed field. Standard finite-field factoring and field construction in small characteristic suffice here. For consistency, choose once a nested tower of fields of degrees $\ell,\ell^2,\ldots$ for each prime $\ell$ dividing some vertex field degree, stopping at the largest needed power. Such towers can be taken inside a vertex field of maximal $\ell$-valuation by Frobenius fixed spaces. Represent degree $a$ by the tensor product of its prime-power subfields from these towers, a field by coprimality. Identify each vertex field once with its representative by factoring minimal polynomials. These models embed compatibly in the pair fields by the tower inclusions. Minimal polynomial generators, if needed, are obtained by choosing elements of full degree in the individual prime-power subfields outside their unique maximal proper subfields and using these generators together.

Weighted directed graphs with a distinguished permutation reduce to ordinary graphs by colored incidence gadgets, retaining separate tail and head colors and edge types. Vertex colors can be replaced by distinct counts of pendant leaves larger than the uncolored graph size. Individualizing vertices successively finds a graph map using decision queries. At each point stabilizer find one witness per possible next image. The union of these transversal representatives generates the automorphism group by successive stabilizer decomposition, giving the needed signs. Subgroup membership uses gcds with $q-1$ and powering in the cyclic group, with no discrete logarithms. For a direct reduction of ordinary graph isomorphism to ordinary tensor isomorphism, use the split algebras above with all sizes one and one arrow in each direction for an edge. The graph classification and unital normalization prove the equivalence. Empty inputs or unequal sizes can be decided separately.

## Hardness with a known transporter

Suppose $q$ odd and let $b$ be the full power of two dividing $q-1$. From a simple undirected graph construct a split weighted graph having one root of size one and one size-$b$ vertex per original vertex. Give the root $b$ arrows to each original vertex and represent adjacency by single arrows both ways. All unlisted multiplicities vanish. Use the disjoint union of two such constructions for the given pair of graphs. The corresponding algebra is the semisimple product with the rectangular bimodule described above, with zero radical multiplication. Its dimension is polynomial for fixed $q$.

All occupied products $d_i d_j$ and all differences $u_i-v_i$ are divisible by $b$. Hence $H_0$ lies in the odd-order subgroup $P(b)$ and excludes $-1$. The only odd vertices are the two roots. They can be exchanged exactly when the graphs are isomorphic, because their outgoing neighborhoods recover the two graphs. Thus $-1\in H$ exactly for isomorphic inputs.

Compare multiplication with its simultaneous change of basis by a diagonal reflection on all three modes. This supplies an ordinary transporter with determinants $(-1,-1,-1)$. Its transformed coordinates are $(1,1,-1)$, so an SL transporter exists exactly when $-1\in H$. The orbit promise therefore leaves a graph-isomorphism problem in a single determinant character.

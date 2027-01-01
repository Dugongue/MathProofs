# Conjugating finite groups of symmetries

[Grochow, Open Question 6.4](https://arxiv.org/pdf/1112.2012#page=10) asks for the complexity of conjugacy of finite symmetry groups of symmetry-characterized functions. The motivation immediately before the question concerns a finite group above the Lie algebra. We treat that interpretation with explicit finite matrix groups and distinguish it from requiring the entire stabilizer to be finite.

Use the [fixed-degree definition in Grochow's thesis](https://www.cs.toronto.edu/~jgrochow/grochow-thesis.pdf#page=87). A nonzero complex homogeneous polynomial $f$ of positive degree $d$ on $V$ is symmetry-characterized if the forms of degree $d$ invariant under
$$
S_f=\{g\in\mathrm{GL}(V): f(gx)=f(x)\}
$$
constitute just the line $\mathbb C f$. Fixing the ambient space of forms matters, since powers would otherwise be invariant as well.

A **complement** here is a finite subgroup $H\le S_f$ mapping isomorphically onto $S_f/S_f^\circ$, the component group. The input is the full list of matrices of $H$, promised to arise this way. The question is linear conjugacy of the supplied groups over $\mathbb C$. The form and the connected part need not be supplied. A component group by itself has no specified linear action, so the choice of representatives is part of this problem.

## Results

1. For lists over $\mathbb Q$ or a common explicitly presented number field, conjugacy of such complements is polynomial-time many-one equivalent to **unrestricted conjugacy of listed finite matrix groups** over the same coefficient field, always testing conjugacy over $\mathbb C$.
2. Over $\mathbb Q$ these problems are equivalent to **group isomorphism with colored cyclic subgroups**, given multiplication tables and a color on each cyclic subgroup, constant on conjugacy classes of subgroups. The hardness holds even for complements given as permutation matrices, with arbitrary linear conjugacy allowed. In particular ordinary group-table isomorphism reduces to the problem. If only the abstract component group is supplied by its table, every group occurs and the problem is simply group isomorphism.
3. For the lists in part 1 there is a deterministic $N^{O(\log N)}$ times polynomial input-length bound, where $N$ is group order. For **finite full stabilizers** in place of complements the problem is also in unambiguous nondeterministic polynomial time on the promise. In that interpretation the all-real matrix-list case is trivial.

These are classifications and bounds for explicit inputs. They do not bound the cost of finding components from an input polynomial or of expanding a generator list. In particular the hardness assertion for complements does not assert it for finite full stabilizers.

The same construction also answers the adjacent question of whether the symmetry-characterization promise could avoid general graph isomorphism in Lie algebra conjugacy. Section 5 gives a reduction from arbitrary graphs.

## 1. Characters and tables

A conjugacy induces an isomorphism of the two groups preserving the trace of every element. Conversely, given such an isomorphism, the two representations of the first group have the same character and are equivalent over $\mathbb C$. For a reminder, finite-group representations split by averaging a Hermitian inner product. For each irreducible $U$ the multiplicity in $V$ is the trace of the averaging projector on $\operatorname{Hom}(U,V)$ by Schur's lemma, namely
$$
\frac1{|G|}\sum_g \chi_U(g^{-1})\chi_V(g).
$$
Thus equal characters suffice. The reasoning also applies to nonfaithful representations when an abstract group identification has already been specified.

The group table and trace labels follow from the lists by ordinary exact matrix operations. One can use the power basis of a common number field specified by its irreducible polynomial with rational coefficients. Products, sums and comparison here use polynomially many bits by clearing denominators and reducing powers in that basis. Determinants used below also have polynomial bit length and cost, for example by computing a determinant over rational polynomials before reducing modulo the defining polynomial. Its unreduced degree is at most the matrix size times the field degree, so ordinary rational interpolation suffices, with the usual determinant bit bound from the permutation expansion.

At most $\lfloor\log_2 N\rfloor$ generators suffice, since adjoining an element outside the subgroup generated so far at least doubles its size. Choose generators successively and test the possible image tuples by propagation under multiplication, verifying the table, bijectivity and traces. This gives the stated time bound.

For rational traces, generators of any given cyclic subgroup have the same trace. Indeed their eigenvalues are related by a common cyclotomic field automorphism. Trace can therefore be used as the indicated subgroup color.

Conversely, for a group $G$ with colored cyclic subgroups use distinct positive integers $c(C)$ for the colors, assigned consistently across the two inputs. There are at most $2N$ colors across equal-order groups. Take the permutation representation
$$
\mathbb C[G]\ \oplus\
\bigoplus_{C\ \mathrm{cyclic}} c(C)\,\mathbb C[G/C],
\tag{1}
$$
where the coefficient denotes multiplicity. Its first summand ensures faithfulness. A color-preserving isomorphism preserves its character. Conversely, transport colors by any isomorphism preserving the character and compare the two colorings on the same group. If they differ, choose a largest-order cyclic subgroup $D$ at which they differ, and a generator $g$ of $D$. Only those $C$ containing some conjugate of $D$ can contribute a fixed coset at $g$. Larger groups have equal multiplicities, and those of the same order contributing must be conjugate to $D$. Their multiplicity differences are identical, and at least the coset $D$ in $G/D$ is fixed. Thus the two traces differ. This proves the converse. The representation has polynomial dimension and its full list is specified by the table.

## 2. A form whose components recover a graph

Let $\Gamma$ be a nonempty finite simple graph with no vertices of degree below two. For each vertex $v$ take $U_v=\mathbb C^{d_v}$ where $d_v$ is its degree. Give each edge $e=uv$ one variable block
$$
V_e=U_u\otimes U_v,\qquad V=\bigoplus_e V_e .
$$
Choose an order on the edges at each vertex. Define a multilinear form $F$ on the blocks by its values for decomposable inputs $x_e=a_{u,e}\otimes a_{v,e}$,
$$
F((x_e)_e)=\prod_v\det\big[a_{v,e}:e\ni v\big].
\tag{2}
$$
This prescription extends uniquely by the tensor product property and is nonzero by choosing bases. It is a homogeneous polynomial of degree $|E(\Gamma)|$ on $V$.

Block scalars of product one preserve $F$. Thus an invariant form of that degree must have degree one in every block, by varying two scalars inversely. Regrouping its factors at vertices, it must be invariant under the independent groups $\mathrm{SL}(U_v)$ acting on all incidences at $v$. In $d_v$ slots the only such forms are multiples of the determinant. Indeed a multilinear invariant evaluated on any invertible matrix of columns equals its value on the identity times the determinant, by scaling one column and using special linear invariance. This extends by density. Applying the assertion one vertex at a time proves symmetry-characterization, already by a connected subgroup.

We claim
$$
S_F/S_F^\circ\simeq\operatorname{Aut}(\Gamma).
\tag{3}
$$
We give the details since the ambient group is the full linear group of the direct sum.

### The Lie algebra

For a tangent endomorphism the infinitesimal equation is the sum of (2) with one slot replaced by its variation, equal to zero. An off-diagonal block $T:V_f\to V_e$, $e\ne f$, has a distinct multidegree, with the $f$ variable doubled and the $e$ variable missing. Its contribution must vanish separately.

For disjoint edges choose any simple input at $f$ with nonzero factors. Fill the other slots with simple inputs. At the endpoints of $f$ complete to bases and at the endpoints of $e$ prescribe arbitrary nonzero determinant cofactors. All incidence vectors can be chosen independently. Hence every simple covector annihilates $T x_f$ and $T=0$.

For $e=uv,f=uw$, set $x_f=a\otimes b$ with nonzero factors. At $u$ we can test with any covector vanishing on $a$, by choosing the other columns. At $v$ any covector is available, and at $w$ complete $b$ to a basis. Thus $T(a\otimes b)\in a\otimes U_v$ for every $a,b$. Linearity, applied also to sums of independent $a$'s, implies $T=I\otimes M$ for $M:U_w\to U_v$. Now use $x_f=a\otimes b+a'\otimes b'$ with $a,a'$ independent. The mixed terms alternate at $u$, giving
$$
Mb\otimes b'-Mb'\otimes b=0
$$
by arbitrary tests at $v,w$. As $\dim U_w\ge2$, choosing independent $b,b'$ forces $M=0$.

In a diagonal block split each endpoint endomorphism space into scalars and traceless matrices. At a vertex the map inserting an endomorphism into one leg of the determinant is injective by arbitrary cofactors. For a traceless endomorphism its image is orthogonal to the determinant in the usual coefficient inner product, since the inner product is proportional to the trace by the determinant expansion. Hence the infinitesimal equation splits according to the subset of vertices receiving a traceless insertion. For a pair of vertices only their unique edge can contribute, and its mixed part is zero by tensoring the two injective maps.

For one vertex write $T_i$ for the traceless insertion at leg $i$. The sum of insertions vanishes only when all $T_i$ are equal. Put the same vector $a$ in any two legs $i,j$. Their difference gives the determinant with $(T_i-T_j)a$ and $a$ in those legs, and all other insertions vanish. Thus $(T_i-T_j)a$ is proportional to $a$ for every $a$, so the difference is scalar and therefore zero. Conversely equal traceless insertions sum to zero by differentiating the determinant. The scalar parts simply sum to zero across the edge blocks.

Consequently the Lie algebra is the direct sum of the block scalars with sum zero and one copy of $\mathfrak{sl}(U_v)$ per vertex acting on its incident blocks.

### The entire group

Every symmetry normalizes this Lie algebra. Its center distinguishes the edge blocks as joint eigenspaces, so they are permuted. Its derived algebra has the vertex copies as its simple ideals, so they too are permuted. Nontrivial action of an ideal on a block is exactly incidence. This gives a homomorphism to graph automorphisms. It is onto since relabeling changes (2) by at most a sign from the local orderings, correctable by a scalar on one block.

In the kernel each block action implements on its two endpoint ideals the same automorphisms as on their other incidences. Each such automorphism on $\mathfrak{sl}(U_v)$ is implemented by a matrix $A_v$ on $U_v$. Indeed take a nonzero matrix coefficient of the block action in the other endpoint factor. It intertwines the standard representation with its twist, so it is invertible by irreducibility. After removing the resulting $A_u\otimes A_v$ from each block the remaining maps commute with both endpoint ideals and are scalar, by the matrix units or Schur's lemma. Absorb scalar factors of the $A_v$ into the block scalars so all vertex matrices have determinant one. The remaining block scalars then have product one by (2). This kernel is connected as an image of special linear groups and a torus, proving (3).



## 3. Realizing the conjugacy problem

Suppose $G$ is a listed group of order $N$ with its faithful representation $\rho$ of dimension $k$. Compare instances of equal order and dimension, since otherwise the input is a no instance and one may output any fixed no pair, for example the complements for the regular representations of groups of orders one and two constructed below. Fix an even integer $t=\max(4,2k)$.

### A graph with one fixed edge

Make vertices $p_g$ for $g\in G$, three additional vertices $U,V,W$, and for every $g,h\in G$ two vertices $l_{g,h},r_{g,h}$. Here $U,V,W$ denote graph vertices. Add the edges $UV$ and $l_{g,h}r_{g,h}$. Add the following paths with fresh, pairwise disjoint interiors.

* Join $p_g$ to $l_{g,h}$ by two paths with length labels $(h,L,1),(h,L,2)$.
* Join $p_{gh}$ to $r_{g,h}$ by two paths with length labels $(h,R,1),(h,R,2)$.
* For each $C\in\{U,V,W\}$ join every $p_g$ to $C$ by $t$ paths with length labels $(C,j)$ for $1\le j\le t$.

Use a bijection of all $4N+3t$ labels with the lengths $2,\ldots,1+4N+3t$. Reuse each length for all $g$. Each path has two distinct endpoints, even when $h=1$, and the graph is simple.

The internal vertices are exactly the degree-two vertices. Thus an automorphism preserves the length labels of the paths between vertices of higher degree. The $p_g$ are recognizable by having both left and right labels. Each of $U,V,W$ is recognizable by its own labels. The left and right vertices have degree three and are distinguished by their side and $h$. If an automorphism sends $p_g$ to $p_{\sigma(g)}$, the paths to the left vertices and the direct left-right edges force the image pair to be $l_{\sigma(g),h},r_{\sigma(g),h}$. The paths on the right then give
$$
\sigma(gh)=\sigma(g)h.
$$
Thus $\sigma$ is left translation. The path interiors are forced by their endpoints and lengths, and every left translation acts. This identifies the automorphism group with $G$. The action is free on all vertices except $U,V,W$, and free on edges except $UV$, as is also seen directly from the path and pair indices.

The degrees at $p_g,l_{g,h},r_{g,h},U,V,W$ are respectively
$$
4N+3t,\quad 3,\quad 3,\quad tN+1,\quad tN+1,\quad tN.
$$
The multiset of endpoint degree pairs of the edges depends only on $N,k$. Indeed each long path contributes one pair at each end and otherwise only pairs $(2,2)$, and each length occurs $N$ times. In particular the dimension of the space for (2) depends only on $N,k$.

### A section recording the character

At vertices with free action, order the incidences on one vertex in each orbit and transport the order by translation. At each fixed vertex the permutation on incidences is $t$ copies of a regular permutation and possibly one fixed incidence. Its sign is positive since $t$ is even. Using the standard bases at all vertices, the plain relabeling action therefore preserves (2).

For each $g$ compose relabeling by $g$ with the following vertex operations on all incidences of the indicated vertices.
$$
A_U(g)=\rho(g)\oplus\rho(g)\oplus I_{tN+1-2k},
\qquad
A_W(g)=\operatorname{diag}(\det(\rho(g))^{-2},1,\ldots,1)
\quad\text{of size }tN.
$$
All other vertex operations are identities. The determinants multiply to one, so these operations together preserve (2). They commute with all relabelings since their vertices are fixed and the incidence actions at each are identical. They lie in the kernel in (3). Hence the composite gives a homomorphic section of (3), whose image is a complement $H$. For permutation inputs these output matrices too are permutation matrices.

For $g\ne1$ the trace of its lift comes entirely from the edge $UV$. It is
$$
(tN+1)\left(2\chi_\rho(g)+tN+1-2k\right).
$$
For the identity it is the common ambient dimension. Consequently an isomorphism preserves the lifted traces exactly when it preserves the original traces. Section 1 proves the desired conjugacy equivalence. The graphs, matrix dimensions and full output lists have size polynomial in the original list length and can be formed within polynomial time. The graph specifies the promised form by (2), with no need for its expanded coefficient list.

This also proves the abstract realization assertion by taking regular representations. The freedom to choose the section is material to the trace construction. No comparison of the two ambient connected stabilizers is required.

## 4. The different promise of a finite full stabilizer

Now suppose $H=S_f$ itself is finite. If $T$ normalizes $H$, the form $f\circ T$ is $H$-invariant of the same degree. Therefore it is a nonzero multiple of $f$, and after multiplying $T$ by a scalar we obtain an element of $H$. This proves
$$
N_{\mathrm{GL}(V)}(H)=\mathbb C^\times H.
$$
Every character-preserving automorphism of $H$ is implemented by a linear conjugation by Section 1, hence is inner.

For two listed groups with this promise, the nondeterministic certificate is an isomorphism preserving traces, encoded as the sequence of image indices in fixed-width binary. Verify the table and trace conditions and require that the sequence be lexicographically least among its postcompositions with all inner automorphisms of the second group. This comparison takes polynomial time using the table. Any two successful isomorphisms before the minimum test differ by such an automorphism. Thus a yes instance has exactly one accepting certificate, proving the unambiguous bound.

Finally, if the entire complex stabilizer is listed using real matrices, it contains all scalar $d$-th roots of unity, so $d\le2$. In dimension at least two a nonzero linear form has an infinite stabilizer by varying a basis of its kernel. A quadratic form with nonzero radical permits arbitrary invertible operations on the radical, and a nondegenerate complex quadratic form contains a hyperbolic plane whose isotropic coordinates can be scaled inversely. Thus finite full stabilizers in this real-entry case can occur only in dimension one, where they are simply the scalar groups of orders one and two.


## 5. The adjacent question on the connected part

The paragraph preceding [Open Question 6.4](https://arxiv.org/pdf/1112.2012#page=10), expanded immediately before [Open Question 4.9.6 in the thesis](https://www.cs.toronto.edu/~jgrochow/grochow-thesis.pdf#page=156), asks whether the Lie algebras arising under this promise might avoid the full difficulty of graph isomorphism. Grochow gives graph isomorphism hardness without the promise. Here the hardness persists even for forms characterized by the identity component alone.

Indeed for two nonempty simple graphs of minimum degree at least two, conjugacy of the two matrix Lie algebras in Section 2 is equivalent to graph isomorphism. The joint eigenspaces of the center recover the edges, the simple ideals of the derived algebra recover the vertices, and their action recovers incidence. Conjugation between two such algebras preserves these data. Conversely an isomorphism relabels the blocks and their factors, conjugating the two algebras. The same equivalence holds for linear equivalence of the forms, since any such equivalence conjugates the Lie algebras, and the possible sign of a relabeling is corrected as in Section 2. In fact allowing an affine translation has no effect, by taking the top homogeneous parts.

To reach this class from arbitrary finite simple graphs, adjoin three new vertices forming a clique and join them to every original vertex. Every degree is now at least two. An isomorphism of the resulting graphs carries universal vertices to universal vertices. As they can be freely permuted, the isomorphism can be adjusted to carry the three added vertices onto the three added vertices, and then restricted to the originals. The forward direction follows by extending an isomorphism.

A rational matrix basis of the Lie algebra is obtained directly by taking differences of two block identities with a common reference block, and the vertex actions of the off-diagonal matrix units and a basis of traceless diagonal differences. The dimensions and the total basis description length are polynomial in the graph size. This proves the claimed hardness for Lie algebras given by bases, without any assumption about fast evaluation or expansion of (2).


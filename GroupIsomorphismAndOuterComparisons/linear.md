# Linear log order, exact outer comparisons and table groups

The [outer comparison construction](outer.md) realizes all tensor comparisons as isomorphisms of centerless solvable groups modulo inner automorphisms. Here we sharpen the size and give group-theoretic applications. Write
$$
 \operatorname{OutIso}(G,H)=
 \operatorname{Inn}(H)\backslash\operatorname{Iso}(G,H).
$$
Composition is well-defined since isomorphisms transport inner automorphisms.

**Theorem 1.** For an ordinary three-tensor over $\mathbb F_q$ of dimensions $a,b,c$ the centerless solvable group can be chosen with
$$
             |G_X|\le q^{O(1+a+b+c)}.
$$
The construction is uniform for binary field presentations, with explicit generators, unique coordinates and polynomial-time operations. The identification of tensor comparisons with outer comparisons and the functorial lift both persist. The derived group has class at most three, and at most two for characteristics two and three. At fixed field the exponent is optimal in order of growth on balanced dimensions among all reductions to abstract isomorphism of solvable groups preserving yes and no answers.

**Theorem 2.** For every group $D$ of order $n$ given by a multiplication table there are deterministic polynomial-time constructions of two centerless solvable groups $B_D$ and $C_D$ of order at most $2^{O(n)}$. Each is the semidirect product of an exponent-three group of class two by an elementary abelian two-group of absolutely bounded rank. They have the following properties.
$$
 \operatorname{OutIso}(B_D,B_E)\cong \operatorname{Iso}(D,E),
 \qquad
 \operatorname{Out}(C_D)\cong D .
$$
For the first comparison take tables of equal order or reject unequal orders before the construction. There are composition-preserving lifts, so in particular
$$
 \operatorname{Aut}(B_D)\cong B_D\rtimes\operatorname{Aut}(D),
 \qquad
 \operatorname{Aut}(C_D)\cong C_D\rtimes D .
$$
The rank bound refers to the elementary abelian quotient. The output groups are given in generated coordinates, not by their potentially exponential multiplication tables. No generating set or structural decomposition of $D$ is required. The second construction uses a generating list chosen from the table and makes no claim of functoriality in that list.

## 1. Reducing quotient dimensions

Use Sections 2–5 of the outer comparison proof, starting with a fixed number of based spaces, marked vectors, and linear and bilinear maps over $\mathbb F_p$. Let $m$ be the sum of the dimensions plus one. The number of private copies and line vertices is bounded and $\dim_k V=O(m)$ in the notation $V=ke\oplus M$ of that proof. Only the three pairs of large spaces could have output dimensions of quadratic order.

On the two consecutive links replace the old kernel by the kernel of the surjective map to $k\oplus M$ given on pure products by
$$
     (\lambda e+x,\mu e+y)\longmapsto
                (\lambda\mu,\ \mu x+\lambda y).
$$
Use the same replacement in the twisted link in characteristic two, squaring the second input in its fixed basis first. Force each of $V_1,V_2$ to preserve the line $ke$. For $p=2,3$ change the two attachment edges to the first and second path lines to have kernel $ke\otimes k$ on the corresponding vertices. For larger primes use two additional one-dimensional principal blocks with these constraints to $V_1,V_2$. They can be ordered with the other lines before inserting the separating blocks. All such quotients are nonzero since $M$ contains the private auxiliary line. The graph and local label arguments are unchanged.

Indeed $V_0$ still sees every path line and no other large vertex does. The two single path attachments distinguish the ends of the path. After deleting the doubled edge the graph remains connected. The extra marked line excluding common Frobenius is unchanged. In the sign construction the new constraints remain between nonconsecutive original blocks. The local brackets still force the same signs once the lines are preserved.

For a normalized first map $1\oplus g$, let the second send $e$ to $u e$ and $x\in M$ to $\ell(x)e+h(x)$. The kernel contains $x\otimes e-e\otimes x$. Its image under the displayed quotient after the two maps is
$$
                  (-\ell(x),u g(x)-h(x)).
$$
Thus the second map is $u(1\oplus g)$. Conversely those maps preserve the kernel. Repeating on the other link forces equality of all normalized maps. The twisted link additionally forces $g=g^{[2]}$.

On the last pair $(0,2)$ take output $k\oplus\bigoplus_j C_j$ for the private output spaces of the bilinear arrows $b_j:A_j\times B_j\to C_j$. Use the map
$$
  (\lambda e+x,\mu e+y)\longmapsto
  \left(\lambda\mu,\ \big(b_j(x_{A_j},y_{B_j})+\mu x_{C_j}\big)_j\right).
$$
This spans the output by the pairs $(e,e)$ and $(x_{C_j},e)$. The single-vertex constraints already force each normalized map to respect all the summands and their identifications. Thus the induced map on this quotient, if it exists, is forced on the displayed spanning pairs. Its consistency on the remaining pairs is precisely the list of bilinear equations. Conversely those equations give the required induced map. The scalar coordinate ensures a nonzero edge even for an empty list of arrows.

All input and output dimensions together are now $O(m)$ with a bounded number of torus factors. The local sign construction adds a fixed number of coordinates per block. Every use of a quotient in the proof of outer comparison depends only on its nonzero span, weights and kernel condition, all verified above. The group has log order $O(m\log p)$ with absolute constants for a fixed number of named spaces and arrows. At two the passage to $k=\mathbb F_4$ costs a factor two.

Regard an ordinary three-tensor as a bilinear map by dualizing the necessary spaces, with inverse-transpose changes on the duals. Use this arrow directly, with field-generator multiplication as a named operator on each space after restriction to the prime field. There is no need to introduce a prefix tensor product for this format. This gives $m=1+O((a+b+c)\log_p q)$ as desired. The same estimate applies to any bounded list of such maps with arbitrary identifications of the underlying spaces, including dual identifications enforced by evaluation.

## 2. Sharpness for solvable outputs

At fixed $q$ there are at least $q^{n^3-3n^2}$ orbits of cubic-format three-tensors by the elementary bound on the order of the acting group. There are at most $2^{O(s^3)}$ isomorphism types of solvable groups of order at most $2^s$. To see this choose a subnormal series with prime cyclic factors, of length at most $s$, and one generator lifting each factor. Every element has a unique normal word obtained by successively removing powers at the leading factors. Specify the primes, the power words and the images of later generators under conjugation by earlier ones and their inverses, inside the corresponding tails. These data determine the multiplication by induction on the series. Each word has $O(s)$ bits since the product of the radices is at most $2^s$. There are $O(s^2)$ words and the primes themselves cost $O(s)$ bits. This proves the count. Any map from tensors to individual solvable groups separating the orbits must therefore have worst-case log order $\Omega(n)$. This counting argument places no constraint on Turing reductions or reductions operating jointly on a pair.

## 3. Two constructions from a group table

For $B_D$ work over $\mathbb F_3$ on the space with basis $e_x$ indexed by $x\in D$. Use two named bilinear products,
$$
 e_x\circ e_y=[x=y]e_x,\qquad e_x*e_y=e_{xy}.
$$
The nonzero primitive idempotents for the first multiplication are exactly the basis elements. Indeed every idempotent is a zero-one vector and one with support larger than one splits into orthogonal nonzero idempotents. Thus the first multiplication imposes a permutation of the basis, and the second makes that permutation exactly a group isomorphism. Both requirements are sufficient. The shortened construction in Section 1 gives $B_D$ with all the asserted properties by functoriality.

For $C_D$ use the same first product, take a second space with basis $f_y$ indexed by **any fixed listing** $y_1,\ldots,y_n$ of $D$, and mark $f_{y_1}$. Name the shift sending successive basis vectors to their successors and the last one to zero. Any comparison from this diagram to itself fixes the entire second space. Use the bilinear arrow
$$
                         (e_x,f_y)\longmapsto e_{xy}.
$$
The permissible permutations of the first basis now commute with all right translations, so are the left translations by elements of $D$. Again the number of arrows is constant. The shortened construction gives the bound and the splitting. In particular generators of the two resulting automorphism groups project onto generators of $\operatorname{Aut}(D)$ and $D$ respectively. Every isomorphism of original tables has exactly $|B_E|$ lifts in the first construction by centerlessness.

The same construction for directed graphs replaces the second product of $B_D$ by the adjacency operator on the vertex basis. It yields the exact graph comparison set modulo inner automorphisms with group log order linear in the number of vertices, including for isolated vertices. For a fixed number of edge colors use one operator per color. It is unnecessary to list the graph or group automorphisms in advance.

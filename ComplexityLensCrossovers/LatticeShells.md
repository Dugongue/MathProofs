# Graph glue, exact lattice witnesses, and long identical shells

## 1. Exact lattice disagreement from a two-port relation

Fix a finite site set \(I\) and a symmetric zero-diagonal matrix \(A\) over \(\mathbb F_2\). Write
\[
s_A(u)=|\operatorname{supp}u\cup\operatorname{supp}Au|,
\qquad
\delta(A)=\min_{u\ne0}s_A(u).
\]
Use four binary coordinates at each site, with the four roles distinguished. Define the code \(C_A\) by the words
\[
c_A(x,u)_i=(x_i,\ x_i+u_i,\ x_i+(Au)_i,\ x_i+u_i+(Au)_i).
\]
This is the role-marked code in the Lens graph-pivot construction, written with the two input variables \(x,u\). Its first coordinate recovers \(x\), and the sum of its first and second recovers \(u\). For words \(c_A(x,u)\) and \(c_A(x',u')\) the dot product is \(u^\mathsf T Au'+(Au)^\mathsf T u'=0\). Its dimension is \(2|I|\), so it is self-dual. At a site where \((u_i,(Au)_i)\ne(0,0)\), the word has weight two regardless of \(x_i\). At an inactive site it has weight zero or four. [Previous graph-pivot lattice construction](https://github.com/Dugongue/MathProofs/blob/f14aec0aa60cc3d05e8069dcf9bc599f2ea57531/ComplexityLensGlueAlgorithms/Pivots.md#the-two-ports-are-visible-in-unmarked-lattice-glue)

Give the four roles orthogonal root blocks \(D_{16},D_{24},D_{32},D_{40}\) at each site. Write \(R\) for their orthogonal sum. For \(8\mid m\), the discriminant group of \(D_m\) has two spinor coordinates \(s,c\), the vector class \(v=s+c\), and quadratic form \((a,b)\mapsto ab\) in \(\mathbb F_2\). The minimum squared norm of either spinor is \(m/4\) and that of \(v\) is one. The lattice \(L_A\) is the preimage of \(C_A\oplus C_A\) in the discriminant group of \(R\), using \(s,c\) in each root block. The glue is totally singular by self-duality of \(C_A\). Its order is \(2^{4|I|}\) and the determinant of \(R\) is \(4^{4|I|}\). Therefore \(L_A\) is positive definite, even and unimodular of rank \(112|I|\). [Root and discriminant calculations](https://github.com/Dugongue/MathProofs/blob/f14aec0aa60cc3d05e8069dcf9bc599f2ea57531/ComplexityLensFourNewAreas/Lattices.md#1-the-fixed-building-blocks)

**Exact disagreement theorem.** Place \(L_A,L_B\) in the same Euclidean coordinates. For a pair of different matrices define
\[
 d(A\mid B)=\min_{u:(A-B)u\ne0}s_A(u).
\]
The least squared norm in \(L_A\setminus L_B\) is \(2d(A\mid B)\), and the least squared norm in their symmetric difference is \(2\min(d(A\mid B),d(B\mid A))\). Equal matrices give equal lattices.

Indeed, \(c_A(x,u)\) belongs to \(C_B\) precisely when \(Au=Bu\), because the first three coordinates recover \(x,u,Au\). At fixed \(u\), its smallest weight is exactly \(2s_A(u)\), attained by taking \(x=0\). For a vector in \(L_A\setminus L_B\), at least one binary coordinate word of its discriminant pair lies outside \(C_B\). Every nonzero coordinate of that word requires a nonzero discriminant class and costs at least one in squared norm. For attainment take a least-weight word \(w\in C_A\setminus C_B\) and choose the discriminant pair \((w,w)\). Each nonzero root-block class is \(v\), so independent shortest representatives give squared norm \(\mathrm{wt}(w)\). Interchanging \(A,B\) yields the symmetric statement. The two-port membership and site-cost inequalities are checked in the accompanying Lean file. The construction of \(L_A\) and the norm identity above are written proofs.

In fact each \(L_A\) agrees with the same explicitly embedded lattice below squared norm \(2\delta(A)\). Write \(K\) for the code spanned by the all-one word on each four-coordinate site. Let \(L_{\mathrm{common}}\) be the preimage of \(K\oplus K\) in \(R^*/R\). A discriminant word with either component outside \(K\) has a nonzero \(u\) in that component and costs at least \(2\delta(A)\). This argument identifies each vector in the short configurations, including its inner products and location in the common ambient space.

## 2. GI-hard isometry with common shells through any fixed power below one

**Theorem.** For each fixed \(0<\alpha<1\), there is a polynomial-time reduction from Graph Isomorphism to isometry of positive definite even unimodular lattices of rank \(N\), with the following guarantees.

- The pair has identical embedded vector configurations through squared norm \(N^\alpha\) and an identical root system. For each fixed input order the common short configuration works for all outputs.
- A lattice isometry recovers an input graph isomorphism in polynomial time. Every input graph isomorphism lifts, with an explicit fiber cardinality of polynomial bit length. Requiring determinant \(+1\) leaves the decision reduction valid and halves the fiber.
- The promise concerns the whole short configuration, so equal theta coefficients through that range follow as well.

Take the pinned connected high-glue-distance graph reduction, using any fixed exponent \(\alpha<\beta<1\). On graphs of fixed input order it uses the same pad \(P\), with output \(X=(G\vee K_2)\square P\) of order \(n_X\). It gives \(\delta(X)\ge n_X^\beta\), recovers input isomorphisms, and has the following witness factor. If \(u\) is the number of original universal vertices, each input isomorphism has exactly \((u+2)(u+1)|\operatorname{Aut}P|\) lifts after choosing the pinned identification of the two added universal vertices and the product layers. In detail, compose a layer isomorphism with the unique permutation on universal vertices that carries the two labeled added vertices to the two labeled added targets and is order-preserving on the complements in fixed orders. Restrict to the original graph. For each resulting graph isomorphism and each ordered choice of the two images of the newly added sites there is exactly one layer isomorphism. All choices of \(P\)-automorphism are independent. Alternatively, keep the simpler total witness equation from the pinned reduction. [Pinned Cartesian reduction and witness accounting](https://github.com/Dugongue/MathProofs/blob/f14aec0aa60cc3d05e8069dcf9bc599f2ea57531/ComplexityLensHighDistanceGI/PrimeReduction.md#recovering-the-arbitrary-input)

The code \(C_{A_X}\) has precisely the local site words as its weight-four words once \(\delta(X)\ge3\). Thus every color-preserving coordinate equivalence respects the four roles and the site partition, so it uses one site permutation for all four roles. Reading the ports shows that exactly graph isomorphisms arise. The roots of each \(L_{A_X}\) are exactly the prescribed root blocks, since any nonzero glue class costs at least four. Any lattice isometry permutes these blocks by rank and fixes the vector class within each block, so reading the vector-only glue induces exactly such a code equivalence. Conversely the corresponding block permutations give lattice isometries.

For a fixed graph isomorphism, the remaining discriminant choices are exchange masks \(e\) with \(e\odot C_{A_X}\subseteq C_{A_X}\). Applying a mask to a local site word leaves a codeword supported in that site; it must be zero or the full site word. Hence the mask is constant within each site. Write \(D\) for its diagonal matrix on sites. The two-port formula now says exactly \(DA_X=A_XD\), which is equivalent to equality of the two mask bits along each edge. Connectivity leaves just two masks. The Weyl subgroup within a \(D_m\) block, namely the signed coordinate permutations with an even number of sign changes, has size \(2^{m-1}m!\) and acts trivially on the discriminant. Thus the exact number of lattice lifts of each padded graph isomorphism is
\[
 2\left(\prod_{m\in\{16,24,32,40\}} 2^{m-1}m!\right)^{n_X}.
\]
A coordinate transposition in one root block has determinant \(-1\) and acts trivially on the discriminant, giving a fixed-point-free pairing between the two signs in every fiber. The size of the pad automorphism group in the full formula is an explicit group order. No polynomial-time algorithm to evaluate that order for an arbitrary choice of pad is required for the decision or witness statement. [Earlier lattice mask criterion](https://github.com/Dugongue/MathProofs/blob/f14aec0aa60cc3d05e8069dcf9bc599f2ea57531/ComplexityLensGlueAlgorithms/Pivots.md#the-two-ports-are-visible-in-unmarked-lattice-glue)

The rank is \(N=112n_X\). Increasing the fixed pad-size constant ensures \(2n_X^\beta>(112n_X)^\alpha\) and \(\delta(X)\ge3\) for all output sizes. Section 1 gives the claimed equality of configurations. Unequal input orders can be sent to the output of any fixed same-order nonisomorphic graph pair. Two empty graphs can be sent to a fixed equal pair. At equal order each output has a Gram basis by the pinned Hermite-normal-form construction on twice the rational generators. Witness recovery uses the displayed compiler coordinates, so a supplied rational isometry reveals its block permutation and hence the original graph witness. Existence of a Gram-only root-extraction algorithm is unnecessary for a many-one reduction. [Earlier identical-shell bound with exponent below one half](https://github.com/Dugongue/MathProofs/blob/f14aec0aa60cc3d05e8069dcf9bc599f2ea57531/ComplexityLensGlueAlgorithms/Shells.md)

The reduction gives a family for every fixed exponent below one. A fixed positive fraction of the rank is a separate threshold.

## 3. Classifying unmarked lattices with root system \(D_m^n\)

Fix one \(m\ge16\) divisible by eight. For a simple graph \(G\) on \(n\) sites set
\[
 \mathcal L_G=\{(x,A_Gx):x\in\mathbb F_2^n\}
 \quad\text{inside}\quad
 D_m^{*\,n}/D_m^n.
\]
Here the coordinates at each site are the two spinor axes. Write \(P_G\) for the preimage of \(\mathcal L_G\) in \(D_m^{*\,n}\). A true-twin pair means adjacent vertices whose neighborhoods outside the pair agree.

**Classification and exact witnesses.** Every positive definite even unimodular lattice of rank \(mn\) with root system exactly \(D_m^n\) is isometric to some \(P_G\) with no true-twin pair. For two such graphs \(G,H\), lattice isometries \(P_G\to P_H\) project onto the pairs \((S,\pi)\) where \(A_G[S,S]\) is invertible and \(\pi:G*S\to H\) is a graph isomorphism. Each pair has exactly \((2^{m-1}m!)^n\) lifts, with a composition-preserving choice for the induced port maps. In particular, lattice isometry is precisely graph equivalence under a vertex permutation and a valid principal pivot.

To put a general lattice in this form, take its intrinsic root lattice \(R=D_m^n\). Integrality puts it between \(R\) and \(R^*\). Evenness gives a totally singular discriminant subspace \(L\) for \(q(x,y)=\sum_i x_i y_i\), and unimodularity gives \(\dim L=n\). There is a choice of one of the two ports at every site so that projection of \(L\) to those ports is invertible. Here is an induction. Choose a site with a nonzero port functional and call that port \(x_i\). On \(L\cap\{x_i=0\}\) discard the two ports at that site. This projection is injective because a nonzero kernel vector could only be the \(y_i\) axis, which pairs nontrivially with a vector having \(x_i=1\) under the polar form of \(q\). Its image is a totally singular subspace of dimension \(n-1\) for the remaining sites. Induction gives the other ports, and adjoining \(x_i\) makes the whole projection injective, hence bijective. The case of zero sites is immediate.

The other ports are now \(y=Ax\). The vanishing of \(q\) at single basis vectors forces \(A_{ii}=0\), and vanishing at pairwise sums forces symmetry. This gives a simple graph chart. In this chart a new root could only be a glue word supported on exactly two vector classes, since a spinor has minimum squared norm at least four and a single vector class is nonsingular. For sites \(i,j\) this class is represented by \((x,x)\) with \(x=e_i+e_j\). The equation \(A x=x\) is exactly that \(i,j\) are true twins. Two vector classes indeed have a representative of squared norm two. Hence the graph chart has no true twins precisely when its roots are exactly the original ones.

Every isometry permutes the root blocks and within them acts by a signed coordinate permutation. Its discriminant action is a site permutation and a swap mask. Conversely these actions have fixed representatives: use block permutations and the same sign change in the first coordinate of each swapped block. These generate a copy of the port-swap and site-permutation group acting on the ambient space. The kernel on each block is \(W(D_m)\). After a swap at \(S\), the first port is \(((Ax)_S,x_{I\setminus S})\); it is invertible precisely when the principal block \(A[S,S]\) is invertible. Solving for \(x_S\) gives the principal pivot \(A*S\). Therefore the discriminant map carries \(\mathcal L_G\) to \(\mathcal L_H\) precisely on the pairs in the theorem. Everything in the kernel preserves the preimage lattices, proving the exact count and the splitting for port maps. [Prior pivot formula](https://github.com/Dugongue/MathProofs/blob/f14aec0aa60cc3d05e8069dcf9bc599f2ea57531/ComplexityLensGlueAlgorithms/Pivots.md#the-pivot-is-a-change-of-port-frame)

**Complete feasible-set invariant.** Associate to the graph chart its family \(\mathcal F_G=\{S:A_G[S,S]\ \text{is invertible}\}\), counting the empty matrix as invertible. Swapping a valid set \(S\) replaces the family by \(\{U\mathbin{\triangle}S:U\in\mathcal F_G\}\), because two successive port-swap masks combine by symmetric difference. Conversely the feasible two-element sets are exactly the edges. Hence the entire feasible-set family modulo site permutation and twists is a complete invariant of the unmarked lattice in this class. This identifies the binary even delta-matroid of the chart as the discriminant attachment data with its two ports unmarked. In particular,
\[
 |\operatorname{Aut}P_G|=(2^{m-1}m!)^n
 \sum_{S\in\mathcal F_G}|\operatorname{Iso}(G*S,G)|.
\]
This formula counts actual lattice automorphisms, including those that fix the discriminant data.

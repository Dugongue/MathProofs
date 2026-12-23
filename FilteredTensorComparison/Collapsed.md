# Exact tensor transport after removing repeated primitive summands

Fix $k=\mathbb F_q$. Let $T$ be a raw three-tensor, regarded by contraction as a map $f:Z^\vee\to X\otimes Y$. Use the covariant action, so that the transporter equation is $f' c^{-\mathsf T}=(a\otimes b)f$. The following test requires no supplied decomposition and allows arbitrary repetitions and nonzero radicals in the two algebras that it computes.

**Theorem.** There is a deterministically computable parameter $p$ of a pair of raw tensors of dense input length $n$. In time

$$
 2^{O_q(p^2)}(n+2)^{O(1)}
$$

one can decide TI and TI_SL, construct witnesses and give exact counts for **every** prescribed determinant triple. The time bound uses the bounded-degree graph algorithm of Ye, Chu and Lin. In particular $p=O(\sqrt{\log(n+2)})$ gives a polynomial-time algorithm and hence a single ordinary TI reduction by returning a fixed yes or no pair.

The parameter measures dimensions and incidence degree **after removing multiplicities**. The procedure computes the entire transporter on the slice image by generators and one representative when it exists. A group order formula restores the multiplicities and counts the overlap between the two sources of generators.

The [sharper bound](Refinements.md) removes the parameter for local subspace dimension using a separate group calculation.

## 1. Primitive types

Let $S=\operatorname{im} f$. Compute by linear equations

$$
 A=\{a\in\operatorname{End}X:(a\otimes 1)S\subseteq S\},\qquad
 B=\{b\in\operatorname{End}Y:(1\otimes b)S\subseteq S\}.
$$

These are unital associative algebras. The group $J=A^\times\times B^\times$ preserves $S$. Any pair carrying $S$ to $S'$ conjugates the two algebras to their counterparts, so $J$ is normal in the full stabilizer $G$ of $S$ in $\mathrm{GL}(X)\times\mathrm{GL}(Y)$.

Take a complete orthogonal system of primitive idempotents of $A$. Group its members by isomorphism of the right ideals $eA$. Label the classes $i$, write their cardinalities $m_i$, and select one representative $e_i$ per class. Set $U_i=e_iX$. Identify every copy in class $i$ with $U_i$ by mutually inverse corner maps. Indeed an isomorphism $e_i A\to eA$ and its inverse are left multiplications by elements of $eAe_i$ and $e_iAe$ with products $e$ and $e_i$. They act inversely on the corresponding subspaces of $X$. Use the identity for the representative. For $B$ write $d_j$ for the representatives, $l_j$ for multiplicities and $V_j=d_jY$.

These steps are deterministic polynomial time over the fixed field. One can use [Chistov, Ivanyos and Karpinski](https://theory.cs.uni-bonn.de/marek/publications/85169-cs.pdf) for primitive idempotents and [Brooksbank and Luks](https://ix.cs.uoregon.edu/~luks/ModIso.pdf) for module isomorphism. The radical and split matrix factors over extension fields can also be computed by finite algebra algorithms over fixed finite fields, as in [Rónyai](https://doi.org/10.1016/S0747-7171%2808%2980017-X).

Define $S_{ij}=(e_i\otimes d_j)S\subseteq U_i\otimes V_j$. In the chosen identifications $S$ is **the direct sum of $m_i l_j$ copies of $S_{ij}$** over all $i,j$. The primitive projections preserve $S$ and sum to the identity on each side. The two-way corner maps preserve $S$ separately on each side and identify each projected subspace with the corresponding representative subspace. This proves the assertion even if some blocks vanish.

Form a bipartite graph on the types with edges where $S_{ij}\ne0$. Put

$$
 r=\max_{i,j}\{\dim U_i,\dim V_j\},\qquad
 w=\max_{ij}\min\{\dim S_{ij},\dim(U_i\otimes V_j)-\dim S_{ij}\}.
$$

Let $\Delta$ be its maximum degree. Use $p=1+r+w+\lceil\log_2(\Delta+1)\rceil$, taking the larger value on the two inputs. Handle zero tensors and mismatched formats directly. The dimensions of the original spaces, the multiplicities, the number of types and the degrees before collapsing repetitions can grow with the parameter fixed. For example use a direct sum of matrix rectangles on disjoint row and column blocks. The two algebras are products of full matrix algebras, the collapsed graph is a matching and each representative has dimension one, irrespective of the numbers and sizes of the rectangles.

## 2. The comparison on representatives

A match consists of type permutations between the two inputs on the respective sides, preserving multiplicities, and linear isomorphisms on the corresponding representative spaces carrying each $S_{ij}$ to its matched subspace by tensor product. Lift it by using the same maps on all copies, sending copy number $u$ to copy number $u$ within the matched class in fixed copy orders. The direct sum statement proves this lift carries $S$ to $S'$. Lifting respects composition and is faithful. Denote the lifted self-matches by $K\le G$.

Every ordinary comparison induces a representative match after correction by target units. Here are the details, since matching primitive projections alone does not justify dropping their repetitions. A transported primitive system in the target algebra and the chosen target system decompose the right regular module into indecomposable summands. By Krull–Schmidt their isomorphism types match with multiplicities. Pair the summands by type and copy number. A direct sum of right-module isomorphisms of these summands is left multiplication by a unit, which conjugates each projection to its chosen mate. Apply this on both sides. The corrected maps now restrict to block maps on each copy, and on the first copies give a representative match. Choose copy one as representative throughout.

To obtain the group identity $G=JK$ one must also account for variation of the maps on later copies. Let $a$ denote a corrected comparison on $X$ and $a_{iu}$ the copy maps written in the chosen identifications. The algebra contains the map from copy one to copy $u$ that is identity in those identifications and zero elsewhere. Its conjugate by $a$ belongs to the target algebra and acts from the first target copy to copy $u$ by $a_{iu}a_{i1}^{-1}$. Compose with the inverse target copy identification to obtain a diagonal corner on copy $u$ with that matrix. Summing over the copies and types gives an invertible element of the target algebra. Its inverse belongs to the algebra by the characteristic polynomial. Hence $a$ differs from the repeated lift by left multiplication by a target unit. The same argument holds on $Y$. This proves the group identity and its counterpart for cross comparisons. It also proves independence of the parameters from the initial primitive systems and corner identifications.

## 3. An order formula and generators

No algebra unit can permute distinct primitive types by conjugation, since conjugate idempotents have isomorphic right ideals. Consequently a lifted self-match belongs to $J$ exactly when it fixes the types and its representative maps are units of the respective corners. Necessity follows by restriction to the first copies. Sufficiency follows by transporting the corner units identically to each copy and taking the direct sum. All those choices are independent because the two unit groups preserve $S$. Therefore

$$
 |G|=\frac{|A^\times|\,|B^\times|\,|K|}
 {\displaystyle\prod_i |(e_iAe_i)^\times|\prod_j |(d_jBd_j)^\times|}.
$$

This overlap correction is essential for counting. The full group is generated by the individual unit groups and lifted generators of the representative matches.

For any algebra $C$ here, with radical $R$ and $C/R=\prod_h M_{t_h}(k_h)$, its unit order is $q^{\dim R}\prod_h|\mathrm{GL}_{t_h}(k_h)|$. Lift generators of the matrix unit groups, for example permutations, elementary additions with a field basis and all nonzero diagonal scalings. Every lift of a unit is invertible since the radical is nilpotent. Each residue field degree is at most $r$. Indeed the matrix factor corresponds to the class of a primitive idempotent $e$, and its residue field is the simple quotient of the local algebra $eCe$ for $C=A$ or $B$. The nonzero module $eX$ or $eY$ has a composition factor for this local algebra, hence has dimension at least the field degree. Thus even listing the nonzero field elements costs at most $q^r$ per factor. Generate $1+R$ by $1+v$ for lifts of prime-field bases of $R^j/R^{j+1}$ for $j\ge 1$. This works by descending induction because multiplication modulo the next power induces addition. This supplies the required generators within the stated bound.

## 4. The graph of representative matches

Use a vertex for every representative space, colored by side, dimension and multiplicity. At each vertex include all its vectors and all its dual vectors, with sorts distinguished. Encode their addition tables and the evaluation pairing, with values in $k$ as colors. For every edge include one edge vertex linked to its endpoints. Record whether one uses $S_{ij}$ or its annihilator, using the smaller dimension and breaking ties in favor of $S_{ij}$. Include a separate vertex for each element of that chosen space, attached to the edge vertex. If $S_{ij}$ is used, record the evaluation of each element on every pair of dual vectors at its endpoints. For the annihilator use every pair of primal vectors. Encode each ordered relation by a fresh vertex of its relation color, linked to each argument through an auxiliary vertex colored by position. Use one such encoding per distinct tuple. Type attachments, edge attachments and all these sorts are distinguished by colors.

Any graph match induces linear isomorphisms by the addition and scalar multiplication tables, with the inverse dual actions forced by the pairing. Include scalar multiplication tables for each fixed scalar as well as addition, so the maps are $k$-linear over nonprime fields. Evaluations uniquely determine each block element since decomposable arguments span the dual of the relevant tensor space. Thus the induced maps carry the local subspaces exactly, also when using annihilators. Conversely every representative match extends uniquely, including on the tuple vertices. Nonedges represent zero subspaces and impose no further condition.

The number of vertices is bounded by $(n+2)^{O(1)} q^{O(1+r+w)}$. Maximum degree is at most $(\Delta+1)q^{O(1+r+w)}$. For example each edge table has at most $q^{w+2r}$ entries and a vector belongs only to local tables and incident edge tables. Apply the [colored bounded-degree result of Ye, Chu and Zhang](https://github.com/xuda-ye-math/Graph-Isomorphism-Exclude/blob/658f655bf50b59c0182c1b73d475dd431c2e0389/Paper/sections/01-introduction.tex) with excluded topological clique order two more than the maximum degree. Equivalently the [bounded-degree comparison theorem of Ye, Chu and Lin](https://github.com/xuda-ye-math/Graph-Isomorphism/blob/29e29d675f7b545c8bfe30723417e73c52a8c200/Paper/chapters/01-introduction.tex) suffices after encoding colors on pendant paths. This supplies generators and a cross match or rejection within the claimed time. The graph group order follows by a permutation stabilizer chain. The running time is a transfer of those graph results.

## 5. Recovering the three determinants

First suppose $f$ and $f'$ are injective. Each pair transporting the images induces the unique third map from $f' c^{-\mathsf T}=(a\otimes b)f$. Compute these three matrices for a cross match and the stabilizer generators. Take the subgroup of $(k^\times)^3$ generated by their self-comparison determinant triples, storing a product witness for each element by group traversal. Translate by the cross determinant. Every attained triple has the same number of witnesses, namely $|G|$ divided by the determinant subgroup order.

For equal contraction kernel dimensions $j>0$ and common rank $b_0$, work in kernel and quotient bases of the dual spaces. Every pair of image maps lifts by an arbitrary kernel isomorphism and an arbitrary shear. Multiply the total count by $|\mathrm{GL}_j(k)|q^{jb_0}$ and let the third determinant vary freely. Compute the first two determinant coordinates by the same group traversal. A kernel diagonal scaling corrects the third determinant after returning to the original bases. Divide the total count by the number of attained triples. If ranks differ, reject. These operations give exact counts and witnesses including the unrestricted and all-one cases.

This is a written proof. The size and degree bounds are sufficient conditions. No coverage claim is made for arbitrary inputs.

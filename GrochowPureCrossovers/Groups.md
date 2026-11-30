# Conjugacy, representation rings, and epimorphisms of central quotients

All proofs in this collection use the project snapshot at revision f14aec0aa60cc3d05e8069dcf9bc599f2ea57531 and abstract mathematical arguments. The earlier project interface identifies central quotients of Heisenberg and dihedral powers through weighted projective configurations. We give separate classification, enumeration, and surjection results. [Earlier project interface](https://github.com/Dugongue/MathProofs/blob/f14aec0aa60cc3d05e8069dcf9bc599f2ea57531/GrochowGroupFrontier/IsomorphismTransfer.md)

## 1. A single Adams operation reconstructs class-two groups of exponent dividing four

**Theorem.** The based complex representation ring of a finite group of nilpotency class at most two and exponent dividing four, equipped with its second Adams operation, determines the group up to isomorphism. An isomorphism of such data induces isomorphisms of the vector spaces and the quadratic map in the reconstruction below. Conversely every group isomorphism preserves this data.

Let $W=G^2[G,G]$ and $V=G/W$. Both are elementary abelian 2-groups and $W$ is central. Indeed, all commutators are central and have fourth power one. The fourth-power identity for a product forces their sixth powers to be one, hence their squares are one. Consequently every square is central, and central products of squares and commutators have exponent dividing two. The map $q:V\to W$, $q(gW)=g^2$, is well-defined because $W$ is central of exponent two, and its polarization is the commutator map in additive notation.

The distinguished basis of the ring consists of irreducible representations. The group of basis elements with inverse another basis element consists exactly of the one-dimensional characters. Its subgroup $L$ of elements of order dividing two is precisely $V^*$, since such characters kill squares and commutators. Hence $V=\operatorname{Hom}(L,\{\pm1\})$ is intrinsic.

We claim that the $L$-orbits of irreducibles are exactly their central characters on $W$. For a character $c$ of $W$, impose $w=c(w)$ in the complex group algebra. Choose one lift for each element of $V$. The resulting summand is a twisted group algebra with basis $u_v$, $v\in V$. Its commutator bicharacter is $c([v,v'])$. Its center is spanned by $u_v$ for $v$ in the radical of this bicharacter: conjugation by every $u_{v'}$ is diagonal on that basis, and each eigenvalue is the commutator scalar. The summand is semisimple by the usual averaging argument for finite groups. Its simple modules are indexed by the central algebra characters. The ratio of two central characters on the invertible radical basis elements is an ordinary character of the radical. It extends to $V$ by extending a linear functional on a binary subspace, so tensoring by $L$ is transitive on these simple modules. Every $c$ occurs, since a central character idempotent gives a nonzero summand with the stated basis.

Any constituent of the product of two irreducibles has the product of their central characters. Thus the product of $L$-orbits is intrinsic, and gives $W^*$. This recovers $W$ by duality. For an irreducible $\rho$ in orbit $c$, the second Adams value is
$$
  \psi^2(\rho)(g)=\rho(g^2)=\dim(\rho)c(q(gW)).
$$
Here characters denote traces. The function factors through $V$, hence its virtual-character expansion has support in $L$. The usual character identity $\psi^2(\rho)=\operatorname{Sym}^2\rho-\bigwedge^2\rho$ confirms its integral coefficients. The sum of these coefficients is $\dim(\rho)$, by evaluation at the identity. For any $v\in V$, evaluate the same expansion at $v:L\to\{\pm1\}$ and divide by this positive dimension. This recovers $c(q(v))$ for every $c$, so it recovers $q$ exactly.

Finally, choose a basis $v_i$ of $V$ and lifts $g_i$. Present the group by the central elementary subgroup $W$, the relations $g_i^2=q(v_i)$, and the commutators prescribed by the polarization of $q$. Ordered products of the $g_i$ with binary exponents times elements of $W$ give at most $|V||W|$ words. The natural surjection to $G$ proves that these relations give exactly the group. An isomorphism of recovered quadratic data therefore lifts to a group isomorphism. This uses a single power operation and applies even when $G^2[G,G]$ is strictly larger than the derived subgroup. In fact, only one Adams value for one chosen irreducible in each member of a basis of the orbit group $W^*$ is needed. The remaining values of $c(q(v))$ follow by multiplication. If $r$ is the number of irreducibles, then $|V|=|L|\le r$ and $|W|$ is the number of orbits, at most $r$. The reconstructed Cayley table has polynomial size in the explicit based-ring input. Composing with the portfolio’s class-two Cayley-table algorithm constructs a minimum-degree faithful action from this representation-theoretic data in polynomial time. [Minimum faithful actions](https://github.com/Dugongue/MathProofs/blob/f14aec0aa60cc3d05e8069dcf9bc599f2ea57531/GrochowGroupFrontier/MinimumAction.md)

## 2. The based fusion ring alone classifies uniform prime central quotients

Fix a prime $p$. Let $P_p$ be the order-$p^3$ Heisenberg group for odd $p$ and the order-eight dihedral group for $p=2$. For $K\le Z(P_p)^m\cong\mathbb F_p^m$, put $G_K=P_p^m/K$, $W=\mathbb F_p^m/K$, and let $g_i$ be the images of the standard central generators. Write $C=K^\perp\subseteq\mathbb F_p^m$. The abelianization is $V=\mathbb F_p^{2m}$ and the derived subgroup is exactly $W$. In its factor planes the commutator is one alternating plane per coordinate, with values on the line of $g_i$. At two the squaring map is the compatible hyperbolic quadratic form on each plane.

**Theorem.** Within this family for fixed $p$, an isomorphism of based complex representation rings exists exactly when the groups are isomorphic. It recovers the weighted projective column configuration, including the zero-column multiplicity, without a power operation.

For one factor there are $p^2$ linear characters, all killing its center, and one degree-$p$ irreducible for each nontrivial central character. For the latter assertion the twisted group algebra at that character has dimension $p^2$ and scalar center by the nondegenerate commutator bicharacter. It is therefore a single full matrix algebra. Tensor products of these factor irreducibles descend precisely for central characters $c\in C$. The invertible basis elements act transitively on the factor choices for fixed $c$, so they identify the same orbit group $C$ by the constituent product rule. The order of the invertible group is $p^{2m}$ and the orbit at $c$ has size $p^{2(m-\operatorname{wt}(c))}$. Thus the abstract fusion ring recovers the Hamming function on $C$.

Identify $C$ with $W^*$. For $x\in W\setminus\{0\}$, the normalized Fourier coefficient of $\operatorname{wt}(c)=\sum_i 1_{c(g_i)\ne0}$ at $x$ is
$$
  -p^{-1}\#\{i:x\in\mathbb F_p g_i\}.
$$
Indeed the transform of $1_{c(g_i)=0}$ is $1/p$ on the line of a nonzero $g_i$ and zero elsewhere. The nonzero frequency therefore recovers each projective multiplicity, and $m$ gives the remaining zero columns. Under an isomorphism of based rings the induced isomorphism of $C$ is linear over the prime field, so the recovered projective configurations agree. Match their planes, rescaling one generator of each source plane to realize the desired nonzero scalar at odd $p$. At two there is no nontrivial scalar, and matched hyperbolic planes identify directly. Extend the map to the central coordinates by the induced isomorphism of $W$. The power and commutator presentations give a group isomorphism. A group isomorphism conversely induces the based ring isomorphism.

## 3. One conjugacy profile contains the entire binary or prime-field Tutte polynomial

For the family in result 2, let $d=\dim W$. For a tangent $v\in V$, let its active set $S$ be the factors where its plane coordinate is nonzero. Conjugation at fixed $v$ translates the $W$ coordinate by
$$
  \operatorname{im}[v,-]=\operatorname{span}\{g_i:i\in S\}.
$$
Each nonzero vector in a symplectic plane pairs surjectively with that plane. There are $(p^2-1)^{|S|}$ tangents with this active set, and at such a tangent the number of classes is $p^{d-\operatorname{rank}(S)}$. Thus the number $k_j$ of conjugacy classes of size $p^j$ is
$$
  k_j=p^{d-j}\sum_{\operatorname{rank}(S)=j}(p^2-1)^{|S|}.
$$

**Theorem.** For a matrix-presented matroid over a fixed prime field, its entire bivariate Tutte polynomial is recoverable from the conjugacy-class-size histogram of one compactly presented group of this family. In the other direction, the Tutte polynomial of the column matroid gives that histogram. The constructions and exact postprocessing have polynomial bit size.

Use the matroid columns as the $g_i$, replacing each column by $t=m+1$ parallel factors with the same central image. Let $B=p^{2t}-1$. An original factor is active exactly when at least one replica is nonzero, which gives $B$ tangent choices. Then $p^{j-d}k_j=\sum_s N_{j,s}B^s$ where $N_{j,s}$ counts the subsets of rank $j$ and size $s$ of the original columns. All coefficients are at most $2^m<B$, so their base-$B$ digits recover them. These give
$$
 T(x,y)=\sum_{j,s}N_{j,s}(x-1)^{d-j}(y-1)^{s-j}.
$$
Substituting shifted variables recovers the rank-size array from the polynomial, and hence the original group’s histogram. This includes loops, parallel columns and rank zero.

There is also a single-scalar variant with a variable extension field. For a binary represented matroid of rank $d$ on $m$ columns, extend scalars to $Q=2^e>2^m$ and repeat every column $t=d+2$ times. Rank over the extension equals rank over the base field. Take the quotient of $\mathrm{UT}_3(\mathbb F_Q)^{tm}$ by the kernel of the repeated central-column matrix. Put $B=Q^{2t}-1$. Summing the class-size formula over ranks gives the ordinary class number
$$
 k=\sum_s B^s\left(\sum_j N_{j,s}Q^{d-j}\right).
$$
Every $N_{j,s}$ is less than $Q$, and each parenthesized digit is less than $Q^{d+1}<B$. Two successive radix reads therefore recover the full Tutte polynomial from one ordinary class number. The extension degree can be chosen to be a power of two at most $2(m+1)$ and strictly larger than $m$. To present the field with polynomial bit size, use quadratic extensions $u^2+u+a$ where $a$ has absolute trace one. This polynomial is irreducible because the image of $x^2+x$ is the absolute trace-zero subspace. After adjoining $u$, the new element $au$ again has absolute trace one by transitivity and relative trace $1$ of $u$. This gives all field basis data in polynomial bit size. The resulting group is of class at most two and of exponent dividing four.

**Corollary.** The exact class number on these compact group inputs is #P-complete under one-query polynomial metric reductions. One class number contains the complete weight enumerator of any prime-field code. In fact, summing the class formula by Fourier orthogonality gives
$$
 k(G_K)=\sum_{c\in C}p^{2(m-\operatorname{wt}(c))}.
$$
For each tangent $v$, the number $p^{d-\operatorname{rank}[v,-]}$ equals the number of $c$ vanishing on its commutator image. For fixed $c$, the surviving tangents are exactly the radical of an alternating form with rank $2\operatorname{wt}(c)$, proving the identity. Repeat the code coordinates enough times that the resulting base $p^{2t}$ exceeds $p^{\dim C}$. Its digits then recover every weight coefficient.

For hardness, use homogeneous coordinates $x_1,\ldots,x_n,b$ for a Boolean three-literal CNF with $n$ variables and $s$ clauses. In each variable block place $L_0$ copies of each of $x_i,x_i-b$. In each clause block, apply all $p^3-1$ nonzero linear functionals to the local three-vector $x_{\rm clause}-ba$, where $a$ is its falsifying Boolean triple. This contributes zero when the vector is zero and $J=(p-1)p^2$ otherwise. Set $L_0>sJ$, and append $R_0>2nL_0+s(p^3-1)$ copies of $b$. The encoding is linear and injective. If $b=0$, the weight is below $R_0$. If $b\ne0$, a non-Boolean normalized assignment costs at least $(n+1)L_0$ in the variable blocks. A Boolean normalized assignment satisfying $a$ clauses has weight $R_0+nL_0+Ja$. Hence the coefficient at the prescribed weight $R_0+nL_0+Js$ equals $(p-1)$ times the number of satisfying assignments, including zero. Membership in #P follows by guessing a tangent and a center coordinate chosen as a canonical representative modulo the commutator image, using exact linear normal form to test this condition. This proof concerns the compact central-kernel encoding. The quotient order can be exponential in that encoding. For an additional binary scalar invariant, each tangent with coordinates $(a_i,b_i)$ squares to $\sum_i a_i b_i g_i$. Character orthogonality and the single-plane sign sums $4$ and $2$ give $|\{x:x^2=1\}|=\sum_{c\in C}4^{m-\operatorname{wt}(c)}2^{\operatorname{wt}(c)}$. After division by $2^m$ and repetition of coordinates, the same radix argument recovers the entire weight enumerator. Counting elements of order dividing two is therefore also #P-complete on the compact binary family, with a single element as the membership witness.

## 4. The epimorphism preorder is exactly padded weight-preserving code inclusion

Use $G_S=P_p^{m_S}/K_S$ and $G_T=P_p^{m_T}/K_T$ in the same fixed-prime family, and write $C_X=K_X^\perp$.

**Theorem.** An epimorphism $G_S\twoheadrightarrow G_T$ exists exactly when $m_S\ge m_T$ and the target code padded by $m_S-m_T$ zero columns embeds in $C_S$ by a weight-preserving linear map. Equivalently a monomial permutation of the padded code is a subcode of $C_S$. The epimorphism count is the number of these abstract linear embeddings times the explicit factor below.

An epimorphism induces surjections $\beta:W_S\to W_T$ and $U:V_S\to V_T$. For $c\in W_T^*$, pullback by the surjection $U$ preserves the rank of the alternating form $c\circ b_T$. Thus the embedding $\beta^*:C_T\to C_S$ preserves all Hamming weights, by the rank formula in result 3. Fourier inversion as in result 2 shows that the nonzero projective column multiplicities of $\beta$ applied to the source columns are exactly the target multiplicities. The remaining columns are zero, and their number matches the padded target. This proves monomial equivalence on the image of the embedded code and also shows why the abstract weight condition is sufficient.

For sufficiency, match every nonzero projective column with a target column. Map matched source planes onto the corresponding target planes, adjusting one generator by the necessary scalar at odd $p$. Use the hyperbolic identification at $p=2$. Every target zero plane can be assigned a remaining source plane killed by $\beta$, because $m_S\ge m_T$. Send the remaining source planes trivially. Send $W_S$ by $\beta$. The presentation by powers and commutators gives the required epimorphism, since its two induced maps are surjective.

For the count, fix an admissible $\beta$. Let $A$ be twice the number of nonzero target columns, $r_X=2m_X-A$, and $d_T=\dim W_T$. After applying $\beta$, the transformed source commutator has radical equal to the sum of source planes with zero transformed column. The target radical is its analogous zero-plane sum. At two the squaring forms vanish on both radicals. A surjective tangent map preserving the commutator and, at two, the squaring form induces a bijective map of the active quotients, and acts surjectively on the radicals. Each block with one nonzero projective line is intrinsic in the active quotient: its vectors are exactly those whose bracket image is contained in that line. Thus, after one matching is fixed, the active maps are counted by the product of the orders of the corresponding symplectic groups, or hyperbolic orthogonal groups at two. Add arbitrary radical parts to each active image and choose any surjection of the radicals. Finally each of the $2m_S$ tangent generators permits an independent central correction in $W_T$. These exhaust the epimorphisms with this $\beta$ and distinguish them. For each admissible $\beta$ the count is
$$
 p^{2m_Sd_T+Ar_T}
 \prod_{i=0}^{r_T-1}(p^{r_S}-p^i)
 \prod_{\ell}
 \begin{cases}
 |\operatorname{Sp}_{2m_\ell}(p)| & p\text{ odd},\\
 |O^+_{2m_\ell}(2)| & p=2.
 \end{cases}
$$
Here $m_\ell$ is the target multiplicity on line $\ell$. Empty factors have value one.

For a target consisting of the central product of $t\ge1$ factors, its code is the span of the all-ones word of length $t$. A linear embedding is exactly a source codeword of weight $t$. Therefore, even for a single extraspecial target of varying rank, compact epimorphism existence is NP-complete and the exact epimorphism count is #P-complete under one-query polynomial metric reductions. The weight gadget in result 3 gives hardness and the displayed factor can be divided out exactly. Membership is by guessing all images in canonical coordinates and verifying the presentation and surjectivity. Group order factors are elementary from successive choices of symplectic or hyperbolic pairs.

# Coupled determinant constraints on linear diagrams in characteristic two

## The problem and its exact complexity

Let $R$ be a nonzero finite-dimensional commutative unital $\mathbb F_2$-algebra given by structure constants. On a finite directed graph with labelled vertices and arrows, let $A,B$ be diagrams of finite free $R$-modules with explicit bases and arrow matrices. A **strict transporter** is a tuple of invertible maps $f_v$ satisfying $f_w A_a=B_a f_v$ for every arrow $a:v\to w$. Write $D(f)=(\det_R f_v)_v$. The determinant at a rank-zero vertex is 1.

The additional input consists of unit tuples $\delta,z_1,\ldots,z_s\in (R^\times)^V$. Set $K=\langle z_1,\ldots,z_s\rangle$. We require

$$
D(f)=\delta\prod_{j=1}^s z_j^{x_j}.
$$

Each exponent is shared across all vertices and all local factors of $R$. Empty lists are allowed.

**Theorem.** The following combined output problem is deterministic polynomial-time Turing equivalent to computing orders and discrete logarithms in binary fields.

* Count the distinct admissible transporters.
* When the count is positive, return a transporter and one vector of integer exponents witnessing its admissibility.
* Return a polynomial-size generating set for $G_K=\{u\in\operatorname{Aut}(A):D(u)\in K\}$, even if no transporter exists.

Here the field problem takes a monic irreducible polynomial over $\mathbb F_2$ and two nonzero field elements $g,h$ in the power basis. It returns $\operatorname{ord}(g)$ and the least nonnegative $x$ with $g^x=h$, or reports that no such $x$ exists while still returning the order. The rings, diagrams and numbers of generators may vary. Bit costs refer to explicit input sizes, including all basis dimensions.

The equivalence is an unconditional reduction theorem. A deterministic polynomial-time algorithm for the field problem would give one for the combined output problem. The motivation was the [withdrawn preprint contributed by Kaiyi Zhang](https://hexagonmath.org/2612.02048v1). The proof uses no result from that preprint.

## 1. The reverse reduction

Work over the given field. At one isolated rank-one vertex take $\delta=1$ and $z_1=g$. The count equals $\operatorname{ord}(g)$. Next use two rank-one vertices and an identity arrow in both diagrams. Every transporter has the same scalar at both ends. With $\delta=(1,h^{-1})$ and $z_1=(1,g)$, equality of the two scalars says precisely $g^{x_1}=h$. For a positive count, reduce the supplied exponent certificate modulo the order. This argument uses the requested exponent output. It gives no such hardness claim for counting alone.

## 2. The source automorphism group

For the forward reduction, unequal vertex ranks preclude a transporter. Otherwise treat the two diagrams as simultaneous matrix tuples over $\mathbb F_2$ on the direct sums of their spaces. Use the vertex projections, the individual arrow blocks, and multiplication by each basis element of $R$. An intertwining isomorphism preserves the vertices and is $R$-linear, so this gives exactly the ordinary strict problem. Obtain a reference isomorphism $f_0$ when one exists by [Chistov, Ivanyos and Karpinski, Theorem 2](https://theory.cs.uni-bonn.de/marek/publications/85169-cs.pdf#page=6).

Compute $E=\operatorname{End}(A)$ over $\mathbb F_2$ by the same intertwining equations. Its unit group $G=E^\times$ is the ordinary source automorphism group. If the total source rank is zero then $G$ is trivial and the unit-tuple computation below alone suffices. Otherwise compute the Jacobson radical $J$ by the [radical algorithm of Cohen, Ivanyos and Wales](https://doi.org/10.1016/S0022-4049(97)00010-8) and form $S=E/J$. Use the deterministic small-characteristic algorithm for a complete system of orthogonal primitive idempotents in $S$ from [Chistov, Ivanyos and Karpinski, §4.1](https://theory.cs.uni-bonn.de/marek/publications/85169-cs.pdf#page=14). This gives an explicit decomposition

$$
S\simeq\prod_i M_{r_i}(L_i).
$$

Indeed two primitive idempotents $e,e'$ belong to the same simple block exactly when $eSe'\ne0$. For one $e$ per block the finite division ring $L_i=eSe$ is a field. Left action on the right $L_i$-space $Se$ identifies that block with a full matrix algebra. All coordinate conversions use linear algebra.

Compute a unital algebra section $S\to E$ by lifting successively from $E/J^a$ to $E/J^{a+1}$. Inside the preimage of the preceding section the kernel $J^a/J^{a+1}$ has square zero. The corrections to arbitrary linear lifts therefore satisfy linear unitality and multiplication equations on basis pairs. Existence follows from the Wedderburn–Malcev theorem applied to this preimage, since $S$ is separable over the perfect ground field. The powers of $J$ reach zero within $\dim E+1$ steps. Writing $C$ for the lifted algebra, we have

$$
G=P\rtimes C^\times,\qquad P=1+J,\qquad
|G|=2^{\dim_{\mathbb F_2}J}\prod_i\prod_{j=0}^{r_i-1}
\bigl(|L_i|^{r_i}-|L_i|^j\bigr).
$$

## 3. Separation of the determinant constraints

Write $\mathfrak n$ for the nilradical of $R$. It is the kernel of $x\mapsto x^{2^N}$ for $N=\dim_{\mathbb F_2}R$. Split $R$ into local factors by solving $e^2=e$ over $\mathbb F_2$ and recursively splitting at any idempotent other than zero and one. A finite commutative ring with no nontrivial idempotent is local. In a local factor with residue field of size $2^m$, the solutions of $x^{2^m}=x$ form a coefficient field. Reduction is injective there because Frobenius kills nilpotents upon iteration. Every residue class has a representative there by raising a lift to a sufficiently high power of $2^m$.

Thus the tuple group is $T\times U$, where $T$ is the product of the coefficient-field unit groups at all vertices and $U=(1+\mathfrak n)^V$. Write subscripts $o,2$ for these projections. Their orders are respectively odd and a power of two. Every subgroup splits into its projections by Chinese remainder powering. In particular $K=K_o\times K_2$. This leaves all couplings within each projection intact.

We have $D(P)\subset U$ since $P$ is a 2-group. Also $D(C^\times)\subset T$. To see the latter, an elementary transvection in a matrix factor of $C$ acts on each vertex as identity plus a single off-diagonal block between the images of two orthogonal idempotents. Those images are free on each local factor, as direct summands of free modules over a local ring. The determinant is 1. Elementary transvections generate the special linear factors, so the determinant map on $C^\times$ factors through $\prod_i L_i^\times$, of odd order.

Let $H=D(G)$. In the presence of $f_0$ set $b=\delta/D(f_0)$. We solve $D(u)z^{-x}=b$ for $u\in G$, writing $z^x=\prod_j z_j^{x_j}$. It suffices to solve separately on $C^\times$ and $P$. Combine the two exponent vectors coordinatewise modulo $|T|$ and $|U|$ by the Chinese remainder theorem. The product of the two source corrections then gives $u$, and $f_0u$ is the desired transporter.

## 4. Odd-order computation

Use the field oracle to put each $L_i^\times$ and each coefficient-field unit group in cyclic coordinates. For clarity, an explicit binary field of degree $m$ can be put in power basis as follows. For every prime power $\ell^a$ exactly dividing $m$, choose an element of the degree-$\ell^a$ subfield outside the degree-$\ell^{a-1}$ subfield by taking Frobenius fixed spaces. The sum of these elements lies outside every maximal proper subfield, since each such subfield contains all but one summand. Its powers give the basis and a linear dependence gives the irreducible polynomial. Degree one is immediate. Trial division of $m$ costs polynomial time in the explicit dimension.

[Shoup's small-characteristic search](https://www.shoup.net/papers/primroots.pdf#page=3) gives a polynomial list containing a primitive element. Test nonzero candidates by order queries, then use logarithm queries with the chosen primitive element. This requires no supplied factorization of a field group order.

In each matrix factor take one diagonal matrix with the primitive element in the first slot and ones elsewhere, acting identically in the other factors. Lift these matrices through the section. Their measured vertex determinants give columns $M$ in the cyclic coordinates of $T$. Let $Z$ have columns the coordinates of $(z_j)_o$. Solve

$$
My-Zx=b_o
$$

in additive coordinates, with each row taken modulo its own field group order. A solution gives the semisimple correction by diagonal powers. The columns of $M$ generate $H_o$. For source generators solve the homogeneous system and project generators of its integer solution lattice onto the $y$ coordinates. Take the corresponding diagonal products together with the elementary transvections for all ordered pairs of distinct indices and coefficients in a binary basis of each $L_i$. These generate exactly the preimage of $K_o$ in $C^\times$, since the transvections generate the kernel of the matrix-factor determinants.

All these operations are integer linear algebra. For a matrix $W$ of columns in a product of cyclic groups of moduli $d_j$, append $\operatorname{diag}(d_j)$ and solve over the integers, projecting away the extra variables. The index of the column lattice in the ambient integer lattice is the index of the generated subgroup in the finite product. This computes both memberships and orders by [polynomial-time Smith form with multipliers](https://doi.org/10.1137/0208040).

## 5. The principal units and the noncommutative radical

We first describe constructive subgroup membership and order in $U$. Filter by $U_a=(1+\mathfrak n^a)^V$. The quotient $U_a/U_{a+1}$ is an explicit binary vector space via subtraction of 1. At the current step retain generators with independent leading images spanning the image. Reject a target outside this span, or cancel its leading image with the retained generators. Replace each remaining generator by its product with a word cancelling its leading image, and replace the retained generators by their squares. This generates the intersection with $U_{a+1}$ because the group is abelian and the retained exponents in any relation must be even after the replacement of the dependent entries. Multiply the successive image sizes to obtain the subgroup order. Record exponent vectors throughout, reducing modulo $|U|$. The list never grows and the filtration ends by step $N+1$ with $N=\dim_{\mathbb F_2}R$.

Now put $P_a=1+J^a$. For each $a$ choose lifts $g_{ai}=1+w_{ai}$ of a binary basis of $J^a/J^{a+1}$. These generate $P$ over all layers by successively cancelling the leading term. The same construction starting at layer $a$ generates $P_a$. Their determinants generate $H_2$, and membership of $b_2$ in the subgroup generated by these determinants and $(z_j)_2^{-1}$ gives the principal correction and exponent certificate. Realize its determinant word by multiplying the corresponding radical generators in any fixed order. Only the determinant of this product is prescribed.

To generate the actual constrained subgroup of $P$, more care is needed because $P$ may be nonabelian. At layer $a$ set

$$
B_a=K_2 D(P_{a+1}),\qquad t_i=D(g_{ai}).
$$

The map from $P_a/P_{a+1}$ to $U/B_a$ induced by $D$ has elementary abelian image. Its kernel consists precisely of the leading terms obtainable from elements whose determinant belongs to $K_2$. Indeed a determinant in $B_a$ can be corrected by an element of $P_{a+1}$.

Compute a basis of this kernel by retaining independent $t_i$ modulo $B_a$ in order. Test each $t_i$ by membership in the subgroup generated by $B_a$ and previously retained entries. Each dependence expresses $t_i$ as a product of a word in retained entries, a member of $K_2$ and a determinant word from deeper layers. Multiply $g_{ai}$ by the inverses of the corresponding retained and deeper words to obtain an element with determinant in $K_2$. Its leading vector has a new dependent pivot. These vectors are independent and span the kernel by elimination. The union of the corrected elements over all layers generates $P\cap G_K$ by leading-term cancellation. Together with the semisimple generators from Section 4 they generate $G_K$ by the coprime splitting in Section 3.

## 6. Exact counts and applications

If ordinary comparison or either projected equation fails, the count is zero. Otherwise every admissible transporter belongs to the right coset $f_0uG_K$, and every member of this coset is admissible. The count is

$$
|G_K|=\frac{|G|\,|K|}{|HK|}.
$$

Indeed $[G:G_K]=[H:H\cap K]=[HK:K]$. Compute $|K|$ and $|HK|$ by the two subgroup algorithms on their respective generator lists. This avoids counting a transporter multiple times when the input generators have relations. All group orders have polynomial bit length by the explicit dimensions. The filtration and elimination steps involve polynomially many matrices and generators. The field oracle is queried only on binary fields of polynomial degree. This proves the theorem.

* **Simultaneous conjugacy and matrix pencils.** Loops at one vertex give simultaneous conjugacy. Two parallel arrows give strict equivalence of rectangular pencils with the two labels fixed. Empty generator lists and all-one targets impose special-linear conditions. The theorem allows coupled row and column determinants while keeping the pencil variables fixed.
* **Code multipliers.** For two injective encoders of free codes, first apply a prescribed coordinate permutation to the target. Use a star with the message module at its center and the coordinate functionals as arrows to rank-one leaves. Each leaf determinant is the coordinate multiplier itself. The central change of basis is unique for each admissible multiplier vector by injectivity of the target encoder. Thus the theorem counts and constructs such vectors under coupled constraints, optionally constraining the message determinant as well. To leave the center free, adjoin generators of $R^\times$ supported there using the coefficient fields and the principal-unit filtration. The coordinate permutation remains fixed.

These applications concern explicit linear diagrams. Arbitrary changes of basis on the space of arrow labels and unrestricted tensor isomorphism lie outside the theorem.

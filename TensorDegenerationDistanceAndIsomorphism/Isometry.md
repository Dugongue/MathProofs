# Finite-field tensor orbits for forms with distinct Jordan sizes

## Main statement

Let $F=\mathbb F_q$ have arbitrary characteristic $p$. Use the usual explicit finite field model. For each supporting space $V$ we are given an invertible bilinear form matrix $B$, and put

$$
 S=B^{-1}B^{\mathsf T}.
$$

Consider the simultaneous action of the product of the isometry groups on a list of dense tensors. The same group may occur on multiple legs. Each leg is natural or contragredient, and tensor order is bounded by a constant. A transporter is a tuple of group elements taking one input list to the other.

**Theorem 1.** Suppose at every eigenvalue of each $S$ over the algebraic closure the Jordan block sizes are pairwise distinct. Existence and the **exact number** of transporters are computable in Las Vegas expected polynomial time in the input bit length. If all eigenvalues belong to $F$ and are given, this is deterministic polynomial time. There is no dependence on the degree of a common splitting field. In particular the result includes characteristic two, arbitrary prime-power fields, and the five actions on 3-tensors.

In fact the result applies to the full centralizers of given linear operators with the same Jordan hypothesis. It also gives a bound without that hypothesis. Write $m_{f,k}$ for the number of elementary divisors $f^k$ for a monic irreducible $f$ of degree $d_f$ and $K_f=F[t]/(f)$. A general time bound is a polynomial times

$$
 \prod_{V,f,k \mid \,m_{f,k}>1} |\mathrm{PGL}_{m_{f,k}}(K_f)|.
$$

Section 6 removes arbitrarily many binary orthogonal factors from this cost in odd characteristic.

**Scope.** We address a finite-field case of [Chen–Grochow–Qiao–Tang–Zhang, Question 1.11](https://arxiv.org/pdf/2306.03135#page=10). Theorem B of *Torus Unipotent Isometry Tensor Isomorphism* assumed $p\ge 3\dim V$ and had polynomial dependence on the common splitting degree. We retain its canonical reduction along a filtration. The changes below use the full centralizer while retaining the form as data, compute equivariant complements over the prime field, and test multiplicative systems in different fields one coprime part at a time. No classification of bilinear forms or connectedness assertion about stabilizers is needed. The result is a decision and counting theorem. It does not claim to find a torus transporter.

## 1. Keep the form as a tensor

Every isometry commutes with $S$, by applying $g^{\mathsf T}Bg=B$ and the transposed identity in the formula for $S$. Thus we may append the same $B\in V^*\otimes V^*$ on both sides and act by all units of

$$
 C=\operatorname{End}_{F[t]} V,\qquad tv=Sv.
$$

Indeed, fixing this extra tensor is exactly the isometry condition. This is an equality of transporter sets.

Use elementary divisors to write $V=\bigoplus_{f,k}(F[t]/f^k)^{m_{f,k}}$. Different primary parts do not interact. Reducing the equal-length diagonal blocks modulo $f$ gives a surjective homomorphism

$$
 C\longrightarrow A=\prod_{f,k}M_{m_{f,k}}(K_f).
$$

A map from length $a$ to length $b$ carries a cyclic generator into the multiples of $f^{\max(b-a,0)}$. Thus through a different length a round trip contributes zero modulo $f$. In the kernel $J$, equal-length maps also contribute at least one power of $f$. In a product of kernel elements, any path of lengths with at most $k_{\max}-1$ nondecreasing steps has bounded length, since each run of strict decreases has length less than $k_{\max}$. All longer paths vanish. Hence $J$ is nilpotent.

There is a computable unital algebra section of this quotient. In each $F[t]/f^k$ lift $t\bmod f$ to a root of $f$ by Newton iteration, since $f'$ is invertible modulo $f$. Use the resulting copy of $K_f$ on that block. This gives

$$
 C^\times=(1+J)\rtimes A^\times .
$$

All these constructions use polynomial factorization over finite fields and linear algebra. Under the distinct-sizes condition every multiplicity is one, since finite fields are perfect. In general take the scalar subgroup $D=\prod_{f,k}K_f^\times$ inside the displayed section. Enumerate right cosets of $(1+J)D$ using representatives of each projective matrix group, and apply each representative to the source first. The cosets are disjoint, so counts add. One can enumerate invertible matrices up to scalar by choosing successive independent columns with the first nonzero entry of the first column normalized. Iterating over complements of spans in adapted coordinates incurs polynomial delay.

Use products of these constructions for multiple supports. Write $U=\prod(1+J)$ and continue to denote the product of the scalar groups by $D$.

## 2. A polynomial group calculation over the prime field

All stabilizer computations here are in the **finite group of rational points**. Regard additive spaces as $\mathbb F_p$-spaces. Use a concatenation of the filtrations by $J^iV$, with the layers split using the section $A$. More explicitly, every submodule and quotient for a product of matrix algebras splits by ordinary linear algebra on the multiplicity spaces. On the dual take the reversed dual filtration. On a tensor product take total degree, and on a tuple take direct sums. Write the resulting decreasing filtration as

$$
 W=W_0\supseteq W_1\supseteq\cdots\supseteq W_l=0.
$$

The chosen splittings are $D$-stable, and $(u-1)W_i\subseteq W_{i+1}$ for $u\in U$. The analogous assertion on a dual follows from $u^{-1}\in U$ and the reversed annihilator filtration. The number of layers and all dimensions are polynomial. On the original supporting spaces choose bases adapted to the radical filtration so that $U$ has a faithful upper unitriangular realization over $\mathbb F_p$. Generators are $1+x$ for lifts of prime-field bases of $J^i/J^{i+1}$, by successive correction. The representation on $W$ itself need not be faithful.

Here are details justifying the group operations used below, including generator sizes. In a unitriangular matrix group order positions by increasing distance above the diagonal, breaking ties in any fixed way. Matrices zero off the diagonal before position $i$ form a subgroup $P_i$ with quotient by $P_{i+1}$ additive of order $p$. Commutators with the ambient group lie in $P_{i+1}$, by matrix multiplication.

For a generated subgroup keep at most one element of leading position $i$, normalized to leading entry one by a power. Sift an element by successively cancelling its first entry using such powers on the left. If a pivot is missing, install the normalized remainder. Close the list by sifting the original generators, the $p$-th powers of pivots and all pairwise commutators until no pivot is added. There are only quadratically many positions in the faithful matrix dimension. All powers use binary powering. At termination the ordered products of pivots with exponents from $0$ to $p-1$ form the subgroup. Indeed, descending in the positions, the later pivots generate a subgroup normalized by the next pivot by the commutator tests (and finiteness), and its $p$-th power lies in that subgroup. Distinct products are distinguished at the first differing position. This proves membership by sifting, order by the number of pivots, and polynomial generator compression. In particular the sift of a power or commutator lying deeper uses only deeper pivots.

For a homomorphism $h:H\to(\mathbb F_p)^s$ on a generated subgroup, linear algebra gives the image and lifts of any image vector by products of generator powers. To compute the kernel choose lifts $b_j$ of an image basis. Take the normal closure in $H$ of

* the original generators corrected by words in the $b_j$ to have zero image,
* the $b_j^p$ and their pairwise commutators.

The resulting quotient is elementary abelian on at most the image dimension many generators and maps onto the image. Thus this closure equals the kernel. Compute it by adjoining conjugates of the current compressed generators by the generators of $H$, compressing after each round. If the subgroup grows its order increases by a factor of at least $p$, so polynomially many rounds suffice.

## 3. Equivariant reduction of a rational unipotent orbit

Fix an ordered decomposition of each split layer $L_i=W_i/W_{i+1}$ as a sum of tensor products of individual field lines $K_f$ over $F$, allowing their duals, with repetitions. Each such summand $E$, viewed over $\mathbb F_p$, has a simultaneous diagonalizing basis for $D$ after extending scalars to a field $L$ of polynomial degree over $\mathbb F_p$. Indeed it suffices to take $L=\mathbb F_{q^d}$ where $d$ is the lcm of the degrees on **that tensor word alone**. Their number is bounded by the tensor order. The embedding decomposition of each separable field gives the diagonal basis, including the conjugates for restriction of scalars. Equivalently split $F\otimes_{\mathbb F_p} L$ first and then split each field line by its embeddings over the chosen embedding of $F$. Fix all basis and field choices for the two inputs jointly.

**Complement lemma.** For every prime-field subspace $R\subseteq L_i$ one can compute a complement $C(R)$ such that $C(tR)=tC(R)$ for every $t\in D$. There is no assumption that $R$ is stable or $F$-linear.

First take a single summand $E$. Over $L$ choose the projection $P_R$ onto $L\otimes R$ along the span of the nonpivot coordinate vectors in the fixed diagonal basis. Invertible diagonal scaling preserves pivot positions. Thus $P_{tR}=tP_Rt^{-1}$. Write this operator in the original prime-field basis and fix once for this summand, independently of $R$, an $a\in L$ of trace one to $\mathbb F_p$, possible by separability. Form the matrix

$$
 Q_R=\operatorname{Tr}_{L/\mathbb F_p}(aP_R)
$$

entrywise. It sends $E$ into $R$ since every prime-field linear equation defining $R$ annihilates its columns. It fixes $R$ pointwise and is equivariant by conjugation since $t$ has prime-field entries in this basis. Its kernel is the required complement. The weighted trace works also when $p$ divides the extension degree.

For a direct sum $E\oplus E'$ use

$$
 C(R)=C_E(\operatorname{pr}_E R)\oplus C_{E'}(R\cap E').
$$

The intersection with $R$ is zero by inspecting the first coordinate and then the second. Dimensions add correctly, and the formula is equivariant. Iterate in the fixed order. This step avoids all composita across unrelated summands.

**Orbit reduction.** Start with $x=X,\ H=U$. At the start of layer $i$, $H$ stabilizes $x\bmod W_i$ in $U$. The map

$$
 h_i:H\to L_i,\qquad u\mapsto ux-x\bmod W_{i+1}
$$

is additive under multiplication of group elements because $H$ acts trivially on $L_i$. Let $R=h_i(H)$ and $z$ be the current layer coordinate of $x$ in the fixed splitting. There is a unique $z'\in(z+R)\cap C(R)$. Choose any $u$ mapping to $z'-z$ by Section 2. Replace $x$ by $ux$ and $H$ by $\ker h_i$. This is exactly the stabilizer of the new prefix modulo $W_{i+1}$, since $h_i$ is unchanged on replacing $x$ by an element congruent modulo $W_i$.

At each step the still eligible vectors are the members of $UX$ with the already fixed prefix. They form $Hx$. Their next coordinates form precisely $z+R$, determining $R$ and hence $z'$ independently of prior lift choices. Induction proves that the final vector $c(X)$ belongs to $UX$ and depends only on that orbit. The final subgroup has order $|\operatorname{Stab}_U(X)|$ by conjugacy. Since $t\in D$ normalizes $U$, respects all splittings and transports the chosen complements, induction on prefixes gives

$$
 c(tX)=t c(X).
$$

In particular the number of transporters in $UD$ is

$$
 |\operatorname{Stab}_U(X)|\cdot
 \#\{t\in D:t c(X)=c(Y)\}.
$$

For each successful $t$, the number of possible $u$ is the same by normalization.

## 4. Multiplicative equations without a common splitting field

Use the diagonal basis on each tensor summand, now extending **over $F$**. Retain all coordinates, even if some are related by Frobenius. The supports of the reduced vectors must agree. On the common support, the required equations are

$$
 \prod_{j,\nu}\iota_{ij\nu}(x_j)^{a_{ij\nu}}=\gamma_i\in L_i^\times,\qquad
 x_j\in K_j^\times.
$$

Here $L_i$ denotes a coordinate field in this section, $K_j$ a parameter field, and $\iota_{ij\nu}:K_j\to L_i$ specified $F$-embeddings for the actual occurrences. The right side is the ratio of target to source. Duals give negative exponents. The same argument allows arbitrary binary integer exponents, and extra equations such as norm one. All field degrees individually are polynomial. We give the count, including zero for inconsistency.

**Separate coprime parts.** Express all orders $|K_j^\times|$ and $|L_i^\times|$ as products of powers of pairwise coprime integers $b>1$. No prime factorization is needed. Start with the orders, discard ones, merge duplicates, and split distinct overlapping factors $r,s$ into $\gcd(r,s),r/\gcd(r,s),s/\gcd(r,s)$, updating all expressions. The product of distinct current factors drops by at least a factor of two per split. There are polynomially many splits. For $N=b^e M$ with $\gcd(b,M)=1$, project a field element of order dividing $N$ to its $b$-part by raising to the CRT exponent $1\bmod b^e,\ 0\bmod M$. Embeddings respect these decompositions. Solution counts multiply over the parts. An empty collection of parts gives count one for the multiplicative stage.

**Identify a single part.** Fix $b$, let $a$ be the largest exponent among the orders, and take a field $K_*$ from the list attaining it. All the cyclic groups of order $b^e$ in this part can be realized inside $\mu_{b^a}(K_*)$. The precise identifications matter. For every participating field $K=\mathbb F_{q^d}$ of exponent $e>0$, put $h=\operatorname{ord}_{b^e}(q)$. This is found by testing successive powers up to $d$ since $b^e\mid q^d-1$. It divides $[K_*:F]$ as well. The $b$-part lies in the subfield fixed by the $q^h$-power map. Choose an $F$-embedding $\theta_K$ of this subfield into $K_*$.

For an occurrence $\iota:K_j\to L_i$ the source exponent is at most the target exponent. Both $\theta_{L_i}\iota$ and $\theta_{K_j}$ on the source subfield have the same image, and differ by a $q^s$-power. Determine $s$ by testing the conjugates on a field basis. Thus the entry contributed to the integer exponent matrix is $a_{ij\nu}q^s$. This accounts for every embedding separately, even if arbitrary choices in different summands are incompatible. Trivial source parts contribute nothing. The transformed right sides are the projected values sent through the chosen $\theta$'s, with trivial parts set equal to one.

**Count by Smith form.** Work in the cyclic group of order $m=b^a$ in $K_*^\times$. Give every parameter this same ambient domain and impose $x_j^{b^{e_j}}=1$ by extra rows, including $e_j=0$. These rows cut the domain down bijectively to the identified parts. Apply [integer Smith normal form with unimodular multipliers](https://doi.org/10.1137/0208040) to the resulting matrix. A row operation is applied multiplicatively to the right sides, and column operations are bijections of the ambient variable group. If the nonzero diagonal entries are $d_1,\ldots,d_r$, require the transformed right sides $\eta_i$ to satisfy

$$
 \eta_i^{m/\gcd(d_i,m)}=1 \quad(i\le r),\qquad \eta_i=1\quad(i>r).
$$

These conditions are necessary and sufficient by cyclicity. For $s$ variables the count when consistent is $m^{s-r}\prod_{i=1}^r\gcd(d_i,m)$. This does not require a primitive generator or discrete logarithm.

All subfields here are fixed spaces of explicit linear operators. The field constructions can use standard Las Vegas finite-field factorization and [finite-field embeddings](https://arxiv.org/abs/1705.01221). For example one may choose a random element generating a given subfield over $F$, test its degree, and factor its minimal polynomial in the destination. At least half the elements generate, by the union bound over proper divisor degrees up to half the extension degree. Extension fields needed for individual tensor words can also be built by adjoining roots successively. When the initial eigenvalues are given in $F$, all parameter and coordinate fields in this section equal $F$. In Section 3 the prime-field diagonalization then uses only the known Frobenius conjugates in $F$.

This proves Theorem 1 and its projective enumeration bound.

## 5. Consequences for other actions

* With equal inputs the answer is the automorphism group order. The orbit size follows by dividing the group order by this answer. For the isometry group the group order itself is obtained with just the appended forms.
* A Borel subgroup in an adapted flag basis has arbitrary nonzero diagonal entries and a strictly upper triangular radical. The proof works verbatim with that algebra. Thus simultaneous tensor orbits and transporter counts under products of full flag stabilizers are deterministic polynomial time in all finite characteristics. For block parabolics the same projective enumeration bound applies to the diagonal blocks.
* More generally, given an explicit matrix algebra with a nilpotent ideal and a supplied section of a quotient that is a product of finite fields, its unit group has the same orbit and counting theorem. An intersection with stabilizers of any supplied list of bounded-order tensors is handled by appending that list. Extra monomial restrictions on the scalar parameters only add equations in Section 4.

## 6. Arbitrarily many binary orthogonal factors

**Theorem 2.** In odd characteristic the following factors may all be omitted from the projective enumeration bound for isometry groups. On $C$ consider $a^*=B^{-1}a^{\mathsf T}B$. Omit every factor $M_2(F)$ of $A$ preserved by the induced involution on which that involution is adjoint to a nonsingular symmetric matrix. There is no bound on their number or on $q$. The running time guarantee here is Las Vegas.

Indeed $S^*=S^{-1}$, and double adjunction acts by conjugation by $S$, so this is an involution on $C$. It preserves $J$ since $J$ is the radical, as follows from its nilpotence and the semisimple quotient. The induced condition on a factor can be checked by solving $a^{\mathsf T}H=Ha^*$ on matrix units with $H$ symmetric. Every nonzero solution is invertible because its kernel is invariant under all matrices. An isometry maps into $O(H)$ in such a factor. Therefore restrict the lifted section there to $O(H)$ while still retaining $B$ in the tuple. Whether all elements of $O(H)$ lift to actual isometries is immaterial. The appended form enforces exactly that condition on the full group element.

Over $F$ or its quadratic extension choose the two isotropic lines of the binary form. A rational reflection $r$ in a nonisotropic vector exchanges them and has order two. Indeed the subgroup fixing both lines acts by $(z,z^{-1})$ and has determinant one. In a basis $v,rv$ on the two lines, $r$ is pure interchange. The diagonal subgroup is $F^\times$ for rational lines and $z^{q+1}=1$ over $\mathbb F_{q^2}$ for conjugate lines, since Frobenius interchanges the latter. Every isometry permutes the lines. All choices are elementary linear algebra and quadratic factorization.

After the remaining coset enumeration the group to handle is

$$
 U\rtimes(D\rtimes P),\qquad P=(C_2)^b,
$$

where $D$ includes the diagonal subgroups just described and $P$ is generated by the $b$ reflections. The splittings in Section 2 are stable under the entire section. In Section 3 use a whole natural binary module in place of a field line wherever that factor occurs. Each local tensor summand involves only a bounded number of reflections. In a local summand take the projection from Section 3 and replace it by

$$
 \widetilde Q_R=|P_E|^{-1}\sum_{r\in P_E}r^{-1}Q_{rR}r,
$$

where $P_E$ is generated by just those reflections. Each term maps into $R$ and fixes it. The average is a projection, is equivariant under reflections by reindexing, and remains $D$-equivariant because each reflection normalizes $D$. Division is valid in odd characteristic. Thus the entire reduction commutes with $D\rtimes P$.

It remains to count $t r$ taking one reduced vector to the other. Use the split coordinates over $F$-extensions of Section 4, choosing one field per local summand including the required quadratic extension. Reflections now permute coordinates without scalar multipliers, including on duals. Keep every coordinate. Each orbit on the index set has bounded size, since each tensor word sees boundedly many reflections.

**Supports.** On each orbit, enumerate the action of the relevant reflections and require that they take source support to target support. Allowed choices are empty or a coset of a subgroup of an elementary abelian 2-group. Pull these affine linear constraints back to $P$ and intersect by binary linear algebra. If consistent, apply one successful reflection product to the source and let $K\le P$ be the remaining target-support stabilizer. Write $I$ for the common support and $x,y$ for the two lists there.

**Quotient by diagonal scalars.** Let $M=\prod_{i\in I}L_i^\times$ be the full coordinate group and $T\subseteq M$ the image of $D$ by the weights. It is $K$-invariant by normalization. Membership in $T$ and the kernel size of $D\to M$ are available from Section 4, including any norm equations. We need precisely

$$
 k[x]=[y] \text{ in } M/T,\qquad k\in K.
$$

Each such $k$ contributes the same kernel size. Decompose $M$ into its odd and 2-primary parts by powering. The same projections preserve $T$. Write these groups additively for the next two steps.

**Odd part.** Each sign character $\chi:K\to\{\pm1\}$ gives the projector

$$
 e_\chi=|K|^{-1}\sum_{k\in K}\chi(k)k
$$

on the odd part. The inverse is taken modulo the odd exponent. These are orthogonal and sum to one by character orthogonality, and preserve the odd part of $T$. They can be applied without enumerating $K$. On a coordinate orbit only characters trivial on its point stabilizer contribute, by cancellation. They factor through its bounded-size permutation image since $K$ is abelian. Enumerate those characters and pull them back, taking the union over orbits. For each, average on each relevant orbit using its local permutation image, with zero on the other orbits. This evaluates the displayed projectors using only polynomially many operations.

For each resulting $\chi$ test which signs $\epsilon$ give $e_\chi y-\epsilon e_\chi x\in T$, by Section 4. Empty choices reject, a unique sign fixes $\chi(k)$, and two choices impose no condition. These binary affine conditions are jointly necessary and sufficient on the odd part. Apply a successful representative to $x$ and replace $K$ by the remaining subgroup.

**2-primary part.** In each coordinate choose a generator of its 2-part of order $2^a$ by projecting random elements and testing their $2^{a-1}$-st powers for nonidentity, skipping trivial factors. Success probability is one half. Use the same generator on coordinates permuted by reflections. Logarithms in these groups are elementary. Recover the low bit by powering to $2^{a-1}$, remove it by division, and continue in the subgroup of squares with the squared generator. This takes polynomial time in $a$. The 2-part of each diagonal parameter group is cyclic of known order as well, including norm-one groups where the order divides $q+1$. Obtain its generator by powering a generator of the ambient 2-part. Evaluate the weights on the individual parameter generators and convert to additive coordinates to generate $T_2$.

Consequently $A_2=M_2/T_2$, where subscripts here mean 2-primary parts, is a presented abelian 2-group with explicit $K$-action. For generators $s_1,\ldots,s_c$ of $K$ filter it by

$$
 A^{(0)}=A_2,\qquad
 A^{(j+1)}=2A^{(j)}+\sum_i(s_i-1)A^{(j)}.
$$

Each quotient is elementary abelian with trivial $K$-action. The filtration terminates in polynomial length. The commuting operators satisfy $(s_i-1)^2=-2(s_i-1)$, so every product of length $c+a$ in the displayed operators vanishes if $2^a A_2=0$. All subgroup operations use integer lattice bases between the relation lattice and the full coordinate lattice. At each step include the relation lattice, take the indicated images of a basis and reduce by Hermite form. Smith form of consecutive lattices gives layer coordinates. The lattices contain the diagonal coordinate orders, so reduced bases have polynomial bit size.

Starting with all $k$ eligible modulo $A^{(0)}$, maintain one representative $k_0$ and a subgroup $H$ of remaining choices modulo $A^{(j)}$. The map

$$
 h\longmapsto (h-1)k_0[x]\pmod{A^{(j+1)}} \quad(h\in H)
$$

lands in the layer and is additive because $K$ acts trivially there. Solve for the target difference $[y]-k_0[x]$ by binary linear algebra, updating the representative and taking the kernel as the new $H$. At the end the number of successful reflection products is zero on failure and otherwise $|H|$. Multiply by the diagonal kernel size and the unipotent stabilizer order. Summing over the remaining projective representatives proves Theorem 2.

**Boundary.** General repeated Jordan sizes, including unrestricted higher-dimensional general linear, unitary and symplectic factors, still incur the indicated enumeration cost. Theorems 1 and 2 do not classify all groups in the original question.

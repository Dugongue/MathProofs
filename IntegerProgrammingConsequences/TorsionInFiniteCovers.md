# Elementary divisors in finite covers of toric complexes

For a finite nonempty simplicial complex $L$, let $T_L$ be the union of the coordinate subtori indexed by its faces, with the other circle coordinates at their basepoints. When $L$ is flag, $T_L$ is the Salvetti classifying space of the right-angled Artin group on its graph. We use integral homology unless coefficients are specified.

**Theorem.** Let $X\to T_L$ be any $N$-sheeted covering. For each vertex $v$ let $\mathcal C_v$ be the cycles of the permutation of sheets induced by its circle. Put

$$
C=\sum_v|\mathcal C_v|,\qquad
E=\sum_v\sum_{c\in\mathcal C_v}(1+\log |c|).
$$

For a finitely generated abelian group $B$ write $m_{p,a}(B)$ for the multiplicity of $\mathbb Z/p^a$ in its elementary divisor decomposition, where $p$ is prime and $a\ge1$. Write $B_j=H_j(X)$ and $A_j=\widetilde H_{j-1}(L)$. Then

$$
\left|\operatorname{rank} B_j-N\operatorname{rank} A_j\right|=O_L(C),
$$

$$
\boxed{\displaystyle
\sum_{p,a}a\log p\ \big|m_{p,a}(B_j)-N m_{p,a}(A_j)\big|=O_L(E).}
$$

In particular, after matching common elementary divisors of $B_j$ and $A_j^{\oplus N}$, the product of the orders of **all** unmatched finite cyclic summands on both sides is at most $\exp(O_L(E))$. The constants depend on the fixed complex, uniformly over covers. Normality, nesting and connectedness of covers are unnecessary.

For a sequence with $C=o(N)$, concavity gives $E\le C(1+\log(|V(L)|N/C))=o(N)$. This includes Farber sequences of subgroups of a right-angled Artin group, since the fraction of sheets fixed by each fixed nonzero power of a standard generator tends to zero. Indeed the union of cycles of bounded length has vanishing density, and the long cycles contribute arbitrarily little to $C/N$.

For residual normal chains of right-angled Artin groups, field Betti limits were computed by [Avramidi, Okun and Schreve](https://arxiv.org/abs/2003.01020) and logarithmic torsion growth by [Okun and Schreve](https://arxiv.org/abs/2108.08892). Here we control the entire prime-power decomposition with a finite-cover error estimate. The argument also applies to nonflag toric complexes.

## 1. Comparing boundary matrices

Fix a vertex ordering and denote the sheet permutations by matrices $R_v$. Those in a common face commute. In degree $j$ the cellular chains have one copy of $\mathbb Z^N$ per face of cardinality $j$, including the empty face in degree zero. For the boundary from degree $j+1$ to degree $j$ write $D$ for the matrix. Its block from $\sigma$ to $\tau=\sigma\setminus\{v\}$ is the incidence sign times $R_v-I$. This follows by lifting a coordinate cube and subtracting its opposite faces. All other blocks vanish. For background see [Papadima and Suciu](https://arxiv.org/abs/0801.3626).

Let $D_0$ replace every $R_v-I$ by $I$ in these blocks, retaining signs. This is the augmented simplicial boundary tensored with $I_N$. The torsion subgroup of $\operatorname{coker} D$ is the torsion subgroup of $B_j$, since their quotient after including $B_j$ in the cokernel is the image of the next differential, a free abelian group. The analogous assertion for $D_0$ uses $A_j^{\oplus N}$.

On each face $\sigma$ use the operator $\prod_{v\in\sigma}(R_v-I)$, with empty product the identity. Let $S_0$ be their block sum on the source of $D$ and $T_0$ the corresponding sum on the target. Then

$$
T_0D=D_0S_0.
$$

Over any field, $R_v-I$ has nullity $|\mathcal C_v|$. Nullities of products are at most additive. Hence $S_0,T_0$ each have nullity $O_L(C)$ and the ranks of $D,D_0$ differ by $O_L(C)$. Applying this to both adjacent differentials gives the asserted rank estimate, also for Betti numbers over every field.

Over $\mathbb Z/p^k$ use length $\log_p|\cdot|$ for finite modules. Each $R_v-I$ has kernel and cokernel of length $k|\mathcal C_v|$. Thus the corresponding lengths for $S_0,T_0$ are $O_L(kC)$. Postcomposing $D$ by $T_0$ loses at most the length of $\ker T_0$ from its image. Precomposing $D_0$ by $S_0$ loses at most the length of $\operatorname{coker} S_0$. It follows that the cokernel lengths of $D,D_0$ differ by $O_L(kC)$.

For an integral cokernel with free rank $b$ and multiplicities $m_{p,a}$, its length after reduction modulo $p^k$ is

$$
kb+\sum_{a\ge1}\min(k,a)m_{p,a}.
$$

Taking the negative second difference at $k$ recovers $m_{p,k}$, using length zero at $k=0$. We obtain

$$
|m_{p,k}(B_j)-Nm_{p,k}(A_j)|=O_L((k+1)C).
$$

This already controls every prescribed prime power. The next step prevents large total contributions from prime powers outside any fixed list.

## 2. A determinant bound that sees all primes

On each permutation cycle let $J_v$ act by the all-ones matrix of that cycle, with no entries between cycles. Write $\Pi_v$ for orthogonal projection onto the vectors constant on each cycle. Set

$$
P_v=R_v-I+J_v.
$$

These integral operators are invertible over $\mathbb Q$. On a cycle of length $\ell$ the constant eigenvalue is $\ell$, and the product of the absolute values on the remaining modes is $\ell$, by evaluating $(z^\ell-1)/(z-1)$ at $1$. Thus $|\det P_v|=\prod_{c\in\mathcal C_v}|c|^2$. Moreover

$$
(R_v-I)P_v^{-1}=I-\Pi_v.
$$

A permutation commuting with $R_v$ carries its cycles to cycles of equal length, so it commutes with $J_v$ and $\Pi_v$. The $J$ operators for commuting permutations also commute with one another. Indeed $J_v$ is a sum, over lengths $\ell$, of the projection onto sheets of that cycle length times $\sum_{a=0}^{\ell-1}R_v^a$. Those diagonal projections commute with both permutations. Thus the $P_v$ commute within each face.

Form $S,T$ as in Section 1 using $P_v$ instead of $R_v-I$. In particular $\log|\det S|=O_L(E)$. Cancellation on each incident pair gives

$$
TDS^{-1}=D_0+F,
$$

where the nonzero blocks of $F$ are signed projections $\Pi_v$. Hence $\operatorname{rank} F=O_L(C)$ and $\|F\|_2=O_L(1)$ in operator norm.

Take integral unimodular Smith transformations $U,V$ of the fixed simplicial boundary, tensored with $I_N$. Then $H=UD_0V$ has rectangular diagonal form, with every fixed Smith entry repeated $N$ times. The product of its positive singular values is $|\operatorname{tors} A_j|^N$. The matrix

$$
Q=UTDS^{-1}V=H+UFV
$$

has operator norm bounded in terms of $L$ alone. Put $s=\operatorname{rank} Q$ and $k=\operatorname{rank}(UFV)$. By singular value interlacing under rank-$k$ perturbations, $\sigma_{k+i}(Q)\le\sigma_i(H)$ in decreasing order. This follows from the minimum-maximum principle by restricting to the kernel of the perturbation. Since every positive singular value of $H$ is at least one, for a constant $K_L\ge1$ we have

$$
\prod_{i=1}^{s}\sigma_i(Q)\le K_L^k\,|\operatorname{tors} A_j|^N.
$$

We give the lattice argument for passing from this rational matrix back to the integral boundary. For a rank-$s$ lattice in Euclidean space write $\operatorname{vol}$ for its covolume in its span. The column lattice of $Q$ has covolume at most the product on the left, by taking any $s$ independent columns and bounding their volume by the norm of the $s$th exterior power. The column lattice of $UTD$ is a sublattice of that of $Q$ of index at most $|\det S|$, since $UTD=QV^{-1}S$. Its saturation is integral and has covolume at least one by Cauchy–Binet. Consequently

$$
|\operatorname{tors}\operatorname{coker}(UTD)|
\le |\det S| K_L^k\,|\operatorname{tors} A_j|^N.
$$

Multiplication by $UT$ injects $\operatorname{coker} D$ into $\operatorname{coker}(UTD)$ since $UT$ is injective on the ambient lattice. Taking logarithms gives

$$
\log|\operatorname{tors} B_j|-N\log|\operatorname{tors} A_j|\le O_L(E).
$$

In the weighted sum of signed multiplicity differences, negative terms can occur only among the fixed finite list of elementary divisors of $A_j$. By Section 1 their total absolute weight is $O_L(C)$. Adding twice this amount to the signed bound proves the stated absolute bound.

## 3. Prescribing torsion growth and finiteness properties together

Let $q$ be polynomial and prescribe nonnegative integer multiplicities $f(x,p,a)$ on primes $p<2^{q(|x|)}$ and $1\le a<2^{q(|x|)}$. Assume polynomial-bit outputs and polynomial-space computation. Extend $f$ by zero outside the range. There is a deterministic polynomial-time construction from $x$ of a graph defining a right-angled Artin group $G$ and an integer $d\ge2$ with the following properties along every Farber sequence $H_i$ of index $N_i$ in $G$.

* In degree $d+1$ the multiplicity of $\mathbb Z/p^a$ in $H_{d+1}(H_i;\mathbb Z)$ divided by $N_i$ converges to $f(x,p,a)$, with convergence in the weighted sum of the theorem. The corresponding limits vanish in every other degree.
* The normalized logarithmic torsion in that degree converges to $\sum_{p,a} f(x,p,a)a\log p$. The rational Betti numbers divided by $N_i$ tend to zero in all degrees. In characteristic $p$ the normalized Betti numbers in degrees $d+1$ and $d+2$ both tend to $\sum_a f(x,p,a)$ and vanish asymptotically in every other degree.
* The kernel of the map $G\to\mathbb Z$ sending every generator to one is finitely presented. Over a field of characteristic $p$ it has type $\mathrm{FP}_\infty$ exactly when $\sum_a f(x,p,a)=0$, with the sum interpreted as zero in characteristic zero. Otherwise it has type $\mathrm{FP}_d$ and fails $\mathrm{FP}_{d+1}$.

To prove this, use the matrix theorem of [Prescribing the characteristic dependence of a single Betti number](CharacteristicProfiles.md). Take diagonal entries $p^a$ with exactly the requested multiplicities, padding by ones. Index by candidate $p,a$ and a counter $j$ of polynomial bit length sufficient for all multiplicities, retaining $p^a$ when the indices are valid and $0\le j<f(x,p,a)$. For completeness, addressed bits of $p^a$ are computable in polynomial space by recursive squaring. To compute bit $b$ of a product, scan positions $0$ through $b$, summing products of pairs of input bits whose indices add to the current position and carrying in base two. The carry is at most $b+1$. Recompute input bits on demand. Recursing on a balanced split of the exponent has depth $O(\log(a+1))$ with polynomial-length counters throughout.

The resulting flag order complex $L$ is $(d-1)$-connected, and its only possible nonzero reduced integral homology is the prescribed sum of cyclic groups in degree $d$. Use its graph for $G$. The first two claims follow from the estimates and universal coefficients. The last is the [Bestvina–Brady finiteness criterion](https://doi.org/10.1007/s002220050168), since $L$ is simply connected and acyclicity through degree $r-1$ over a field is equivalent to type $\mathrm{FP}_r$ of this kernel over that field.

The uniformity in covers is for each fixed graph. No uniform bound on the implicit constants as $x$ varies is asserted.

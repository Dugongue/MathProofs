# Ordered tensor canonization and uniform moments of comparison

**Research draft.** We extend the [four-mode comparison argument](Higher.md) with two results. The first uses only linear algebra and the estimates proved here and in that argument. The second imports the matrix-tuple canonization theorem of Qiao and Sun.

Let $k=\mathbb F_q$ in standard field coordinates. Let $T$ be uniform with ordered dimensions $n,m,n,m$, $m\ge n$. The action is the product of the four general linear groups. Use $N=nm$ and $\mathcal S$ for the scalar tuples with product one. Fix any positive integer $v$. The thresholds in $n$ may depend on $v$, uniformly in $q,m$. Our algorithms have polynomial space apart from any space used by a cited algorithm. Running time includes the output and all failed attempts.

1. **Uniform moments for comparison.** There is a deterministic algorithm correct on every pair, returning every transporter modulo $\mathcal S$ once, with
$$
 \mathbb E_T\left(\max_{g,T'}\operatorname{time}(gT,T')\right)^v
                 \le \operatorname{poly}_v(N,\log q).
$$
The exponent $v$ can be set in the algorithm. The earlier field-uniform assertion covered the first moment. The original kernel scan can cost order $q$ on an event of probability order $1/q$. We remove that obstruction using a canonical basis of the space of kernel products.
2. **Canonization.** An actual representative of the orbit and bases realizing it can be computed on every input. With the polynomial-time matrix-tuple routines of [Qiao and Sun, Theorem 1.1 and Corollary 1.2](https://arxiv.org/pdf/2409.12457#page=4), the algorithm is Las Vegas with the same polynomial moment bound for the maximum over presentations of the conditional $v$th time moment. The representative is independent of every random choice. The same reduction runs deterministically in the model with deterministic matrix-tuple canonization. Section 6 explains the fixed-characteristic specialization.

Both conclusions hold for every fixed even order at least four with equal sides. More generally they hold with any ordered grouping into four factors of products $n,m,n,m$. The algebraic split of grouped factors in §5 is needed for canonization. The same conclusions hold for the uniform Grassmannian versions in §7 of the comparison argument.

## 1. Audit of the four-mode estimate

Here and below the $12\mid34$ matrix is $F$, of size $N$. Column and row coordinates on each pair have the small index first. For invertible $F$ use $F^{-1}$ crossed with $F$, as in §3 of the comparison argument. On a singular cut and a kernel product $P=L\otimes R$ use
$$
 C(P)_{ac,bd}=\sum_{u,t} T_{auct} L_{bu}R_{dt}.
$$
Extend linearly to the whole tensor product of the two kernels. This transforms by conjugation on modes 1 and 3, since factors $L,R$ travel by the dual changes. Partial traces of powers give conjugation data for either small factor.

I checked the following points where a quantifier or dependence could affect the running time.

* **The two rounds of differencing.** Conditional on a baseline with the designated spanning block $A_J$, the shear is uniform. For any phase and fixed increment subspace, averaging a first difference in the character is an average over cosets of squared absolute means. Iteration gives the $2^r$ power bound, with a nonnegative final average at every fixed baseline. In degree $r$, that last expectation depends only on $A,B$, since it uses exactly one linear shear term per factor. Thus relaxing the inverse frame to arbitrary columns in $\ker A$ costs only the reciprocal frame probability. Relaxing before differencing would need a different justification. In the enlarged distribution $A_P,B_P$ are independent uniform and $B_J=Y-R A_P B_P$ with fixed right inverse $R$ and independent kernel component $Y$. On the selected increment blocks every matrix product $\delta A_i\delta B_j$ vanishes, including $i=j$ by the distinct small-mode sets. Consequently the compensation has degree at most one there. It cannot contribute to the next $2r$ differences. Conditioning on the spanning event once and restoring it in total variation avoids a loss per Fourier coefficient.
* **Signs, multiplicities and characteristic.** In the remaining term the two large shear indices match $A_i,B_i$ to $X_i$. The negative sign in the linearized formula interchanges the first-factor row of $X_i$ and the last small index of $B_i$. This would require $L_i\cap L_{i+1}\ne\varnothing$, excluded by construction. On the positive edges the third-mode supports force cyclic ordering. At distinct endpoints every cyclic ordering except the one starting at edge one requires an impossible internal index. For scalar frequencies the $r$ surviving rotations have the same trace, so the coefficient is $r$. Choosing exponents coprime to the characteristic matters.
* **Amplifying the bias exponent.** In the edge transpose the outer random matrix has $np$ rows and at most $hp$ columns, with $p=\lfloor n/(8r)\rfloor$. Its kernel projects to at most a constant number of dimensions in each $w$ block except at cost $q^{-K n^2}$ for arbitrary fixed $K$. For each $a$ one then projects the $p^2$ rows of the inner random matrix off at most $O_K(p)$ dimensions. Its columns number $O_h(n)$ and its remaining rows number $\Omega_r(n^2)$. The same random matrix occurs for different $a$, but the proof uses a union bound. The $c$ slices of the remaining free matrix occupy disjoint entries, so the resulting codimension is $O_{K,h,r}(n)$. The short dimension $d$ of the surviving trace cycle is of order $n/r$, the long one is $hd$. One may fix $h$ large enough for the Fourier sum and the $2^{3r}$ root, then take $n$ sufficiently large for this codimension loss. Both are constants for fixed powers.
* **Singular constraints.** In leading identity coordinates the only nonzero columns of $C$ have $b\le r_1,d\le r_3$. In computing the first-mode partial trace the third-mode row also lies among the first $r_3$. The internal first-mode indices lie among the first $r_1$, while the initial row still runs through all $n$. On this rectangle the two kernel constraints are exactly the block trace and sum of diagonal blocks of §4. Increments on consecutive disjoint index sets satisfy both constraints. This gives the rectangular output $D_j\pi$ used in the commutant bound. One conditions only on fixed lines being in the kernels. The $q^{2N}$ candidate pairs versus $2N-1$ conditions lose a factor $q$, absorbed by the exponential slack. Conditioning on the exact kernels without a separate argument would not justify that computation.
* **Time, target and scalars.** When $D_j$ have trivial joint kernel the common kernel of $D_j\pi$ is $\ker\pi$, so each commuting $P$ determines the quotient map. The rank bound then holds separately on each independent $D_j$. Marginal estimates for modes 1 and 3 suffice by the union bound. Normalize the first three mode maps, leaving the remaining scalar to the fourth. For singular pairs test the actual transported product, which is invariant under $\mathcal S$. A fixed tuple of output maps then determines the target product, ensuring no duplicates. When a linear comparison dimension differs from its source endomorphism dimension an invertible solution is impossible. This check prevents a degenerate target from forcing large scans. In the fallback minimize over the source frames **before** enumerating solutions, since a fixed frame after an adversarial presentation need not be random.

The remaining sections use the following consequence. For every fixed $B>0$, choose a fixed list of sufficiently many eligible powers. Except with probability $O_v(q^{-Bn})$, in every presentation the inverse branch passes both scalar centralizer tests or every nonzero rank-one kernel product passes both tests, and the $n^2$ large-mode slices have only scalar pair endomorphisms. This follows by taking extra slack in the two individual centralizer estimates above. I use this event as a probability bound only.

## 2. Random forms on the space of kernel products

Let $c$ denote cut corank. For this section $1\le c\le 2v$ is fixed. Write $\mathcal K=K_L\otimes K_R$, with $K_L,K_R$ the left and right kernel spaces of covectors. Set $d=c^2$. On $\mathcal K$ define homogeneous polynomials
$$
                   f_j(P)=\operatorname{tr}(C(P)^j).
$$
Use the **formal coefficients**, including over small fields. Identify $\mathcal K$ with $k^d$ using ordered bases on both sides.

**Lemma.** Given corank $c$ and independent uniformly ordered bases of the two kernels, take the formal coefficients of $f_j$ for any fixed finite list of distinct $j\ge2$ prime to the characteristic. For any event of probability $\delta$ on independent uniform forms the corresponding probability is at most $4\delta+q^{-\Omega(n^2)}$. This latter inequality is what we use.

For clarity, the variation bound itself will be shown in the model imposing inclusion of the fixed kernels, with no rank test. For the exact corank law, first choose independent uniform $c$-frames $L_i,R_j$ on the two sides and impose just the $2cN-c^2$ linear constraints of kernel inclusion. In adapted coordinates the free part is a uniform $(N-c)$-square matrix. Its probability of invertibility is at least $1/4$. Imposing that event gives the desired exact law by symmetry and constant frame counts.

Fix $s=\lfloor n/(3c)\rfloor$. For the leading $s$ small indices, all $cs$ row covectors of the $L_i$ are normally independent in $k^m$, and likewise for the $R_j$. We need a stronger estimate than the $q^{-\Omega(n)}$ error from this observation. Instead scan one group of $c$ rows at each small index and greedily select indices whose $c$ rows add $c$ dimensions, until $s$ indices have been selected or all $n$ have been scanned. Before success a rejected index has conditional probability at most $q^{cs-m}$ by testing nonzero combinations of its $c$ rows modulo the previous span. Use independent unconditioned random matrices for this estimate and condition on the two frame events at cost at most 16. Fewer than $s$ successes require at least $n-s$ rejections, with probability at most $2^n q^{(cs-m)(n-s)}$ on either side before conditioning. Thus outside $q^{-\Omega(nm)}$ we can permute the two small bases to use the chosen $s$ positions first, and change large bases so the selected rows are distinct coordinate covectors indexed by $(i,b)$ on the left and $(j,d')$ on the right.

Test a nonzero Fourier frequency on the formal coefficients. Choose its highest supported degree $r$ and a monomial with nonzero weight. Assign its $r$ variable occurrences $P_{i_\ell j_\ell}$ to successive edges of a cycle. In each small coordinate set choose $r$ disjoint sets $S_\ell$ and $W_\ell$ of size $u=\lfloor s/r\rfloor$ inside the selected indices. Indices are cyclic. Difference in $r$ independent subspaces of tensor entries supported at
$$
            (a,(i_\ell,b),\,e,(j_\ell,d')),
 \qquad a\in S_\ell,\ b\in S_{\ell+1},\
             e\in W_\ell,\ d'\in W_{\ell+1}.
$$
These entries do not occur in any kernel equation. For the left equation the row $a$ is selected and its paired column must use that same index, and similarly for $e$ on the right. In the increments of $C(P)$ all nonzero rows have both indices selected. Thus only columns with selected indices can occur in the differenced trace. On that restricted rectangle each increment is exactly the indicated variable times a uniform edge matrix of size $u^2$ from one set pair to the next. Off-rectangle columns have no effect. The only contributions are the $r$ cyclic rotations, giving $r$ times the selected weight times the trace of a product of independent uniform $u^2$-square matrices. Repeated variable occurrences introduce no extra permutations because the supports force cyclic order. By the trace bound of the comparison argument §2 and $r$ differences this frequency has bias $q^{-\Omega(n^4)}$. The coefficient count is bounded in $n$, so Fourier inversion suffices. This proves the lemma with the exact-rank conditioning factor specified above.

## 3. A basis intrinsic to these forms

**Lemma.** For every fixed $d,M$ one can choose boundedly many distinct degrees $\ge2$ prime to the characteristic and a deterministic equivariant test on homogeneous forms of these degrees on a $d$-space $W$. It outputs an ordered basis of $W$ or declines. For independent uniform forms the decline probability is $O_{d,M}(q^{-M})$. The bit time is polynomial in $\log q$ at fixed $d,M$.

Here is one trial. For $d>1$ choose $d$ distinct degrees $r_i$ and set $D=\sum_i(r_i-1)$ with $D-1$ eligible and distinct from all $r_i$. Write $S^j$ for homogeneous polynomials on $W$ of degree $j$, zero for negative $j$. Require the quotient
$$
          S^D\bigg/\sum_i f_{r_i} S^{D-r_i}
$$
to have dimension one. For a nonzero linear functional $\lambda$ annihilating the denominator require the map
$$
          S^{D-1}\to W,\quad G\mapsto
               [\,x\mapsto\lambda(xG)\,]\qquad(x\in W^*)
$$
to be onto. These requirements hold except with probability $O_d(1/q)$ with constants allowed to depend on the chosen degrees.

To see this, specialize to $f_{r_i}=X_i^{r_i}$ in coordinates. The only surviving monomial is $\prod X_i^{r_i-1}$, and dividing by each $X_i$ gives surjectivity. The rank of the map into $S^D$ cannot exceed this specialized rank at any choice of forms. Indeed the map from $\bigoplus_i S^{D-r_i}$ to $S^D$ kills the image of the relations $f_{r_i}e_j-f_{r_j}e_i$ times $S^{D-r_i-r_j}$. At the indicated monomial specialization these relations span the kernel. For each output monomial the preimages coming from single monomials in the various summands differ pairwise by those relations. Therefore over the rational function field of generic coefficients both consecutive matrices have ranks at least their specialized ranks, and the zero composition forces equality. Larger minors vanish identically. For the second requirement take the functional by signed maximal minors of columns independent at the specialization. Its surjectivity minor and the first rank minor are nonzero polynomials at that specialization. The elementary polynomial zero bound proves the assertion in every characteristic.

Take $G=f_{D-1}$, an independent uniform form. It yields a uniform vector up to an unknown common rescaling from the choice of $\lambda$. Repeat this construction $d$ times with disjoint degrees and require independence of the resulting lines, which fails with probability $O_d(1/q)$ conditional on the rank tests. For $d=1$ use the whole space as a single line. Choose two further coprime eligible degrees $a,b$. Require $f_a,f_b$ nonzero on all the lines, losing $O_d(1/q)$ since evaluation on any nonzero vector is onto. For integers $u,w$ with $au+bw=1$, normalize each representative $y$ to
$$
                y/(f_a(y)^u f_b(y)^w).
$$
This removes the rescaling exactly. Repeat independent trials $M$ times using disjoint degrees and use the first success. The choices are bounded uniformly in the characteristic. For each fixed prime choose the $r_i$ in a short cluster of large integers congruent to one modulo that prime, so that $D-1>\max r_i$ and $D-1$ is prime to it. Coprime pairs of large eligible degrees exist, for instance odd integers two apart in characteristic two and consecutive integers starting at one modulo an odd prime. To bound sizes uniformly first choose an integer list ignoring the characteristic, then choose alternatives only for the finitely many primes dividing a degree on the list. All tests, successful trial numbers and output bases commute with linear transport.

## 4. Comparison and canonization algorithms

Discard any trial producing a zero vector before normalization. Use the test of §3 when $1\le c\le2v$, with $M>8v^2+10$. If successful use the ordered kernel basis $P_i$ produced there. On each small mode take as ordered operators **all coefficients** of the partial traces of the chosen powers of $C(\sum x_i P_i)$, in the formal variables $x_i$. Use the powers for the centralizer estimate in §1. Each matrix at an individual kernel product is a linear combination of those coefficient matrices, so a scalar centralizer at one product implies a scalar centralizer for this whole family. Their number and degrees are bounded in terms of $v$. Direct formal multiplication is polynomial cost. This branch needs no search through kernel products.

If the basis test declines or $c>2v$, take the family of all nonzero rank-one kernel products as separate markings and the original small operators at each. There are at most $2q^{2c-1}$ markings by projective enumeration with one net scalar. When $c=0$ use the inverse branch, a single unmarked choice. Check the large-mode scalar pair test and require the two small centralizers to be scalar. For the multiple markings one may check all of them and require all to pass. All branch and pass criteria are invariant.

For **comparison**, require matching branches and coranks. For multiple markings compare one source marking against every target marking, checking the transported product on output. For each match use the comparison argument §6, recovering the two small maps up to scalars by simultaneous intertwining and comparing the resulting ordered large tuple. One normalized solution per scalar coset suffices. If a source centralizer or pair test fails, use the fallback below.

For **canonization**, for every marking in the family, or the one intrinsic choice, canonize each small operator tuple under simultaneous conjugation. Solve the linear intertwining systems to those outputs, normalizing a generator of each line. These are invertible because the tuple outputs are orbit representatives. Apply the two changes to $T$, then canonize the ordered $n^2$ slices on the large modes under left-right equivalence. Again solve the linear equations to the canonical output using the scalar pair property. The resulting large tuple is an actual tensor in the original four-mode orbit. Its value for a transported choice agrees on isomorphic inputs. Indeed the two small-mode identifications can differ only by scalars after transport, and these scalars are absorbed into the left-right action. Take the least resulting tensor in fixed encoding order, retaining realizing maps. This uses the two matrix-tuple routines stated in the introduction.

**Kernel costs.** At $1\le c\le 2v$, conditional failure of the kernel basis has probability $O_v(q^{-M})$ by §§2–3. The $v$th moment of the marking count contribution there is bounded since $(2c-1)v<M$. For $c>2v$ use
$$
      \sum_{c>2v}4q^{-c^2} (2q^{2c-1})^v=O_v(1).
$$
These estimates are invariant under all presentations. The maximum over targets on the comparison side costs no extra factor since the target is rejected if its branch or corank differs.

**Fallback.** Choose an integer $a$ with $a^2>16v$. Minimize the pair endomorphism dimension over all ordered independent $a$-frames in each small dual mode, using the resulting $a^2$ large slices. Write $H_1$ for a minimizing space and $H_2$ for the small pair endomorphism space using every large index pair. Their sizes are invariant. For comparison use one minimizing frame pair and enumerate its target images as in §1 of the comparison argument. For canonization enumerate **all** minimizing frame pairs. For each, canonize that ordered large tuple under left-right equivalence and enumerate the invertible solutions of the intertwining equations to that canonical tuple. Apply each to the large modes and canonize the resulting ordered small tuple under left-right equivalence. A realizing map for this last step is obtained by enumerating the solutions to its canonical tuple. Keep the least full tensor so obtained and realizing maps. Transport bijects the frame pairs and the large identifications, and the final small tuple canonization absorbs the remaining small changes. This proves exactness.

For either algorithm the fallback costs at most
$$
        q^{2an}|H_1||H_2|\,\operatorname{poly}_v(N,\log q)
$$
in work with unit-cost matrix-tuple calls. The $4v$th moments of the two sizes are $O_v(q^{8v})$ by the elementary endomorphism count, using the original first coordinate frames as an upper bound on the minimum. For the fallback event $\mathcal B$ of §1 use $B>4av+10$. Hölder bounds the contribution to the $v$th moment, apart from polynomial factors, by
$$
     q^{2anv}(\mathbb E|H_1|^{4v}\mathbb E|H_2|^{4v})^{1/4}
                   \Pr(\mathcal B)^{1/2}=O_v(1).
$$
The matrix-tuple routines have expected polynomial cost uniformly on each input. Restart from scratch after twice a polynomial upper bound on that expectation, using fresh coins. The number of attempts has geometric upper tails and thus all fixed moments bounded. The triangle inequality for the $v$th norm bounds a run with at most $s$ calls by $s$ times a polynomial in that norm, since the same estimate holds conditionally on previous calls. This validates the asserted conditional moment bound for Las Vegas canonization. Correctness and uniqueness of the tensor output are unconditional.

## 5. Keeping the individual factors after grouping

The comparison proof filters grouped maps by testing for a product decomposition. Canonization requires an additional construction because a grouped canonical output may lie outside the finer orbit.

Compute the grouped canonical tensor $H$. Enumerate all grouped maps $h:T\to H$ modulo scalar tuples using our uniform comparison algorithm. For each such map and each block $U=\bigotimes_i V_i$, form the ordered collection of matrix spaces
$$
     A_i=h_U( I\otimes\cdots\otimes\operatorname{End}(V_i)
                  \otimes\cdots\otimes I )h_U^{-1}
           \ \subseteq\operatorname{End}(U).
$$
For each $A_i$ take its ordered reduced echelon basis $B_{ij}$ in the fixed coordinates of $H$. Pull these matrices back by $h_U$ to get an ordered basis $D_{ij}$ of $\operatorname{End}(V_i)$ in the indicated factor. Canonize $D_{ij}$ under simultaneous conjugation to $D'_{ij}$. Its canonical tuple depends only on $A_i$. Indeed any two identifications of that full matrix algebra with $\operatorname{End}(V_i)$ differ by an inner automorphism, as is seen by taking images of matrix units and applying the first column of these images to a nonzero vector in the first diagonal image.

Find the unique up to scalar matrix $W_U$ satisfying
$$
            B_{ij} W_U=W_U (I\otimes\cdots\otimes D'_{ij}
                                       \otimes\cdots\otimes I)
$$
for all $i,j$ in the block. An invertible solution exists by composing $h_U$ with the product of the inverse factor conjugators. Uniqueness follows because these local matrix units generate the full algebra on $U$. Normalize the first nonzero entry. Take $(\bigotimes_U W_U^{-1})H$ as the candidate, where the outer product is over blocks. It lies in the finer orbit since $W_U^{-1}h_U$ is a product of factor changes up to scalar. These changes are recovered by splitting the reshaped simple tensor of matrix entries, absorbing any residual scalar in the first factor.

Isomorphisms in the finer group biject the grouped transporter cosets to $H$ by precomposition, preserving the $A_i$ exactly. The candidates are consequently invariant as a set, and the least solves the original canonization problem. The operations after each transporter are polynomial apart from the matrix-tuple routines already counted. In the Grassmannian case use an arbitrary ordered basis as a tensor, canonize it, and take its span. Conditioning on injectivity costs at most four, and the maximum over presentations absorbs the arbitrary basis.

## 6. Matrix-tuple dependency and deterministic specialization

The canonization argument imports the algorithms of [Qiao and Sun, Theorem 1.1 and Corollary 1.2](https://arxiv.org/pdf/2409.12457#page=4). I have not independently audited that full paper. Their stated result is Las Vegas. For fixed characteristic one can implement the two randomized primitives in their presentation, namely polynomial root finding and the [matrix algebra structure routine, Theorem 3.4](https://arxiv.org/pdf/2409.12457#page=15), deterministically. This specialization relies on their reduction to those routines. The comparison algorithm in this note uses neither.

Here are details, following the earlier project note *Deterministic composition series in fixed characteristic*. With $p=\operatorname{char}k$ fixed, factor square-free polynomials in any explicit finite extension using prime-field linear algebra on the $p$th-power fixed space of the quotient ring. This space is one copy of $\mathbb F_p$ per factor. A nonscalar fixed element separates factors by gcds after subtracting every prime-field scalar. Use derivatives and inverse Frobenius for repeated factors. In particular all roots can be returned in a specified ordering.

For the structure routine on an algebra with an ordered basis work in its abstract multiplication table. If necessary adjoin a formal unit to compute the radical and restrict back. In the faithful regular representation use ideals $I_0=A$ and
$$
 I_{j+1}=\{x\in I_j: \lambda_j(xy)=0\text{ for all }y\in A\},
 \quad
 \lambda_j(z)=\left([t^{p^j}]\det(I+t L_z)\right)^{1/p^j}.
$$
Here $L_z$ denotes left multiplication. To verify linearity and correctness, factor the determinant along a composition series. Every simple type occurs with positive multiplicity in the regular module since every simple is a quotient. If the multiplicities are $m_i$, then $I_j$ kills precisely the factors with $v_p(m_i)<j$ in the semisimple quotient, starting at $j=0$. On this ideal the indicated coefficient after inverse Frobenius is the sum of ordinary ground traces of $z$ on types with $v_p(m_i)=j$, weighted by $m_i/p^j$. Indeed the first possible nonconstant term from each type occurs at degree at least $p^j$. The trace pairing is nondegenerate on each full matrix factor over a finite extension by separability. Thus the tests defining $I_{j+1}$ are linear and give the induction. Once $p^j>\dim A$ the ideal is the radical. A nonzero radical can be returned immediately.

In a semisimple algebra the center is a product of finite fields. Prime-field fixed elements of its Frobenius separate the factors by linear algebra and idempotent splitting. In the simple case take the center $K$ in its ordered echelon coordinates. To realize $A$ over $K$ take a minimal left ideal by the splitting procedure below. In each left ideal $V$, the algebra of $A$-module endomorphisms is a full matrix algebra over $K$ by semisimplicity and the finite division ring theorem. If it is $K$, $V$ is simple. Otherwise a nonzero singular endomorphism has a smaller nonzero image, on which to recurse. The action on the resulting simple module in a $K$-basis gives the required isomorphism. All tie breaks use the original ordered multiplication table, which is identical on conjugate ordered bases. In particular the center has the same explicit field model in those calls.

To split a full matrix algebra $E$ over a finite field $K$ given in coordinates, take any noncentral element. A proper nonconstant factor of its minimal polynomial evaluated there gives a nonzero zero divisor. If irreducible, the element generates a field $L/K$ of degree $b>1$ and its centralizer is a full matrix algebra over $L$ by restriction of scalars on the abstract column module. Recurse there if it is larger than $L$. Otherwise $E$ is abstractly $\operatorname{End}_K(L)$ with $L$ acting by multiplication. For $Q=|K|$ solve $y\ell=\ell^Q y$ on a basis of $L$ for nonzero $y$. In the abstract model $y$ acts by $z\mapsto c z^Q$, so $a=y^b$ is a nonzero scalar, the norm of $c$. Find $u\in L$ of norm $a$. Then $y-u$ is nonzero and singular, since $u/c$ has norm one and hence is a $(Q-1)$st power in $L^\times$.

For that norm computation split $a$ into primary parts at primes $\ell\mid b$ and a residual part by Chinese remainder powers on $Q-1$. Only $b$ needs trial factoring. On the residual part invert the $b$th power in $K$. For each primary part $a_\ell$, write $(Q^b-1)/(Q-1)=\ell^t h$ with $\ell\nmid h$. Extract $t$ successive $\ell$th roots in $L$ starting at $a_\ell^{h^{-1}\bmod\ell^{v_\ell(Q-1)}}$. Cyclicity of $L^\times$ ensures each step succeeds since each step increases the order by at most a factor $\ell$. The result has norm $a_\ell$. Multiply the separate preimages.

Dimensions in these splits decrease and the finite extensions have polynomial coordinate length. The only polynomial degrees in the extractions are bounded by module dimensions. This gives deterministic polynomial primitives at fixed characteristic, including field extensions of growing degree. I make no claim of deterministic polynomial bit cost for canonization in unrestricted characteristic without a stronger matrix-tuple routine.

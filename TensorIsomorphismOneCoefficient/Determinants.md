# Determinant membership from special-linear stabilizer orders

Given an ordinary transporter, special-linear equivalence reduces in deterministic polynomial time to **two nonadaptive exact special-linear stabilizer orders of the same format** over **every finite field, in every rectangular format**. No generators of the input stabilizer are needed. To handle noncyclic determinant quotients we add a tensor with prescribed determinant image.

With the prime factorization of $q-1$, two estimates of special-linear stabilizer orders suffice, even with a common unknown scale factor and error in either direction strictly below a factor of $2^{1/4}$. Alternatively, only parities of prime valuations of special-linear orders are needed. The factorization can itself be supplied unambiguously. These are conditional reductions. An ordinary transporter is an input to the test.

## 1. The information needed

Let $K=\mathbb F_q$, $m=q-1$, and use the product $G$ of the three general linear groups in dimensions $n=(n_1,n_2,n_3)$, with the covariant action and ordered modes. Put $H=\ker\Delta$, with $\Delta$ the tuple of determinants. Write $a(T),b(T)$ for the two stabilizer orders in $G,H$ and $D_T$ for the determinant image of the ordinary stabilizer. For $gT=T'$,

$$
T\cong_H T'\quad\Longleftrightarrow\quad x=\Delta g\in D_T,\qquad |D_T|=a(T)/b(T).
$$

Indeed all transporters are $g\operatorname{Aut}_G(T)$. Conjugating stabilizers gives identical determinant images and isomorphic special-linear stabilizers on any ordinary orbit. If a two-input construction on $(T,T')$ gives an output ordinarily equivalent to its output on $(T,T)$ whenever $T'\cong_G T$, comparing those special-linear orders cannot distinguish special-linear subclasses. This applies to fixed weighted direct sums with fixed padding. The auxiliary tensors below instead depend on $\Delta g$. If some $n_i>1$, transvections in that mode also show there is no nonzero tensor in the original space fixed by all of $H$.

### Scalar quotient

The product-one scalar triples form the kernel $Z$, by testing pure tensors. Let $S_n=\Delta Z$, $d_i=\gcd(m,n_i)$ and $L=\operatorname{lcm}_i d_i$. Then

$$
\Gamma=(K^\times)^3/S_n\simeq C_{s_1}\times C_{s_2}\times C_m,\qquad
s_1=\gcd_i d_i,\qquad s_2=\operatorname{lcm}_{i<j}\gcd(d_i,d_j).
$$

In fact $S_n$ is the image of the monomial map with exponent matrix

$$
M=\begin{pmatrix}n_1&0\\0&n_2\\-n_3&-n_3\end{pmatrix}.
$$

Take integral Smith form $PMQ$ with unimodular multipliers. The two nonzero invariant factors before reduction modulo $m$ are the gcd of the $n_i$ and the gcd of their pairwise products divided by the first gcd, by the minors. At each prime their valuations are the smallest and middle of the three valuations. Taking gcds with $m$ gives $s_1,s_2$. Thus $|S_n|=m^2/(s_1s_2)$ and $|Z\cap H|=s_1s_2=d_1d_2d_3/L$. Quotient coordinates of $x$ are explicitly the components of $P(x)$ raised respectively to the powers $m/s_1,m/s_2,1$, in $\mu_{s_1}\times\mu_{s_2}\times K^\times$. Here integer matrices act by monomials. No generator of $K^\times$ is needed. See [Kannan and Bachem](https://doi.org/10.1137/0208040) for polynomial-time Smith reduction with multipliers.

Equivalently choose $e_i(n_i/d_i)\equiv1\bmod(m/d_i)$. Membership in $S_n$ amounts to

$$
x_i^{m/d_i}=1\quad(1\le i\le3),\qquad \prod_i x_i^{e_i L/d_i}=1.
$$

The first conditions give roots $y_i^{n_i}=x_i$, and the last asserts $(\prod_i y_i)^L=1$. The product of the root ambiguity groups $\mu_{d_i}$ is exactly $\mu_L$, so the product can then be made one.

Put $r=a(T)s_1s_2/(b(T)m^2)$. If $s_2=1$, the subgroup $D_T/S_n$ in the cyclic quotient is determined by its order $r$, giving the test $x^r\in S_n$. This does not make the two equivalence relations identical. Already for format $(1,1,1)$ over $q>2$ the special-linear group is trivial while all nonzero entries are ordinarily equivalent.

The power test still works if $\gcd(s_2,r)=1$ or $\gcd(s_2,|\Gamma|/r)=1$. In the former case every primary part on a prime dividing $s_2$ intersects $D_T/S_n$ trivially, and in the latter case every such part is contained in it. On all remaining primes the ambient group is cyclic. Thus the $r$-torsion of $\Gamma$ equals $D_T/S_n$ in either case.

### Stronger separation for ordinary equivalence

For concise indecomposables $A,B$ of the same format and $k\ge2$ compare the product $b(A^{\oplus 2k})b(B^{\oplus 2k})$ to $b(A^{\oplus k}\oplus B^{\oplus k})^2$. The ratio is one when $A,B$ are ordinarily equivalent. Otherwise it is exactly

$$
\binom{2k}{k}^{2}
\frac{|D_A^+D_B^+|^2}{|D_A^+|\,|D_B^+|}\ \ge\ \binom{2k}{k}^{2},
\qquad D_X^+=\langle D_X,((-1)^{n_i})_i\rangle .
$$

By [centroid decomposition](../IsomorphismOrdersAndOrbitCharacters/Tensor.md) ordinary automorphisms permute the embedded indecomposables, with arbitrary internal isomorphisms. This proves both the factorial terms and the determinant images, since a transposition contributes the indicated signs. A mixed output block expanded directly could receive contributions from several source blocks. The centroid argument justifies the permutation assertion. Thus $k=2$ suffices over every field, with a factor at least $36$.

## 2. Auxiliary tensors with a prescribed determinant direction

For $v\in\mathbb Z^3$ write $E_v=\{(z^{v_1},z^{v_2},z^{v_3}):z\in K^\times\}$.

**Construction theorem.** There is a deterministic polynomial-time construction, in the dimensions and $\log q$, of concise absolutely indecomposable tensors $R_v$ of common format $A n=(A n_1,A n_2,A n_3)$ with $A>1$, satisfying

$$
D_{R_v}=S_{An} E_v,\qquad a(R_v)=m^3 q^\kappa .
$$

The integer $\kappa$ is independent of $v$. Only residues of $v$ modulo $m$ are needed.

### Dimensions, weights and labels

Put $h=\lceil\log_2 q\rceil$, $N=n_1+n_2+n_3$, and take $A=10^6(N+h+1)^2$. Set

$$
p=A/2,\qquad u=A n_1-p,\qquad w=A n_2-p,\qquad k=A n_3-p.
$$

The first two spaces have $p$ old coordinates apiece, with $u$ extra rows and $w$ extra columns. The third-mode slices consist of $p$ old diagonal units $E_{ii}$ and $k$ further matrices, one per label. Write

$$
\mathcal P=\{0,1,2,4,\ldots,2^{h-1}\},\qquad
\mathcal W=\{x+y:x,y\in\mathcal P\}
$$

as sets of integers, using exactly the powers $2^0,\ldots,2^{h-1}$. Use one primary label per element of $\mathcal W$, of that weight. Add $h$ secondary labels of weights either $0$ or $2^j$, one for each $0\le j<h$, and $b=k-|\mathcal W|-h$ spare labels of weight zero. In particular $b\ge k/2$. Number the spare labels $1,\ldots,b$ separately.

Divide the extra rows into groups of at most $b$ rows in order and do the same for extra columns. For each row group reserve three distinct old indices called column slots, and for each column group three other old indices called row slots. All remaining old indices are central, numbered $1,\ldots,c$. There are at most $3(8N+2)$ slots since $b\ge A/4$. Each old index $i$ has row weight $r_i$ and column weight $t_i$ in $\mathcal P$. Slot weights and extra row and column weights are zero.

The following rules put entries one in the labeled matrices. Every unmentioned entry is zero. Labels have disjoint supports and no old diagonal entries.

### The central square

Use all edges $i\to j$ with $1\le i<j\le c$, plus $3\to1$ and $c\to c-2$. The edge $(i,j)$ carries a label of weight $r_i+t_j$. Use the primary label of that weight except for the reservations below.

1. The first and last three central vertices have both weights zero. All reserved edges lie away from these vertices. For every primary label reserve two forward edges of that weight, one in an early interval and one in a disjoint later interval. Give their source row and target column weights a chosen decomposition of the label weight in $\mathcal P+\mathcal P$. Make all these endpoints distinct. Also provide a forward primary edge from row weight $z$ to column weight $z$ on fresh vertices for every positive $z\in\mathcal P$.
2. For each spare label give it two forward edges with zero endpoints, again in separated intervals. Use two disjoint pairs of successive intervals of $\lceil\sqrt b\rceil$ vertices each, assigning distinct ordered pairs in each of the two rectangular arrays. For each secondary label prepare two separated forward edges of weight zero and two of weight $2^j$, on fresh vertices. For the latter assign source row weight $2^j$ and target column weight zero. Only the two edges of the selected weight get that secondary label. The others retain their primary labels.
3. Choose the secondary bits so that the sum of all $k$ label weights is $-v_1-v_2-v_3$ modulo $m$. Then use $h$ additional fresh vertices with independently chosen binary row and column weights to ensure $\sum_i r_i\equiv v_1$ and $\sum_i t_i\equiv v_2\bmod m$. All weights left unspecified are zero.

Fewer than $20(h+2)^2+4\lceil\sqrt k\rceil+20$ central vertices suffice for these reservations, below $p-3(8N+2)$ by $k\le AN$ and the choice of $A$. Intervals can be allocated in separate consecutive blocks by type, leaving the two end triples untouched. Every label has two edges $(i,j),(i',j')$ in the central square with $i<j<i'<j'$ and no edge $i'\to j$.

### Slots and extra coordinates

For each column slot add edges from that slot to a nonempty initial segment of the central vertices, using distinct lengths among column slots. For each row slot do the transpose, with distinct lengths among row slots. For the third column slot of each triple also add the edge from central vertex $1$ to that slot. For the third row slot also add the edge from that slot to vertex $1$. Use primary labels given by the sums of weights on all these edges.

For the $j$-th extra row in a group place a one in each of its three column slots in spare matrix $j$. For the $j$-th extra column in a group place a one in each of its three row slots in spare matrix $j$. This finishes the entries. In particular the extra-by-extra block is zero.

### Stabilizer proof

The only rank-one lines in the slice space are the old diagonal units. A nonzero coefficient on a labeled matrix gives a nonzero two-by-two minor on its two reserved central edges, since the reverse cross-entry is forced zero independently of diagonal additions. This also proves independence of the slices. All old coordinates occur in diagonal units and the extra coordinates occur individually in their slot columns or rows modulo the old spaces. Thus the tensor is concise.

A stabilizer acts on the slices by $M\mapsto U M V^{\mathsf T}$, with the third transformation determined by inverse transpose on the slice space. The two old spaces are preserved and the old actions are monomial with the same permutation. Modulo old rows, the column positions having some nonzero entry in some slice are exactly the column slots. This remains true after any stabilizer action since the extra-by-extra block vanishes and the action on old columns is monomial. The analogous statement recovers the row slots. Hence the central set is preserved.

No shear from an extra coordinate can contribute in the central square, since the other endpoint of every extra entry is a slot. The central permutation therefore preserves the directed support off the diagonal. It is trivial. The forward tournament has distinct outdegrees, and the two added edges create only two ties, between $2,3$ and between $c-1,c$. In each pair only one vertex lies on a bidirectional edge. The column-slot to central entries and central to row-slot entries are likewise unaffected by shears, which can contribute only in a column slot or a row slot. Their distinct segment lengths fix every slot.

Write the old scalings as $\alpha_i,\beta_i$. The central edges show that each labeled matrix maps to a multiple of itself modulo old diagonal units, with multiplier $\lambda_j$ for label $j$. Indeed the central restrictions have disjoint nonempty off-diagonal supports. Every central edge satisfies $\alpha_i\beta_l=\lambda_j$ for its label $j$. Put $\alpha=\alpha_1,\ \beta=\beta_c$. The edge $(1,c)$ gives primary weight-zero multiplier $\alpha\beta$. Edges from vertex $1$ and into vertex $c$ are all primary. Together with the two back edges they give

$$
\alpha_i=\alpha z_{r_i},\qquad \beta_i=\beta z_{t_i}
$$

on central vertices, where $z_s$ is the primary weight-$s$ multiplier divided by $\alpha\beta$ for $s\in\mathcal P$, and $z_0=1$. The reserved doubling edges give $z_{2s}=z_s^2$ whenever $s,2s\in\mathcal P$. Thus with $z=z_1$ the central scalings are $\alpha z^{r_i},\beta z^{t_i}$, and every label of weight $s$ has multiplier $\alpha\beta z^s$ from its reserved edges.

The primary matrices have no extra entries. Hence the segment edges force the row scalings of column slots to be $\alpha$ and the column scalings of row slots to be $\beta$. The additional primary edge of each third slot forces its other scaling as well. Considering an extra row modulo old rows in its third slot and its designated spare label now forces the quotient action on that row to be multiplication by $\alpha$. There is just one extra row there for that label. The first two slots then have their remaining scalings forced to be $\beta$. The transposed argument gives multiplication by $\beta$ on the extra column quotient and fixes all remaining row scalings.

Conversely these diagonal maps work for every $\alpha,\beta,z\ne0$. They are distinct by the zero and unit weights. After division by one such map both transformations are identity with possible shears from extra to old coordinates. The requirement that each labeled slice change only by an old diagonal matrix is a homogeneous linear system on the shears. There is no quadratic term because the extra-by-extra block is zero. Only the slot incidences of extra entries occur in the system, independent of $v$. Writing $\kappa$ for its nullity proves the stated order.

The determinant of the third matrix is inverse to the product of all diagonal-slice and labeled multipliers. Thus the three determinants are

$$
\left(\alpha^{A n_1} z^{v_1},\ \beta^{A n_2} z^{v_2},\
(\alpha\beta)^{-A n_3} z^{v_3}\right)
$$

over $K$, by the weight totals. Finally the stabilizer description before reduction of exponents holds over the algebraic closure. If the second transformation is identity then $\beta=z=1$ and the first has only one eigenvalue. A nontrivial direct sum would permit independent scaling on one block in the first mode, compensated in the third with second mode fixed. This gives two distinct eigenvalues, a contradiction. The construction theorem follows.

## 3. Reading a determinant coset from orders

The essential identity is

$$
\frac{b(T\oplus R_0)}{b(T\oplus R_v)}
=[D_TE_v:D_T].
\tag{1}
$$

Indeed the two ordinary stabilizer orders agree. To see this even for a nonconcise $T$, restrict to its supports of dimensions $t_i$. The auxiliary block is an indecomposable too large to be exchanged with a block of that core. Hence the ordinary core stabilizer of the sum is a direct product. Complementary triangular blocks in each mode multiply its order by $q^{(t_i+A n_i)(n_i-t_i)}|\mathrm{GL}_{n_i-t_i}(K)|$, independent of $v$. They permit arbitrary determinant in every mode with nonzero complement, just as for $T$. The resulting determinant image is $D_T S_{An} E_v=D_TE_v$, because $S_{An}\le S_n\le D_T$. Dividing ordinary orders by image sizes proves (1).

### Representing a cyclic subgroup without a large logarithm

We show how to choose $v$ whose image $E_v S_n/S_n$ in $\Gamma$ is precisely the subgroup generated by the class of $x=\Delta g$. For now take the prime factorization of $m$ as given. More generally we may specify a subset of the primes and obtain only the corresponding primary components. Use the three quotient coordinates of Section 1 with $s_3=m$.

For a prime $\ell\mid m$ project each coordinate onto its $\ell$-part by the Chinese remainder exponent that is one modulo the full $\ell$-power in $m$ and zero modulo the coprime part. Write these three units as $y_i$ with orders $\ell^{b_i}$, computed by repeated $\ell$-powering. Let $b_*=\max_i b_i$ and choose a coordinate $\gamma$ of maximum order, preferring the third in a tie. Skip the prime if $b_*=0$. For nontrivial coordinates write

$$
y_i=(\gamma^{\ell^{b_*-b_i}})^{f_i}.
$$

This is possible by cyclicity. Set $f_i=1$ for the chosen coordinate. For every other coordinate the search uses at most $s_2$ powers. Indeed even if the third coordinate is not chosen, its order is then bounded by the order of a chosen first or second coordinate. The integer $s_2$ is bounded by the product of the input dimensions. No large-order search occurs.

Set $w_i(\ell)=(s_i/\ell^{b_i})f_i$ on nontrivial coordinates and zero elsewhere. As $z$ varies in $K^\times$, the triple of powers

$$
\left(z^{(m/s_i)w_i(\ell)}\right)_i
$$

ranges over exactly the cyclic subgroup generated by $(y_i)_i$. Indeed $z^{m/\ell^{b_*}}$ ranges over all powers of $\gamma$. Sum the vectors $w(\ell)$ over the desired primes. The power map for this sum has image equal to the product of the individual images, since the primary components of the input unit vary independently. Take $v=P^{-1}\sum_\ell w(\ell)$ modulo $m$ to undo the Smith output transformation. This proves the representation claim.

### Exact, approximate and residue reductions

With all primes included, (1) is exactly the order of $xD_T$ in $(K^\times)^3/D_T$. In particular it is one for special-linear positives and at least two for negatives. The two queries have the same format. For estimates with a common unknown positive normalization and multiplicative error at most $\rho<\sqrt2$ **in one direction**, the ratio on positives is at most $\rho$, and on negatives at least $2/\rho$. For errors in either direction within factor $\rho$, replace those bounds by $\rho^2,2/\rho^2$, so a sufficient bound is $\rho<2^{1/4}$. Comparing with $\sqrt2$ can be done by squaring. Equivalently, arbitrary individual biases are allowed if their base-two logarithms differ by strictly less than $1/2$.

**Two exact queries with no factorization supplied.** Strip from $m$ all prime powers supported on $s_2$ to obtain $m=m_0m_1$ with $\gcd(m_1,s_2)=1$, using trial division of the small $s_2$ and repeated division of $m$. In Smith coordinates take the sum of $w(\ell)$ for $\ell\mid m_0$ as above, then add $(0,0,m_0)$ before applying $P^{-1}$. The additional term generates the **entire** primary part of $\Gamma$ supported on $m_1$, since the first two invariant factors divide $m_0$ and $z^{m_0}$ ranges over $\mu_{m_1}$. Independence of the coprime parts of $z$ gives the direct product of this whole subgroup and the prescribed cyclic subgroup on $m_0$.

Obtain the integer $I$ from (1). Its part $I_0$ supported on $m_0$ is exactly the order of the projected class of $x$ modulo the projected determinant group on these primes. Its remaining part $I_1=I/I_0$ is the **index** of the projected determinant group in the cyclic group of order $m_1$. To separate the parts just divide out the already known primes of $m_0$. The membership criterion is therefore

$$
I_0=1,\qquad x^{m_0(m_1/I_1)}\in S_n .
$$

Indeed the power kills all components supported on $m_0$ and tests membership in the unique subgroup of order $m_1/I_1$ on the rest. The coprime multiplier $m_0$ there does not affect the test. This proves the two-query deterministic reduction. For $m=1$ membership is automatic.

**Residues.** Given the primes of $m$, form the auxiliary tensors separately for the projected $\ell$-component of $x$ and all its successive $\ell$-powers up to the identity. If the projected coset has order $\ell^j$ modulo $D_T$, the successive ratios in (1) are $\ell^j,\ell^{\max(j-1,0)},\ldots,1$. The common numerator cancels in consecutive comparisons. Their $\ell$-adic valuations therefore differ by one until they stabilize. A change of parity between the first two denominators alone detects a nontrivial component. Two parity queries per prime suffice for decision. Counting changes over the whole list recovers the exact coset order. The prime is an input to these queries.

**Unambiguous consequences.** The sorted prime factorization of $m$ is a unique polynomial-length witness verified by multiplication and deterministic [primality testing](https://doi.org/10.4007/annals.2004.160.781). All factorization-assisted reductions therefore have unambiguous polynomial-time preprocessing. With total unambiguous estimates as above, or two-sided unambiguous answers for the valuation parities, the determinant test has a unique certified decision bit. The following implications hold.

* If ordinary search has a total unambiguous polynomial-time procedure returning a transporter or failure, either order hypothesis gives special-linear decision in $\mathsf{UP}\cap\mathsf{coUP}$.
* If ordinary search instead has one successful computation returning a transporter on each positive input and none on negatives, the same hypotheses give special-linear decision in $\mathsf{UP}$. Reject the unique successful ordinary path when the determinant test fails.

In both statements one may restrict the first stage to a promise, provided the order hypotheses cover the generated queries. The proof is sequential composition, retaining only the unique successful transcript for each call. Merely guessing an arbitrary ordinary transporter does not ensure uniqueness. The order test decides existence and does not produce an automorphism with the correcting determinant.

## 4. Orbit minima, verifiers and the generic promise

**What transfers across a normal subgroup.** Let $\pi:G\to Q$ have kernel $H$, and let $r_u$ lift $u\in Q$. If an object score has a unique minimum $z$ on each $G$-orbit, the least pair

$$
(z',u)\quad\text{with}\quad r_u z'\in Hx
$$

under the score followed by an injective ordered encoding of $u$ is an invariant distinguishing $H$-orbits. Its first entry must be $z$ because every point of $Gx$ can be moved into $Hx$ by a section representative. Its second entry is the least label in the image under $\pi$ of the transporter from $z$ to $x$. Two identical pairs exhibit a common point of the two $H$-orbits. The label can use $\lceil\log_2|Q|\rceil$ bits. This is a description length. Membership in $Hx$ already asks an orbit question, and adding a transporter to justify membership can introduce multiple certificates.

For actual polynomial-time witness tests, if a score on all ordinary transporters has a unique best witness in each nonempty fiber, restrict to the identity fiber without changing the score. A polynomial-time test for the best witness **within that fiber** gives UP. A test for the global optimum alone need not work there. Polynomially bounded numerical scores give the EP and SPP consequences proved in [Unique maxima](../IsomorphismOrdersAndOrbitCharacters/Classes.md). Merely allowing polynomial bit length gives all NP by breaking ties with the witness itself. In standard terminology PCW and PTW are the Condorcet and tournament winner classes, and EP uses powers of two on positive inputs. Neither tournament class is defined by a polynomial-time test for a chosen winner. The standard one-voter placement follows already from NP membership.

**Unconditional promise result.** On the scalar-rigid promise for both inputs, ordinary comparison and special-linear comparison belong to $\mathsf{UP}\cap\mathsf{PZK}\cap\mathsf{coNISZK}$. In fact the same conclusions apply on the wider promise of [Determinants and random symmetry](../GraphAndTensorIsomorphismRecovery/Rigidity.md) for both inputs. The normalized transporters there give UP, and the two stabilizer orders can be computed on the promise. In the scalar-rigid case, the ordinary witness is normalized by making the leading nonzero entries in the first two matrices one, compensating in the third. Check its determinant against $S_n$ for special-linear comparison. No enumeration of field units is needed.

For either group the usual isomorphism protocol sends a random translate of the first tensor, followed after a challenge bit by a transporter from the selected tensor to that translate. A common commitment admitting both answers forces equivalence. On positives, for either prescribed bit the reply is uniform in the group and the commitment is the corresponding translate. The simulator with verifier coins fixed guesses the bit and generates this pair, retrying on disagreement. The commitment distribution is independent of the guess, so success probability is exactly one half and the simulated view is exact. Treat malformed challenges by a fixed bit convention. Sequential repetition reduces soundness. Uniform invertible matrices can be sampled exactly in expected polynomial time by rejection, with determinant correction on one column for the special group. Residue sampling likewise uses rejection of out-of-range bit strings.

For nonisomorphism unequal computed orbit sizes already settle the answer. If equal, sampling a uniformly selected input and translating uniformly gives an ideal entropy difference of one bit between disjoint and identical orbits. A bounded circuit must truncate **both** field and matrix sampling. The [entropy argument](../IsomorphismOrdersAndOrbitCharacters/Entropy.md) gives the precision and threshold reduction.

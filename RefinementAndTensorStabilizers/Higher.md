# Higher tensors, determinant images and the first two symmetry probabilities

Work with ordered covariant tensor factors over $K=\mathbb F_q$, with $m=q-1$, dimensions $\mathbf n=(n_1,\ldots,n_d)$ positive, $d\ge3$, $G=\prod_i\mathrm{GL}_{n_i}(K)$, $H=\prod_i\mathrm{SL}_{n_i}(K)$, and determinant tuple $\Delta$. Take dense coordinates and explicit field arithmetic. Polynomial construction and reduction statements are for fixed $d$ unless otherwise specified. Write $a(T),b(T)$ for ordinary and special-linear stabilizer orders and $D_T$ for the ordinary stabilizer's determinant image.

* Given an ordinary transporter, **two nonadaptive special-linear stabilizer orders of the same format** suffice to decide special-linear equivalence in every format. A polynomial list of such orders depending only on the source gives a reusable deterministic membership test for its entire determinant image. No factorization of $q-1$ is needed.
* For $d\ge4$ we realize **several prescribed determinant directions simultaneously** by a concise absolutely indecomposable tensor with an exactly diagonal stabilizer. Its ordinary stabilizer order is independent of the directions.
* For equal dimensions the probability of extra symmetry has a leading term from deficient supports and a separate main term on concise tensors. An enlarged promise including both kinds of symmetry admits unambiguous transporter search and exact order formulas.
* A construction adding one coordinate in the first mode and a dual space in the second gives a direct amplification proof without a decomposition algorithm. It also gives a character formula for the special-linear stabilizer. One valuation parity bit at any fixed prime on a concise absolutely indecomposable output with full determinant image suffices for unrestricted ordinary comparison.

## 1. The scalar quotient and the one-group case

The kernel $Z$ consists of scalar tuples of product one, by testing pure tensors. Write $S_{\mathbf n}=\Delta Z$. If $gT=T'$ then all transporters are $g\operatorname{Aut}_G(T)$, whence

$$
T\cong_H T'\ \Longleftrightarrow\ x=\Delta g\in D_T,\qquad
|D_T|=a(T)/b(T).
$$

There are $m^d/|D_T|$ special-linear orbits in $GT$ since two transporter determinants label the same orbit exactly when they agree modulo $D_T$.

Set $d_i=\gcd(n_i,m)$, $L=\operatorname{lcm}_i d_i$. The monomial map for $S_{\mathbf n}$ has exponent columns $n_i e_i-n_d e_d$ for $i<d$, with standard coordinate vectors $e_i$. Its nonzero minors of order $j<d$ have absolute values precisely the products of any $j$ distinct dimensions. For a minor involving the last row, expand in the column missing its own row. Hence the integral Smith entries have valuations at each prime given in order by the smallest $d-1$ valuations of the dimensions. Taking gcds with $m$ gives the corresponding order statistics $s_1,\ldots,s_{d-1}$ for the $d_i$. Set $s_d=m$. In particular

$$
\Gamma=(K^\times)^d/S_{\mathbf n}\simeq\prod_{i=1}^d C_{s_i},
\qquad
|Z\cap H|=\prod_{i<d}s_i=\frac{\prod_i d_i}{L},\qquad
|S_{\mathbf n}|=\frac{m^{d-1}}{\prod_{i<d}s_i}.
$$

The left Smith multiplier $P$ acts by monomials. Explicit quotient coordinates are $y_i=P(x)_i^{m/s_i}\in\mu_{s_i}(K)$. Unimodular changes are invertible on units, and taking the indicated powers has precisely the required kernel. Polynomial-time Smith reduction with multipliers is available by [Kannan and Bachem](https://doi.org/10.1137/0208040).

Equivalently, choose $r_i(n_i/d_i)\equiv1\bmod(m/d_i)$. Then

$$
x\in S_{\mathbf n}\ \Longleftrightarrow\
x_i^{m/d_i}=1\ \text{for all }i,\qquad \prod_i x_i^{r_i L/d_i}=1 .
$$

Indeed the first conditions permit roots $u_i^{n_i}=x_i$. Their product varies by precisely $\mu_L$, and $u_i^L=x_i^{r_i L/d_i}$. This test needs no roots. The quotient is cyclic exactly when the $d_i$ are pairwise coprime. In that case, given $r=|D_T|/|S_{\mathbf n}|$, the test is $x^r\in S_{\mathbf n}$. More generally the same test works whenever for each prime dividing $s_{d-1}$ the valuation of $r$ is either zero or the full valuation of $|\Gamma|$. On these primary parts the subgroup is then trivial or full, and on all others the ambient group is cyclic.

**One general linear group.** For any action of $\mathrm{GL}_n(K)$ on any set, let $t$ be the ratio of ordinary and special-linear stabilizer orders at $f$. Given $gf=f'$, special-linear equivalence holds exactly when $(\det g)^t=1$, with $m/t$ special-linear orbits in the ordinary orbit. This uses only cyclicity. On a nonzero representation space with scalar action of weight $\pm d$, the scalar kernel has order $\gcd(d,m)$ and determinant image of order

$$
e=\gcd(d,m)/\gcd(d,n,m).
$$

Thus $e\mid t$ and the scalar determinant quotient has order $m/e$. This covers symmetric powers, homogeneous forms, invariant symmetric tensors and nonzero exterior powers in every characteristic, without identifying symmetric invariants with coinvariants. For $d>n$ the exterior power vanishes, all scalars act trivially and $t=m$. For the top exterior power ($d=n$) every nonzero vector has $t=1$. The exponent test presupposes the transporter and the index. Obtaining them and computing the determinant are separate costs.

## 2. Simultaneous prescribed directions

For $v\in\mathbb Z^d$ put $E_v=\{(z^{v_i})_i:z\in K^\times\}$. For $d\ge4$ and $l\ge1$ prescribed vectors $v^{(1)},\ldots,v^{(l)}$, we construct a concise absolutely indecomposable $R$ of format $A\mathbf n$ satisfying

$$
a(R)=m^{d-1+l},\qquad D_R=S_{A\mathbf n}\prod_{j=1}^l E_{v^{(j)}} .
$$

The format depends only on $\mathbf n,q,l$. The construction is polynomial in the dimensions, $l$ and $\log q$, after reducing the vectors modulo $m$. For $d=3$ the [single-direction construction](../TensorIsomorphismOneCoefficient/Determinants.md) has an extra factor $q^\kappa$ in the order independent of the vector, sufficient for Section 3.

### Coordinates

Put $s=d-1\ge3$, $h=\lceil\log_2 q\rceil$, $N=\sum_i n_i$, $A=10^6(N+lh+2)^2$, $p=A/2$. In each of the first $s$ modes take $p$ old coordinates followed by $A n_i-p$ extra coordinates. Use $p$ old diagonal units $e_t^{\otimes s}$ as slices along the last mode. The $k=A n_d-p$ remaining slices are called labels. Entries specified below are one and all other entries zero.

Assign vector weights in $\mathbb Z^l$. Write

$$
\mathcal P=\{0\}\cup\{2^a e_j:0\le a<h,\ 1\le j\le l\},
\qquad \mathcal W=\mathcal P+\mathcal P .
$$

Use a primary label of each weight in $\mathcal W$, a secondary label for each nonzero $w\in\mathcal P$ of selectable weight $0$ or $w$, and $b=k-|\mathcal W|-lh\ge k/2$ numbered spare labels of weight zero.

In each mode $i\le s$, divide the extras into successive groups of at most $b$. For each group reserve two old indices called slots, distinct across all groups and modes. The set of slots used for extras in mode $i$ is $C_i$. The remaining old indices are central, numbered $1,\ldots,c$. Each old index $t$ has weight $r_{it}\in\mathcal P$ in mode $i$. All slots, extras, the first and last three central indices, and all unspecified coordinates have weight zero.

### Entries and weight choices

For central indices in modes one and two, use all directed edges $u\to v$ with $u<v$, plus $3\to1$ and $c\to c-2$. The corresponding tuple is $(u,v,1,\ldots,1)$, placed in the primary label of weight $r_{1u}+r_{2v}$ except for the reservations below. All reservations use disjoint blocks of interior central vertices, away from the two end triples.

1. For each primary label reserve two forward edges $(u,v),(u',v')$ with $u<v<u'<v'$ using fresh endpoints. Choose the source and target weights by a decomposition of its weight into two members of $\mathcal P$. Give each positive power in each coordinate direction an additional primary edge with that weight at both endpoints.
2. For each secondary label prepare two separated edges as above for each of its two possible weights, always on fresh vertices. Set the source weight to that possible weight and the target weight to zero. Only the edges of the selected weight receive the secondary label. For spare labels use four consecutive disjoint intervals of $\lceil\sqrt b\rceil$ vertices each of weight zero. Pick a distinct pair from intervals one and two for each spare label and another such pair from intervals three and four.
3. Write $v_i=(v_i^{(1)},\ldots,v_i^{(l)})$. Choose secondary bits making the sum of the $k$ label weights equal to $-\sum_{i=1}^d v_i$ modulo $m$. Using $lh$ fresh vertices, one per nonzero weight in $\mathcal P$, independently choose that weight or zero in each spatial mode $i\le s$ to give $\sum_t r_{it}=v_i\bmod m$. These choices exist by binary expansion.

There are at most $2(4N+s)$ slots as $b\ge A/4$. The central reservations including the end triples need fewer than $20(lh+2)^2+4\lceil\sqrt{k}\rceil+20$ vertices, below $p-2(4N+s)$ since $k\le AN$.

For every $3\le i\le s$ and central $t$, use the tuple with $t$ in mode $i$, both first coordinates equal to $2$ if $t\ne2$ and $3$ otherwise, and all other coordinates $1$. Use the primary label of weight $r_{it}$. These tuples avoid old diagonals.

For every slot $t$ use a tuple with $t$ in mode one, a central index $j$ in mode two, and all other indices $1$, for $j$ ranging through a nonempty initial segment of the central indices of distinct length for each slot. Also put $t$ in each mode $i=2,\ldots,s$ in turn with every other coordinate $1$. Use primary labels of the sums of coordinate weights. Finally, for the $j$-th extra in a group in mode $i$, use that extra coordinate with every other coordinate equal to a slot of the group, once for each of its two slots, in spare label $j$.

### Why the stabilizer is diagonal

The only pure lines in the slice space are the old diagonal lines. A nonzero coefficient of any label gives a nonzero two-by-two minor after fixing modes $3,\ldots,s$ at coordinate $1$, on its two separated edges. The reverse cross-entry $(u',v)$ is absent. This proves independence too. Each old coordinate is supported by a diagonal slice, and each extra occurs alone at its specified label and slot when projected off the old coordinates. Thus the tensor is concise. The action on the first $s$ spaces must preserve the slice space and determines the last matrix by inverse transpose. Consequently the old spaces are preserved, with monomial actions sharing a permutation.

Projecting off the old coordinates in mode $i$ leaves precisely the support indexed in the other modes by constant tuples of slots in $C_i$. Thus each $C_i$ is preserved and so is the central set. Shears from extras can reach only positions with at least two slot coordinates. Among all-central entries the distinct first two indices give exactly the directed graph above. Its outdegrees distinguish all vertices except the pairs $2,3$ and $c-1,c$, in each of which only one member lies on a bidirectional edge. Hence the central permutation is trivial. The distinct segment lengths then fix the slots.

Each label is now multiplied modulo old diagonal units by a scalar, since its central edges are disjoint from those of other labels. Write $\alpha_1$ for the first mode scaling at $1$, $\alpha_2$ for the second at $c$, and $\alpha_i$ for the others at $1$. Put $\alpha=\prod_i\alpha_i$. The edge $(1,c)$ gives primary weight-zero multiplier $\alpha$. Let $z_w$ denote each primary multiplier divided by $\alpha$. The primary edges from $1$ and into $c$, together with the two reverse edges for the missing endpoints, give central scalings $\alpha_i z_{r_{it}}$ in the first two modes. The doubling edges imply $z_{2w}=z_w^2$ whenever $w,2w\in\mathcal P$. Thus with $z=(z_{e_1},\ldots,z_{e_l})$, these scalings are $\alpha_i z^{r_{it}}$ in monomial notation. Every label of weight $w$ has multiplier $\alpha z^w$ by its reserved edges. The added central tuples force the analogous scalings in every other mode. The tuples containing a single slot force its scaling to be $\alpha_i$ in each mode.

Projecting the spare labels off the old space in mode $i$ at a group slot now forces each extra to scale by $\alpha_i$ in the quotient. All these diagonal maps work, so divide them out. A residual shear on a given extra contributes a vector at each of its two constant slot tuples. No other shear in the same label can overlap there. Distinct modes share at least one unchanged position with disjoint slot sets, and distinct groups in the same mode use disjoint slots. The contributions must be old diagonal, requiring that vector to belong to both distinct slot lines. Hence all shears vanish.

The parameters $\alpha_i,z_j$ are free and recoverable from zero and unit weights. The final determinant is the inverse product of diagonal-slice and label multipliers, giving $\alpha^{-A n_d} z^{v_d}$ over $K$, and the spatial determinants are $\alpha_i^{A n_i}z^{v_i}$. This proves both formulas. Over the algebraic closure, fixing the second matrix to identity forces $z_j=1$ for every $j$ by the doubling edges with unit weights. Then the first matrix is scalar. A nontrivial decomposition would allow scaling the first mode on a single block with inverse compensation in the last mode, a contradiction.

## 3. Two orders per transporter, or one table per tensor

Let $R_v$ denote the construction for a single direction. For every $T$,

$$
I(v)=\frac{b(T\oplus R_0)}{b(T\oplus R_v)}=[D_T E_v:D_T].
\tag{1}
$$

In fact, take the intrinsic supports of $T$, of dimensions $t_i$, by contracting all but one mode at a time. The concise core on those supports has a unique embedded indecomposable decomposition by [the centroid argument](../IsomorphismOrdersAndOrbitCharacters/Tensor.md). No summand can be interchanged with $R_v$ by dimension. Hence ordinary core stabilizers multiply. Extending off the supports contributes factors $q^{(t_i+A n_i)(n_i-t_i)}|\mathrm{GL}_{n_i-t_i}(K)|$ and allows arbitrary determinant at coordinates having a nonzero complement, exactly as for $T$. This includes zero core with trivial core group. Since $S_{A\mathbf n}\le S_{\mathbf n}\le D_T$, the new determinant image is $D_T E_v$. The ordinary orders agree, giving (1).

Use the quotient coordinates of Section 1 and put $u=s_{d-1}\le\prod_i n_i$. Factor $u$ by trial division and split $m=m_0m_1$ into its part supported on those primes and its coprime remainder. In particular $s_i\mid m_0$ for $i<d$. The following argument extends the [three-mode order test](../TensorIsomorphismOneCoefficient/Determinants.md).

For each prime $\ell\mid m_0$ take the $\ell$-parts $y'_i$ of the quotient coordinates of $x$ by Chinese remainder powering. Their orders $\ell^{b_i}$ follow by repeated $\ell$-powering. If all are trivial take $w(\ell)=0$. Otherwise choose a coordinate $\gamma$ of largest order $\ell^{b_*}$, preferring the last in a tie. For each nontrivial coordinate write

$$
y'_i=(\gamma^{\ell^{b_*-b_i}})^{f_i},\qquad
w_i(\ell)=(s_i/\ell^{b_i}) f_i,
$$

and use $w_i(\ell)=0$ at a trivial coordinate. Take $f_i=1$ at the chosen coordinate and find the remaining exponents among at most $u$ powers each. Indeed either the coordinate is among the first $d-1$ or the maximum order already occurs there. The map $z\mapsto (z^{(m/s_i) w_i(\ell)})_i$ has image exactly the cyclic subgroup generated by $(y'_i)_i$ since $z^{m/\ell^{b_*}}$ ranges over all powers of $\gamma$.

Choose $v$ by

$$
Pv\equiv m_0 e_d+\sum_{\ell\mid m_0}w(\ell)\pmod m .
$$

The resulting image in $\Gamma$ is the product of those cyclic subgroups and the entire cyclic part of order $m_1$, since the primary parts of the parameter vary independently. Compute $I(v)=I_0 I_1$ by (1), separating primes of $m_0$ from the remainder. Then $I_0$ is the order of $xD_T$ on the first part, while $I_1$ is the index of the projected determinant group on the second. Consequently

$$
x\in D_T\quad\Longleftrightarrow\quad I_0=1\ \text{ and }\ x^{m_0(m_1/I_1)}\in S_{\mathbf n}.
$$

The power annihilates the first part and tests the unique subgroup of order $m_1/I_1$ on the second. All arithmetic works also for trivial parts.

**Preprocessing independent of the transporter.** Query (1) once with $Pv=m_0 e_d$ to recover $I_1$. For each prime of $m_0$ query it for all possible single vectors $Pv=w(\ell)$ separately. There are polynomially many. Reduce their first $d-1$ entries modulo $s_i$, giving at most $u^{d-1}$ combinations. The last entry is either zero, $m/\ell^b$ for a maximum order, or $(m/\ell^b)f$ with $\ell^b\le u$ and $1\le f\le u$. Thus $O_d(1+u^d(1+\log q)^2)$ nonadaptive orders suffice with the same numerator throughout. For any subsequent $x$ multiply the selected prime indices to get $I_0$. This gives a deterministic polynomial-time membership procedure for every $x$ with a table depending only on $T$. It also gives the exact number of special-linear orbits inside $GT$ with a few more queries. For $d\ge4$ take $l=d$ in Section 2 and compare all zero directions with the $d$ standard basis directions. Formula (1) then gives $[(K^\times)^d:D_T]$. For any $d\ge3$ one can instead compute this index by enumerating the polynomial-size first $d-1$ coordinates abstractly and determining the order of the subgroup in the last cyclic coordinate, as detailed below.

Indeed, use a formal generator for the units and generators of each $\mu_{s_i}$ given by its $(m/s_i)$-th power. From (1) for $Pv=e_d$ obtain the order $J$ of the last unit vector modulo the determinant subgroup in these additive coordinates. The intersection with the last coordinate consists of multiples of $J$. For any fixed first coordinates, the allowed last entries are either empty or one residue class modulo $J$, annihilated modulo $J$ by $u$. Test the $\gcd(J,u)$ candidates by (1) using the candidate vector for $Pv$. The index is $J\prod_{i<d}s_i$ divided by the number of successful first-coordinate tuples. To keep queries nonadaptive, use the following prime-by-prime version of the candidate test.

For each $\ell\mid u$ consider all possible $j=v_\ell(J)$ between zero and $v_\ell(m)$. In the order-$\ell^j$ quotient of the last coordinate, a class killed by $u$ has a representative $f\ell^{\max(0,j-v_\ell(u))}$ with $0\le f<\ell^{\min(j,v_\ell(u))}$. Project this representative and the first tuple $a$ to their $\ell$-parts by the same Chinese remainder exponent modulo $m$ and use that vector for $Pv$. These polynomially many queries, made for all $j$, test whether the corresponding projected class lies in the determinant group. After reading $J$, use its actual $j$ for each prime. A first tuple is successful exactly when each such prime admits a candidate, because primary parts combine independently. Other primes see zero first coordinates. This proves nonadaptive index recovery in all orders.

In fact the successful tuples with one assembled last coordinate each, together with $Je_d$, give **generators of the entire abstract subgroup** $D_T/S_{\mathbf n}$. Assemble the last coordinates by adding their projected representatives, choosing zero on other primes. Different choices differ by multiples of $J$. No field generator need be found. For each generator $a$ use the monomial column $((m/s_i)a_i)_i$ acting on an independent unit. Its image is the cyclic subgroup generated by $a$ in the formal coordinates. The image of the combined map is therefore the actual determinant subgroup in the quotient coordinates. A further Smith reduction gives simultaneous membership equations by powering. This also gives $a(T)$ from $b(T)$ and the recovered index. None of these tests constructs a correcting automorphism.

**Approximate orders.** With the prime factors of $m$ supplied, apply the cyclic-direction prescription to every prime and omit $m_0e_d$. The extra primes have only a last coordinate. Then $I(v)$ is exactly the order of $xD_T$. Even a common unknown scale times each order with individual two-sided multiplicative errors below $2^{1/4}$ separates $I=1$ from $I\ge2$ by comparing the ratio to $\sqrt2$. Alternatively apply the prescription for each prime separately to the projected $x$ and its $\ell$-th power. The $\ell$-valuations of the two denominators in (1) differ by one if that component of the coset is nontrivial and coincide otherwise. Thus parity alone suffices. A sorted factorization has unique polynomial-length verification by multiplication and [deterministic primality testing](https://doi.org/10.4007/annals.2004.160.781). Consequently total unambiguous polynomial-time ordinary search returning a transporter or failure, together with total unambiguous estimates or two-sided unambiguous parity decisions on the queries, gives $\mathsf{UP}\cap\mathsf{coUP}$ special-linear decision. Guess only the unique successful transcripts of all procedures.

## 4. A sharper uniform law and a larger promise

Now let all dimensions equal $n\ge12$, choose $T$ uniformly, and write

$$
M=n^{d-1},\quad B=n^{d-2},\quad L_j=(q^j-1)/m,\quad g=\gcd(n,m).
$$

Let $\mathcal C$ denote concision. Define

$$
P_0=\binom d2 L_n^2 L_B(q^{n-1}-1)^2q^{-2M+B},\qquad
P_1=\binom d2 L_n^2 L_B\,m q^{2n-2}q^{-2M+B}.
$$

For $d\ge4$ put $\eta=q^{-3M+6B+8dn}$, and for $d=3$ put $\eta=500q^{-3n^2+12n}+5q^{-3n^2}$. With absolute errors at most $\eta$ in the last two lines,

$$
\begin{aligned}
0\le d L_n q^{-M}-\Pr(\mathcal C^c)&\le \binom{dL_n}{2}q^{-2M+B},\\
\Pr(\mathcal C,\operatorname{Aut}_G(T)\ne Z)&=P_0+\mathbf1_{q>2}P_1\ \pm\eta,\\
\Pr(\mathcal C,\operatorname{Aut}_H(T)\ne Z\cap H)&=P_0+\mathbf1_{m>g}P_1\ \pm\eta.
\end{aligned}
$$

Every failure of concision supplies an extra special-linear transvection $I+u\phi$ for a vanishing nonzero mode contraction $\phi$ and $0\ne u\in\ker\phi$. A prescribed zero contraction costs $M$ independent equations and two distinct projective contractions cost at least $2M-B$ by changing bases, proving the first line. Thus the total probability of extra ordinary symmetry is asymptotic to $dL_n q^{-M}$ uniformly in the field as $n$ grows. In particular it is less than $4q^{-M/3}$ throughout the stated range. For $d\ge4$ use $d\le q^{d}$, $L_j\le q^j$, $dn\le M/36$ and $B\le M/12$. The case $d=3$, including the sharper error and promise below, is proved in [Determinants and random symmetry](../GraphAndTensorIsomorphismRecovery/Rigidity.md). We prove the remaining cases.

### Exceptional matrices

The defect of a matrix is $n$ minus the maximum geometric multiplicity over an algebraic closure. Pairing Jordan blocks of sizes $a,b$ at the same eigenvalue contributes $\min(a,b)$ dimensions to the intertwiner space, by choosing the image of a cyclic generator killed by the appropriate power. Different eigenvalues contribute zero. Thus the dimension is a dot product of lists of Jordan column lengths indexed by eigenvalue and column. The same applies to any eigenspace of a product of two invertible tensor factors by moving the second action to the other side by inverse transpose and matching eigenvalues with the prescribed product.

The lists sum to the respective dimensions, and their largest entries are the largest eigenspace dimensions. In particular one mode of defect $r$ gives fixed-space codimension at least $rM$. For lists of sums $a,b$ capped at $c\ge a/2,e\ge b/2$ respectively with caps no greater than the sums, their dot product is at most $ce+(a-c)(b-e)$. Sort together and maximize each list successively by filling the first entry to the cap and the second with the remainder.

If the sum of defects is at least three, fixed-space codimension is at least $3M-6B$. For a defect at least three this already follows. Otherwise use two modes with defects at least $2,1$, giving maximum eigenspace $(n-2)(n-1)+2$ or less, or three with defects at least $1,1,1$. For the latter apply the cap bound first with both caps $n-1$, then with $(n-1)^2+1$ and $n-1$, saving $3n^2-6n+4$ dimensions in the triple. Pairing with the remaining modes preserves the saved proportion. Also discard elements with two defects one and all others zero for which the dominant eigenvalues have product different from one. Their fixed spaces miss a subspace of dimension $(n-1)^2 B$.

Use the same exclusions for the pair systems $X_i T=Y_j T$, where subscripts denote action in one mode, allowing singular matrices. For a given pair the saved dimension is the codimension of the matrix intertwiner space times $B$, so the same estimates apply for defect sum at least three. When both defects equal one and dominant eigenvalues differ, the difference acts injectively on the product of the dominant spaces with the remaining modes.

For defects at most three the dominant eigenvalue is rational by Frobenius and uniqueness. There are at most $4q^{6n+1}$ matrices of these defects since a rank-$r$ difference from a scalar factors through dimension $r$. A union bound over group elements and all pair systems bounds the probability of these exclusions by

$$
(1+d^2)\left(q^{dn^2-4M}+(4q^{6n+1})^d q^{-3M+6B}\right)<\eta/2.
$$

The first term counts all choices with any defect at least four, using $dn^2\le M/3$. The second uses the small-defect estimates and $(n-1)^2B\ge3M$.

### The surviving families

On a concise tensor an ordinary stabilizer with at most one nonscalar mode belongs to $Z$ by full supports. The remaining possibility modulo $Z$, after reordering modes, is

$$
(I+u\phi,\ (I+v\psi)^{-1}, I,\ldots,I)
$$

with rank-one differences. Its equation is $(u\phi)_1T=(v\psi)_2T$. A nonscalar solution of a surviving pair system gives the same equation by subtracting its common dominant scalar. Both sides are nonzero and therefore

$$
T^\phi=v\otimes w,\qquad T^\psi=u\otimes w,\qquad
\phi(u)=\psi(v)=c
$$

for some nonzero $w$ in the product of all remaining factors, of dimension $B$. The last equality follows by contracting twice. Call the two modes and the three projective directions of $\phi,\psi,w$ a configuration when these conditions hold with $u,v$ nonzero. Fix representatives. The family replacing $u,v$ by $a u,a v$ with $1+ac\ne0$ gives an additive group of order $q$ if $c=0$ and a multiplicative group of order $m$ otherwise, modulo scalars. In the latter case determinants are $(1+ac,(1+ac)^{-1},1,\ldots,1)$, correctable by scalars exactly for $1+ac$ an $n$-th power. The correctable subgroup has size $m/g$.

The two contractions specify $2M-B$ coordinates, and equality on their overlap is sufficient for extension. For fixed projective representatives the vector pairs number $(q^{n-1}-1)^2$ for $c=0$ and $m q^{2n-2}$ otherwise. This gives the expectations $P_0,P_1$ including all configurations on nonconcise inputs.

Mark a projective covector in its mode when its contraction has rank at most one across some single remaining mode versus the others, including zero. Two endpoint marks determine at most one configuration. Multiple configurations or a zero contraction supply a third distinct mark. Such triples starting with a configuration have independent covectors within each mode, since no mode contains three of them. They constrain at least $3M-3B$ independent entries, and each contraction has at most $d q^{n+B}$ choices by outer products. Therefore the expected number of configurations with a third mark is at most

$$
(d L_n)^3(d q^{n+B})^3q^{-3M+3B}<\eta/2 .
$$

This controls overcounting as well as configurations lost to nonconcision. Retaining single configurations on concise tensors gives the lower bounds, and counting every configuration and all exceptional matrices gives the upper bounds.

### Algorithms on an enlarged promise

With probability at least $1-\eta$ either the tensor is zero, its nonzero concise core has only scalar symmetry, or it is concise with a unique configuration generating the full stabilizer together with $Z$, and the pair system on those modes has dimension two. Indeed after the exclusions just proved, any nonscalar pair solution differs from a scalar solution by a rank-one pair determined up to scale by that configuration. A nonscalar symmetry on a nonzero deficient core would extend block diagonally and have at least two nonscalar modes by concision of the core. A surviving such symmetry gives a configuration with nonzero contractions, since both differences act nonscalarly on their core supports. A zero contraction would furnish the forbidden third mark.

On this promise one obtains deterministic exact stabilizer orders and unambiguous transporter search on positive instances, for both groups. Here are details to distinguish promise verification from the use of a promised algorithm.

* Choose echelon bases of supports, compare dimensions, and treat zero separately. For concise sources solve all pair systems. In any two-dimensional system take a deterministic nonscalar pair and subtract a common scalar to get rank one in both matrices if possible. The scalar is unique since $n>2$. Find it by taking the gcd of all two-rowed minors of $X-zI$ with $z^q-z$, using modular powering, and check both ranks. The nonzero rank-one pair $U,V$ gives the above family with $c=\operatorname{tr} U=\operatorname{tr} V$. Ignore trivial families. On the promise any nontrivial recovered family gives the full residual symmetry. For deficient sources use just the scalar core group.
* Normalize an ordinary core transporter by choosing a fixed nonzero vector in each of the first $d-1$ source modes and requiring the first nonzero coordinate of its image to be one, compensating scalars in the last mode. Put any detected family in the first two modes and use vectors in $\ker U,\ker V$ there. This leaves the family free. If $A$ is the first normalized matrix, the remaining possibilities are $A+aAU$ with $1+ac\ne0$. At the first nonzero position of $AU$ choose entry zero if possible and one otherwise. Only one value can be omitted and the position is unchanged because $(I+aU)U=(1+ac)U$. Apply the paired correction in mode two. This selects exactly one representative. Guess it and check the normalization and transporter equations.
* Extend by fixed complement matches. For special-linear comparison test the inverse determinant tuple against the core scalar determinant image together with independent unit coordinates for nonzero complements and, for a multiplicative family, the column $e_1-e_2$. These are monomial maps, hence the test is deterministic by Smith reduction. To output a correcting tuple, for each positive Smith entry $b$ list the roots of $X^b-y$ in $K$ in sorted order and verify the product of the linear factors against the monic gcd with $X^q-X$. Choose the first root, set unused parameters to one and undo the monomial basis changes. This is unambiguous and polynomial since the nonzero Smith entries are bounded by maximal nonzero minors of a fixed-row matrix with entries at most $n$ in magnitude. For a multiplicative parameter $x$ use $a=(x-1)/c$.
* The ordinary order is $m^{d-1}$ times the residual family order and the complement factors $q^{t_i(n-t_i)}|\mathrm{GL}_{n-t_i}(K)|$. For the special order divide by the product of $m/\gcd(m,b)$ over nonzero Smith entries. For zero take the full acting group.

Thus the source promise gives $\mathsf{UP}$ for both comparisons. With both inputs promised they lie in $\mathsf{UP}\cap\mathsf{PZK}\cap\mathsf{coNISZK}$. The ordinary random-translate protocol applies to either group. Commit to a uniform translate and answer a challenge bit with a transporter from the selected input. Two valid replies imply equivalence. Guessing the bit and generating a uniform group element from that input simulates the transcript on positives by retrying until the guess matches, with success probability one half even for fixed verifier coins. Use sequential repetition and exact expected-time rejection sampling. For nonisomorphism a uniform translate of a fair mixture has entropy $\log_2 |J|-\frac12\log_2(ab)+[\text{inequivalent}]$ for acting group $J$ and the two computed orders $a,b$. The orbits coincide or are disjoint. Apply the [entropy reduction](../IsomorphismOrdersAndOrbitCharacters/Entropy.md), truncating both field and matrix rejection sampling. Nonsingularity has probability above $1/4$ by the product formula, and determinant correction on one column has equal fibers.

## 5. A bridge with a character formula

Take any concise $S$ in dimensions $(a,b,n_3,\ldots,n_d)$ and an integer $r\ge1$. Extend the first mode $V$ to $V^+=V\oplus K^r$ of dimension $p=a+r$, the second $W$ to $W\oplus(V^+)^*$, and each remaining mode by one line $Kz_j$. Put

$$
F_r(S)=S+I_{V^+}\otimes z_3\otimes\cdots\otimes z_d ,
$$

where the identity tensor pairs $V^+$ with its dual. This is concise by the displayed supports. Its centroid consists of common scalars. Indeed compare the actions in modes one and three and contract mode two against functionals picking out the new coordinates. This forces every basis vector of $V^+$ to be scaled by the same scalar as $z_3$, and concision forces all other actions. This proof survives every field extension, proving absolute indecomposability.

An equivalence between two such tensors of matching format recovers an equivalence of the cores. The contractions in mode $j\ge3$ having first flattening rank at most $a$ are precisely the hyperplane annihilating $z_j$. Any other contraction has rank $p$ by restricting mode two to the new dual block and contracting all other added lines. This proves that **one** new coordinate in the first mode suffices. Projecting off all added lines recovers $S$ and its first two supports. Conversely every core equivalence extends by the following description.

Write $g=(g_i)$ for the induced core maps, $A$ for the enlarged first matrix with restriction $g_1$, quotient $P\in\mathrm{GL}_r(K)$ and arbitrary upper block, and $\gamma_j$ for the added line scalings. Set $\gamma=\prod_{j\ge3}\gamma_j$. In mode two the restriction is $g_2$ and the quotient is forced by the pairing to be $\gamma^{-1} A^{-\mathsf T}$. For $d\ge4$ components with precisely one added line force all shears from old coordinates to the added lines to vanish by concision. Then the upper block in mode two also vanishes. For $d=3$ an arbitrary functional from the third old space into its added line contributes an old slice to the new-line component. There is a unique second-mode upper block cancelling it since $A$ is invertible and the pairing is perfect. These conditions suffice by substitution.

With $w=n_3$ for $d=3$ and $w=0$ otherwise, the exact orders are therefore

$$
\begin{aligned}
a(F_r(S))&=m^{d-2}q^{ar+w}|\mathrm{GL}_r(K)|\,a(S),\\
b(F_r(S))&=q^{ar+w}|\mathrm{SL}_r(K)|\,|\ker\chi_p|,\qquad
\chi_p(g)=\det(g_2)\prod_{j\ge3}\det(g_j)^p
\quad(g\in\operatorname{Aut}_G(S)).
\end{aligned}
$$

Indeed the determinants in order are $\det A,\ \det(g_2)\gamma^{-p}/\det A,\ \gamma_j\det(g_j)$. Determinant one prescribes $\det P$, all $\gamma_j$, and exactly the character equation. More generally, the enlarged determinant image is all of $(K^\times)^d$ whenever $\chi_p$ is onto. Prescribe the first and last $d-2$ determinants by $P,\gamma_j$ after choosing $g$ to realize the necessary character value for the second.

**Two applications.** On $F_r(S)$ every character $\chi_{p'}$ of the indicated shape is surjective by varying $\det P$ alone. Consequently $E(S)=F_1(F_1(S))$ is concise, absolutely indecomposable, has scalar centroid and full determinant image, and

$$
a(E(S))=C\,a(S),\qquad b(E(S))=(C/m^d)\,a(S)
$$

with the explicit format constant $C$ obtained by multiplying the two ordinary factors. Its dimension sum is linear in the original sum. Both ordinary and special-linear comparison of these outputs recover ordinary equivalence of the original cores, including transporter recovery. This follows from projection in both stages and surjectivity for correction. It does not assert preservation of special-linear equivalence of the original inputs.

### Amplification using only this restricted family

Assume a total unambiguous polynomial-time estimate for **either** order on the outputs $E(S)$ with two-sided factor $2^{C_0 N^{1-\varepsilon}(\lceil\log_2 q\rceil)^c}$, where $N$ is the dimension sum, $C_0>0$, $0<\varepsilon\le1$ and $c\ge0$ are fixed. Then unrestricted ordinary tensor equivalence belongs to $\mathsf{UP}\cap\mathsf{coUP}$.

After comparing supports and treating zero, use $A=F_1(T_0)$ and $B=F_1(T_1)$ on the two concise cores. They are indecomposable and equivalent exactly on ordinary positives. Compare the orders of

$$
E(A^{\oplus 2k}),\quad E(B^{\oplus 2k}),\quad
E(A^{\oplus k}\oplus B^{\oplus k}).
$$

All three have the same format, so even a common unknown multiplicative scale cancels. The product of the first two orders divided by the square of the third is one on positives and $\binom{2k}{k}^2\ge 2^{2k}$ otherwise. Indeed automorphisms permute the indecomposable blocks and are free within each matched type, giving a factorial for each multiplicity and one ordinary order per block. For completeness, on any concise tensor of order at least three the centroid consists of endomorphism tuples acting equally in each mode. Two such actions commute on the tensor by transferring them successively across three distinct modes and commuting actions on different modes. Explicitly $X_iY_i T=X_iY_j T=Y_jX_k T=X_kY_i T=Y_iX_i T$ for distinct $i,j,k$. Concision gives matrix commutativity, and moving actions between modes also shows closure under multiplication. A direct sum gives orthogonal centroid projectors. Conversely orthogonal idempotents summing to one yield only matching components, by equality of their actions in different modes. Two decompositions refine each other by products of the commuting projectors, proving uniqueness for indecomposable blocks.

The output dimension sum is at most $C_d k N_0$ for original sum $N_0$. Choose $k$ polynomially large so $4C_0(C_d k N_0)^{1-\varepsilon}\lceil\log_2 q\rceil^c<k$. Comparing the approximate ratio to $2^k$ separates the cases strictly. All three transcripts are unique, giving both decision classes. This uses no factorization or explicit decomposition. For a dense length bound one may put a smallest core mode first. Each output dimension is then $O_d(k n_i)$, so the same argument works for log-error $O(L^{1/d-\delta})$ with any fixed $\delta>0$, where $L$ is dense bit length. The mode choice matters for this product estimate in rectangular formats.

If the actual decomposition is desired, the centroid fixed subspace $x^q=x$ is the span over $K$ of the primitive idempotents. Indeed a finite commutative algebra splits as a product of local rings, each with a finite residue field. In a local ring such a fixed element reduces to a scalar in $K$, and the difference from that scalar is nilpotent and fixed, hence zero. The fixed subspace is found by linear algebra since $q$-powering is $K$-linear. Guess a sorted list of nonzero orthogonal idempotents summing to one of length equal to its dimension. Only the primitive list works. Canonical support bases then give the $\mathsf{FUP}$ decomposition. See [Direct sums and stabilizer estimates](../IsomorphismOrdersAndOrbitCharacters/Tensor.md) for further formulations.

### One valuation bit, including full determinant image

The same construction gives a single-query decision reduction at linear total dimension. Fix any prime $\ell$. Put $k=2$ for $\ell=2$ and $k=\ell-1$ for odd $\ell$. Use the single output

$$
X=E(A^{\oplus k}\oplus B^{\oplus k}) .
$$

Write $O(X)$ for either ordinary or special-linear order and $C'$ for the corresponding known multiplier $C$ or $C/m^d$. Then

$$
\frac{O(X)}{C'(k!)^2}=
(a(A)a(B))^k
\begin{cases}
\binom{2k}{k}&T_0\cong_G T_1,\\
1&\text{otherwise}.
\end{cases}
$$

The unknown power has even valuation because $k$ is even. The binomial coefficient has valuation exactly one, by $\binom42=6$ or $k<\ell\le2k<2\ell$. Thus the parity of $\nu_\ell(O(X))$, corrected by the known parity of $\nu_\ell(C')$, is the decision bit. In particular **a single bit at the fixed prime two** on a concise absolutely indecomposable tensor with scalar centroid and surjective determinant image suffices for unrestricted ordinary comparison. When $k=2$, one may equivalently check whether the displayed normalized integer is a square, with nonsquares corresponding to equivalence. A two-sided unambiguous parity decision procedure on these outputs gives $\mathsf{UP}\cap\mathsf{coUP}$ by composition.

The fixed-prime test and the varying-prime test of Section 3 concern different tasks. The former recovers ordinary equivalence on arbitrary pairs. The latter refines a supplied ordinary transporter to a special-linear decision. In fact, given the prime divisors of $m$, the entire subgroup reconstruction of Section 3 works using only valuation parities on the prescribed-direction sums. For any necessary $I(v)$, query successive denominators for $v,\ell v,\ldots,\ell^{\nu_\ell(m)} v$ at each $\ell\mid m$. The image of $E_v$ modulo $D_T$ is cyclic of order $I(v)$, and multiplication of $v$ by $\ell$ takes its subgroup of $\ell$-th powers. Thus the number of parity changes is precisely $\nu_\ell(I(v))$. All these queries remain nonadaptive.

# Polynomial mean comparison when two products of mode dimensions agree

**Research draft**

Let $T$ be a uniform tensor over $k=\mathbb F_q$ with four distinguished factors of dimensions $a,b,c,d$ satisfying
$$
                       ab=cd,\qquad a\le c\le d\le b.
$$
Every equality of two products across a two-against-two cut can be put in this order. Write $N=ab$. Allow independent general linear changes in each mode. A scalar coset means all rescalings of one comparison by scalars whose product is one.

**Theorem, conditional only on the proof ingredients detailed below from [Higher](Higher.md).** For $a$ larger than an absolute threshold, a deterministic algorithm returns all comparison cosets, one actual representative each, on every input pair. For uniform $T$ it satisfies
$$
             \mathbb E_T\max_{g,T'}\operatorname{time}(gT,T')
                           \le \operatorname{poly}(N,\log q).
$$
The maximum includes all source presentations and all targets. Space is polynomial for streamed output. Decision, a witness and exact counting obey this bound. Explicit listing costs an additional factor at most $(q-1)^3$. In particular no bound on $c/a$ or $d/c$ is required. For example $(a,b,c,d)=(n,n^5,n^2,n^4)$ works.

The previous calculation mixed powers on both small modes separately. At unbounded ratios it does not directly give the larger mode with the required accuracy. We mix powers only on the smallest mode. Once its action is known the individual blocks are available. Their joint law can be controlled by rectangular linear equations, without another power calculation.

## 1. Operators and the comparison procedure

Write $F$ for the $ab$ by $cd$ flattening. If invertible take the crossed contraction $C$ of [Higher, §3](Higher.md), acting on $k^a\otimes k^c$. Otherwise take a nonzero left and right kernel pair $L,R$, viewed as $a$ by $b$ and $c$ by $d$ matrices. Use $C$ from §4 of that note. In indices, using $i,j$ in mode one and $x,y$ in mode three,
$$
 C_{ix,jy}=\sum_{u,v} F_{iu,xv}G_{yv,ju},
 \qquad G=F^{-1}\ \text{or}\ G_{yv,ju}=R_{yv}L_{ju}.
$$
The tensor action conjugates $C$ on the two small modes when markings are transported on the duals. Its blocks $C_{ij}$ act on $k^c$.

Use $z=64$ distinct integers $t\ge2$ prime to the characteristic, the smallest available. Compute
$$
 H_a=\operatorname{Cent}\{\operatorname{Tr}_c(C^t): t\text{ selected}\},
 \qquad H_c=\operatorname{Cent}\{C_{ij}:1\le i,j\le a\},
 \qquad h_i=\dim H_i .
$$
The dimensions are invariant, also under scaling a marking product. In particular an arbitrary change on $k^a$ preserves the span of the blocks up to conjugation on $k^c$.

For cut corank $j>0$ fix one source marking product, try a line from each target kernel and one scalar for their product, and check the product on every output. Reject differing cut ranks. For $j=0$ use a single unmarked comparison. The branch count $B_j$ is at most $2q^{2j-1}$ for $j>0$, and $B_0=1$. Since $\Pr(j\ge u)\le4q^{-u^2}$, $\mathbb EB_j=O(1)$ and $\mathbb EB_j^2=O(q^2)$.

First solve linear intertwining equations for the powers on mode one. If an invertible solution exists, composition identifies the solution space with $H_a$. Reject a different dimension. Try all projective representatives of the space, retaining invertibles. Undo each proposed mode-one map on the target operator by conjugation. Comparing every individual block now gives linear equations for mode three. Apply the same dimension test and projective enumeration with $H_c$. There are at most $4q^{h_a+h_c-2}$ trials per marking product, up to a constant for the preliminary work.

After undoing both maps on the tensor, the remaining comparison uses $ac$ slices of size $b$ by $d$. Require their source endomorphism pair space to be the equal scalar line, using the fallback in §5 if this fails. The comparison space must then be one-dimensional. Normalize its first matrix and use the inverse transpose of the second. Verify all equations. These three independent normalizations are free within a scalar coset. Every valid coset has a unique normalized tuple and a unique target marking product. Thus every coset is obtained once.

Before starting this procedure use the fallback also if
$$
               h_a-1>\delta c^2\quad\text{or}\quad h_c-1>\delta c^2,
                     \qquad \delta=1/10000 .
$$
This test bounds the cost of atypical distributions without needing to recognize the good probabilistic events.

## 2. Two elementary estimates

Write $\rho(P)$ for the side minus the largest geometric eigenspace dimension. For a $u$ by $v$ matrix $X$ the linear map $X\mapsto PX-XQ$ has rank at least
$$
                         \max(v\rho(P),u\rho(Q)).
$$
Triangularize $Q$ over a splitting field and solve for columns in succession, then transpose. There are at most $q^{1+2u t}$ possibilities for $P$ of defect at most $t$ because for $t<u/2$ the dominant eigenvalue is rational and subtracting it leaves a rank-$\le t$ matrix. The trivial count suffices otherwise.

For $\ell$ independent uniform matrices $X_i$ of this shape put $H=\{(P,Q):PX_i=X_iQ\}$, taking all $i$. If $u\ge v$ and $\ell\ge 32u/v$, then
$$
                          \mathbb E |H|^4\le 2q^8
$$
for large $v$. In the expansion for four pairs, their maximum defect $t>0$ costs at least $\ell vt$ conditions whereas their number is at most $q^{8+16ut}$. Zero defects give at most $q^8$. In particular, using one pair and all $ac$ slices on $b,d$, failure of the scalar-line test has probability $\le q^{-c^2/4}$ for sufficiently large $a$. Indeed the sum for positive defects is at most $\sum_{t\ge1}q^{2+4bt-acdt}$, with $acd=a^2 b$, and unequal scalar pairs require every slice zero.

Here is a centralizer estimate used repeatedly. Let $D_1,\ldots,D_z$ be independent uniform matrices of size $u$ by $r$ with $u/2\le r\le u$, and $\pi:k^u\to k^r$ the coordinate projection. One may optionally condition each matrix by $\operatorname{tr}(\pi D_i)=0$. Write $h$ for the common centralizer dimension of the $D_i\pi$ and $Z=q^{h-1}$. Then
$$
                     \mathbb E(Z-1)^4\le q^{-8u}.
                     \tag{1}
$$
In expanding the fourth power one may upper bound by counting four nonscalar commuting matrices $P$ with repetitions. *No common-kernel event needs to be discarded.* For a fixed $P$ choose the standard section $\iota$ of $\pi$. Commutation implies $PD_i=D_i\pi P\iota$, of rank cost at least $r\rho(P)$ per sample. Four matrices of maximum defect $t$ cost this much for the maximizing member. The sum is at most
$$
                   \sum_{t\ge1}q^{4+8ut-zrt+z}\le q^{-8u}
$$
for large $u$, including the cost of trace conditioning. Extra matrices only shrink the centralizer.

## 3. The larger mode by individual blocks

First suppose $F$ is invertible. Use the first $z$ row blocks $A_i$ of $F$ and the $(z+1)$st column block $B$ of $F^{-1}$. Each $A_i$ is $b$ by $cd$ and $B$ is $cd$ by $b$. Write $A$ for the vertical stack. It is uniform of full row rank, and $B$ given $A$ is a uniform ordered frame in $\ker A$. This follows by completing a surjection to an isomorphism. Relax the frame to independent uniform columns in $\ker A$ at a cost of at most four in probability or nonnegative expectation. This relaxation is used only on the chosen blocks.

Under the relaxed law the $z$ blocks $C_{i,z+1}$ are linear images of $B$. Their traces vanish since $AB=0$. A linear test by coefficient matrices $J_i$ of size $c$ vanishes identically in $B$ exactly when
$$
                  \sum_i A_i(J_i\otimes I_d)=\sum_i P_i A_i
                  \tag{2}
$$
for some $b$ by $b$ matrices $P_i$, with a transpose of $J_i$ if using the opposite pairing. Indeed the row tested against each column must lie in the row space of $A$. If all such tests have all $J_i$ scalar, the chosen blocks are independent uniform trace-zero matrices by linear duality.

We bound the exception **before** conditioning $A$ to full row rank. For a fixed tuple set $t=\max_i\rho(J_i)>0$ and $s=\max_i\rho(P_i)$. Rearranging the $d$ coordinates gives $d$ independent systems on $z$ matrices of size $b$ by $c$. The rank of each system is at least $\max(bt,cs)$ by keeping the variable of one maximizing index at a time. The union bound, including full-rank conditioning, is at most
$$
 4\sum_{t\ge1,\ s\ge0}
       q^{2z+2zct+2zbs-(bdt+cds)/2}
                         \le q^{-c^2/4}.
$$
Here $bd\ge c^2$, $cd=ab$ and $a$ is sufficiently large. On the complement apply (1) to the chosen blocks with the bounded frame-conditioning factor. The test involving $A$ is only a proof device. The full centralizer, used in the algorithm, is presentation invariant.

For the singular case fix a nonzero kernel pair and condition only on its two kernel equations. Put $r=\operatorname{rank}L$ and $s=\operatorname{rank}R$. Use bases with the two markings leading identity rectangles. If $s\ge c/2$, the $z$ blocks $C_{i1}$ for $2\le i\le z+1$ have exactly the law $D_i\pi$ of (1) with $u=c,r_{\rm there}=s$ and trace conditioning. Their entries come from $F_{i1,xv}$ with $v\le s$. The left kernel sum uses only $F_{jj,xv}$. The right kernel sum on each selected block imposes just one trace equation. This proves independence and the claim.

## 4. Only the smallest mode needs powers

For a fixed marking pair of ranks $r\ge a/2,s\ge c/2$ under the two kernel equations, the mode-one partial traces of powers have total variation error $\le q^{-20c^2}$ from $z$ independent $a$ by $r$ uniform matrices followed by projection onto the first $r$ coordinates. For the invertible branch use $r=a$. We detail the parameter changes to §§2–4 of [Higher](Higher.md), particularly the amount of exceptional probability required when $c/a$ is unbounded.

For fixed singular markings write the off-diagonal blocks indexed by the third-mode coordinates as in §4 of that note. The trace constraints are unchanged. For any nonzero joint Fourier test, let $w$ be its highest supported power. In the cycle used to isolate that term take sets in mode three of size $p=\lfloor c/(4w)\rfloor$ and internal sets in mode one of size $h=\lfloor a/(4w)\rfloor$ inside the first $r$ coordinates. The singleton endpoints select a nonzero entry, in different positions unless the coefficient is a multiple of the projection. The same cycle after $w$ differences gives the trace of a product with dimensions $p,hp,\ldots,hp,p$. The scalar case multiplies this by $w$, nonzero by choice. The product estimate of §2 there gives bias $q^{-\Omega_w(ac^2)}$ after differencing losses. This absorbs all $q^{za^2}$ tests and gives the stated error.

For the inverse branch use disjoint mode-two sets of size $\lfloor b/4\rfloor$ as shear row and column supports. In the notation of §3 there, the fixed half $J$ of mode four gives a matrix $A_J$ with $a\lfloor b/4\rfloor$ rows and $c\lfloor d/2\rfloor$ columns. Failure of full row rank has probability at most $4q^{-N/5}$. For this branch the $q^{-20c^2}$ claim concerns the law **after** excluding this event. The unconditional extra error is at most $4q^{-N/5}$. The conditioning is common to all tests and respects changes of basis in the first mode.

For a given top power $w$ keep $p=\lfloor c/(4w)\rfloor$ in mode three and let $h$ be a large constant in mode one. Use disjoint sets of size $l=\lfloor c/(8w)\rfloor$ for each edge inside each shear support and the free half of mode four. They fit since $b,d\ge c$. In the first $w$ differences the rectangular shear is square-zero, and the linear terms in $C$ are exactly equation (2) of §3 there. In the next $2w$ differences the corrections $-R A_P B_P$ in the constrained columns are affine on the chosen cosets because products of increments vanish by disjoint supports. Thus only the quadratic free terms survive. The same cyclic matching and scalar factor apply.

For the edge rank estimate the shear flattening has $al$ rows and at most $hl$ columns. Allow nullity up to $b_0=\lceil M c/a\rceil$, where $M$ is a sufficiently large constant. The ordered-list bound gives failure at most $q^{-(a-h)l b_0}\le q^{-Kc^2}$ for any desired fixed $K$ on choosing $M$ in terms of $K,w$ and taking $a$ sufficiently large. For each first-mode coordinate, quotienting the second random matrix by the projected kernel discards at most $b_0 l$ of its $l^2$ rows. This is at most half for sufficiently large $a$, uniformly in $c$. There are at most $hp$ columns. The same ordered-list bound allows a **constant** nullity here at failure probability $q^{-Kc^2}$ per coordinate. The total codimension of the edge output is therefore $O_{K,h,w}(c)$ by summing over the $p$ source indices and at most $h$ first-mode coordinates. The edges use disjoint entries as before.

The resulting cycle estimate before taking the $2^{3w}$-th root is bounded, up to fixed factors, by
$$
 q^{-Kc^2}+q^{O_{K,h,w}(c)}
       \left(q^{-hp^2/2}+4wq^{-\Omega_w(h^2p^2)}\right).
$$
Choose $K,h$ sufficiently large, then $a$ sufficiently large, to beat $q^{-(z+21)c^2}$ after the root. Fourier inversion proves the claimed conditional bound. The chosen powers are bounded by $2z+1$, so all choices can be uniform in the field.

## 5. From marginal estimates to a total algorithm

For each of the two dimensions put $Z_i=q^{h_i-1}$, computed on the source. Let $Y_i$ be the maximum of $Z_i-1$ over source marking products on which **both** dimension caps in §1 hold, with empty maximum zero. In the invertible case use the one comparison. These variables are invariant. In either branch the estimates imply
$$
 \mathbb E Y_i^4\le q^{-6a},\qquad
 \Pr(\text{some cap fails or final slice test fails})\le q^{-\delta c^2/2}.
 \tag{3}
$$
Here are details for the worst marking quantifier. In the invertible model apply (1) and the errors of §§3–4. In the singular model for a fixed pair of good ranks use (1) and §4. Each error contributes at most its probability or variation distance times $q^{4\delta c^2}$ to the capped fourth moment. Bad ranks on a uniformly chosen pair of nonzero vectors have probability at most $q^{-c^2/5}$ for large $a$, since a rank below half costs at least $(a/2)(b-a/2)$ or $(c/2)(d-c/2)$ powers of $q$ up to a constant. This is at least $cd/4$ in either case before constant losses. Sum over all nonzero pairs, using the probability $q^{-(2N-1)}$ of their simultaneous kernel equations. The loss is at most $q$ since there are fewer than $q^{2N}$ pairs. For the cap failure bound use (1) with threshold $q^{\delta c^2}-1$ and charge all distribution errors and bad ranks directly. Add the slice exception of §2. This proves (3).

The fast branch costs a polynomial times $B_j(1+Y_a)(1+Y_c)$. The constant term uses $\mathbb E B_j=O(1)$. For the other terms apply Cauchy–Schwarz or Hölder with exponents $2,4,4$, using (3) and $\|B_j\|_2=O(q)$. This bounds the mean uniformly without independence.

**Fallback.** Put $u=\min(a,\lceil\sqrt c\rceil)$ and $v=\lceil32 c/(au)\rceil$. For large $a$, $v\le c$. Mark independent ordered dual frames of sizes $u,v$ on modes one and three, minimizing the dimension of the endomorphism pair space of the $uv$ contractions of size $b$ by $d$. Try every independent ordered pair of target frames of those sizes. Compare those contractions by linear equations, skipping a dimension mismatch, and enumerate all invertible solutions. Undo each resulting pair of maps and compare the remaining two modes by the same procedure using all $bd$ slices of size $a$ by $c$. Verify frames and the tensor, emitting only normalized coset representatives. An unnormalized full map appears just once since its images of the chosen frames are unique. Only the target frames for the normalized representative can therefore produce an output for its coset.

Let $J_1,J_2$ denote the two source endomorphism space sizes. The minimizing choice is invariant in dimension and upper bounded by using initial coordinate frames on the original uniform source. The second dimension is invariant since all slices are used. As $uv\ge32 b/d$ and $bd\ge32 c/a$, §2 bounds both fourth moments by $2q^8$. The fallback costs at most a polynomial times
$$
            q^{au+cv}J_1J_2,\qquad
            au+cv=O(c^{3/2}+c^2/a^2).
$$
For the estimate distinguish $u=a$ from $u=\lceil\sqrt c\rceil$. The exponent divided by $c^2$ tends uniformly to zero as $a$ increases. The root mean square cost is at most a polynomial times $2q^{au+cv+4}$, so (3) and Cauchy–Schwarz pay for this entire branch. All enumerations can be streamed from linear systems. This proves the theorem. $\square$

## 6. Scope

Grouping distinguished modes into four blocks of equal opposite products and filtering Kronecker decompositions works as in §7 of [Higher](Higher.md). Omitting a singleton block gives the corresponding uniform subspace theorem whenever the basis flattening is injective, by conditioning at cost at most four. This includes a uniform $b$-space of $a$ by $c$ by $d$ tensors under the three ambient actions, since $acd=a^2b$. Neither grouping nor dualizing the block factors makes an arbitrary four-dimensional format satisfy the product equality.

The theorem covers a subfamily of [Li, Li, Qiao, Tao and Wang, Problem 1.8](https://arxiv.org/pdf/2604.00591#page=14). In particular this does not settle their problem in general. The proof uses the simultaneous mixing argument of Higher and shares its need for independent verification.

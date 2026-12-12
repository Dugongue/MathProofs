# Exact mean-time comparison of cubic and alternating forms by Fourier certificates

**Research draft.** Fix $k=\mathbb F_q$. Inputs are homogeneous cubic polynomials, symmetric trilinear forms or alternating trilinear forms on $V=k^n$. An equivalence is one invertible matrix acting in every slot, and for polynomials we require equality of coefficients.

**Theorem.** There is a deterministic algorithm listing all equivalences on **every** input pair. For uniform source $A$ its bit cost satisfies
$$
 \mathbb E_A\max_B T(A,B)\le q^{2n/3+O_q(n^{3/4})},\qquad
 \mathbb E_A\max_{A'\simeq A,B}T(A',B)\le q^{3n/4+O_q(n^{3/4})}.
$$
The second maximum includes arbitrary presentations of the source. No oracle or advice is supplied.

The [pointed search paper](../FixedFormsWidthsAndMeasurements/FixedForms.md) gives a faster square-root exponent on a high-density class, without a certificate that a missed collision rules out isomorphism. Here a high Fourier moment computed on a subspace certifies a hit for **every** possible transporter. We enlarge the subspace if necessary. A tail bound and an endomorphism estimate control exact completion. Both exponents remain linear in $n$ at fixed field size.

## 1. Kernel weights

Use the three laws of [pointed search, §1](../FixedFormsWidthsAndMeasurements/FixedForms.md), writing $A$ also for the polarized tensor in the cubic case. Thus $A$ is uniform alternating, uniform symmetric, or in characteristic three uniform symmetric subject to zero all-equal entries. Polarization takes the $uvw$ coefficient on $ux+vy+wz$, multiplying monomial types by $1,2,6$. We always check the original input.

Put $M_x=A(x,-,-)$ and $K_x=\ker M_x$. For nonzero $x$ write $b_x=\dim K_x$ on the symmetric side and $b_x=\dim K_x-1$ on the alternating side. For integer $d\ge1$ put
$$
        F_d(x)={b_x\brack d}_q,\qquad
        \mu_d=q^{-d(d+\epsilon)/2}\prod_{i=1}^d(1-q^{-i})^{-1},
$$
where $\epsilon=1$ for symmetric and $-1$ for alternating. The bracket counts subspaces and is zero when $b_x<d$. Define $f(0)=0$ and $f(x)=F_d(x)-\mu_d$ otherwise. Take $d=\lceil n^{1/4}\rceil$ unless specified.

For a uniform symmetric or alternating matrix on dimension $b$, killing a fixed $j$-space costs $jb-j(j-\epsilon)/2$ independent equations. Consequently the expected $d$-space count is $\mu_d\prod_{i=0}^{d-1}(1-q^{i-b})$ for $d\le b$. We use the bound $G(b,j)={b\brack j}_q\le4q^{j(b-j)}$ from the product formula. The probability of nullity at least $j$ is at most $4q^{-j(j+\epsilon)/2}$. Therefore any fixed positive moment of the $d$-space count is bounded by $q^{O(d^2)}$, since the count at nullity $j$ is at most $4q^{jd}$ and the quadratic tail is summable. This persists with a fixed number of initial rows and columns specified, as nullity is bounded by the nullity of the trailing square plus that fixed number.

## 2. A centered moment estimate

Put $h=d=\lceil n^{1/4}\rceil$. Given $2h$ nonzero labels $x_i$ of joint rank $w$, repetitions allowed, we claim
$$
        \left|\mathbb E_A\prod_{i=1}^{2h} f(x_i)\right|
                   \le q^{-\max(0,w-h)n+O_q(h^2d^2)} .
                   \tag{1}
$$
The main point is that a label in its own projective class can contribute to a centered correlation only if the kernel conditions have sufficient dependencies.

### Exposing a small part

Let $H$ span the labels and choose a complement $Y$. Expose the tensor entries having at least two indices in $H$. In a slice the initial rows and columns are then known, on the upper space $H$ for symmetric and $H/kx_i$ for alternating after quotienting by the automatic kernel. The trailing form on $Y$ is a linear combination with coefficients $x_i$ of $w$ independent uniform forms of the appropriate kind. In characteristic three no all-equal entry occurs in the trailing blocks.

Let $e_i$ be the dimension of the upper vectors killed by the entire slice in this description. This is determined by the exposure. After quotienting by these vectors the remaining nullity is that of the trailing combination restricted to a fixed $L_i\subseteq Y$ of dimension at least $n-2w$, with a known additive shift of the same symmetry type. To see this, split off a nondegenerate part of the upper square block by Schur complement. Its remaining radical rows pair independently with $Y$ since no upper kernel remains. Reduce their cross block to $[I\ 0]$. Splitting off the invertible doubled block leaves the shifted trailing form restricted to the common kernel of those rows.

Write $Z_{ij}$ for the number of $j$-spaces killed by this residual matrix. Then
$$
               F_d(x_i)=\sum_{j=0}^d
                     G(e_i,d-j)q^{j(e_i-d+j)} Z_{ij},
$$
omitting impossible terms, by choosing the intersection with the removed kernel, the projection to the remaining kernel and a graph modulo the intersection. In particular all coefficients cost at most $q^{O_q((h+d)^2)}$ each.

Call a label bad if its cross block into $Y^*$ is deficient in row rank. At every other label $e_i=0$ and the absolute conditional mean of $f(x_i)$ is at most $q^{-n+O_q(h+d^2)}$ by §1. At a bad label the trivial mean bound is $q^{O_q((h+d)^2)}$. For any specified set of bad labels of span dimension $b$, the probability of that event is at most
$$
                              q^{-bn/2+O_q(h^2)} .
                              \tag{2}
$$
Indeed for each such label some nonzero product $x_i*y_i$ in the symmetric or exterior square of $H$ vanishes against all of $Y$. Here $y_i$ is nonzero in the relevant upper space. These products span dimension at least $b/2$. Choose a basis of products and collect their at most two factors each. Every other product lies in the square of the space of collected factors, hence both its factors are in that space. This follows in an adapted basis by unique factorization in the symmetric case and by the support plane in the exterior case. The equations cost the product rank times $\dim Y$, and choices of all witnesses cost $q^{O_q(h^2)}$.

### Kernel constraints

In the product of $2h$ terms, write each as its conditional mean plus the difference from that mean. Suppose $a$ slots use the mean, of which $b_0$ are bad with span dimension $b$. Their combined cost including (2) gives an exponent saving of
$$
                            (a-b_0+b/2)n
$$
up to $O_q(h^2d^2)$. We next bound the other factors uniformly over such exposures.

Expand each of the $2h-a$ remaining centered variables using the displayed subspace count. It becomes a weighted sum of centered indicators of events that specified subspaces $J_i\subseteq L_i$ of dimensions at most $d$ are killed. Let
$$
 J=\sum J_i,\qquad r=\dim J,\qquad
 B=\sum_i x_i\otimes J_i\subseteq H\otimes J,\qquad
 s=\dim B-r.
$$
Here and below these sums use only the remaining slots. Choose a basis $y_1,\ldots,y_r$ of $J$ from their subspaces. Each vector has an assigned slot $i(j)$ containing it, and the tensors $x_{i(j)}\otimes y_j$ are independent, so $s\ge0$.

For fixed $r,s$ the total absolute contribution of these centered indicators, including the choices of their subspaces, is at most
$$
                             q^{-sn+O_q(h^2d^2)} .
                             \tag{3}
$$
Indeed the choices cost at most $q^{rn+O_q(h^2d^2)}$ by choosing the basis and then coordinates inside $J$. On the independent trailing forms the combined linear constraints have coefficient span
$$
                   \sum_i x_i\otimes(J_i*L_i).
$$
Its dimension is at least $(r+s)(n-2w-r)$ by projecting the second product onto $J\otimes(Y/J)$ using a complement of $J$. For each independent coefficient $x_i\otimes y$ with $y\in J_i$ the remaining argument ranges over the image of $L_i$, of dimension at least $n-2w-r$. Thus the joint probability is bounded by the negative power of $q$ for this rank even with shifts. Expanding the centering gives products of probabilities for subsets of events and separate individual probabilities for the omitted events. Their rank costs add to at least the same joint rank. The number and weights of the expansions, and all dimension choices, fit into $q^{O_q(h^2d^2)}$ since $r+s\le2hd$ and $h=d$.

### When centering forces zero

Extend the $r$ independent tensors above to a basis of $B$ by $s$ more tensors from individual slots. Let $D\subseteq H$ be the span of the labels of those $s$ extra tensors, of dimension at most $s$. Project the labels to $H/D$ and write them with bars. For any $y\in J_i$ a nonzero coordinate at $y_j$ forces $\bar x_i$ to belong to the span of $\bar x_{i(j)}$. Indeed the projected tensor $\bar x_i\otimes y$ lies in the span of the projected initial $r$ basis tensors.

Suppose a nonzero projected label occurs just once up to proportionality, at slot $i$. Then the constraint space of slot $i$ is independent of the sum of all others. To prove it extend the $y_j$ to a basis of $Y$ and inspect an unordered product position in the symmetric or exterior square. Contributions there after projection can come only from the at most two projective classes assigned to its two coordinates, with no class assigned outside $J$. If a nonzero contribution of slot $i$ is present, every other nonzero contribution belongs to at most one other class, linearly independent of $\bar x_i$. Cancellation is impossible. Projection is injective on the constraint space of $i$ since $\bar x_i\ne0$. This proves the independence. Uniform linear measurements in disjoint row spaces are independent, so the centered product then has expectation zero.

Consequently surviving terms have at most $(2h-a)/2$ distinct nonzero projected classes. The remaining labels span dimension at most $s+(2h-a)/2$. Restoring the mean slots gives
$$
             w\le s+(2h-a)/2+a-b_0+b
                  \le h+s+a-b_0+b/2
$$
since $b\le a$. Combining (2) and (3) with the conditional means proves (1), including the case of no centered slots.

## 3. A test on a subspace

For an $m$-space $S\le V$ write $\widehat f_S$ for normalized additive Fourier coefficients of $f|_S$ and put
$$
                         E_S=\sum_\chi |\widehat f_S(\chi)|^{2h}.
$$
For fixed $S$ we have
$$
                      \mathbb E E_S\le q^{-(h-1)m+O_q(n)} .
                      \tag{4}
$$
Indeed character orthogonality gives the average product of $2h$ values of $f$ over tuples in $S$ with the sum of the first $h$ vectors equal to the sum of the last $h$. There are $q^{(2h-1)m}$ such tuples. For joint rank $w$ the count is at most $q^{mw+O_q(h^2)}$ by choosing a spanning sublist. Zero arguments contribute nothing. Apply (1), using $m\le n$ and $h^2d^2=O(n)$, to get (4).

The test is
$$
                 q^{(2h-1)(n-m)} E_S<(\mu_d/2)^{2h}.
                 \tag{5}
$$
Every subspace $I\le S$ of codimension at most $n-m$ then has $|\mathbb E_{x\in I} f(x)|<\mu_d/2$. Indeed the average is the sum of the Fourier coefficients on its annihilator and Hölder gives (5). Taking $m\ge3n/5$ for large $n$, we have $\dim I\ge2m-n\ge n/5$. It follows that
$$
              \sum_{0\ne x\in I} F_d(x)\ge |I|\mu_d/3 .
              \tag{6}
$$
We will only need $m\ge\lceil 2n/3\rceil$.

The test costs $q^m\operatorname{poly}_q(n)$ on all inputs. Compute all $b_x$ in $S$ and transform one coordinate at a time along the additive group of the field. This costs $O_q(mq^m)$ arithmetic operations for the transform. For an exact rational test one may use integer arrays after clearing the common denominator of $\mu_d$. Fourier entries before normalization are sums of roots of unity of the fixed prime characteristic with integer coefficients of polynomial bit length. Multiplication and conjugation reduce in the fixed cyclotomic field. The power sum is rational by character orthogonality, and the $2h$ powers and final sums still have polynomial bit length.

For worst presentations, restriction groups the full Fourier coefficients by their characters on $S$. Thus
$$
                E_S\le q^{(2h-1)(n-m)}E_V
                \tag{7}
$$
by Hölder on each fiber. We use (7) in the probability bound only. The actual test always transforms the $m$-space alone.

## 4. Records and the admissibility check

Fix a large absolute constant $D$ to be specified in §6. For the symmetric laws skip vectors satisfying $x\in K_x$. In the alternating case skip none. Every other $x$ with $b_x\ge d$ is tried as follows. Cap $b_x$ at $C\sqrt n$ with $C$ a sufficiently large constant depending on $D$, and cap an auxiliary kernel dimension at $J_*=C n^{3/8}$. A violation of the first cap at a tried vector gives no record.

Choose an ordered independent list of $d$ labels in $K_x$ with independent images in $W=V/kx$. Try all such lists. The matrices $B_i$ at these labels descend to $W$ since $x$ is in their kernels. Use as first matrix one of these $B_i$ with nullity at most $J_*$, trying every such position. Let $J$ be that kernel and $S_0$ the span of the projected list. Begin the flag construction of [pointed search, §4](../FixedFormsWidthsAndMeasurements/FixedForms.md) with $U_0=S_0+J$, trying every ordered basis extending the given list. All these enumerations cost
$$
                        q^{O_q(d\sqrt n+(d+J_*)^2)}
                              =q^{O_q(n^{3/4})}
$$
per vector, using integer rounding for the caps.

We recall the construction to clarify the success condition. Form $H_i=\sum_j B_j U_i$ and $U_{i+1}=B_1^{-1}(H_i)$ by full preimage. Require both flags to reach the whole spaces. The successive range quotients are based by the first independent images of the ordered domain quotient vectors. The domain quotients for $i\ge1$ embed via $B_1$ in $H_i/H_{i-1}$, and $U_1/U_0$ identifies with $(H_0\cap\operatorname{im} B_1)/B_1 U_0$. Use row reduction for these subquotients. In adapted lifts of the graded bases minimize the matrix tuple under upper block unitriangular basis changes $P,Q$ by scanning each output row left to right. The equations $P B_j=R_j Q$ in those coordinates are linear at each step with previous output entries fixed. Require uniqueness of the minimizing pair and use it to recover the basis of $W$.

As proved there, success follows if the joint image of every nonzero proper $U\le W$ has dimension strictly larger than $\dim U$ and the joint images span $W^*$. Indeed the preimage has dimension at least that of $H_i$, and a difference from uniqueness would give endomorphisms fixing the matrix equations and killing $U_0$ on the domain, contradicting expansion on the kernel and image. Only the explicit tests are performed.

For alternating inputs use the lift from that paper. Changing a section changes the form by $\lambda\wedge M_x$ on $W$ for a covector $\lambda$, and this map is injective since $M_x$ has rank at least four under the cap for large $n$. Minimize the lifted array by linear equations. In the symmetric cases lift by orthogonality to $x$ when $M_x(x,x)\ne0$. Otherwise the functional $M_x(x,-)$ on $W$ is nonzero by the skip rule. Choose the first quotient basis vector where it is nonzero, try **all** $q$ lifts of it, and lift the others uniquely by orthogonality to that lift under $M_x$. This includes characteristic two. Prepend the actual vector $x$ and keep the original input in the resulting basis as key. Thus every occurrence transports to a tried occurrence, and key equality supplies a verified map by matching bases.

For a given $S$ require also that the skipped nonzero vectors in it have total weight strictly below $q^{2m-n}\mu_d/3$, and that every nonskipped nonzero vector in it of positive weight has a record. These requirements are explicitly checked. With (5) they ensure by (6) that **every** subspace $I$ under consideration has a successful point.

### Global tail for the extra checks

Except with probability $q^{-Dn}$, the two additional requirements hold for all $S$ and all $m\ge\lceil2n/3\rceil$. Here and below dimensions are sufficiently large depending on $q,D$.

* The cap on $b_x$ holds everywhere with failure probability at most $q^{-(D+2)n}$ by §1 and a union bound. For a fixed $x$ use a basis beginning with $x$. On its complementary square the slice is uniform and passing to the full slice increases the nullity by at most one.
* In a symmetric law the number of vectors with $x\in K_x$ is less than $q^{n/6}$ except at cost $q^{-(D+2)n}$. For a fixed independent $t$-tuple the conditions kill at least $t(n-1)$ entries, using the two equal and one different index positions. Thus the expected number of such ordered tuples is at most $q^t$. If the exceptional set has at least $q^{n/6}$ elements it contains at least $(q^{n/6}/2)^t$ independent tuples for fixed $t$ and large $n$. Choose $t>6(D+3)$. Under the nullity cap each weight is at most $q^{O_q(n^{3/4})}$. This gives the required strict skip bound.
* For each fixed $x$ condition on its slice. For eligible $x$, choose just one admissible list of $d$ labels from that data. Take a complement to $kx$ containing the list and identify it with $W$. The restriction to this complement is still a uniform tensor of the same law, since in the adapted basis its entries are disjoint from the fixed slice. The $d$ matrices restricted further to a complement to their labels in $W$ are independent uniform symmetric or alternating matrices. Nullity on $W$ is at most $d$ plus nullity on this last square. Thus failure of all $d$ auxiliary kernel caps has probability at most
$$
               4^d q^{-d(J_*-d-1)^2/2}\le q^{-(D+3)n}
$$
for large enough $C$.
* The strict expansion and joint spanning test for this same family fails with probability $q^{-\Omega(dn)}$. For details put $b=n-1$. A failure gives nonzero $U,T\subset W$ of dimensions $l,j$ with $l+j\ge b$ and all $B_i$ vanishing on $U\times T$. Arrange $l\ge j$ by symmetry. There are at most $16q^{2lj}$ such pairs for these dimensions. Set $t=\dim(T\cap S_0)$ and project outside $S_0$. The products of spaces of dimensions $a_1,a_2$ in a symmetric or exterior square span at least $(a_1-1)a_2/2$ dimensions, by counting in bases extending their intersection. Thus in the blocks with two outside indices the rank is at least $d(l-d-1)(j-t)/2$. Restricting the last input to $T\cap S_0$ adds at least $(d-1)t(l-d)/2$ equations in the blocks with one outside index, by multiplying $S_0$ with this intersection and testing against the projected $U$. These positions avoid all-equal entries. The surplus is at least $(d-1)(l-d-1)j/2-2lj=\Omega(dn)$ since $l\ge b/2$. Sum over dimensions.

Summing the last two bounds over all nonzero vectors proves the global claim. All bad events used for the algorithmic conclusion can be taken invariant, since that conclusion quantifies over all subspaces and all labels, and all branch choices are tried.

## 5. Growing the tested space

Try each integer $m$ from $\lceil2n/3\rceil$ to $n$, using a coordinate $m$-space $S$ in the source. At the first successful set of tests, enumerate records also on a coordinate $m$-space of the target. For every transporter $g$ the intersection of $S$ with the inverse image of that space has dimension at least $2m-n$. The certificates force a successful source vector in it. Every transporter therefore appears when sorting and joining keys and verifying the resulting maps. Remove duplicates. If no stage succeeds, use §6.

At stage $m$ the work apart from matched pairs is at most $q^{m+O_q(n^{3/4})}$. In a join, for each source occurrence and each possible transporter the target vector is determined. Thus the same bound times the stabilizer order controls the additional work. By [pointed search, §5](../FixedFormsWidthsAndMeasurements/FixedForms.md), the expected number of nonscalar automorphisms is $q^{-\Omega(n^2)}$. Indeed its union bound sums individual preservation probabilities, using the independent coefficients on triples with mutually distinct indices. This applies to every law here and makes the total nonscalar contribution negligible even charging the largest stage unconditionally. There are at most $q-1$ scalars.

For the fixed presentation, Markov applied to (4) gives probability of failure at stage $m$ at most
$$
      q^{-Dn}+\min\{1,q^{(2h-1)(n-m)-(h-1)m+O_q(n)}\}.
$$
Here $(2/\mu_d)^{2h}=q^{O_q(hd^2)}$ is absorbed. For any presentation, (7) and (4) at dimension $n$ give the simultaneous failure upper bound
$$
      q^{-Dn}+\min\{1,q^{(4h-2)(n-m)-(h-1)n+O_q(n)}\}.
$$
In the latter statement the event is that some presentation fails the test at that stage. The two exponents are respectively $h(2n-3m)+O_q(n)$ and $h(3n-4m)+O_q(n)$. Charge each stage after the first to failure of the preceding stage. In each bound the sum through the respective threshold $2n/3$ or $3n/4$ plus $C_q n^{3/4}$ fits the claimed time. Beyond that point the second term decreases geometrically even after multiplication by $q^m$, for a sufficiently large constant $C_q$. The first term contributes negligibly. At $m=n$ even the simultaneous failure probability is at most $2q^{-Dn}$.

## 6. Completing every input

Take $s=50$. For each independent ordered $s$-tuple of source labels $x_i$ consider the simultaneous endomorphism space
$$
             \mathcal E=\{(P,Q):P M_{x_i}=M_{x_i}Q\text{ for all }i\}.
$$
Choose a tuple minimizing its dimension and put $Z=|\mathcal E|$ there. This number is invariant. Try all independent ordered target tuples $y_i$. For their slices $N_{y_i}$ solve $P M_{x_i}=N_{y_i}Q$. Skip spaces of dimension different from the minimum, since the presence of an invertible solution identifies this space with $\mathcal E$ by composition. Otherwise enumerate all solutions, verifying each invertible $Q$ as a map on the original inputs with $Qx_i=y_i$. Every genuine transporter occurs with $P=Q^{-\mathsf T}$. The work is at most $q^{sn} Z\operatorname{poly}_q(n)$, including selection.

We prove $\mathbb E Z^2\le q^{O_s(n)}$ by using the original first $s$ coordinate labels as an upper bound. For an endomorphism $T$ greedily choose vectors $v_i$ such that the $v_i,Tv_i$ together are independent, stopping when stuck or when $j=\lfloor n/4\rfloor$ vectors have been chosen. If stuck earlier, $T$ is scalar modulo the span $L$ of these $2j$ vectors. Indeed every vector outside $L$ has its image proportional to itself modulo $L$. Adding elements of $L$ shows that $T(L)$ projects into every line of the quotient, hence to zero. The induced operator preserves all lines and is scalar. Thus $T$ differs from a scalar by rank at most $2j$. The number of possibilities for a given $j$ is at most $q^{4nj+O(1)}$, by factoring through dimension $2j$, also valid with a harmless $O(n)$ in the exponent at the cutoff by trivial counting.

For a pair $(P,Q)$ use $T=Q$ or $P^{\mathsf T}$, whichever gives more vectors. On a free symmetric or alternating matrix $M$, $PM=MQ$ costs at least $j(n-2j)$ equations. Indeed it says that applying $Q$ to one argument is equivalent to applying $P^{\mathsf T}$ to the other. Test with $v_i$ on the chosen side and complementary basis vectors outside $L$ on the other. Entries at $Tv_i$ and these complementary vectors are distinct free entries. The opposite terms all have a $v_i$ index. In the actual $s$ slices, the squares outside the first $s$ indices are independent uniform. Fixing all remaining entries costs at most $sn$ in rank per slice relative to the free matrix estimate, even in characteristic three.

To count the second moment take two endomorphism pairs and the largest $j$ across all four operators. There are at most $q^{16nj+O_s(n)}$ choices. Imposing just the selected pair on the $s$ slices costs at least $s j n/2-s^2 n$ equations. Since $s/2>16$, summing proves the bound. Choose $D$ larger than $2s$ plus the constant in this second-moment exponent plus ten. Cauchy–Schwarz with the simultaneous failure probability in §5 pays for the entire completion stage, even maximizing over presentations and targets. Bounded small dimensions can use exhaustive search. This proves the theorem. $\square$

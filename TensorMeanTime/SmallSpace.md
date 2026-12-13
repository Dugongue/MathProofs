# Exact polynomial-space search near a prescribed mode map

**Research draft.** Write $A,B$ for trilinear forms on three distinguished $n$-spaces over $k=\mathbb F_q$. An isomorphism has three invertible mode maps from source to target. Specify any one mode, a linear map $L$ there, possibly singular, and an integer $0\le r\le 3n/4$. List every isomorphism whose map $f$ in this mode satisfies
$$
                         \operatorname{rank}(f-L)\le r.             \tag{1}
$$
Neither the agreement space nor any corresponding point is supplied.

**Theorem 1.** There is a uniform deterministic classical algorithm, correct on every input, using polynomial working space in $n,\log q$ and write-only output without repetitions. Let $T_r(A)$ be the worst running time over all presentations of $A$, all targets, all choices of mode and every $L$. For uniform $A$, absolute $c,\gamma>0$ and a polynomial $P$,
$$
 \Pr[T_r>q^r P(n,q)]\le q^{-\gamma n},\qquad
 \|T_r\|_p\le q^rP(n,q)\quad(1\le p\le c\sqrt n).
$$
The radius may also be chosen adversarially by taking the maximum of $q^{-r}T_r$ inside the norm. The bound is polynomial for fixed $r$, and gives exact square-root time at $r=\lfloor n/2\rfloor$. The field dependence in time is polynomial in the size of the field.

**Theorem 2.** On an unmarked cube, there is a uniform deterministic polynomial-space test for even order of the automorphism group modulo scalars. On the even outcome it also lists every automorphism. The same conclusions on time hold with $r=\lfloor n/2\rfloor$. Under the promise that the quotient is trivial or of even order this gives the entire automorphism group in both cases.

Both statements extend to left-right equivalence of uniform $n$-dimensional spaces of square matrices of side $n$. In (1) the map can be on a constituent space or on the pencil labels in given bases, using the corresponding tensor convention.

The proof uses [the unmarked search estimates](Unmarked.md), abbreviated U, and [the cube tail argument](Cubes.md), abbreviated C. The eigenvalue argument in Theorem 2 comes from the earlier *Advice* study, §5. The additional step here is a deterministic construction of inexpensive fully usable subspaces down to dimension **one**, with enough confidence to cover all presentations. At small radii, a mean-cost estimate for a randomly chosen point cannot directly survive the union over presentations.

## 1. A family of small subspaces

We recall the source estimates from U §§1–4. Put $b=200$ and let $\mathcal F$ be the family of codimension-$b$ restrictions of the chosen label space $X$ there. It has size $J\le n^{12}q^{12b}$ and every subspace of dimension at most 12 lies in some member. For each $F$ the bad set $B_F$ of projective points and nonnegative weight function $w_F$ extended by zero outside $F$ are computed conceptually from $A|_F$ alone. They need never be enumerated. Except with probability $q^{-\Omega(n)}$ the following hold simultaneously, invariantly over presentations.

* Every point outside $\bigcup_F B_F$ passes the exhaustive source tests of U §1. For a passing point $x$, one arbitrary target record at its prescribed image $y$ suffices against its source list to recover every transporter taking $x$ to $y$. Failure at the target rules out a transporter with this image.
* $|B_F|\le q^{n/8}$ and $\sum_x w_F(x)\le q^{n+O(1)}$. By U (4), the squared cost of producing the source list and checking success at $x$ is bounded by $\operatorname{poly}(n,q)\sum_F w_F(x)$, with a unit overhead allowed. Production can be streamed in polynomial space.

Take $d=r+1$, $e=n-d$, so $e\ge n/4-1$. We use graphs
$$
 U_z=\{(a,D_z a):a\in k^d\},\qquad (D_z)_{ij}=z_{i-j},
$$
where $z\in k^{n-1}$ specifies the diagonals of an $e\times d$ Toeplitz matrix. For uniform $z$, $D_z a$ is uniform for each nonzero $a$. Indeed the first nonzero coefficient of $a$ gives a fresh pivot in each successive row. Conditional on a fixed restriction satisfying its two numerical bounds, a fresh uniform graph hits $B_F$ with probability at most $q^{n/8-e}$ by a union bound. Its average $w_F$ over the projective points has expectation $q^{O(1)}$ by summing over representatives with first component normalized. By Markov's inequality the fraction of seeds hitting $B_F$ or exceeding an appropriate $\operatorname{poly}(n,q)$ threshold on that average is at most $1/(8J)$ for sufficiently large $n$. Call these seeds bad for $F$.

## 2. Obtaining enough trials from the tensor

The same bank of independent symbols conditional on **each single** $A|_F$ as in U §4 suffices, with a change of extension degree. Use an extension of power-of-two degree $m\in[n,2n)$ over $k$. In each block of $m$ entries of every basis slice, apply the $b$ Moore rows from U to the $n$ resulting extension symbols. On the annihilator of $F$ this has full rank by the linearized polynomial argument there. It supplies
$$
                bm\lfloor n^2/m\rfloor\ge 200(n^2-2n)
$$
independent uniform ground symbols conditional on that restriction. There is no assertion of joint independence from all restrictions.

All power-of-two extensions here are deterministic quadratic towers constructible in $\operatorname{poly}(n,q)$ time and polynomial bit space. In characteristic two start with an element $a$ of absolute trace one found by enumeration. Adjoin a root $u$ of $X^2+X+a$ and continue with $au$, whose relative trace is $a$. In odd characteristic start with a nonsquare and adjoin its square root. Obtain a nonsquare of the first quadratic extension by enumeration. Thereafter $-1$ is a square in the current field, so the next square root of a nonsquare is itself nonsquare by its norm. Arithmetic by recursive quadratic multiplication has polynomial cost.

Use $100n^2$ of those symbols, encoded injectively as a binary string of length $N=100n^2\lceil\log_2 q\rceil$. Apply the explicit seeded extractor of [Guruswami, Umans and Vadhan, Theorem 5.10](https://salil.seas.harvard.edu/sites/g/files/omnuum4266/files/salil/files/acm2009.pdf) with required min-entropy $K=\lfloor 50n^2\log_2 q\rfloor$ and error $\epsilon=2^{-\lceil\log_2(8J)\rceil}$. It gives at least $\lfloor K/2\rfloor$ output bits from a seed of length $O(\log N+\log(1/\epsilon))$, in polynomial time. Interpret its output modulo $q^{n-1}$ as a graph index. For uniform output bits the distance from uniform graph indices is at most $q^{n-1}2^{-\lfloor K/2\rfloor}\le 1/(8J)$ for large $n$.

The actual algorithm enumerates **every** extractor seed. For a fixed restriction satisfying its bounds, fewer than $2^K$ bank strings can give a fraction of bad graph indices above $1/(2J)$. Otherwise take the uniform distribution on those strings. It is a source of min-entropy at least $K$, yet a uniform extractor seed would give bad probability above $1/(2J)$, contradicting the upper bound $1/(8J)+\epsilon+1/(8J)$. The conditional probability of such a bank is therefore at most $q^{-50n^2}$. This estimate uses the conditional uniformity of the bank, including its possibly nonbinary alphabet.

Take a union bound over $J$ restrictions, the three orientations, $r$ and at most $q^{3n^2}$ presentations. Together with §1 this leaves a single exceptional event of probability $q^{-\Omega(n)}$. Elsewhere, for each presentation and radius at most half of all enumerated seeds are bad for even one restriction. Hence some graph passes at all points and has total squared cost at most $q^r\operatorname{poly}(n,q)$. The construction never needs to identify individual bad sets. The use of an extractor here is deterministic and requires no auxiliary advice.

## 3. Searching on a graph

Stream each trial graph with budget doubling as in U §6. Require all source branches to pass and bound the sum of squared generation costs, beginning at budget $q^r$. On an accepted graph $U$, for each projective $x\in U$ with $Lx\ne0$ compare its source list against one target record at $[Lx]$. Recover all realizing maps, check them against the original tensors and (1), and require $x$ to be the first projective point of $U\cap\ker(f-L)$ in a fixed echelon convention. This last point is found by linear algebra. Remove local repetitions by rescanning earlier source occurrences with the same target record.

Indeed (1) forces the intersection to be nonzero and any nonzero vector there has $Lx=fx\ne0$. Thus every requested transporter is found exactly once. Candidates discarded by (1) also cause no difficulty. The target work per point is polynomial, and matches and rescans are bounded by the squared source budget times $\operatorname{poly}(n,q)(1+|\operatorname{Aut} A|)$ as in U. C §4 bounds the chance of any nonscalar automorphism by $q^{-n^2+O(n)}$. The trial count is polynomial, so the fast time follows on the common good event.

### Total fallback

For clarity we describe the changes to C §§4–5 needed to retain polynomial space and all the stated moments. In round $D$ use the same caps and intersection parameter $b_D=O(\sqrt{Dn})$ as C, distinct from the constant $b$ above. Scan a coordinate space of dimension $r+b_D$ in the chosen source mode. Require fewer than $(q^{b_D}-1)/(q-1)$ empty source points. The rejection bound $q^{-3Dn}$ in any presentation follows directly from the global counts in C. At each successful point with $Lx\ne0$ compare **one** source occurrence to the **entire** C target list at $[Lx]$. Here the complete lists of C transport as sets. A transporter satisfying (1) has an agreement space meeting the scanned space in dimension at least $b_D$. Require the first successful point in the span of the first $b_D$ echelon basis vectors of that intersection. This costs $q^{O(b_D)}$ times a polynomial. Rescan locally to eliminate repetitions. Each round costs
$$
        q^{r+O(\sqrt{Dn})}\operatorname{poly}(n,\log q)(1+|\operatorname{Aut} A|).
$$

Run through $D_0=\lfloor c_0\sqrt n\rfloor$ as in C, reducing $c_0$ so $r+b_D\le n$ for large $n$. Finish after exhaustion by C §5 in full, filtering each map by (1). The scan and completion estimates of C §5 are unchanged. In the round sum the first round has exponent $r+O(\sqrt n)$ and each later round gains $-3(D-1)n/(2p)$ in its norm exponent by Cauchy–Schwarz. Thus for $p\le c_1\sqrt n$ the fallback has norm at most $q^{r+O(\sqrt n)}\operatorname{poly}(n,\log q)$. Bounded dimensions may use exhaustive search.

Interleave both algorithms in dry runs, replaying the first successful method for output. On the common exceptional event of probability $\le q^{-\gamma n}$ the fallback has restricted norm bounded by its $2p$-norm times $q^{-\gamma n/(2p)}$, absorbing the square-root overhead for sufficiently small $c$. This works also for the maximum over radii by summing their normalized moment bounds, losing at most a polynomial. Both implementations stream their lists. This proves Theorem 1.

## 4. An unmarked consequence

For a nonzero form the scalar subgroup consists of triples with product one. Run Theorem 1 on $(A,A)$ in all three modes at radius $\lfloor n/2\rfloor$, taking $L=aI$ for each nonzero field element $a$. If any nonscalar automorphism is found, invoke complete polynomial-space listing from U with storage parameter zero. Count the list and divide by the scalar subgroup size to decide parity, repeating for output as necessary.

If the quotient has even order, an involution in it lifts to a triple with $F_i^2=a_i I$ and $a_1a_2a_3=1$. In odd characteristic some $a_i$ is a square. That operator is diagonalizable with at most two eigenvalues. In characteristic two subtract a scalar square root to obtain a square-zero operator. In either case some rational eigenspace has dimension at least $\lceil n/2\rceil$, forcing detection. Therefore no detection certifies odd order. Handle the zero form directly by group enumeration.

The full listing call, including the zero case for $n\ge2$, is restricted to the nonscalar event. Its $p$-norm contribution is at most
$$
           q^{n+(-n^2+O(n))/(2p)}\operatorname{poly}(n,q)
$$
by Cauchy–Schwarz and U at $2p$, negligible throughout the claimed range after reducing $c$. Conditioning on injectivity of a uniform pencil gives a uniform image space and uniquely determines the label map from any realizing ambient pair, proving the matrix-space assertions. $\square$

## Scope

The rank condition supplies a way to compute the corresponding target point at every possible agreement. For unrestricted transporters that correspondence is unknown. One can see the limitation of replacing a single center by a short universal list. For uniform $f\in\mathrm{GL}_n(k)$ and any fixed $L$, a union bound over $(n-r)$-spaces gives
$$
 \Pr[\operatorname{rank}(f-L)\le r]\le 16 q^{r(n-r)-n(n-r)}
                                    =16 q^{-(n-r)^2}.
$$
Indeed a uniform matrix must agree with $L$ on the specified space, and conditioning on invertibility costs a factor at most four. Thus a fixed universal list at half radius would require exponentially many centers in $n^2$. This argument leaves tensor-dependent centers open. The general unmarked polynomial-space square-root question, including certification of negative instances and exclusion of odd-order projective symmetries, remains unresolved by these results.

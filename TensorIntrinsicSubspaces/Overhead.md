# Polynomial overhead for deterministic tensor search

**Research draft.** Fix a finite field $k=\mathbb F_q$ and put $0\le s\le\lfloor n/2\rfloor$. For ordinary three-tensors on three distinguished copies of $k^n$ there is a uniform deterministic algorithm listing every isomorphism exactly on every input pair. With $q^s\operatorname{poly}_q(n)$ bits of workspace and a write-only output stream it satisfies
$$
 \mathbb E_A\max_{A'\simeq A,\ B\simeq A} T(A',B)
                  \le q^{n-s}\operatorname{poly}_q(n).
 \tag{1}
$$
Here $A$ is uniform. In particular the average search bound for two arbitrary presentations of the same tensor is $q^{n/2}\operatorname{poly}_q(n)$ at the high-space end. The time includes listing all automorphisms.

There are two extensions.

1. For **arbitrary targets** the same uniform algorithm satisfies
$$
 \mathbb E_A\max_{A'\simeq A,\ B} T(A',B)
                  \le q^{n-s+O_q(\sqrt n)} .
 \tag{2}
$$
2. With **polynomial nonuniform advice** depending only on $n,q$, the stronger $q^{n-s}\operatorname{poly}_q(n)$ bound holds in (2), still with exact deterministic answers. The advice is a polynomial list of changes of coordinates.

These statements also hold for uniform $n$-dimensional spaces of square matrices of side $n$, allowing arbitrary bases, under left-right equivalence. The polynomial-space endpoint $s=0$ here has exponent $n$. The faster [polynomial-space walk](../TensorSpaceAndWidth/LowSpaceSearch.md) allows a small probability of omitting maps.

The issue addressed here is the overhead for difficult marked points in the [deterministic algorithm](../ExactAverageTensorSearch/ExactAverage.md). It can take $q^{O_q(\sqrt n)}$ steps at a single point. A typical point is much cheaper. A fixed coordinate subspace need not sample typical points after a change of presentation. We construct trials using some entries of the object itself. Most of the proof concerns the dependence between those entries and the cost being sampled.

## 1. Records and missed points

Use the twelve-vertex version of the pointed records in [exact average search, §2](../ExactAverageTensorSearch/ExactAverage.md), with the following refinement. At an invertible slice $A(x)$ of an injective pencil, set $S=A(x)^{-1}A(k^n)$ and $H=S\cap S^\perp$ for the trace product. Decline on $I\in H$ or if $h=\dim H>t=\lceil 2\sqrt n\rceil$.

* At $h=0$ use the inverse Gram contraction and its projection. At $h=1$ use [invertible recovery, §§1,5](../TensorSearchAndDeterminants/AverageRecovery.md) with the polynomial degree cutoff three. The argument there for a specified nonzero hull vector uses only powers through degree $h+2$. Thus at dimension one there are at most $q^4$ polynomials in its union bound, with a fixed minimal-polynomial cutoff. These two cases cost polynomial time and have combined unconditional failure, given an invertible slice, at most $q^{-n}\operatorname{poly}_q(n)$, including the exceptional events $I\in H$ and $h>t$ by the first-row and hull-tail estimates there.
* For $2\le h\le t$, try all ordered pairs $C,D$ in the hull and use the word records for pairs generating the whole matrix algebra. To bound failure when $I\notin H$, sum over at most $q^{2n}$ ordered coefficient pairs independent modulo the identity direction. After changing the coefficient basis with first element $I$, the two corresponding matrices are independent uniform matrices followed by $n-3$ independent uniform draws. When the pencil is injective, $C,D$ are independent and each further draw must be orthogonal to both. This costs $q^{-2(n-3)}$. The probability that two uniform matrices fail to generate is $q^{-n}\operatorname{poly}_q(n)$ by §3 of the same paper. Thus the loss here too is at most $q^{-n}\operatorname{poly}_q(n)$.

At a singular slice follow all independent prefixes of the cyclic kernel path from $x_1$ through $x_{12}$, in order $X,Y,Z,X,\ldots$, with kernel cap $t$. Use [the pencil shortcut, §§3–4](../ExactAverageTensorSearch/Rectangular.md). The fixed-root failure bound is $q^{-n}\operatorname{poly}_q(n)$. Indeed with bounded path length the dependent-step and conditioning losses of [the path calculation, §§4,6](../TensorSearchAndDeterminants/SingularSlices.md) are constant powers of $q$, the endpoint pencil failure is $O_q(nq^{-n})$, and excessive corank anywhere costs at most $12q^{n-t^2}$. Noninjective pencils have empty lists everywhere and occur with probability at most $q^{n-n^2}$.

Let $F_0(A)$ count all empty projective points. By the union of the preceding bounds
$$
                \mathbb E F_0(A)\le\operatorname{poly}_q(n).
 \tag{3}
$$
Keep all occurrences of records. As in the cited proofs, choices transport to choices, and a fixed source occurrence suffices when all target occurrences at its image are tried. Equal records give the realizing maps by matching bases, allowing the two scalar choices in the matrix-algebra case.

## 2. Weights and their global bound

Assign an invariant integer weight $w(x)$ at each projective point. Give weight one to a noninjective pencil. Otherwise at an invertible slice use $1+q^{10\min(h,t)}$. At a singular slice let $P(x)$ count independent path prefixes including the root under the cap, and use $1+P(x)^3$. All weights are at most $R=q^{O_q(\sqrt n)}$. The time to determine the weight, enumerate records and test emptiness is at most a polynomial times the weight. At each singular prefix, discarded dependent children lie in the span of a bounded number of old vertices and cost $O_q(1)$ inspections. Polynomial factors also absorb the extension field choices in the endpoint pencil. The number of occurrences at a point is at most $\operatorname{poly}_q(n)w(x)^{1/3}$. All procedures are depth-first with polynomial space.

Here are global properties used in the proof. They hold simultaneously except on an invariant source event of probability $q^{-\Omega_q(n)}$.

1. The pencil is injective and in every mode all slice coranks $b(v)$ are at most $t$. For each fixed constant $a$ needed below, the mean of $q^{a b(v)}$ over the points in each mode is bounded by a constant depending on $a,q$. Indeed the tail at a fixed point is at most $4q^{-j^2}$ at level $j$, and distinct points give independent matrices. Apply the second moment bound to the average.
2. At invertible points the sum of $q^{10\min(h,t)}$, divided by the number of all projective points, is bounded by a constant. Apply the [empirical hull law, Theorem 1](../ExactAverageTensorSearch/GramConsequences.md) with total variation tolerance $q^{-n/4}$. The limiting weighted sum converges by its quadratic tail, and the error is at most $2q^{10t-n/4}$.

For any subspace $F\le X$ of fixed codimension $c$, consider the incidence graph on the three projective spaces of $F,Y,Z$ obtained from the restricted tensor. Two points in distinct modes are adjacent if their contraction vanishes in the remaining mode. At each vertex the degree is at most $2q^{c+b(v)}$ because restricting a matrix on either side loses at most $c$ in rank. Let $P_F(x)$ count all independent prefixes of the same lengths in this graph, without a cap, for $x\in F$. Then
$$
              \sum_{[x]\in\mathbb P(F)} P_F(x)^3=O_{c,q}(q^n).
 \tag{4}
$$
To see this, bound the number $p_j(v)$ of unrestricted length-$j$ walks by the recursion $p_0=1$, $p_{j+1}(v)=\sum_{u\sim v}p_j(u)$. For any fixed $a\ge1$, Hölder and then Cauchy–Schwarz give
$$
 \sum_v p_{j+1}(v)^a
 \le \sum_{v\sim u}^{\rm ordered}\deg(v)^{a-1} p_j(u)^a
 \le
 \left(\sum_v\deg(v)^{2a-1}\right)^{1/2}
 \left(\sum_u\deg(u)p_j(u)^{2a}\right)^{1/2}.
$$
The last sum is bounded by $(\sum\deg^2)^{1/2}(\sum p_j^{4a})^{1/2}$. Induct for bounded $j$ using property 1 for the finitely many required exponents. This also applies with $F=X$. Consequently the average of $w$ is bounded on the same event.

For $x\in F$ and $A(x)$ invertible let $h_F$ be the trace hull dimension for $A(x)^{-1}A(F)$. The Gram radical dimension changes by at most $c$ on restriction, by deleting $c$ rows and columns. Define the partial weight $w_F$ as zero off $F$, and on $F$ use $1+q^{10h_F}$ in the invertible case and $1+P_F^3$ in the singular case. These weights depend only on $A|_F$. On the global event every $w_F$ has full-space average $O_{c,q}(1)$ and maximum $q^{O_{c,q}(\sqrt n)}$. The latter follows from the degree bound and $h_F\le h+c$ after also requiring $h\le t$ at every invertible point. This extra requirement costs $q^{-\Omega(n)}$ by the per-point hull bound and a union bound, counting $I\in H$ separately by taking an $(h-1)$-space of hull vectors disjoint from $I$ when necessary.

## 3. Paths hitting the withheld subspace

Fix $c$ constant. Except with probability $q^{-\Omega_q(n)}$, simultaneously for every $c$-space $W\le X$, fewer than $q^{n/4}$ independent prefixes have their $X$-span meeting $W$ nontrivially. Here and below this assertion is combined with the global corank cap.

Fix $W$ and a constant integer $r>4(c+2)$. Under the cap, at most $q^{O_q(\sqrt n)}$ prefixes pass through any fixed vertex, by the degree bound in both directions. If at least $q^{n/4}$ prefixes have the indicated intersection, choose $r$ successively so that no vertex of a new prefix belongs to the span of the preceding prefixes in its mode, including $W$ in mode $X$. Each excluded span contains $O_{q,c,r}(1)$ points, so there are at least $(q^{n/4}/2)^r$ such ordered selections for large $n$.

Truncate each prefix at its first vertex dependent on the earlier vertices in its mode, including all previously **truncated** prefixes and $W$ in mode $X$. Such a vertex exists by the required intersection, and the root is independent. Each truncation has at most $q^{O_q(\sqrt n)}$ continuations on the capped input. Hence there are at least $q^{rn/4-O_{q,r}(\sqrt n)}$ distinct ordered truncated configurations.

Their expected number is $O_{q,r,c}(1)$ without conditioning on the cap. Indeed for $j$ total edges the $r$ roots and $j-r$ fresh endpoints cost at most $q^{nj}$ choices. Dependent endpoints and lengths cost constant factors. In each cyclic edge orientation the departing vertices are linearly independent since dependent endpoints never depart. The corresponding two-factor tensors are therefore independent. Restrict the contraction equations to a complement of the marked vertices in the remaining mode. This retains $n-O_r(1)$ equations per edge. In adapted bases the three orientations use disjoint entries distinguished by which mode lies in its complement. Thus the joint probability is at most $q^{-nj+O_r(1)}$. Markov's inequality and the union bound over at most $4q^{cn}$ possibilities for $W$ give the assertion.

For a fixed complement $X=X_0\oplus W$, there is a family $\mathcal F$ of $\operatorname{poly}_{c,q}(n)$ complements of $W$ containing every subspace of dimension at most twelve disjoint from $W$ in at least one member. Take graphs of maps $X_0\to W$ supported on at most twelve coordinate positions. Choose pivot coordinates of the projected subspace and prescribe the map on them. Apart from at most $q^{n/4}+O_{q,c}(1)$ exceptional roots, every independent prefix is thus present in some restricted graph, and every invertible root belongs to some member. In particular
$$
                  w(x)\le \operatorname{poly}_{c,q}(n)
                               \sum_{F\in\mathcal F}w_F(x)
 \tag{5}
$$
off the exception, using the cube of the sum bound for singular prefixes. This comparison permits independent sampling estimates for each restricted weight separately.

## 4. A cheap trial in every presentation

Put $d=\lfloor n/2\rfloor$, $e=n+1-d$ and $K=q^{\lfloor n/5\rfloor}$. Work in sufficiently large dimension. Use $c=300$ and the last $c$ coordinate directions as $W$. The entries of the $c$ corresponding slices give $cn^2$ field symbols. For each dimension $m=d,e$ let $L$ be the field of degree $l=\max(m,n-m)$ over $k$. Read disjoint blocks of these symbols as coefficients of two polynomials of degree below $40n$ over $L$ for each dimension. Evaluate the pair at $J=40n(1+|\mathcal F|)$ distinct fixed arguments of $L$, obtaining trial seeds $(u,v)$ in $L^2$. There are enough arguments since $J$ is polynomial in $n$ for fixed $q$. Construct the field by enumeration and irreducibility testing in $q^l\operatorname{poly}_q(n)$ time. Use the fixed coordinate splitting $X=k^m\oplus k^{n-m}$ with injection $\iota:k^m\to L$ and projection $\pi:L\to k^{n-m}$ in fixed bases. A seed gives the graphs
$$
 U_a=\{(z,\pi((a+u)\iota(z)+v\iota(z)^q)):z\in k^m\}.
$$
Use the first $K$ distinct $a$ for $m=d$, and only $a=0$ for $m=e$. At $m=d$ the projection is an isomorphism, so the graphs in each trial are disjoint on projective points.

In the uniform tensor distribution for any fixed presentation, fix $F\in\mathcal F$ and condition on $A|_F$. Since $X=F\oplus W$, any $40n$ seeds remain independent uniform by polynomial interpolation. Suppose the restricted weights satisfy the average and maximum bounds of §2. For fixed $a$ take one representative per projective point of the domain $k^m$. Each graph value in the second summand is uniform, and any two are independent. Indeed the two rows $(z',z'^q)$ for the two injected representatives are independent over $L$, since their first entries have ratio outside $k$. Hence the expected average of $w_F$ over the graph is bounded by a constant. It is the mean over projective points with nonzero first component, a set containing a constant fraction of all points. The variance is at most $q^{-m+O_q(\sqrt n)}$ by pairwise independence. The probability of exceeding the constant by one on any of the specified graphs in a trial is at most
$$
                          Kq^{-m+O_q(\sqrt n)}.
$$
This uses just the bounds on that one restricted weight. In particular we never condition the seeds on simultaneous global success.

The probability that at least $40n$ trials fail for this $F$ while its bounds hold is at most
$$
              J^{40n}(Kq^{-m+O_q(\sqrt n)})^{40n}\le q^{-9n^2}.
$$
Sum over $F$, both dimensions and at most $q^{3n^2}$ presentations. On the global event of §§2–3, outside this further exception, each presentation and dimension has a trial in which all specified graphs have small average for **every** restricted weight, since fewer than $J$ trial indices are lost in total. Equation (5) gives polynomial mean weight on every graph of this trial. The exceptional roots there contribute at most $(q^{n/4}+O_q(1))R/q^{m-1}=o(1)$ to each average. This proves the simultaneous cheap-trial assertion.

## 5. Exact search with a storage limit

For each source graph index $a$ in order, find a trial minimizing the sum of weights on its graph $U_a$. To do this keep doubling an integer budget starting at the number of points. For each trial scan the points, stopping as soon as the running sum exceeds the budget. At the first budget allowing a finished scan, take a minimum among finished scans. Time up to polynomial factors is the minimum total weight plus $R$, since a last point costs at most $R$ times a polynomial. This extra $R$ fits the initial budget. Use polynomial working space. Test the minimizing graph for complete coverage, meaning nonempty records at every point. If covered, retain its description and stop the source search. Otherwise try the next index. Each failed index charges an empty point in one trial. For each trial the graphs are disjoint, so at most $JF_0(A)$ indices fail. If all $K$ fail, go to the backup below.

Given the covered source graph $U$, minimize target weight in the same fashion at dimension $e$, with no coverage test, obtaining $V$. For any isomorphism with label map $f$, the intersection $U\cap f^{-1}V$ has positive dimension. Thus the two lists have matching occurrences realizing every isomorphism.

Here is the detailed joining cost for graphs of total weights $W_1,W_2$. Take the first successful record occurrence at each source point and all successful occurrences on the target. Sort source occurrences by key in successive batches of at most $q^s$, streaming the entire target per batch and locating the range of each key by binary search. Sequential generation of a batch can be paused and resumed. Sorted storage costs $q^s\operatorname{poly}_q(n)$ bits. Besides the work on matched pairs, the cost up to polynomial factors is bounded by
$$
                  W_1+(1+|{\mathbb P}(U)|/q^s)W_2 .
$$
For a candidate map, verify it and require the source point to be the first projective point of $U\cap f^{-1}V$ in a fixed ordering, computable by elimination. For that point require the current target occurrence to be the first one realizing this map for the chosen source record, by rescanning earlier occurrences at this target point. Remove any repeats among the bounded scalar choices directly. This prints every map just once.

Each matched pair gives at least one actual map. For any given map and source point the target point is fixed, with the same weight as the source point. There are at most a polynomial times the cube root of that weight in target occurrences. Rescanning earlier occurrences costs at most a polynomial times the same cube root, by the prefix and hull enumeration bounds of §2. Consequently the additional work is at most
$$
                  \operatorname{poly}_q(n)W_1|\operatorname{Aut}(A)|.
$$
For the ordering test one may take the lexicographically first normalized vector with first nonzero entry one, using linear consistency tests for successive coordinates.

In all cases $W_1,W_2\le q^{n/2+O_q(\sqrt n)}$. By (3) and the bounded expected stabilizer size of [exact average search, §2](../ExactAverageTensorSearch/ExactAverage.md), this proves the main-stage estimate in (2). For (1) on the simultaneous good event both minima are at most $q^{n/2}\operatorname{poly}_q(n)$, and the same bound holds per failed index. A safeguard avoids paying for a large number of expensive failed source graphs on exceptional inputs.

**Backup.** During the main source selection, switch to the backup whenever the minimum graph average exceeds a fixed polynomial threshold above the bound in §4, or when the $K$ source indices run out. The backup uses a search with source graph dimension $d'=\lfloor n/3\rfloor$ and target dimension $n+1-d'$. Use all disjoint graphs of multiplications into the field of degree $n-d'$ as in the cited §6, with the refined records here. Its repeated attempts cost at most
$$
                 q^{n/3+O_q(\sqrt n)} F_0(A)
$$
on top of the field construction and the single final source graph. If a covered graph exists, perform the batched comparison above. The remaining cost is at most
$$
        q^{O_q(\sqrt n)}
        (q^{2n/3}+q^{n-s}+q^{n/3}|\operatorname{Aut}(A)|).
 \tag{6}
$$
If all backup graphs are exhausted, $F_0\ge q^{n-d'}$ and the probability is at most $q^{-2n/3}\operatorname{poly}_q(n)$ by (3). Use the full raised-cap singular scan, followed if necessary by exact simultaneous endomorphism completion, as in [exact average search, §§4–6](../ExactAverageTensorSearch/ExactAverage.md). The scan costs $q^{n+O_q(\sqrt n)}$, and the final stage has negligible unconditional mean including its invocation event. Both procedures use polynomial space by the enumeration and duplicate checks of [polynomial-space search, §4](../TensorSpaceAndWidth/LowSpaceSearch.md).

The switch uses only the source condition and exhausted indices. On a successful source selection always finish the main comparison, even if the target minimum is expensive. There is just one target graph, and the extra target cost on isomorphic pairs is incurred only on the exceptional event. Up to the switch the cost of source selection is bounded by $q^{n/2}\operatorname{poly}_q(n)(1+F_0)$ plus at most one $q^{n/2+O_q(\sqrt n)}$ overrun on the simultaneous exceptional event.

For the $q^{2n/3}$ term of (6), we require an exception of probability at most $q^{-n/5+o(n)}$. The estimates above give this. For property 1 of §2 use Chebyshev with the bounded second moment, giving $O_q(q^{-n})$ for each of the finitely many means. The other exceptions there cost at most $q^{-n/2+O_q(\log n)}$. Choose $r>4(c+2)$ in §3. Exhaustion in the main stage requires $JF_0\ge K$, of probability at most $q^{-n/5}\operatorname{poly}_q(n)$. These estimates absorb both $q^{2n/3}$ and the $q^{O_q(\sqrt n)}$ loss multiplying $q^{n-s}$ in (6). The repeated backup attempts and the stabilizer term in (6) already fit by unconditional first moments. For a successful main-stage join the source weight was below threshold, so its stabilizer charge also fits by the first moment. This proves (1) and (2), taking maxima over presentations throughout. Bounded dimensions can use exhaustive search.

## 6. Polynomial advice for arbitrary targets

A nonuniform version can additionally detect an excessively expensive nonisomorphic target. For each $m=d,e$ take the fixed graphs of §4 at seed zero. Apply a common uniformly random invertible linear transformation to the graphs in one trial. For each fixed graph the average weight has mean the global average $\bar w$ and variance at most $R^2/|\mathbb P(k^m)|$. Indeed a single point is uniform, and two distinct points are uniform without replacement by transitivity on ordered pairs of distinct lines, giving nonpositive covariance. Hence all graphs in a trial have averages within one of $\bar w$ except with probability at most $q^{-n/4}$ for large $n$, by Chebyshev and a union bound over $K$.

Take $100n^2$ independent trials per dimension. The probability that at least one quarter fail for a fixed tensor is at most $2^{100n^2}q^{-25n^3/4}$. Sum over both dimensions and all $q^{n^3}$ tensors. Thus there is fixed polynomial advice for which more than three quarters of the trials are good simultaneously in the required sense for each tensor. The sets of good indices can depend on the tensor. Use these transformed graphs in place of the seeded trials.

Compute a source median of graph means at the first index by doubling as in §5 until strictly more than half finish, using the lower median of the full sample. Its difference from $\bar w(A)$ is at most one. If the median exceeds a fixed constant larger by two than the global good-event bound of §2, use the backup. This test costs $q^{n/2+O_q(\sqrt n)}$ only on a source exception of probability at most $q^{-n/2+O_q(\log n)}$, and otherwise $q^{n/2}\operatorname{poly}_q(n)$. If the median is small, at each source index at least one graph has average at most the median plus two. Use any such graph and the same exhaustion rule, replacing $J$ by the advice trial count. On the target try the same cutoff and reject if every graph exceeds it. This is exact because isomorphic tensors have identical global averages and more than three quarters of target trials would therefore meet the cutoff. All cutoff tests use stopped scans as in §5. The remainder of the preceding accounting applies verbatim and gives the polynomial-overhead bound for arbitrary targets with advice.

Finally the image of a uniform injective pencil is a uniform matrix space, with injectivity probability bounded away from zero. The two ambient maps determine the label map uniquely. Conditioning and suppressing that map in the output proves the matrix-space statements. $\square$

# Exact unmarked cube search with polynomial overhead and arbitrary presentations

**Research draft.** Let $A:X\times Y\times Z\to k$ be a uniform trilinear form on three distinguished copies of $k^n$, with $k=\mathbb F_q$ in standard coordinates. For $0\le s\le\lfloor n/2\rfloor$ let
$$
 T_*(A)=\max_{A'\simeq A,\ B}T(A',B)
$$
include every change of bases of the source and every target.

**Theorem.** One uniform deterministic classical algorithm lists every isomorphism on every input pair without repetition. It needs no advice, mark or oracle. It uses $q^s\operatorname{poly}(n,\log q)$ bits of working storage with write-only output. For absolute constants $c,\gamma>0$ and a polynomial $P$ independent of $n,q,s$,
$$
 \Pr[T_*>q^{n-s}P(n,q)]\le q^{-\gamma n},\qquad
 \|T_*\|_p\le q^{n-s}P(n,q)\quad(1\le p\le c\sqrt n).
$$
The mean bound applies for all $n$ by increasing the polynomial. The same conclusions hold for left-right equivalence of uniform $n$-dimensional spaces of square matrices of side $n$, in arbitrary bases.

At maximum storage the time is $q^{n/2}\operatorname{poly}(n,q)$ even for adversarial negative targets. At polynomial storage the exponent here is still $n$. In particular this does not give a classical polynomial-space square-root algorithm, or a subexponential bound for fixed fields. The polynomial depends on the field **size**. Constants in this proof are large.

The argument uses the companion [cube tail proof](Cubes.md), cited below as C. Two earlier project ideas are the weighted graph trials in *Polynomial overhead for deterministic tensor search* and the asymmetric use of branches in *Certifying the stabilizer in expected birthday time*. Here a single seed block from the source is independent of the tensor on **each** fixed subspace of a prescribed codimension. A polynomial family of such subspaces sees every short path. This allows simultaneous guarantees across all source presentations while spending just one branch on an arbitrary target.

## 1. What the source certifies

Put $m=32$, $t=\lceil10\sqrt{mn}\rceil$. A point is a projective line in the first mode, written $x$ with a representative when needed. Use C §§1–3 with parameter $D=1$. A source point passes if every permitted branch yields at least one successful record. Store all successful records, including the original marked line in the recovered coordinates. Each target point tries only one branch and takes one successful record there, if any. The following specifications ensure that whenever a transporter sends a passing source point to that target point, this one target record has a preimage among the source records.

**Invertible slices.** As in C, use $S=A(x)^{-1}A(X)$ in matrix notation, $H=S\cap S^\perp$ for the trace pairing and $h=\dim H$. Fail on noninjectivity, $I\in H$ or $h>t$. For $h<2m$ a branch is the entire small-hull procedure of C §2, with all its polynomial and projection choices. This has polynomial cost in $n,q$ since $m$ is constant. For $2m\le h\le t$ a branch is an ordered independent $2m$-tuple in $H$. Pair successive members. The branch succeeds if at least one of the $m$ pairs generates the entire unital matrix algebra. The target obtains a tuple by basis extension and tests its $m$ pairs. The source tries all tuples and retains all generating pairs within these branches. Use the word records of C §1. A conjugating matrix up to scalar, together with the two scalar choices there, recovers all realizing maps.

Apart from noninjectivity and the identity-radical condition, the probability that **some** invertible source label fails is $q^{-\Omega(n)}$. For small hulls and the cap this is (3) and the cap estimate in C §2 summed over the points. For the new branch condition, at a fixed root guess the coefficients of the failing tuple in at most $q^{2mn}$ ways. Its members are independent modulo $I$. In the new coefficient basis after $I$ the corresponding matrices are independent uniform before constraints. Each of the other $n-1-2m$ random matrices pays $2m$ orthogonality equations, leaving a loss $q^{O(m^2)}$ after the union. All $m$ independent pairs must fail generation, costing $q^{-mn+O(m(1+\log_q n))}$ by C §2. This suffices after summing also over the root.

**Singular slices.** Use a walk of 33 edges through $x_1,y_1,z_1,\ldots,y_{11},z_{11},x_{12}$ as in C §3. Each edge kills the contraction on the remaining mode. Try every scaling, including at $x_1$. Fail a branch upon exceeding the kernel cap $t$ at any departure or encountering a dependence within a mode. Before the cap and independence tests there is always a nonzero outgoing choice, initially by singularity and then by the preceding edge and squareness. At a completed independent path try all endpoint parameters in the field of C §3, at most $q(n+1)$ choices, and require a successful frame for at least one. The target follows any one path with scalings by linear algebra, then takes the first successful parameter. The source tries all paths and parameters. A successful frame is compared by the tensor in its bases, as in C.

The branches transport as sets. In particular the successful parameter chosen on the target is among the transported options in the exhaustive source scan. Arbitrary target processing costs just $\operatorname{poly}(n,q)$ per point even if no transporter exists. In both alternatives only polynomial storage per branch is needed, including at the source where the lists are streamed. We reject unequal first-mode flattening ranks and use the fallback of §6 if the source flattening is deficient.

## 2. Few bad witnesses on every restriction

Fix $b=200$. For any codimension-$b$ subspace $F\le X$ use the restricted tensor on $F,Y,Z$. Construct an exceptional set $B_F$ of points in $F$ for analysis only.

1. Include invertible points whose normalized restricted space has the identity in its radical.
2. Include any root of a prefix in the restricted incidence graph ending at its first within-mode dependence, up to edge 33. Also include any root of an independent path of length 33 failing all endpoint parameters in the frame test of §1. In this test use the twelve marked slices to test the endpoint pencil and queue on $Y,Z^*$, exactly as for the full tensor. The final change of coordinates on $X$ is unnecessary in detecting a failure. With injective full flattening it always succeeds once the queue fills.

We claim that except with probability $q^{-\Omega(n)}$,
$$
                   |B_F|\le q^{n/8}\quad\text{for every }F.       \tag{1}
$$

For a fixed $F$, write $N=n-b$. The restricted basis slices are independent uniform. For the first kind, choose a fixed integer $r>32(b+2)$. For any $r$ independent points the inverse matrices, if defined, are independent except with probability $\le r q^{r-n^2}$ by successive exposure. Even summing over $q^{Nr}$ tuples costs $q^{-\Omega(n^2)}$. If the inverses are independent, each of the remaining $N-r$ slices must satisfy $r$ independent trace equations for all chosen points to be exceptional. Thus the expected number of such ordered tuples with independent inverses is at most $q^{r^2}$. More than $q^{n/8}/2$ points would give at least $(q^{n/8}/4)^r$ independent tuples for large $n$.

For the second kind work on the global event that every nonzero slice in every full mode has corank at most $t$. The excluded probability is at most $12q^{n-t^2}$, paid once for all $F$. At every vertex of the restricted graph, the number of neighbors in either other mode is at most $q^{t+b}$, since restriction drops rank by at most $b$. If there are more than $q^{n/8}/2$ roots, choose $r$ witnesses successively so that no vertex of a new path lies in the span of previous paths in its mode. To do this exclude every root from which any walk of length at most 33 could hit these old spans. Reversing walks excludes at most $34q^{34r+33(t+b)}$ roots each time. Hence there are at least $(q^{n/8}/4)^r$ ordered root choices.

Truncate each path at its first dependence relative to earlier truncated paths and itself, within the respective mode. Mark its independent vertices. If the terminal vertex is dependent, it has a nonzero coefficient on a newly marked vertex of its **own** path, by the exclusion rule. A fully independent path has length 33 and fails its endpoint tests. Suppose there are $j$ edges in total and $a$ dependent ends. The vertex choices cost at most $q^{n(r+j-a)+O_r(1)}$ including the scalings and dependent coordinates.

Use the path counting argument of C §3. In bases from the marked vectors the fully independent paths impose their edge constraints at cost $n$ equations per edge up to an overall $O_{r,b}(1)$ loss. This follows by testing on complements of the marked spans in the third mode of each edge. Conditional on their full edge equations their $r-a$ frame failures cost a further $q^{-(r-a)n+O_{r,b}(1)}(n+1)^{O(r)}$ in probability. The twelve-slice families of different completed paths are disjoint. The $Y,Z$ edges of other completed paths prescribe only $O(r)$ further zero entries per slice, so the fixed-path calculation of C §3 still applies. Restriction of the label dimension changes none of the sizes of the square matrices used in those tests.

For the remaining paths each edge contributes $n-O_{r,b}(1)$ fresh equations even after the completed first-mode slices are fixed. Use only the complementary third-mode coordinates. For $X,Y$ edges the departing first label is new to its own path. For $Z,X$ edges project the arrival onto the span of the first labels of the remaining paths along the other basis vectors. It stays nonzero even at a dependence by the exclusion rule. For $Y,Z$ edges the first label coordinate lies in the complement. Within each orientation the departing basis vectors distinguish the edges. The three blocks use different complementary modes. This proves the joint cost.

Without conditioning on the cap, the expected count of such truncated configurations is consequently at most
$$
 q^{n(r+j-a)-jn-(r-a)n+O_{r,b}(1)}(n+1)^{O(r)}
   =q^{O_{r,b}(1)}(n+1)^{O(r)}.
$$
The number of lengths and choices of $j,a$ is bounded in terms of $r$. Each truncated configuration determines its roots. Comparing with the lower bound for the ordered roots and summing the two kinds over at most $4q^{bn}$ restrictions proves (1). Here $r,b$ are absolute, and the lower bound on $n$ may be very large.

## 3. Weights on every restriction

For a source point let $w(x)=q^{4mh}$ at invertible labels and $w(x)=P(x)^2$ on singular labels, where $P$ counts all incidence walks of lengths zero through 33 from that point, ignoring scalings. On the cap and injectivity events these weights bound, up to factors polynomial in $n,q$, the **square** of the per-point cost and list length in §1. Scaling choices cost at most $q^{34}$. In a restriction to $F$ let $w_F$ be the same formula using the restricted hull dimension and restricted incidence graph, extended by zero outside $F$.

Except with probability $q^{-\Omega(n)}$ the following hold simultaneously for every $F$:
$$
     \max w_F\le q^{O(\sqrt n)},\qquad
     \sum_{x\in\mathbb P(X)} w_F(x)\le q^{n+O(1)}.                 \tag{3}
$$
All constants in $O(1)$ here and below are absolute, even when very large. For the maximum use the caps and the fact that deleting $b$ rows and columns of a Gram matrix changes nullity by at most $b$. The full hull cap holds even when $I\in H$. If $h>t$, the hull contains a $t$-space disjoint from $kI$, so the very same subspace count in C §2 applies.

For walk weights let $d(v)$ denote graph degree. For each fixed integer $a\ge1$ needed in the argument, the mean of $q^{a\,\mathrm{corank}(v)}$ over each full mode is $q^{O_a(1)}$ except with probability $q^{-n+O_a(1)}$. This follows by the kernel-subspace tail $4q^{-j^2}$ and pairwise independence at distinct points, using Chebyshev. The degree bound $2q^{b+\mathrm{corank}(v)}$ therefore gives $\sum_v d(v)^a\le q^{n+O_{a,b}(1)}$ uniformly for restrictions. For the number $p_i(v)$ of walks of length $i$, Hölder and Cauchy–Schwarz over directed edges give
$$
 \sum_v p_{i+1}(v)^a
 \le \sum_{v\sim u}d(v)^{a-1}p_i(u)^a
 \le (\sum d^{2a-1})^{1/2}(\sum d^2)^{1/4}
                         (\sum p_i^{4a})^{1/4}.
$$
Starting at $p_0=1$ proves the bound for walk weights using finitely many fixed moments.

For completeness the following two-point estimate supplies the hull sum. On the full cube fix an invertible root. Omit its own row and column from the normalized Gram matrix. In odd characteristic the remaining symmetric matrix has point probabilities within a relative $q^{-\Omega(n^2)}$ of uniform by C §2. In even characteristic prescribe the traces of the remaining matrices for the diagonal entries, using $\operatorname{tr}(Y^2)=\operatorname{tr}(Y)^2$. The same Fourier proof works since the trace functionals are independent. Deleting one or two rows together with their columns changes nullity by at most two, so counting $j$-spaces in the kernel of a uniform symmetric matrix gives the tail $8q^{-j(j+1)/2}$ for that minor. This alone gives bounded expectation for each fixed exponential moment of the hull, with bound $q^{O(1)}$. For concentration we give the joint argument explicitly.

For two distinct invertible labels, normalize them to $I,D$ with $D$ uniform invertible. The remaining matrices $Y_i$ are independent uniform. Omit **both** marked rows and columns at both labels. The two minor Gram matrices belong respectively to $Y_i$ and $D^{-1}Y_i$. Suppose the largest geometric eigenspace of $D$ has dimension $\le3n/4$. The complementary event costs $q^{-\Omega(n^2)}$ by the defect count of C §4. Then the two minors have joint point probabilities within relative $q^{-\Omega(n^2)}$ of independent uniform symmetric laws. Indeed in characteristic two the two traces per matrix are independent linear data. The polar operator of the Gram frequencies is
$$
        \Gamma\otimes I+\Delta\otimes R,\qquad R(Y)=D^{-1}YD^{-1}.
$$
Here $\Gamma,\Delta$ are symmetric, alternating in characteristic two. Every eigenspace of $R$ and $R^{-1}$ has dimension at most $3n^2/4$ by triangularizing one factor. For the larger rank $a>0$ of the coefficient matrices, restrict to an invertible minor of that size, normalize and triangularize the other coefficient as in C §2. This gives rank at least $an^2/4$ using $R$ or $R^{-1}$. Summing the bias bounds at nonzero quadratic frequencies costs at most $q^{2n}\sum_{a\ge1}q^{4na-an^2/8}=q^{-\Omega(n^2)}$ including all linear frequencies. Pure linear frequencies give the uniform term.

To restore the deleted rows also prescribe the linear pairings of the $Y_i$ with $I,D,D^{-1},D^{-2}$. These give the entries against both initial blocks, switching the marked indices at the second label. They are independent unless $D$ has minimal polynomial degree at most three. The latter costs $q^{-n+O(1)}$ by following a fixed vector under three fresh applications of a uniform matrix and conditioning on invertibility. The same Fourier proof with $q^{4n}$ in place of $q^{2n}$ gives independent uniform completions of the two fixed leading blocks, up to negligible error. Here as always in characteristic two the diagonals are determined by the first rows, so the traces are prescribed only once.

We recall the completion argument of *The empirical trace-hull law of a random tensor and polynomial-cost pointed records*, §3. In odd characteristic use symmetric completions. In even characteristic, for Gram matrix $G$ with first vector $e$ representing the identity, put $u=Ge$. If $n$ is even then $G+uu^{\mathsf T}=G(I+eu^{\mathsf T})$ is alternating of the same nullity. Its first row is unchanged and the other off-diagonals are translated given that row. If $n$ is odd eliminate the initial unit pivot, giving an alternating Schur complement of even size with uniform free off-diagonals. In either model split a fixed leading block of size at most two into a nonsingular part and a radical. Eliminating the former translates the free square block. The radical rows to the remaining coordinates have full row rank except with probability $q^{-n+O(1)}$. Pair them with partners and split these pairs off. The remaining block is uniform of size $n-O(1)$ since the inverse on the partner square is zero.

For a uniform symmetric matrix of size $d$, or an alternating matrix of even size $d$, the probability of nullity $j$ is
$$
 q^{-j(j+\sigma)/2}
 \frac{\prod_{i=0}^{j-1}(1-q^{i-d})}{\prod_{i=1}^j(1-q^{-i})}
 \prod_{1\le i\le d-j,\ i\ {\rm odd}}(1-q^{-i})
$$
with $\sigma=1,-1$ respectively, and only even $j$ allowed in the alternating case. Choose the kernel and a nonsingular form on the quotient. The final nonsingularity product follows by splitting a first nonzero diagonal pivot or a zero pivot with its first nonzero off-diagonal partner. For symmetric forms this gives the recurrence $s_d=(1-q^{-1})s_{d-1}+(q^{-1}-q^{-d})s_{d-2}$ with $s_0=1,s_1=1-q^{-1}$, and for alternating forms $s_d=(1-q^{1-d})s_{d-2}$. Thus for $d=n-O(1)$ the distributions of a given type differ by $q^{-\Omega(n)}$ in total variation, by comparing the products for $j\le n/2$ and using the tail above it.

The one-point argument takes just the identity as the initial block. Since raw slices are pairwise independent, the quantities equal to $q^{4m\min(h,t)}$ at invertible points and zero elsewhere have covariance $q^{-\Omega(n)}$ at distinct labels. Indeed the truncation multiplier $q^{O(\sqrt n)}$ is absorbed by the error. We can use coefficient Gram nullities even on noninjective pencils in this calculation. The variance of their mean is $q^{-\Omega(n)}$ as well. Chebyshev, the cap and the deletion bound now prove (3) for the hull terms.

## 4. A seed independent of every single restriction

Use a family $\mathcal F$ of codimension-$b$ spaces containing every subspace of dimension at most 12 in at least one member. For each set of 12 pivot coordinates choose $b$ distinct other coordinates, for instance the first available ones. Write each of these $b$ coordinates as any linear combination of the pivot coordinates. This gives
$$
             |\mathcal F|\le n^{12}q^{12b}.
$$
The covering assertion follows by choosing pivots that give an injection on the specified subspace. In particular every walk in §1 is contained in some such restriction in its first mode. If its endpoint tests fail, the same witnesses in that restriction fail. A dependence also remains a dependence. An identity-radical point remains so in every restriction containing it. Hence, outside the global cap, injectivity and invertible-label exceptions already bounded, every failing source point is in some $B_F$ of §2. Also
$$
                  w(x)\le q^{4mb}|\mathcal F|
                              \sum_{F\in\mathcal F} w_F(x).       \tag{4}
$$
This uses the hull deletion bound, or for walks the square of the sum and Cauchy–Schwarz.

Put $d=\lfloor n/2\rfloor$ and $e=n-d$. We require $J=40n(1+|\mathcal F|)$ seeds $(u,v)$ in $L^2$ for the field $L$ of degree $e$ over $k$. For each fixed $F$, conditional on $A|_F$, any $40n$ of the seeds will be independent and uniform. The following construction is deterministic.

Construct $L$ by enumerating monic degree-$e$ polynomials and testing irreducibility, using $q^e\operatorname{poly}(n,\log q)$ time and polynomial working space. For example use the gcd tests with $X^{q^j}-X$ through half the degree, by modular powering. Obtain a quadratic extension $E$ of $L$ by finding a nonsquare in odd characteristic or an element of absolute trace one in characteristic two by enumeration in $L$. The latter gives an irreducible $X^2+X+a$ by the trace condition. The degree of $E/k$ is $2e\ge n$. Fix $n$ ground-linearly independent elements $\alpha_i$ in $E$.

Read the $n^2$ entries of each basis slice in corresponding blocks of $2e$ symbols, omitting a remainder. In one block let the resulting $n$ elements be $T_i\in E$. Output $b$ elements
$$
                \sum_{i=1}^n\alpha_i^{q^j}T_i,\qquad 0\le j<b .
$$
Conditional on the restriction to any fixed $F$, the free part of the $T_i$ is a uniform linear combination over $E$ of a ground basis of the annihilator of $F$. Applying the displayed map to this basis gives the Moore matrix of $b$ ground-independent elements. It is invertible, since a nonzero linearized polynomial with powers through $q^{b-1}$ cannot vanish on a space of $q^b$ elements. Thus all output symbols over all blocks are independent uniforms conditional on this restriction. This argument is separate for each $F$.

There are enough output symbols for $80n$ coefficients over $L$ since $2b\lfloor n^2/(2e)\rfloor\ge80n$ for large $n$. Form two polynomials of degree below $40n$ and evaluate them at $J$ distinct arguments in $L$, which exist for large $n$ uniformly in $q$. Interpolation proves the required conditional independence. All seeds can be regenerated by index in polynomial time in $n,\log q$ after the fields are built.

## 5. A fully covered cheap graph in every presentation

Identify $X=k^d\oplus L$, with a fixed linear injection $\iota:k^d\to L$. For each trial use the graph
$$
 U=\{(z,u\iota(z)+v\iota(z)^q):z\in k^d\}.
$$
Conditional on the restriction to one fixed $F$, each projective representative $z$ has a uniform last coordinate. For distinct projective points these are pairwise independent since the determinant on the two rows $(\iota(z),\iota(z)^q)$ is nonzero.

Given just $A|_F$, when (1) and (3) hold for that restriction, the probability of hitting $B_F$ is at most $q^{n/8-e}$ by summing over forbidden points. The average of $w_F$ on the graph has expectation $q^{O(1)}$ by (3), since the graph is sampling the points with nonzero first component uniformly in aggregate. The variance is at most $q^{-d+O(\sqrt n)}$. Call the trial bad for $F$ if it hits $B_F$ or the average exceeds an absolute power of $q$ larger than the expectation by at least one. Its conditional probability is at most $q^{-n/3}$ for large $n$. These estimates do not condition on the global good event.

The probability that this restriction meets its two bounds and has at least $40n$ bad trials is at most
$$
                  J^{40n}q^{-40n^2/3}\le q^{-10n^2}.
$$
Sum over $\mathcal F$ and at most $q^{3n^2}$ presentations, each fixed presentation preserving the uniform law. The global good properties behind (1) and (3) already hold invariantly, because they concern all restrictions and full-space counts. Since $J>40n|\mathcal F|$, outside an event of probability $q^{-\Omega(n)}$ every presentation admits a trial good for all $F$ at once. By (4) its source points have total weight $q^d\operatorname{poly}(n,q)$ and every branch passes everywhere on the graph.

## 6. Search, space and the full running-time distribution

Find a trial with all source branches passing and small total squared work by repeated budget doubling. Start at $q^d$ and for each trial stream the source points, verifying every branch and summing the squares of the costs of generating their lists including failed branches. Interrupt a scan once the budget would be exceeded, using step counters. Keep the first trial that finishes with every point passing. The good trial of §5 suffices to bound the time spent by $q^d\operatorname{poly}(n,q)$ outside the stated exception. Descriptions, counters and iterators require only polynomial working space in $n,\log q$.

Take any fixed coordinate $(e+1)$-space on the target. For every label map $f$ the inverse image meets $U$ nontrivially. Sort all source record occurrences by key in successive batches of at most $q^s$. Stream all target points once per batch, obtaining just one record or a failure per point. Match by binary search, recovering and verifying maps from the matching records. By §1 every transporter is found at every projective point of $U\cap f^{-1}V$ where $V$ is the chosen target space. Requiring the first point of this intersection in a fixed echelon convention avoids repetition across points. At that point require the first realizing source occurrence and scalar choice, by a local rescan of the source list against the fixed target record.

On the good event the number of batches is at most $q^{d-s}\operatorname{poly}(n,q)$. Thus generation, sorting and streaming cost at most $q^{n-s}\operatorname{poly}(n,q)$, with the extra target factor $q$ absorbed. For match work, every equal record supplies an actual transporter taking the recorded source point to the target point. For a fixed transporter this target point is determined. The number of occurrences at the source point and the cost of a local rescan are both bounded by its measured generation cost, up to polynomial factors. Hence the squared work budget covers the extra work multiplied by $1+|\operatorname{Aut}(A)|$. The probability of any nonscalar automorphism is $q^{-n^2+O(n)}$ by C §4, and the scalar count is at most $q^3$. This establishes the advertised fast time on an invariant event of probability $1-q^{-\Omega(n)}$ simultaneously for all presentations and all targets.

Finally run this method and the total algorithm of C in alternating steps, first suppressing the output of both and then rerunning the first successful completion with output enabled. A branch that cannot find a trial simply leaves the total method running. Use C directly when dimension parameters do not fit. This implementation avoids selecting numerical constants for the work thresholds. It uses the same asymptotic working storage, since a dry run can count output operations without keeping the stream.

Let the fast exceptional probability be at most $q^{-\gamma n}$ and let $T_C$ denote the running time from C maximized over presentations and targets. On this exception the new time is at most a constant times $T_C$ with polynomial simulation overhead. By Cauchy–Schwarz the contribution to the $p$-norm is bounded by
$$
 q^{-\gamma n/(2p)}\|T_C\|_{2p}\operatorname{poly}(n,\log q)
 \le q^{n-s+O(\sqrt n)-\gamma n/(2p)}\operatorname{poly}(n,\log q).
$$
Decreasing $c>0$ in the theorem ensures $2p$ is in the range of C and the negative term absorbs the entire extra exponent. Bounded dimensions cost only a fixed power of $q$. This proves both assertions. Conditioning on injectivity gives the uniform image-space result as in C §5. $\square$

**Scope of verification.** This proof relies on C for its pointed estimates, stabilizer bound and exceptional-time control. The presentation argument uses an elementary field-code construction that withholds the same seed independently of each single restriction. Independence conditional on the entire family together would be false. No claim of independent verification or priority is made.

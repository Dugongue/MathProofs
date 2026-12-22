# Tensor sign rank and simultaneous Erdős similarity avoidance

There is a family of real patterns with the following two properties.

* Every positive-measure set contains a translate of some member.
* A single compact set of measure arbitrarily close to one in the unit interval avoids every affine copy of every member obtained with a bound on the sign rank of a tensor of digits. The permitted rank grows almost linearly in the number of rows. At every slot one may independently select from a growing menu and even omit some slots.

The contrast holds in the full digit case $q=H^{-1}$ defined below. It concerns simultaneous avoidance. We prove no sharp rank threshold. No single member is shown universal, and the full Erdős similarity conjecture remains open here.

## The family

All logarithms are natural unless marked. Fix any unbounded set of sufficiently large positive integers $m$. The following construction uses **every sufficiently large member of this fixed set**. Write
$$
 R=2^m,\quad H=2^{10m},\quad g=\lceil\sqrt{\log m}\rceil,\quad
 L=\lfloor m/(2g)\rfloor,\quad B=\lceil\sqrt{\log\log m}\rceil .
$$
Fix one $q=q_m$ in $(0,H^{-1}]$ per stage. Use rows $1\le i\le R$, slots $1\le j\le L$, and letters $0\le k<B$. Put $a_j=2^{m-jg}$. Each possible point has the form
$$
 z_{ijk}=q^i 2^{-m} v_{ijk},\qquad
 v_{ijk}=a_j\left(1+\frac{2k+\delta_{ijk}}{4B}\right),
 \qquad 0\le\delta_{ijk}\le1.
$$
Use integers $0\le D_{ijkd}<H$ with
$$
 \left|\delta_{ijk}-H^{-1}\sum_{d=0}^{R-1} D_{ijkd}q^d\right|\le q^R.
 \tag{1}
$$
When $q=H^{-1}$ every real in the unit interval is allowed, by base $H$ expansion.

Take the $10m$ binary digits of each integer $D_{ijkd}$, including leading zeros. Encode the five indices (row, slot, letter, position $d$, bit position) separately in binary starting at zero, with the minimum fixed widths. This gives a partially specified binary tensor with $n=O(m)$ two-dimensional factors. Unused indices are free.

Our rank hypothesis is that the prescribed bits are the strict signs (positive for one, negative for zero) of a real tensor of border rank at most
$$
 s=\lfloor 2^{m-\sqrt m}\rfloor.
 \tag{2}
$$
Here border rank means Euclidean closure of sums of at most $s$ real simple tensors. The sign condition has no lower margin. Since finitely many strict signs persist under approximation, ordinary rank gives the same sign class. The proof also works for strict signs of a tensor train with all internal dimensions at most $\lfloor\sqrt s\rfloor$.

In every row omit up to $\lfloor L/\log m\rfloor$ slots and choose one letter independently at every remaining slot. A member $A$ contains the selected points at every sufficiently large stage. All data except the stage sequence and $q_m$ may vary from member to member, including the starting stage.

**Theorem.** For every $\eta>0$ there exists one compact $E\subset[0,1]$ of measure greater than $1-\eta$ containing no $f(A)$ from this rank-restricted family for any locally $C^{1,\alpha}$ function with $0<\alpha\le1$ and $f'(0)\ne0$. This includes all translates of all nonzero dilates.

**Removing the rank hypothesis.** Take $q_m=H^{-1}$. Given a measurable set of positive measure, let $x$ be a density point. For each slot put $w=q^i2^{-m}a_j$. The possible offsets include $B$ intervals of length $w/(4B)$ inside $[w,3w/2]$, disjoint apart from possible endpoints. Their total length is $w/4$. For every sufficiently small $w$ the complement of the set in $[x,x+2w]$ has length less than $w/4$. Thus we can select one point per slot with its translate in the set. All $w$ at late stages are uniformly small. Fill unused entries arbitrarily and take the union of the selections. This proves the first assertion, even without any omissions.

## Counting sign tensors without a margin

Here is a short proof of the polynomial bound needed below. For $N$ real polynomials of degrees at most $b\ge1$ in $P$ variables there are at most $(2Nb+1)^P$ strict sign patterns. If there are any, choose one witness per pattern and let $F$ be the product of the polynomials. Set $d=Nb+1$. For sufficiently small $\epsilon>0$,
$$
 G(x)=F(x)^2-\epsilon\left(1+\sum_{\nu=1}^P x_\nu^{2d}\right)
$$
is positive at every witness. It is negative on $F=0$ and tends to negative infinity at infinity. On the closure of each witnessed sign region it therefore attains a positive maximum in the interior. Distinct patterns give distinct critical points.

Modulo the partial derivatives of $G$, each $x_\nu^{2d-1}$ equals a polynomial of strictly smaller total degree. Reduction by total degree bounds the dimension of the quotient by $(2d-1)^P$. Evaluation onto any finite collection of distinct real critical points is surjective by polynomial interpolation and factors through that quotient. This proves the bound.

A sum of $s$ products has $2ns$ real parameters and entry degrees at most $n$. For a tensor train, each bit selects a matrix at its position and the product of the selected matrices is scalar, with end dimensions one. Padding the internal dimensions gives at most $2ns$ parameters and degree at most $n$ again. Since $N\le 2^n$, either model, or their union, supplies at most
$$
 \exp(O(m^2s))
 \tag{3}
$$
digit tables. This count charges the entire table once, including arbitrarily ill-conditioned representations. It does not count the independent slot choices.

## One band of multipliers

We use the selector tree of OpenAI's geometric case as presented by [Iosevich and Yavicoli](https://arxiv.org/abs/2611.02454), with phase rounding, large leaf blocks and simultaneous tests of every alternative at a slot.

Fix $0<p<1/10$, $c>0$ and $0<\gamma<1/2$. At any sufficiently large stage we delete a measurable subset of the unit interval of measure at most $4p$ meeting every configuration there with selected points
$$
 x+ct z_{ijk}+e_{ijk},\qquad 1\le |t|\le2,\qquad |e_{ijk}|\le c q^R
 \tag{4}
$$
in the final $\lfloor\gamma R\rfloor$ rows. The errors, center, tensor and selections may all vary. Use one selected actual point in row $R$ as a new center $x'$. Then $|x'-x|\le3c q^R$. Call $x'+ct z_{ijk}$ the probe, even for unused alternatives. At a selected position it is within $4cq^R$ of the actual point.

For each observation row $l<R$ used below, observe $y/(8c q^l)$ modulo one in $2^{m+6}$ equal half-open cells. Delete points within circle distance $2^{-4m}$ of any observed boundary. The periods are at most one for large $m$, so the cost is $O(R2^m2^{-4m})=o(1)$. A selected probe whose actual point survives has the same cells and boundary margins at least $2^{-4m}/2$, since $q^{R-l}\le2^{-10m}$. Every probe agrees with the surviving center in rows $l<i$ by the same scale separation. In row $i$ all alternatives differ from the center and each other. Indeed the $v_{ijk}$ in a row lie in $[1,2^m]$ with gaps at least one for large $m$, by the letter spacing $a_j/(4B)$ and the slot ratio $2^g$. Circle displacements have magnitude at most $1/4$ and minimum separation $2^{-m}/8$.

### Tree and conditional independence

Take
$$
 r_0=\lceil 2^{m-\sqrt m/2}\rceil,\quad
 M=2+\lceil(\log m)^{3/4}\rceil,\quad
 d_*=\lceil2^{M-1}\log(1/p)\rceil .
$$
Since $d_*\log(2M)=m^{o(1)}$, a block of $r_0(2M)^{d_*}=o(R)$ rows fits in the final segment before row $R$. Observe just this block. Use a full ordered $M$-ary tree of height $d_*$. A vertex of remaining height $h>0$ splits its block into $M$ consecutive pairs of intervals of length $r=r_0(2M)^{h-1}$. The first interval in each pair belongs to the edge and the second to its child subtree. Leaf blocks need no further tests.

At each vertex the first $M-1$ edges have independent tables of fair bits, indexed by cell prefixes from the start of the observation block through the end of the edge interval. A point takes the first edge reporting one or the last edge by default. At a leaf use an independent table of rejection bits of mean $p$ indexed by prefixes through its incoming edge. All entries are independent. Delete rejected points, at expected cost $p$.

Fix a center outside the boundary deletion. Reveal only entries at its prefixes. Its probability of never defaulting is $(1-2^{1-M})^{d_*}\le p$. At its first default vertex use the $J=(M-1)r$ rows on the nonlast outgoing edges. A probe from such a row follows the center to that vertex and skips the siblings before its own edge, because the corresponding prefixes end before its row. All ancestor choices were nondefault.

For specified prefix records preserving these agreements and distinctions, call a probe hit if it activates its own edge and is rejected in that subtree. Conditional on the revealed entries, hits are independent with probability $a=p/2$. Through the end of each edge the prefixes already distinguish all its probes from one another and the center. Longer prefixes preserve the distinctions. Different edges and child subtrees use disjoint tables.

### Recording even the unused alternatives

Fix a digit table. In recording the probes just described we need only the coordinates on their own edge and child block, with earlier coordinates fixed by the center. For $l\ge i$ put $b=l-i\le2r$. The displacement in circle units is, up to the truncation error,
$$
 a_j(4B+2k)H\,\theta_b+
 a_j\sum_{d=0}^{b}D_{ijkd}\theta_{b-d},\qquad
 \theta_u=\frac{t q^{-u}}{32BH\,2^m}\pmod1 .
$$
Indeed the omitted tail in $q^{-b}\delta_{ijk}$ has size at most $q/(1-q)+q^{R-b}\le3q$, using $b<R$. The total absolute coefficient sum is at most $2^{15m}$ for large $m$. Round the $2r+1$ phases down on the mesh $2^{-22m}$. The resulting error including truncation in circle units is less than $2^{-5m}$.

Use the center cells before each probe row and the rounded calculation thereafter. This determines every queried prefix of a selected surviving probe. Unused alternatives may be arbitrarily close to boundaries. Their rounded records serve as artificial addresses. At the probe's own row the rounding error is much smaller than the cell spacing and the true mutual separation, so the artificial addresses still have the distinctions required above. In enumerating all rounded lists simply discard records lacking those distinctions. No proximity to boundaries is required of unused alternatives.

By (3), for the fixed center and vertex the number of joint records, before any slot choices, is at most
$$
 \exp(O(m^2s+mr))=\exp(O(mr)),
 \tag{5}
$$
since $r\ge r_0$. All siblings share the same phases. In particular the unknown multiplier has been charged only once.

### The independent choices

For each fixed record an entire slot is hit with probability $\rho=a^B$, independently across slots. Survival requires at most $L/\log m$ fully hit slots per row. Since $\rho=(\log m)^{-o(1)}$, this is less than $\rho L/2$ eventually. A binomial lower-tail bound over the $JL$ slots gives probability at most $\exp(-\rho JL/8)$. For instance apply Markov's inequality to the exponential of minus the hit count and use $1-e^{-1}-1/2>1/8$.

Now $\rho(M-1)L/m\to\infty$. Thus (5) times this escape bound is less than $p$ for large $m$. The vertex was determined by the revealed entries, with no additional union over vertices. Delete centers that never default or that admit a record passing this necessary survival test at their first default. All tests are finite and measurable in the center, since the records use rounded lists and cell comparisons. Integration bounds the total expected cost by $3p+o(1)$. Some choice costs less than $4p$. Any surviving configuration would give a surviving center and a passing record, a contradiction.

## Simultaneous nonlinear avoidance

Index tests by triples $(n,l,N)$ with $n$ an integer and $l,N$ positive integers. Give them positive budgets with sum less than $\eta$. Choose $p$ for each triple so that $4p$ fits its budget. Use a sufficiently large permitted stage $m\ge N$ for each. Consider maps with $2^n\le |f'(0)|\le2^{n+1}$ and derivative Hölder constant at most $l$ of order $1/l$ on $[-1,1]$. Every map in the theorem satisfies such bounds for some $n,l$ by compactness and weakening the exponent. One band $c=2^n$ suffices. Take $\gamma=1/(4(l+1))$. In the final segment the linearization error is at most $l q^{i(1+1/l)}=o(q^R)$ uniformly, since $(1-\gamma)(1+1/l)>1$. Thus (4) applies with $x=f(0)$ and $t=f'(0)/c$. Choose $N$ past the member's starting stage. The complement of all deletions excludes every stated image. Inner regularity supplies the compact set.

## Two tensor tests for other selection rules

The same argument also handles constraints coupling different choices in a row. We give two replacements for the independent slot rule. Both apply after fixing the rounded record. A support is a nonempty set of alternative addresses required to survive together. Use a prescribed family of supports for each row, fixed independently of the random tables. The reserve row still supplies an actual point. We may allow different families for different stages and rows. The following uniform bounds concern the $J$ tested rows.

Write $U$ for the addresses in a row, and $\mathcal F\subset 2^U$ for its possible supports. For independent hits of probability $a$ on $U$, let $P$ be the probability some support has no hit. Any upper bounds $P\le e^{-b_m}$ with
$$
 (M-1)b_m/m\longrightarrow\infty
 \tag{6}
$$
suffice for each fixed $a=p/2$. Indeed disjoint rows have independent hits and the product of the bounds beats (5). The same holds if the sum of the row exponents divided by $mr$ tends uniformly to infinity.

### Entropy of projections of a support tensor

When every support chooses exactly one address at each of a list of sites, let $S$ be the set of allowed words. Different sites have disjoint address alphabets. Set $\lambda=-\log(1-a)$. Then
$$
 \log P\le \max_{\mu\text{ on }S}\min_{\varnothing\ne I}
 \bigl(H_\mu(X_I)-\lambda|I|\bigr),
 \tag{7}
$$
where $X_I$ projects the random word onto sites in $I$, and entropy uses natural logarithms.

Indeed, conditional on success choose the first surviving word in any fixed order. Under its conditional law every marginal atom on $I$ has probability at most $e^{-\lambda|I|}/P$, since the corresponding addresses all survived. Entropy is at least minus the logarithm of the largest atom. This proves (7). The minimizing projection can depend on the law.

For example, use $L$ two-letter sites and allow arbitrary letters on either half, forcing zeros on the other half. Every fixed projection onto $I$ sees at least $2^{|I|/2}$ words. Yet a hit-free word requires one of two all-zero halves to survive, giving $P\le 2e^{-\lambda\lfloor L/2\rfloor}$. This last estimate uses the two cylinders directly. It illustrates why counting all projected words at a single fixed set of sites can be wasteful.

For an example where (7) itself beats every fixed projection count, take two blocks of $u$ sites, a prime alphabet size $Q\ge u$, and fixed small $\lambda>0$. Let $\log Q=o(u)$, for instance by taking $u=Q$ through primes. Put
$$
 k_1=\lceil 1.1\lambda u/\log Q\rceil,\qquad
 k_2=\lceil 2.1\lambda u/\log Q\rceil .
$$
Allow either the evaluations of a polynomial of degree less than $k_1$ on the first block and zero on the second, or zero on the first and evaluations of degree less than $k_2$ on the second, over the prime field at distinct arguments. A projection onto $x,y$ sites in the two blocks has log cardinality at least
$$
 \max(\min(x,k_1),\min(y,k_2))\log Q
$$
by interpolation. This exceeds $\lambda(x+y)$ for every nonempty projection for large $u$. Indeed if $y\ge k_2$ use the second term, if $y<k_2$ and $x\ge k_1$ use $x+y\le u+k_2$, and otherwise use $\max(x,y)$.

For any law on these words assign the common zero word to one branch, and let $w$ be the first branch probability. If $w\le0.8$, entropy on the first block is at most $\log 2+0.8 k_1\log Q$. Otherwise total entropy is at most $\log 2+(0.8k_1+0.2k_2)\log Q$. Subtracting the corresponding site prices in (7) gives $\log P\le-0.1\lambda u$ for large $u$. This is a finite support example at a specified price.

### A flattening with weights on the surviving entries

Let $W$ have one row $w_F$ per support, zero outside $F$, with coordinate sum one and squared Euclidean norm at most $1/K$. Signs of weights are unrestricted. If $W$ has matrix rank $d$, then
$$
 P\le \frac{(1-a)d}{aK}.
 \tag{8}
$$
Indeed project the vector of centered hits $X-a\mathbf1$ onto the row space. Its expected squared projected norm is $a(1-a)d$ by isotropy. On success some row pairs with it to give $-a$, forcing squared projected norm at least $a^2K$. Markov's inequality proves (8). On disjoint groups these bounds multiply if success requires local success in every group. The Kronecker product of the witness matrices has product rank and the tensor rows have product squared norms. The probability bounds multiply by independence of the groups.

For a concrete flattening take $t$ classes each of size $g_0$ and $v=t g_0$ columns. The addresses are pairs $(i,j)$ of an element and a column. A support uses all entries except one whole class per column, with excluded labels $f(j)$ arbitrary. Write $l(i)$ for the class of $i$. Use
$$
 w_f(i,j)=v^{-2}\bigl(1-\cos(2\pi(l(i)-f(j))/t)\bigr).
$$
For $t\ge2$ sums of roots of unity give row sum one, and the squared norm is at most $2/v^2$. Expanding the cosine bounds the rank by $2v+1$, with a constant vector and two vectors per column. Thus $P\le 2(1-a)(2v+1)/(av^2)$. With $g_0=\lceil\log t\rceil$ and $a=\sqrt{\log t}/v$ this tends to zero, although the direct sum $t^v(1-a)^{v(v-g_0)}$ diverges. This example concerns the small-price behavior of the finite test. For fixed $a$ one can use a sufficiently large fixed group with bound below one, repeat on disjoint groups of slots and obtain a row exponent proportional to $L$, as required by (6).

These tests bound the cost of selections after recording the common geometry. The simultaneous theorem uses the stronger full-slot estimate when all letters are freely selectable. None of the tests supplies a small common record set for an arbitrary sequence of scales.


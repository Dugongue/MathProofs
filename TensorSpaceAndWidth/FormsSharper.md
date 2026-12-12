# Exact form comparison in arbitrary bases by sampling certified subspaces

**Research draft.** Fix $k=\mathbb F_q$. The inputs are homogeneous cubic polynomials, alternating trilinear forms or symmetric trilinear forms on $V=k^n$. A transporter is an invertible change of variables carrying the first input to the second. Polynomial equality means coefficient equality.

**Theorem.** A deterministic algorithm lists every transporter on every pair. For a uniform source $A$ its bit cost satisfies
$$
       \mathbb E_A\max_{A'\simeq A,\,B} T(A',B)
              \le q^{2n/3+O_q(\sqrt n\log n)} .
$$
The maximum allows an adversarial presentation and target. **Section 6 sharpens the bound to $q^{2n/3+O_q(\sqrt n)}$** using generic matrix pencils and descent of the flag construction. All constants can depend on the fixed field. The estimate is exponential in $n$.

The previous [Fourier certificate algorithm](../TensorThresholdsAndSearch/FormsCompletion.md) had exponent $2n/3$ in a sampled basis and $3n/4$ in the maximum above, each with additive $O_q(n^{3/4})$. We use coefficients of the form itself to sample a subspace where the certificate works, preserving the smaller leading exponent under arbitrary basis changes. Two facts make this possible. A bound on the largest Fourier coefficient of the global weight implies much stronger typical bounds on restrictions than a worst-case restriction inequality suggests. Also, among sufficiently many correlated matrix combinations there is almost surely a small kernel, with an exceptional probability small enough to pay for exact completion.

## 1. The weight and a global Fourier bound

Use the conventions of [Fourier certificates, §§1–2](../TensorThresholdsAndSearch/FormsCompletion.md). For cubics first polarize, retaining the original input for all equivalence checks. Denote the resulting tensor again by $A$. Its law is uniform alternating, uniform symmetric, or in characteristic three uniform symmetric with all-equal entries zero in every basis. In particular the entries with three distinct indices in increasing order are independent uniform in every basis.

For $x\ne0$ let $K_x$ be the kernel of $A(x,-,-)$. Put $b_x=\dim K_x$ in the symmetric case and $b_x=\dim K_x-1$ in the alternating case. Set
$$
      d=\lceil 2\log_q n\rceil+20,\qquad
      h=\lfloor\sqrt n/d\rfloor,\qquad
      \mu=q^{-d(d+\epsilon)/2}\prod_{i=1}^d(1-q^{-i})^{-1},
$$
where $\epsilon=1$ for symmetric, $-1$ for alternating. Let $G(a,b)$ denote the Gaussian coefficient, the number of $b$-spaces in $k^a$. Define
$$
                 f(0)=0,\qquad f(x)=G(b_x,d)-\mu\quad(x\ne0).
$$
All subsequent arguments are for sufficiently large $n$. Bounded dimensions can be handled exhaustively.

For normalized additive Fourier coefficients on $V$ we have
$$
                \mathbb E_A\sum_\chi|\widehat f(\chi)|^{2h}
                         \le q^{-(h-1)n+O_q(n)}.
                         \tag{1}
$$
We detail the dependence on $h,d$ because the preceding paper used different parameters. For $2h$ nonzero labels of joint rank $w$ the argument of its §2 gives
$$
            \left|\mathbb E\prod_i f(x_i)\right|
                        \le q^{-\max(0,w-h)n+O_q(n)} .
                        \tag{2}
$$
Here are the details of the changes.

* Expose entries having at least two indices in the label span. For each label, splitting off the resulting upper block leaves a fixed kernel of dimension $e\le w$ and a shifted trailing matrix restricted to dimension at least $n-2w$, exactly as in the cited proof. For a trailing kernel of dimension $b$, the total weight before centering is
$$
              G(e+b,d)=\sum_{j=0}^d G(e,d-j) q^{j(e-d+j)}G(b,j)
$$
with impossible terms omitted. The coefficients cost at most $q^{O_q(dh+d^2)}$ each, using $G(e,t)\le4 q^{t(e-t)}$. This sharper bound avoids a loss of order $h^3$. A full-row-rank cross block gives $e=0$ and the conditional mean of $f$ is at most $q^{-n+O_q(h+d^2)}$ in magnitude. For a deficient cross block the conditional mean is bounded by $q^{O_q(dh+d^2)}$. A specified list of deficient labels of joint rank $b'$ costs at least $b'n/2-O_q(h^2)$ equations up to witness choices, by the product rank estimate there.
* In the expansion into conditional means and centered terms, suppose $a$ slots use means, $a_0$ of these being deficient with joint rank $b'$. The saving from them is $(a-a_0+b'/2)n$ up to $O_q(n)$, since $h^2d+hd^2=O(n)$. For the centered factors expand the subspace counts as centered indicators of kernel constraints on subspaces $J_i$ of dimensions at most $d$. Put $r=\dim\sum J_i$ and $s=\dim\sum x_i\otimes J_i-r$. Then $r+s\le2hd$. Choosing a basis and coordinates costs at most $q^{rn+O_q(h^2d^2)}$, and the linear constraints have rank at least $(r+s)(n-2w-r)$ by testing outside the chosen span. Expanding the centering does not decrease the total rank cost since separating events can only increase the sum of ranks. The net saving is $sn$ up to $O_q(n)$.
* For clarity, choose a basis of $\sum J_i$ from the slots and take its tensors with the respective labels. Complete to a basis of $\sum x_i\otimes J_i$ using $s$ extra tensors. Modulo the labels of the extra tensors, each basis coordinate of the first span can carry only the projective class assigned to it, by comparing coefficients of the projected tensors. A projected nonzero label occurring only once therefore has its constraints independent of all others. Each symmetric or exterior product position can involve only the classes assigned to its two coordinates, and the other class cannot cancel the unique one. Its centered factor then kills the term. Thus $w\le s+(2h-a)/2+a-a_0+b'\le h+s+a-a_0+b'/2$. This proves (2), since the preceding errors and the number of expansions cost at most $q^{O_q(n)}$.

Character orthogonality expresses the left side of (1) as an average of these moments on additive tuples with equal sums of the first and last $h$ labels. The total count is $q^{(2h-1)n}$, with at most $q^{wn+O_q(h^2)}$ choices at rank $w$. This proves (1).

In particular for any fixed $D>0$, except with probability $q^{-(D+2)n}$ we have
$$
                         \|\widehat f\|_\infty\le q^{-9n/20}
                         \tag{3}
$$
by Markov since $h\to\infty$. For a sufficiently large constant $C=C(q,D)$ we can also assume $b_x\le C\sqrt n$ at every label with this same exceptional probability, by the Gaussian kernel tail and a union bound. In particular
$$
                            \|f\|_\infty\le q^{O_{q,D}(d\sqrt n)} .
                            \tag{4}
$$
Both properties are invariant under all changes of bases.

## 2. The moment on a sampled subspace

Let $F$ have codimension $b=\lceil20 n^{2/3}\rceil$ in $V$, and put $N=n-b$. The restriction $g=f|_F$ satisfies (4), and grouping the full Fourier coefficients into fibers gives
$$
                        \|\widehat g\|_\infty\le q^b q^{-9n/20}
                                          \le q^{-2n/5}
                        \tag{5}
$$
for large $n$. The rest of this section concerns any fixed real function $g$ satisfying these two bounds.

Take
$$
                m=\lceil 2n/3+C_1\sqrt n\,d\rceil
$$
for a sufficiently large constant depending on $q,D$. In particular $m<4n/5$ for large $n$. Suppose $L:k^m\to F$ is a random linear map carrying any list of at most $2h$ independent vectors to independent uniform samples in $F$, where independence here is probabilistic. We show
$$
                 \mathbb E_L\sum_\chi
                  |\widehat{g\circ L}(\chi)|^{2h}
                        \le q^{-(h-1)m+O_{q,D}(n)}.
                        \tag{6}
$$

### A partition argument

A list of vectors for which every sublist has size at most twice its rank can be partitioned into two linearly independent lists. We include the exchange proof. Choose disjoint independent index sets of two colors covering as many indices as possible. From any index $i$ outside one color draw edges to the members of that color whose replacement by $i$ preserves independence. Call $i$ terminal if some color not containing it can take it without removal.

If a shortest path from any uncovered index to a terminal exists, insert its endpoint in the free color there, then perform the replacements along the path in reverse order. Each works. In the original color set of a path edge $i\to j$, the vector $i$ was dependent on that set, and its unique expression used $j$ and only members reachable in one more step from $i$. No later removal along the shortest path can touch that expression. Thus $i$ still has this expression with a nonzero coefficient at $j$ when replacing $j$. This increases coverage, a contradiction. If there is an uncovered index and no such path, take all indices reachable from it. In each color the reachable members span all reachable vectors by the same expression argument. The reachable set has size at least twice its rank plus one, again impossible.

### A correlation bound

For $2h$ vectors of rank $w$ in $k^m$, their images under $L$ have the law of the corresponding linear combinations of $w$ independent uniform variables in $F$. We claim their product of $g$ values has absolute expectation bounded by
$$
           \max(1,\|g\|_\infty)^{2h}\,
                     q^{-m\max(0,w-h)} .
                     \tag{7}
$$
The case $w\le h$ is immediate. Otherwise, whenever a sublist has size greater than twice its rank, fix the random map on the span of that sublist. Charge its factors trivially and pass to the remaining vectors in the quotient, which acquire fixed translations in $F$. Conditional on the fixed part the values on a complementary basis remain independent uniform. The quantity twice rank minus length cannot decrease. Continue until the partition argument applies.

Write $l,r$ for the remaining length and rank, with $2r-l\ge2(w-h)$. Fourier expand each remaining translated factor. Only tuples of frequencies in the relation space of the labels contribute. More precisely, identifying characters on $F$ with $F^*$ by any nontrivial field character, the tuple belongs to $R\otimes F^*$ where $R\subseteq k^l$ is the space of linear relations of dimension $l-r$. Because the labels split into two independent lists, the projection of $R$ to either list is injective. Hence each list contains a set of $l-r$ coordinates giving an isomorphism on $R$.

On the $2r-l$ unused positions apply (5), which is at most $q^{-m/2}$. On the two disjoint coordinate bases apply Cauchy–Schwarz to the sum over relation tuples. Each sum of squared products factors into the product of the $l-r$ sums of squared Fourier coefficients, since those coordinates range freely. By Parseval each factor is at most $\|g\|_\infty^2$. Translations contribute only phases. Including the factors set aside earlier proves (7).

Using character orthogonality again, the count of additive tuples of rank $w$ in $k^m$ is at most $q^{mw+O_q(h^2)}$. Apply (7) and use $h d\sqrt n=O(n)$ to obtain (6). In particular the constant in its error term is independent of $C_1$.

### Certifying intersections

The test of a sampled map requires injectivity and
$$
                 q^{(2h-1)(n-m)}
                      \sum_\chi|\widehat{g\circ L}(\chi)|^{2h}
                                  <(\mu/2)^{2h}.
                                  \tag{8}
$$
Injectivity fails with probability at most $q^{m-N}$. By (6) and Markov the probability of failing the inequality is at most
$$
                       q^{h(2n-3m)+O_{q,D}(n)}.
$$
Here $h d^2=O(n)$ absorbs the factor from $\mu$. Choosing $C_1$ sufficiently large makes the total failure probability at most $q^{-n/5}$ for large $n$.

On passing, put $S=L(k^m)$. For any subspace $I\le S$ of dimension at least $2m-n$, the average of $g$ on $I$ has magnitude below $\mu/2$. Indeed it is the sum over at most $q^{n-m}$ characters trivial on $I$, so Hölder and (8) suffice. For $g=f|_F$ this implies
$$
                 \sum_{0\ne x\in I}G(b_x,d)\ge q^{2m-n}\mu/3.
                 \tag{9}
$$
The test itself needs only the transform on $k^m$. It costs $q^m\operatorname{poly}_q(n)$ bit operations by applying the transform one coordinate at a time in the fixed cyclotomic field, as in [Fourier certificates, §3](../TensorThresholdsAndSearch/FormsCompletion.md). The power sum is rational and all intermediate bit lengths are polynomial. We do not compute the global bound (3).

## 3. Deterministic choice of trials

Use the first $N$ coordinates of the current presentation for $F$, with the other $b$ for a complement. Condition on the trilinear entries with at least one index in $F$. This fixes $g=f|_F$. The $\binom b3$ entries on triples of distinct complementary basis vectors in increasing order remain independent uniform field elements. They will specify the trials. We never condition these entries on (3) or on global success of any other test.

For a trial, identify $F$ with $E=\mathbb F_{q^N}$ in a fixed basis, and $k^m$ with the span of its first $m$ basis vectors. Use the deterministic polynomial-cost field construction of [Frobenius orbits, §6](../TensorOrbitsAndMinRank/CycleRefinements.md). A seed of $2hN$ symbols specifies $2h$ elements $c_i\in E$ and the linear map
$$
                        L(z)=\sum_{i=0}^{2h-1} c_i z^{q^i}.
$$
A uniform seed gives the independence needed in §2. At $l\le2h$ independent vectors, the first $l$ coefficient columns form an invertible evaluation matrix. A dependence would give a nonzero polynomial of degree at most $q^{l-1}$ vanishing throughout their $q^l$-element span.

Use $R=\lceil40 n\rceil$ trials, taking the initial seed and the following increments from the unused complementary entries in fixed order. Each increment is
$$
          (\operatorname{Tr}_{E/k}(\beta\alpha^j))_{0\le j<2hN}
$$
for a fresh pair $\alpha,\beta\in E$ specified by $2N$ symbols. Add the increments successively to the current seed over $k$. This uses $2hN+2N(R-1)\le\binom b3$ symbols for large $n$. The procedure itself is deterministic.

As in [pointed search, §6](../FixedFormsWidthsAndMeasurements/FixedForms.md), the translation average $T$ of one random increment on seed functions differs in operator norm from the constant averaging operator by at most $2hN/q^N$. Indeed additive characters diagonalize translations. For a nonconstant character the corresponding polynomial in $\alpha$ is nonzero of degree below $2hN$. Outside its roots averaging over $\beta$ gives zero by the trace pairing. If the fixed function $g$ satisfies (4) and (5), let $P$ be multiplication by the indicator of failure of the trial test. Under the uniform seed measure,
$$
              \|PTP\|\le q^{-n/5}+2hN/q^N\le q^{-n/6}.
$$
The probability of all failures under the conditional distribution is $\langle P1,(PTP)^{R-1}P1\rangle$, bounded by $q^{-5n^2}$ for large $n$.

Apply a union bound to the event that the restricted function meets (4) and (5) but all trials fail, in each of at most $q^{n^2}$ presentations. Every fixed change of variables preserves the uniform law. The global events (3) and (4) imply the required restricted bounds simultaneously. Thus except with probability at most $2q^{-(D+2)n}+q^{-4n^2}$ **every** presentation has an injective trial passing (8).

## 4. Small kernels among many marked matrices

The next estimate lets the pointed construction use only logarithmically many labels. Let $C_1,\ldots,C_d$ be independent uniform symmetric or alternating matrices on dimension $p=n-1-d$. For every nonzero $x\in k^d$ put $C_x=\sum_i x_i C_i$. We claim
$$
          \Pr[\dim\ker C_x\ge d\text{ for all }x\ne0]
                                    \le q^{-\Omega(pd)} .
                                    \tag{10}
$$

Fix $l=\lfloor p/(8d)\rfloor$ pairwise nonproportional labels $x_i$, available since $q^d\ge n^2$. On the event in (10) choose $d$-spaces $J_i$ in their kernels. Put
$$
               J=\sum J_i,\quad r=\dim J,\qquad
               B=\sum x_i\otimes J_i,\quad s=\dim B-r .
$$
Choose $U_i\subseteq J_i$ of dimensions $j_i$ forming a direct sum equal to $J$, by selecting a basis from the slots. For fixed dimensions they have at most $4^l q^{\sum_i j_i(p-j_i)}$ choices. Their constraint coefficients are independent between slots. Indeed in coordinates adapted to all $U_i$, each symmetric or exterior product position in the constraints belongs to at most two slots and their labels are nonproportional. The rank cost is therefore
$$
                          \sum_i\big(j_i p-j_i(j_i-\epsilon)/2\big).
$$

Starting with $\bigoplus_i x_i\otimes U_i$ complete a basis of $B$ by $s$ further tensors from individual slots, at cost at most $(l q^r)^s$ choices. This adds at least $s(p-r)$ equations by testing against a complement of $J$. Indeed in the product positions between $J$ and that complement the full coefficient rank is $\dim B$ times $p-r$, and the initial constraints used just $r(p-r)$ of those positions in rank. This works for either symmetry type.

For a fixed resulting $B$ each space
$$
                         T_i=\{y:x_i\otimes y\in B\}
$$
has dimension at most $j_i+s$. Intersecting $x_i\otimes k^p$ with the initial direct sum gives only $x_i\otimes U_i$ by nonproportionality. The $s$ extra generators increase the intersection dimension by at most $s$. In particular $j_i\ge d-s$. Choices of the $J_i$ inside $T_i$ containing $U_i$ cost at most $4^l q^{lds}$ by the Gaussian bound. This deliberately coarse count is harmless.

Together the saving over all these choices is at least
$$
             \sum_i j_i(j_i+\epsilon)/2
                 +s(p-2r-ld-\log_q l)-O_q(l\log(d+1)+\log p),
$$
including all dimension choices. Since $r\le ld\le p/8$, for large $n$ the coefficient of $s$ is at least $p/2$. For $s\ge d/2$ this suffices. Otherwise every $j_i\ge d/2$ and the first term is $\Omega(ld^2)=\Omega(pd)$. This proves (10).

## 5. Records, exactness and the mean bound

Use the records of [Fourier certificates, §4](../TensorThresholdsAndSearch/FormsCompletion.md) with the present $d$. We specify the cap changes and the estimates behind them.

In the symmetric case skip vectors with $x\in K_x$. In the alternating case skip none. For a nonskipped vector of positive weight $G(b_x,d)$, require $b_x\le C\sqrt n$. Try every ordered list of $d$ vectors in $K_x$ whose projections to $W=V/kx$ are independent. Their slices descend to $W$. Try every first position with nullity at most $2d$ on $W$, then all ordered extensions of the projected list to a basis of its span plus that first kernel. Flag construction and linear elimination now give records as in the cited argument. These enumerations and tests take $q^{O_{q,D}(d\sqrt n+d^2)}$ time per vector, including on arbitrary targets. As before the record is the original input in the recovered basis beginning with $x$, with the basis kept for recovery. All successful occurrences transport to tried occurrences and equal keys yield a verified map.

Here is why the smaller auxiliary kernel cap suffices. Fix $x$ and expose its slice. If eligible, choose one space of $d$ labels in the kernel projecting injectively to $W$. Use a complement of $kx$ containing that space. The restriction to the complement is still a uniform form of the same law, by disjointness of coordinates. The $d$ marked slices restricted further to a complement of those labels in $W$ are independent uniform symmetric or alternating matrices. By (10), except at cost $q^{-\Omega(nd)}$ some nonzero combination has nullity below $d$ there, hence at most $2d$ on $W$. It can be taken first by changing the ordered basis of the chosen label space.

The strict expansion estimate of [Fourier certificates, §4](../TensorThresholdsAndSearch/FormsCompletion.md) holds for this same space with failure probability $q^{-\Omega(nd)}$. Indeed its surplus for subspace dimensions $l,j$ with $l+j\ge n-1$ and $l\ge j\ge1$ is at least
$$
               (d-1)(l-d-1)j/2-2lj=\Omega(nd).
$$
Only $d\to\infty$ and $d=o(n)$ are needed here. Expansion is unchanged by a change of basis of labels, and ensures success of the flag and uniqueness tests. Summing these errors over the $q^n$ vectors remains negligible. Finally in the symmetric laws the total number of skipped vectors is less than $q^{n/6}$ except with probability $q^{-(D+2)n}$. Indeed any fixed $t$ independent skipped vectors kill at least $t(n-1)$ independent entries, while $q^{n/6}$ skipped vectors yield at least $(q^{n/6}/2)^t$ independent ordered tuples for constant $t$. Take $t>6(D+3)$. Under the global cap, each skipped weight is at most $q^{O_{q,D}(d\sqrt n)}$.

For each trial passing (8) require explicitly that the total skipped weight in $S$ is less than $q^{2m-n}\mu/3$ and that every nonskipped vector of positive weight in $S$ has a record. By the preceding estimates the extra checks hold simultaneously for all trial spaces except with probability $O(q^{-(D+2)n})$. At the first fully successful trial compare with the coordinate $m$-space on the target by sorting and joining records, verifying and removing duplicate results. For every transporter the inverse image of the target space meets $S$ in dimension at least $2m-n$. By (9) and the explicit checks this intersection contains a successful vector. Hence every transporter is recovered, without any probability assumption for correctness.

If no trial fully succeeds, use [exact completion by simultaneous endomorphisms, §6](../TensorThresholdsAndSearch/FormsCompletion.md). This minimizes the endomorphism dimension over independent ordered tuples of fifty labels and tries their target images. The cost is at most $q^{50n}\operatorname{poly}_q(n)Z$ with $Z$ the minimum size of that endomorphism space. It is invariant with $\mathbb EZ^2\le q^{O_q(n)}$ by the same estimate there. Fix $D$ larger than $110$ plus the constant in this last exponent. The probability some presentation needs completion is at most $q^{-Dn}$ for large $n$, by §§1, 3 and 5. Cauchy–Schwarz absorbs the cost even after maximizing over presentations and targets.

The trials otherwise cost at most $q^{m+O_q(d\sqrt n)}$ times one plus the source stabilizer order. For each source occurrence and each transporter the target vector is determined, with only $q^{O_q(d\sqrt n)}$ choices there. The expected order is bounded by the [stabilizer count in pointed search, §5](../FixedFormsWidthsAndMeasurements/FixedForms.md), which sums preservation probabilities for nonscalar maps. This proves the theorem. $\square$

## 6. Removing the logarithmic factor by extending scalars

**Stronger bound.** The same theorem holds with cost
$$
                           q^{2n/3+O_q(\sqrt n)}.
$$
Take $D$ as in §5, and now take $d$ sufficiently large but **constant**, depending on $q,D$. Continue to set $h=\lfloor\sqrt n/d\rfloor$. Sections 1–3 remain valid unchanged, since $h^2d^2\le n$, $h\to\infty$ and $h d\sqrt n\le n$. In §5 the expansion surplus is still at least $(D+5)n$ for large $d,n$, since $l\ge(n-1)/2$. What requires replacement is (10), which used a growing supply of distinct labels.

### A pencil estimate

Let $C,H$ be two independent uniform matrices of the same symmetry type on dimension $p=n-1-d$. For fixed sufficiently large $t=t(D)$,
$$
             \Pr[\dim_{k(z)}\ker(C+zH)\ge t]\le q^{-(D+4)n}.
             \tag{11}
$$
Here $z$ is an indeterminate. To prove this let $a$ denote the actual nullity over $k(z)$, and suppose $a\ge t$. Clear denominators in a basis of its kernel and let $U\subseteq k^p$ be spanned by all coefficient vectors of these polynomial solutions. Write $u=\dim U$. Comparing successive coefficients gives $CU\subseteq HU$. Moreover both forms vanish on $U\times U$. Indeed for any two polynomial solutions $v(z),w(y)$ in separate indeterminates,
$$
              v(z)^{\mathsf T}(C+zH)w(y)=
              v(z)^{\mathsf T}(C+yH)w(y)=0
$$
by symmetry or alternation. Subtract and compare coefficients to obtain the assertion first for $H$ then for $C$.

On $U$ the generic pencil has image in $R=HU$ after extension and its rank is at least $\dim R$, by taking leading terms in minors with independent $H$ columns. The restriction contains the whole generic kernel. Hence $\dim R=u-a$ and $R$ lies in the annihilator of $U$, giving $u\le(p+a)/2$.

For given $u,a$ there are at most
$$
                     16q^{u(p-u)+(u-a)(p-2u+a)}
$$
choices of $U,R$. Requiring both matrices to carry $U$ into $R$ costs
$$
                   2\big[u(u+\epsilon)/2+u(p-2u+a)\big]
$$
equations, from the square on $U$ and the rectangular block from $U$ to its complement. The difference of these exponents is
$$
                    a(p-u)+a^2+\epsilon u
                         \ge (a-1)(p+a)/2 .
$$
Summing over the dimensions proves (11).

### Using the pencil in the records

Use the first two labels of the chosen ordered list of $d$ and their matrices $B_1,B_2$ on $W$. Their restrictions to the complementary $p$-space have precisely the law of $C,H$ in (11) for a fixed eligible list chosen from the exposure of the slice at $x$. Work over a fixed extension $E/k$ of degree $\lceil\log_q(n+1)\rceil$, trying every $\alpha\in E$. Except on the event in (11), some $C+\alpha H$ has nullity less than $t$, since a nonzero minor of generic rank has degree at most $p<|E|$. Thus $B_1+\alpha B_2$ has nullity at most $d+t$ on $W_E$. Use this combination as first matrix, retaining $B_2,\ldots,B_d$, so the joint span is unchanged. Apply the flag construction over $E$, using the cap $d+t$ and trying all ordered extensions of the projected labels to a basis of their span plus the first kernel.

We give the descent argument because strict expansion on all proper subspaces over an extension has not been assumed. Write
$$
                  \delta(X)=\dim\sum_i B_i X-\dim X
$$
on subspaces of $W_E$. This function is submodular, since joint images commute with sums and the image of an intersection is contained in the intersection of images. It is invariant under the Galois group since the original matrices are defined over $k$. The minimum is nonpositive and its minimizers are closed under intersections and sums. If it is negative, the sum of all minimizers is a nonzero Galois-stable minimizer, hence descends to $k$ by uniqueness of reduced row echelon form. This contradicts expansion and joint spanning over $k$. Thus $\delta\ge0$. If a proper subspace containing the projected labels has $\delta=0$, intersect all its conjugates. The intersection is proper, contains the nonzero rational label space, descends to $k$, and has $\delta=0$, again impossible. Consequently the flag grows strictly until it fills $W_E$. Joint spanning also persists.

For uniqueness, a simultaneous endomorphism pair whose domain operator kills the projected labels is zero over $k$, by strict expansion on the kernel and image as in [pointed search, §4](../FixedFormsWidthsAndMeasurements/FixedForms.md). These are homogeneous linear equations over $k$ in the original tuple, so the same conclusion holds over $E$. This suffices for uniqueness because the domain change in the flag fixes the initial space pointwise. Hence all required flag tests succeed.

From an adjusted ordered $E$-basis of $W_E$ recover an ordered $k$-basis of $W$ by expanding each vector in the fixed field basis and taking the first independent coefficient vectors. They span, since otherwise the $E$-basis lies in the extension of a proper space. This operation commutes with $k$-linear transport. Now lift and check on the original input exactly as in §5. All extension-field enumerations cost only $\operatorname{poly}_{q,d,t}(n)$ per ordered list since $|E|=O_q(n)$ and the initial dimension is bounded. The list enumeration under the original cap costs $q^{O_{q,d,D}(\sqrt n)}$. The union bound from (11) over all vectors, the expansion bound and the other tails of §5 suffice for the same completion argument. With $m=2n/3+O_q(\sqrt n)$ this proves the stronger bound. $\square$

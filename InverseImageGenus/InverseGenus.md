# Genus growth in independent inverse images of a curve

Let $A,B$ be rational maps of the projective line of degrees $a,b\ge2$ over an algebraically closed field of characteristic zero. Suppose at least one has a wandering critical point, meaning a critical point with infinite forward orbit. Let $C\subset\mathbf P^1\times\mathbf P^1$ be an irreducible curve dominant under both projections. Write iterates as superscripts.

**Theorem 1.** Exactly one of the following holds.

* There exist $s,t>0$ such that $(A^s,B^t)(C)=C$. Then $a^s=b^t$, and for **every** $i,j\ge0$ there is a component of $(A^i,B^j)^{-1}C$ of geometric genus at most one.
* There are $\eta>0$ and $N$ such that for **every** $i,j\ge N$ and **every** irreducible component $D$ of $(A^i,B^j)^{-1}C$,
$$
2g(D)-2\ \ge\ \eta\,\deg(D\to C).
\tag{1}
$$

Here the degree is that of the indicated finite map and the genus refers to the normalization. In (1) the right-hand side is at least $\eta\max(a^i/\deg x,b^j/\deg y)$ where $x,y$ are the coordinate functions on $C$. There is no restriction on the relative growth of $i$ and $j$.

**Theorem 2.** Suppose $a=b=d$. Group the wandering critical points of each map into classes by intersection of forward orbits, allowing unequal time shifts. If $C$ is periodic under $(A,B)$, both maps have wandering critical points and the least period is at most the smaller number of these classes. In particular the period is at most $2d-2$. There is a finer bound by height classes in Section 4.

This gives a uniform bound in the non-postcritically-finite case of the period question considered in [Bounds on periods of curves for split rational maps, Theorem 1.1](https://arxiv.org/abs/2611.29437). The genus conclusion gives a proof of a split case of [ProofAtlas 161](https://www.proofatlas.ai/data/open-problems/top500-v36-status-12.json) and will also apply to the two critical orbits in problem 261. More general split dynamical Mordell–Lang results have been announced in [arXiv:2609.07419](https://arxiv.org/abs/2609.07419) and [arXiv:2609.15121](https://arxiv.org/abs/2609.15121). We do not require those results.

## 1. Normalized genus and a compatible tower

Pass to smooth projective normalizations throughout. Recall the local rule for a finite map $\pi$ of curves and a nonzero differential $\omega$ on the target,
$$
\operatorname{ord}_{P}(\pi^*\omega)
=e_P\operatorname{ord}_{\pi(P)}(\omega)+e_P-1 .
$$
In characteristic zero this follows by differentiating the expansion of a local parameter with leading term of order $e_P$. Sum over points and use degree $2g-2$ for a canonical divisor to get Riemann–Hurwitz. This is the local-to-global step in [ordw_pullback_local_riemannHurwitz and riemannHurwitzFormula_holds₃](https://github.com/constantterm/gln/blob/2e2c0bfdd88ec0fd0bc137d3b503558aeb2d7474/AnabelianGeometry/AbsoluteGrothendieckConjecture/FunctionFields/RiemannHurwitz/Formula.lean).

For any finite cover $Z\to C$ put
$$
\gamma(Z)=(2g(Z)-2)/[Z:C].
$$
Then $\gamma(Z)\ge\gamma(Z')$ whenever the cover factors through $Z'$. The degree bound following (1) is immediate by computing the degrees of the two coordinates composed with $D\to C$.

Suppose (1) fails in the sense that no such pair $\eta,N$ exists. Choose components with $i,j\to\infty$ and $\gamma(D)\to0$. Indeed the degree bound gives $\gamma(D)\ge-2/[D:C]$. For each $n\le\min(i,j)$ map $D$ down by $(A^{i-n},B^{j-n})$ to a component at $(n,n)$. There are only finitely many choices at each fixed $n$. Successive passage to infinite subsequences determines a single tower
$$
\cdots\longrightarrow C_2\longrightarrow C_1\longrightarrow C_0=C
$$
with coordinates $x_n,y_n$ satisfying $A(x_{n+1})=x_n$, $B(y_{n+1})=y_n$ and $x_0=x,y_0=y$. At every fixed level $\gamma(C_n)\le0$ by monotonicity and the limiting choice. Thus $g(C_n)\le1$ for all $n$. This deduction is why a sequence with small normalized genus suffices even when the sequence itself is not compatible.

## 2. A forced match of branch values

Interchange the factors if necessary so that $B$ has a wandering critical point $c$. In the tower let $X_n$ and $Y_k$ be the intermediate covers of $C$ obtained by adjoining just $x_n$ and just $y_k$ to its function field. Thus
$$
a^n/\deg x\le [X_n:C]\le a^n,\qquad
b^k/\deg y\le [Y_k:C]\le b^k .
$$
For $n\ge k$ let $Z_{n,k}$ correspond to the compositum of these two fields in the function field of $C_n$. All these curves have genus at most one by Riemann–Hurwitz.

**Claim.** For any branch value $R$ of $Y_k\to C$, the point $x(R)$ lies in
$$
\operatorname{Post}(A)=\{A^l(c'):l\ge1,\ c'\text{ critical for }A\}.
$$

Otherwise $A^n$ is unramified over $x(R)$ for all $n$, by the chain rule. Pulling back along $x$ shows that $X_n\to C$ is unramified over $R$. Pulling back further to $Y_k$ shows that $Z_{n,k}\to Y_k$ is unramified over every point above $R$. These statements hold on each component since a finite étale map remains finite étale under base change and over a smooth curve its source is already normal.

Choose a point above $R$ ramified in $Y_k\to C$. It has $[Z_{n,k}:Y_k]\ge a^n/((\deg x)b^k)$ distinct lifts. Every lift ramifies in $Z_{n,k}\to X_n$ by multiplicativity of local degrees in the two towers. But this latter map has degree at most $b^k$ and total ramification at most $2b^k$ by Riemann–Hurwitz. Letting $n$ tend to infinity at fixed $k$ proves the claim.

The positive integers $\deg(y_k:Y_k\to\mathbf P^1)$ are nonincreasing. In fact
$$
b\deg y_{k+1}=[Y_{k+1}:Y_k]\deg y_k,\qquad [Y_{k+1}:Y_k]\le b.
$$
Once these degrees stabilize at some $k=N$, we have $[Y_{N+m}:Y_N]=b^m$ for every $m$. Consequently the full pullback $B^m(v)=y_N$ over $Y_N$ is generically irreducible. Its generic degree $b^m$ is already attained by our component.

For every sufficiently large $m$ the point $B^m(c)$ is outside the finite branch set of $y_N$. Pick a point above it on $Y_N$. In the pullback it has a branch above it with $v=c$, since $y_N$ is unramified there and $B^m$ ramifies at $c$. Locally the equation eliminates the parameter of $Y_N$, giving a smooth point with the ramification index of $B^m$ at $c$. This branch lies on $Y_{N+m}$ by the degree equality. Its image $R$ on $C$ is therefore a branch value of $Y_{N+m}\to C$. The claim proves that
$$
\big(A^{l}(c'),B^{m+N}(c)\big)\in C
\tag{2}
$$
for some $l\ge1$ and some critical $c'$ of $A$, for **every sufficiently large** $m$. No finite collection of first coordinates can occur infinitely often since $x$ is finite and $c$ wanders. Hence eventually $c'$ is wandering and $l$ tends to infinity. In particular both maps have wandering critical points.

## 3. Matching the two iteration lengths

Work over a finitely generated subfield of characteristic zero containing the data and all critical points. Use the usual absolute logarithmic height in the number field case. Otherwise use a height $h$ on $\mathbf P^1$ for a big polarization as in [Moriwaki, Sections 3.3 and 4](https://arxiv.org/abs/math/9809016). We use additivity and pullback up to bounded functions, boundedness below for ample bundles and Northcott finiteness. Pullback follows by taking the closure of the graph on models and applying the projection formula to the point closures.

The relation $h(Az)=a h(z)+O(1)$ gives a canonical height
$$
\widehat h_A(z)=\lim_{n\to\infty}a^{-n}h(A^n z)=h(z)+O(1)
$$
by the geometric series, and likewise for $B$. It is positive at every wandering critical point by Northcott, since the orbit is defined over the same field. Also along any sequence of points $R$ on $C$ with $h(y(R))\to\infty$,
$$
\frac{h(x(R))}{h(y(R))}\longrightarrow \frac{\deg x}{\deg y}=:\rho .
\tag{3}
$$
Indeed for positive integers $u,v$ with $u\deg x>v\deg y$, the line bundle $x^*\mathcal O(u)\otimes y^*\mathcal O(-v)$ has positive degree and is ample. Its height is bounded below. Use the reversed inequality and reversed bundle for the other bound and let the rational bounds tend to $\rho$.

Apply (3) in (2). Since the critical set is finite,
$$
l=m\frac{\log b}{\log a}+O(1).
$$
Choose one witness in (2) per large $m$. Look at consecutive disjoint blocks of indices each containing one more entry than the number of critical points of $A$, using indices spaced by a fixed step large enough that $l$ strictly increases between them. In each block a critical point repeats. The differences in the two iteration lengths for such a pair are positive and bounded. Some pair of differences $(s,t)$ thus occurs infinitely often. The starting points of the pairs are distinct by their second coordinates. Their images belong to both $C$ and $(A^s,B^t)(C)$, forcing equality.

The induced self-map of $C$ has degree $a^s=b^t$ by either projection. Its degree exceeds one, so $g(C)\le1$. Conversely whenever $(A^s,B^t)(C)=C$, choose $n$ with $sn\ge i$, $tn\ge j$. The image
$$
(A^{sn-i},B^{tn-j})(C)
$$
is a component of $(A^i,B^j)^{-1}C$ of genus at most one by Riemann–Hurwitz. This excludes (1) and proves Theorem 1.

## 4. The period bound

Suppose $a=b=d$ and $C$ is periodic. The low-genus tower therefore exists. For a positive real $u$ write $[u]$ for its class modulo multiplication by integral powers of $d$. Label each wandering critical orbit class of $A$ by $[\widehat h_A(c')]$, which is independent of the representative. Let $m_A(\xi)$ count classes with label $\xi$ and define $m_B$ likewise.

For every wandering critical $c$ of $B$, the period $T$ satisfies
$$
T\le m_A\big([\rho\widehat h_B(c)]\big).
\tag{4}
$$
Indeed choose one critical representative for each wandering orbit class of $A$. Beyond finitely many steps every member's forward orbit agrees with its representative's up to an integer shift. Thus in (2) we may take $c'$ to be a representative after adjusting $l$. Now $l-(m+N)$ is bounded, and for each representative used infinitely often (3) requires
$$
d^{\,l-(m+N)}\widehat h_A(c')=\rho\,\widehat h_B(c)
$$
eventually. The ratio on the left after division by $\widehat h_B(c)$ belongs to a finite set and converges to $\rho$. Thus each surviving representative has a **unique** shift. If there are $L$ representatives of the indicated label, split the tail of the indices into disjoint blocks of length $L+1$. Within each block a representative repeats, now with equal gaps in both iteration lengths. A single gap between $1$ and $L$ occurs infinitely often. As in Section 3, that iterate preserves $C$, proving (4).

Interchanging the coordinates gives the reverse bound with $1/\rho$. In particular the two sets of labels agree after scaling the $B$ labels by $\rho$, and the least multiplicity on either side bounds $T$. Counting all critical points by Riemann–Hurwitz gives Theorem 2.

## 5. More coordinates and orbit returns

The genus assertion extends to any finite list $A_1,\ldots,A_r$ of maps as above, $r\ge2$, and any irreducible curve dominant in every coordinate. Replace the inverse image by the product of independent iterates and require all exponents to be at least $N$. The other alternative is preservation by a tuple of strictly positive iterates. Again at least one map must have a wandering critical point. When all degrees equal $d$ this gives a period bound
$$
T\le\min_j\prod_{i\ne j} w_i\le (2d-2)^{r-1},
$$
where $w_i$ counts wandering critical orbit classes for $A_i$.

To verify this, the same tower argument uses images at equal depths in all coordinates. Choose the coordinate $j$ of a wandering critical point as the $y$ coordinate. At each of the branch values $R$ obtained in Section 2 apply the claim separately to every $i\ne j$, using the two corresponding intermediate fields inside the **same** tower. Thus the very same point of $C$ has a postcritical value in every other coordinate. All maps must have wandering critical points. Color the times by tuples of representatives, using eventual agreement up to shifts. Height comparison in each coordinate gives bounded increments as in Section 3. Repetition inside fixed-length blocks of sufficiently spaced times gives a fixed positive tuple of differences infinitely often. Two irreducible projective curves with infinitely many common points coincide in any ambient dimension. Conversely the padding argument at the end of Section 3 works coordinate by coordinate. For equal degrees there is one eventual shift per representative per coordinate. Use consecutive times as in Section 4 and count tuples of representatives. This proves the asserted bound, and (4) allows the corresponding label multiplicities in the product.

**Orbit consequence.** Over any field of characteristic zero consider a product of these maps and a point with every coordinate wandering. Assume some map has a wandering critical point. For any irreducible curve, an infinite set of orbit hits forces all degrees equal and the curve periodic, with the preceding period bound. In particular its return set is a finite union of arithmetic progressions and singletons.

Indeed work over a field finitely generated over $\mathbf Q$ containing the data. A curve visited infinitely often projects dominantly to every coordinate. Comparing the coordinate heights of actual orbit points as in (3) forces equal degrees since all initial canonical heights are positive. For each fixed $n$ the product inverse image at depth $n$ contains infinitely many orbit points. Some irreducible component has infinitely many, and after discarding finitely many singular points they lift to the normalization. This takes place over a fixed finite extension for that component. By the Mordell theorem over finitely generated fields its genus is at most one. Equivalently, embed a higher-genus curve with a rational point in its Jacobian and apply finite generation by Lang–Néron and Mordell–Weil, followed by Mordell–Lang for abelian varieties. Such a curve cannot be a translate of a positive-dimensional abelian subvariety. Thus the genus growth alternative is impossible. Equal degrees force the positive exponents of the preserving tuple to be equal. Once the orbit hits a periodic curve, it returns after every multiple of that period. In each residue class with a hit take the first hit.

For two factors this gives the full return-set assertion for arbitrary closed subsets under the stated hypothesis on the maps. Points, the full surface and one-coordinate conditions give the assertion directly. If an initial coordinate is preperiodic, first split its orbit into a finite initial segment and periodic residue classes. The remaining one-coordinate tests again give the assertion. The general morphisms and target dimensions in problem 161 remain outside this result.


# One quartic sequence for all finite base changes and almost all denominators

For an algebraic field $F\subset\overline{\mathbb Q}$ and a set $P$ of rational primes put $R(F,P)=\mathcal O_F[1/p:p\in P]$. Write $\mathbb N=\{0,1,\ldots\}$.

**Theorem.** Given any computable nondecreasing unbounded $h: \mathbb N\to\mathbb N$, there exist

* computable totally real multiquadratic fields $B\subset L$ with every place of $B$ splitting completely in $L$,
* a computable set $P$ of primes of relative density one, with infinite complement satisfying
$$
 \#\{p\le x:p\notin P\}=o(h(\lfloor x\rfloor)),
$$
* one computable sequence $X_n$ of smooth geometrically integral affine plane quartics over $\mathbb Z$ (smoothness and geometric integrality on the generic fiber),

such that for **every** $A\subseteq\mathbb N$ there is a field $B\subseteq K_A\subseteq L$ with the following property. For every number field $E$ and every finite set of primes $T$, simultaneously for all rings
$$
 \mathcal O_{K_A}\subseteq R\subseteq R(EK_A,P\cup T),
$$
one has, for all $n\ge N(E,T)$,
$$
 \#X_n(R)<\infty,\qquad X_n(R)\ne\varnothing\iff n\in A.
$$
The cutoff is computable independently of $A$ and $R$, and $N(\mathbb Q,\varnothing)=0$. Every $X_n$ has infinitely many $\mathcal O_L$-points, hence integral points over every completion of $B$. Every finite extension of $K_A$ is covered by some $EK_A$.

One may arrange that $A\mapsto K_A$ preserves and reflects inclusion, with membership degree exactly that of $A$. Alternatively, for all computably enumerable $A$ one can take computable fields uniformly in enumeration indices. In particular **one computable field** has undecidable quartic solubility on the displayed sequence over every one of these rings. For each upper ring its existential theory then has degree $\mathbf 0'$ if $A$ is many-one complete computably enumerable.

The polynomial in the two coordinates has a fixed formula with two computably chosen integer parameters. We make no claim of polynomial dependence on $n$. A cutoff is unavoidable for arbitrary traces. For any given index one may adjoin the coordinates of an integral witness in $L$ by a finite base change.

## 1. Construction principles

We combine the genus-two quadratic extension method of [T. Zhu, *Adding variables to smooth quartics*, §§2–4](https://hexagonmath.org/pdf/2612.09373v1) with the denominator argument of [T. Zhu, *Solubility with almost all primes inverted*, Lemma 2.4, Corollary 2.5 and Theorem 3.3](https://hexagonmath.org/pdf/2612.09327v1). The timing matters. Each new curve is fixed before we estimate ranks, but is first protected **after** a block of primes has been processed. One reserved prime ensures the curve starts empty. This permits increasing the background number fields and the allowed exceptional denominators without changing the input sequence between applications.

Fix an effectively increasing chain $E_n$ of finite normal extensions of $\mathbb Q$ exhausting $\overline{\mathbb Q}$, starting at $\mathbb Q$, for instance successive splitting field composita. Let $T_n$ be the first $n$ rational primes. Use the first $n$ with $E\subseteq E_n$ and $T\subseteq T_n$ as cutoff.

Start at $F_0=\mathbb Q$. Each round $k\ge0$ introduces curve $k$, then takes a quadratic step $F_{k+1}=F_k(r_k)$, $r_k=\sqrt{a_k}$, $a_k$ a positive integer. Predetermine a computable schedule serving each pair $(i,j)\in\mathbb N^2$ exactly once, at round $k\ge i$, for instance by diagonals. The step serves curve $i$ for the $j$-th request. The additional requests will control local splitting. At round $k$ curve $l\le k$ is monitored over $J_l=E_l F_k$, with denominators in $T_l$ and the primes so far admitted to $P$.

## 2. Labels and the one-step lemma

Put
$$
 f_m(X)=X^3-mX^2-(m+3)X-1,\qquad d_m=m^2+3m+9.
$$
For positive $m$ this polynomial has no rational root and discriminant $d_m^2$, so its splitting field $H_m$ is cyclic cubic. For each new index $k$ choose a prime $b_k>3$ congruent to $1$ modulo $3$, unramified in $E_k$ and avoiding all previous discriminants and marker primes $b_l$. Choose a positive $m_k$ with $b_k\parallel d_{m_k}$ and $m_k\equiv0\bmod b_l$ for $l< k$. This is possible by the simple roots of $d_m$ modulo $b_k$ and the Chinese remainder theorem. Shifting $X$ by $m_k/3$ gives linear coefficient $-d_{m_k}/3$ and constant $-(2m_k+3)d_{m_k}/27$, hence Eisenstein at $b_k$. Thus for $l\ne i$
$$
 H_{m_l}\not\subseteq E_l H_{m_i}
$$
by ramification at $b_l$. The noncontainment persists after any multiquadratic enlargement of the right side by coprimality of degrees.

Choose a prime $c_k>3$ outside $T_k$, larger than the current denominator cutoff and unramified in $E_k F_k H_{m_k}$. Reserve it permanently outside $P$. Define $X_l$ with $c=c_l,m=m_l$ by
$$
 Y^2+2c^2U^3Y+mc^3U^4+(m+3)c^2U^2+c=0,
 \qquad z=Y+c^2U^3,\qquad z^2=c f_m(cU^2).
$$
The sextic is squarefree, giving the asserted geometry and genus two on completion. At introduction no integral-away-from-allowed-primes point exists over $J_k$. At any prime above $c_k$, integral $U$ gives valuation one on the right.

**One-step lemma.** For any finite admitted set at this stage respecting the reservation, we can effectively choose $a_k$ with at most $k+9$ distinct prime factors, having valuation one at a prime $p_k>2^{k+1}$ unramified in $E_k F_k$ and absent from every previous radicand. Only the served curve $i$ acquires new allowed points, finitely many, including $U=t\in\mathbb Z,z=r_k$. All its new points have $U\in J_i$ and $z\in J_i(r_k)\setminus J_i$.

**Proof.** For every $l\ne i$ among the active indices choose a distinct large prime $q_l$ splitting completely in
$$
 E_l F_k H_{m_i}(\sqrt{c_i})
$$
and inert in $H_{m_l}$. This follows by Chebotarev and the noncontainment above. Avoid all active discriminants and coefficients $c_l$, and primes at most three. Choose $p_k$ with the indicated freshness splitting completely in $E_k F_k H_{m_i}(\sqrt{c_i})$, also avoiding those exclusions and the $q_l$. At each chosen prime the three roots of $f_{m_i}$ have product one, so some root is a square. Thus $g(t)=f_{m_i}(c_i t^2)$ has a simple root there.

Let $Q=p_k\prod_{l\ne i}q_l$ over these indices. Pick $t_0$ modulo $Q^2$ ensuring valuation exactly one at all these primes. The polynomial $g(t_0+Q^2v)/Q$ is integral, with no fixed prime divisor. At primes dividing $Q$ it is a nonzero constant modulo the prime, and elsewhere the argument can be made zero, where $g(0)=-1$. It is irreducible because for a root $\rho$ of $f_{m_i}$ the element $\rho/c_i$ has odd valuation above $c_i$ in its cubic field. Hence adjoining its square root gives degree six over $\mathbb Q$. Richert's weighted sieve (*Lectures on Sieve Methods*, Chapter 12, (12.41)–(12.46), as in Zhu's quartics paper, Lemma 3.3) gives arbitrarily large positive $t=t_0+Q^2v$ with $g(t)/Q$ positive and having at most seven prime factors. Set $a_k=c_i g(t)$. This gives the bound, the fresh ramification and the required point.

Reject a candidate if for any active $l$ an allowed point over $J_l(\sqrt{a_k})$ has $U\notin J_l$. These finite lists are effective by Bérczes, Evertse and Győry, *Effective results for hyper- and superelliptic equations over number fields*, Theorem 2.1, applied to the separable sextic. Repeat with fresh $p_k$ avoiding all rejected supports. The quadratic extensions for each $J_l$ are distinct by ramification. By [A. Levin, *Integral points of bounded degree on affine curves*, Theorem 5.5](https://arxiv.org/abs/1402.2346), apart from finitely many exceptions such quadratic integral points lie over rational values of maps to the line of degree at most two over $J_l$. Here one may enlarge the fixed allowed places by finitely many for the affine model. Every such map is $U$ up to a fractional linear change over $J_l$, since Riemann–Roch makes every degree-two pencil in genus two canonical. Thus the search terminates.

For $l\ne i$, at a place of $J_l$ over $q_l$ the value $c_l f_{m_l}(c_l U^2)$ for old $U$ has valuation zero if $U$ is integral there, by irreducibility modulo $q_l$, and $6v(U)$ otherwise. Neither permits a new square root in $J_l(\sqrt{a_k})$, since a new root would have square in $a_k J_l^{\times 2}$ of odd valuation. Integrality outside the allowed places descends, so these curves gain nothing. The same descent shows every new point for $i$ has new $z$. This proves the lemma.

## 3. Enlarging the denominators

We give the details ensuring a computable choice of the blocks, including when the uniform point bound has an unknown constant.

For fixed active curves over $J_l$ one can compute a common bound $r$ on the ranks of their Jacobians over $J_l(\sqrt a)$ for **all** positive integers $a$ with at most $k+9$ distinct prime divisors. Indeed pass first to a fixed field $M$ splitting the sextic over $J_l$, so the Jacobian has rational two-torsion in full by the branch-point description. Let $S$ contain the dyadic places, possible bad reduction places and places over the support of $a$. Its size has a computable bound. The square classes in $M$ with even valuations outside $S$ form a space of dimension at most
$$
 [M: \mathbb Q]+|S|+\dim_{\mathbb F_2}\mathrm{Cl}(M)[2]
$$
by units and ideal classes. Over $N=M(\sqrt a)$ with all places over $S$, the dimension at most doubles. Indeed norm takes the upstairs space into the downstairs one. If $\mathrm{Norm}(u)=s^2$ in a quadratic step, Hilbert 90 gives $u/s=t/\sigma(t)$, whence $u=t^2s/\mathrm{Norm}(t)$. The descending class has even orders outside $S$ by unramifiedness. The Kummer injection modulo two lands in four copies of the upstairs space, since division by two is finite étale at good odd places. This bounds rank effectively, including over the subfield in question.

By [Gao, Ge and Kühne, *The Uniform Mordell–Lang Conjecture*](https://arxiv.org/abs/2105.15085), the number of rational points on a smooth projective genus-two curve with Jacobian rank at most $r$ is bounded by $C^{1+r}$ for an absolute $C$. Indeed when a point exists, embed by that point in the Jacobian with degree two in the principal polarization. No positive dimensional coset lies in the curve.

Start with cutoff $x_0=1$. In round $k$ the primes through $x_k$ have final decisions. After choosing $m_k,c_k$ and computing the above $r=r_k^*$ for all $k+1$ curves, choose $x_{k+1}>c_k$ such that
$$
 \min(h(x_{k+1}),\pi(x_{k+1}))\ge
 (k+2)^2\big(2+\pi(x_k)+k(k+1)^{1+r_{k-1}^*}+(k+1)(k+2)^{1+r_k^*}\big),
$$
where $\pi$ counts primes and the term with coefficient $k$ is omitted for $k=0$.

Provisionally admit the entire block $(x_k,x_{k+1}]$ except $c_k$. For each **previous** curve $l<k$ over $E_l F_k$ list all points allowed after this enlargement, including $T_l$ as usual. For every point formerly disallowed remove one prime of this block outside $T_l$ witnessing a pole. This preserves precisely the old point lists. Finalize the block, activate curve $k$ with empty list and take the step of Section 2. This order avoids any dependence of the rank estimate on the future block or on the eventual choice of obstruction primes.

For all sufficiently large $k$, the previous rank estimate bounds the number of points considered for removal by $k(k+1)^{1+r_{k-1}^*}$, since eventually $k+1\ge C$. Consequently throughout $(x_k,x_{k+1}]$ the number of omissions is at most
$$
 \pi(x_{k-1})+1+(k-1)k^{1+r_{k-2}^*}+k(k+1)^{1+r_{k-1}^*}+1
 \le \min(h(x_k),\pi(x_k))/(k+1)^2.
$$
The estimate counts all primes through $x_{k-1}$, both reservations and removals in the last two blocks. Thus no numerical knowledge of $C$ is needed. The reserved primes guarantee infinitely many omissions.

Set $L=\bigcup_k F_k$. In $R(E_lL,P\cup T_l)$ every point of $X_l$ occurs in one of the finite groups introduced at steps serving $l$. Indeed a point appears at a finite level with finitely many denominators, so is eventually monitored. Blocks alone add no points once monitoring starts. Each group is negated in the $z$-coordinate by changing the sign of its radical over the preceding layer.

## 4. Selecting points while preserving local splitting

The radicals $r_k$ are independent by the fresh primes. Moreover all radicals from step $s$ onwards remain independent over $E_i F_s$ for $i\le s$ by the same ramification test. Membership in $L$ is decidable. For an element of $F_{s+1}\setminus F_s$ the inertia at $p_s$ acts nontrivially, since it flips precisely the last radical in that layer. Thus $p_s$ ramifies in the field generated by that element, which is Galois as a subfield of a multiquadratic field. The discriminant of the input field therefore bounds $2^{s+1}$ and gives a finite membership test.

Use the even-indexed curves as the output sequence $X'_n=X_{2n}$. Call steps serving $(2n,j)$ distinguished and all others spare. For each distinguished step $s$ and rational prime $p$ choose two unused spare steps $t,u>s$ with $a_t/a_u$ a square in $\mathbb Q_p$. Process the pairs in computable order with both new indices above every previously used spare index. This succeeds by finiteness and decidability of local square classes. Color $s$ and each corresponding $t$ by $s$, leaving the partners $u$ and every unused step uncolored. This assignment is decidable by the increasing indices.

Let $B$ be generated by all uncolored radicals and all products $r_s r_t$ for colored spares $t$ of color $s$. These generators together with the distinguished radicals form an independent basis in square classes, by an invertible change of basis with finite expressions in both directions. The sign of color $s$ changes all radicals of that color and fixes the rest. These independent signs generate the full product Galois group over $B$. The element $r_s r_t r_u\in B$ has square $a_s a_t a_u$ with $a_t a_u$ a local square at $p$. Hence each $a_s$ is a square in every completion of $B$ over $p$, and at infinity by positivity. This proves complete splitting at every finite subextension and therefore throughout the tower.

Take $K_A$ generated over $B$ by the radicals for $(2n,0)$ with $n\in A$. If a distinguished step $s$ serving $i$ is omitted, its color sign fixes $K_A$ and extends to fix $E_i F_s$ because its entire support lies at or after $s$. It negates the nonzero $z$ of each point introduced at that step. Thus for $i=2n$ no point of any omitted group belongs to $E_iK_A$. For $n\in A$ the one retained group contains the explicit integral witness over $K_A$. This proves the trace and finiteness assertions for the output sequence, since $E\subseteq E_{2n}$ and $T\subseteq T_{2n}$ for $n\ge N(E,T)$. Every output curve has infinitely many integral witnesses upstairs by independence of the successive radicals.

Inclusion and its converse follow from the independent basis. Membership in $K_A$ is decidable relative to $A$ by locating an input in a finite layer and testing the omitted signs meeting that layer. The same argument works without any oracle for $B$. Testing the designated radicals recovers $A$. Alternatively, for an enumeration of $A$ retain $(2n,j)$ exactly when $n$ first appears at stage $j$. This selection is decidable by finite simulation and again retains at most one group per output curve.

Finally choose $A$ to consist of all pairs of a halting machine-input code and an arbitrary padding integer, under a computable pairing. Padding past the cutoff reduces halting to solubility over every indicated ring. For an upper ring the field is enumerable and the allowed-denominator condition is decidable on its elements by factoring ideals in a finite layer. Existential truth is therefore computably enumerable, proving the exact degree. The argument relativizes to any oracle $Z$. To force field degree exactly $\deg_T Z$ use even output indices for the padded relative halting test and odd output indices for direct membership in $Z$, selecting request zero there when the corresponding bit is set. This gives existential degree $\deg_T Z'$ simultaneously for every upper ring.


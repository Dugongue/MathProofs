# Universal directional derivatives of graph domination exponents

Write $c_G(T)=|\operatorname{Hom}(G,T)|$ for ordinary homomorphism **counts** on finite simple graphs. For a pair $A,B$, write $\operatorname{HDE}(A,B)$ for the largest positive exponent $r$ with $c_A(T)\ge c_B(T)^r$ for all $T$, when it exists. We use the count convention of [Kopparty and Rossman](https://arxiv.org/abs/1004.2485).

**Theorem.** For each $m\ge1$ there are $m+3$ fixed connected simple graphs $B,A_0,A_1,C_1,\ldots,C_m$, all of diameter two, equal order and equal size. For $0\le s\le1$ and $v\in[-1,1]^m$ let $r(s,v)$ be the largest exponent for which
$$
 c_{A_0}(T)c_{A_1}(T)^s\prod_j c_{C_j}(T)^{1+v_j}\ \ge\ c_B(T)^{r(s,v)}
$$
on all finite simple hosts. Omit factors of exponent zero. For a fixed positive integer $k$ put
$$
 f(s,v)=k\left(1+s+\sum_j(1+v_j)-r(s,v)\right).
$$
There is an integer $J$ such that **every** nonempty closed convex $K\subset[0,1]^m$ occurs at some $s$ with
$$
 f(s,0)=J+s^2,\qquad
 \lim_{t\downarrow0}\frac{f(s,tu)-f(s,0)}{t}=\max_{z\in K}u\cdot z
 \quad(u\in\mathbb R^m).
$$
Thus one real parameter selects the entire convex body as the subdifferential in the other weights. For an effectively closed $K$, a rational $s$ can be computed from its negative description.

Every rational sample uses just **two connected graphs**. If $d$ clears the denominators and $W=d(1+s+\sum_j(1+v_j))$, there are graphs $A',B'$ made by gluing $W$ pieces each along a fixed common subgraph with
$$
 r(s,v)=\frac Wd\operatorname{HDE}(A',B').
$$
Their orders and sizes agree, their diameter is two and their tree-depth is bounded independently of the weights.

## An exact formula for the count exponent

We use the query encoding in Ruiyang Chen, [*Undecidability of bag query containment and unconditional linear information inequalities*](https://arxiv.org/pdf/2612.24918), §§7–8. The quantitative point is that its integer extension counts control joint entropy on the absolute log scale. A fixed multiplicity from its anchor disappears in the exponent limit.

Let $L_i$ be a finite list of integer entropy forms on a common arity. Write $\tau$ for joint entropy and $D$ for the compact base $\tau=1$ of the almost-entropic cone. For nonnegative real weights $w_i$ with $w=\sum_i w_i>0$ let
$$
 \beta=\max_{h\in D}\sum_i w_i L_i(h).
$$
Choose $k$ larger than the largest absolute coefficient sum of any $L_i$ and large enough for Chen's block construction below. Suppose $\beta\ge0$. We claim that the sharp exponent on the right of $\prod_i c_{A_i}^{w_i}\ge c_B^r$ is precisely
$$
 r=w-\beta/k. \tag{1}
$$
In particular $0<r\le w$.

Replace each variable by a pair and balance the forms $-L_i$ after this substitution as in Chen §7, obtaining $E_i$. For every finite law $X$ on the enlarged coordinates,
$$
 \sum_i w_i E_i(X)\ge-\beta H(X).
$$
Indeed the original form $\beta\tau-\sum_iw_iL_i$ is valid. Substitution of joint variables preserves validity, and so does the linear balancing operation by Chen's coloring proof, which bounds errors using absolute coefficient sums and works for real coefficients. The balanced joint entropy is at most joint entropy because only nonnegative conditional entropies are subtracted. Here we use $\beta\ge0$. If each pair consists of identical copies, every balancing correction vanishes.

Use Chen's common block with the union of the positive auxiliary relations for all $E_i$. Take $k$ at least the maximum number of detached blocks plus twice the number of identified pairs needed by any form, padding to $k$ with unmodified blocks. The reference $B$ uses only unmodified blocks. For a fixed map $b$ of the common anchor, let $q_0$ denote the reference extension count and $q_i'$ the counts of the modified pieces. If $q_0>0$, equation (G2) there gives one law $X$ with
$$
 q_0=z^k,\qquad \log q_i'\ge k\log z+E_i(X).
$$
Use natural logarithms throughout this calculation. The row weights are nonnegative **integers**, being products of numbers of path extensions in the host. Their sum is $z$, and the law is proportional to these weights. Consequently $|\operatorname{supp} X|\le z$ and $H(X)\le\log z$. We obtain
$$
 \prod_i(q_i')^{w_i}\ge q_0^r .
$$
This remains true at $q_0=0$. Summing the $1/w$ powers over anchor maps and applying Hölder gives
$$
 \prod_i c_{A_i}^{w_i/w}\ge\sum_b q_0(b)^{r/w}\ge c_B^{r/w},
$$
where the last step uses $0<r/w\le1$. For integral weights one can instead glue the indicated pieces over the common anchor, and glue $w$ reference pieces over that same anchor on the other side. Sum the pointwise inequality directly and use $\sum_b(q_0(b)^w)^{r/w}\ge(\sum_b q_0(b)^w)^{r/w}$. This proves the lower bound $r/w$ for the ordinary two-graph exponent.

For sharpness, normalized quasi-uniform entropy vectors are dense in $D$. Indeed approximate finite laws by rational laws and use their type classes as in Chen §7. Independent products add entropy vectors and integer repetitions approximate any finite conic combination after normalization. Products preserve quasi-uniformity. Take such a law of positive joint entropy $H$, duplicate each variable identically and form the support database from $p$ independent copies. All projected supports have constant fibers. The count comparison is exact on this database. Chen's typed host with rigid anchor (§8.2) therefore gives
$$
 \log c_B=\log a+pkH,\qquad
 \log c_{A_i}=\log a+pkH-pL_i(h),
$$
where $h$ is the original entropy vector and $a$ is the fixed number of allowed anchor maps. Each of those maps has the same extension counts. Thus for the glued graphs the common $\log a$ occurs just once on each side and the remaining terms add with the prescribed multiplicities. Let $p$ tend to infinity and let $h/H$ approach a maximizer. These ratios give the matching upper bounds in both cases.

The same seven types and anchor work for any finite list because relation-position paths may use arbitrarily many distinct bit words of a common length. Balance gives the same order and size for all pieces. Every two exterior vertices share an anchor neighbor and every exterior vertex is adjacent to the anchor clique, giving diameter two even after gluing. Putting the common anchor on a chain leaves components of bounded size, giving the tree-depth assertion.

## Selecting the directions

Use the integer forms $x,y,z_1,\ldots,z_m$ from [Direct exposure of all compact convex sets on one rank base](../DirectExposureAndTwoPointInterpolation/Exposure.md) on its almost-entropic base. Apply (1) with forms
$$
 J\tau-y-\sum_j z_j,\qquad 2x,\qquad z_1,\ldots,z_m
$$
and weights $1,s,1+v_1,\ldots,1+v_m$. Choose $J$ larger than the sum of the absolute coefficient sums of $y,2x,z_1,\ldots,z_m$. Each normalized entropy coordinate is in $[0,1]$, so $\beta$ is positive throughout the stated box. Formula (1) says exactly
$$
 f(s,v)=J+\max_{h\in D}\left(2sx(h)-y(h)+v\cdot z(h)\right).
$$
At the chosen address, the maximum at zero is $s^2$ inside the parentheses, and the images under $z$ of all maximizers constitute $K$. Testing those maximizers gives the lower bound on the directional derivative. Conversely, take maximizing points at $tu$ as $t$ decreases to zero. Any cluster point maximizes at zero by compactness and continuity. The difference quotient is bounded above by $u\cdot z$ at the corresponding maximizing point, proving the reverse bound. The subdifferential assertion follows by separation. Scaling all weights by $d$ in the gluing formula gives the stated rational evaluation.

## A one-copy change with a noncomputable limiting effect

Take $m=1$. Every right-c.e. $b\in[0,1]$ gives an effectively closed interval $[0,b]$ by enumerating rational upper bounds. Use the corresponding rational address $s=a/d$. For each positive integer $n$, glue $dn$ copies of $A_0$, $an$ copies of $A_1$ and $dn+1$ copies of $C_1$ along the common anchor. Compare with $W_n=(2d+a)n+1$ reference pieces glued the same way. Write $r_n$ for this ordinary pair's count domination exponent. The extra copy implements $v=1/(dn)$. We have
$$
 kW_n(1-r_n)-dn(J+s^2)\ \downarrow\ b .
$$
Indeed the expression is the secant slope $dn(f(s,1/(dn))-f(s,0))$, decreasing weakly by convexity. The baseline without the extra copy has an exactly rational exponent by the formula at zero. Only four fixed pieces are needed for all $b$.

If $b$ is noncomputable this convergence has no computable modulus. Each term is uniformly left-c.e. because the exponent is the infimum of computable log-count ratios on hosts with reference count greater than one, and hosts with reference count one impose no restriction by the positive lower bound. A computable modulus would give arbitrarily tight left-c.e. lower bounds on $b$ by subtracting the certified errors, making $b$ left-c.e. as well. The noncomputability conclusion concerns the limiting first-order effect. It leaves open whether any individual pair here has a noncomputable exponent.

## Deciding whether a finite host attains the exponent

There is a fixed library of four pieces and a computable family of glued pairs indexed by positive integers for which **finite attainment is co-r.e.-complete**. Attainment means that some finite host with reference count greater than one realizes the infimum of the log-count ratio. The statement concerns the index set of this family. It gives undecidability for arbitrary pairs and makes no upper complexity claim for arbitrary pairs.

In fact for the glued integral construction of (1) with $\beta\ge0$, attainment is equivalent to $\beta=0$. To see the obstruction when $\beta>0$, put $\rho=r/w<1$. Rotate the five cycle vertices and the five corresponding clones in just one of the seven attached Mycielskian graphs of the anchor, fixing its root and all other vertices. This is a cyclic group of order five preserving the interface of every piece pointwise. Precomposition acts freely on anchor maps to any loopless host. A fixed map under a nonidentity rotation would identify all five cycle vertices, including adjacent ones. Moreover every extension count is constant on each orbit because the rotating vertices have no neighbors in the added pieces.

Writing $b$ for orbit representatives and $A',B'$ for the glued graphs, the pointwise count bound therefore yields
$$
 c_{A'}(T)\ge5\sum_b(q_0(b)^w)^\rho
 \ge 5^{1-\rho} c_{B'}(T)^\rho .
$$
This strict multiplicative gap for positive reference counts rules out any finite minimizer, even though $\rho$ is sharp. If $\beta=0$, then $\rho=1$. The support database of a deterministic singleton row gives exactly one extension per permitted anchor map for every piece in Chen's typed host. Both glued counts equal the same anchor multiplier, at least five by the free action. This proves attainment.

Finally use Chen's Theorem 2 with forms $A,B,Z$ in its notation. Take the three input forms in (1) to be $-A,-B,Z$, with one extra variable ignored by all three. Use multiplicities $u^2,1,3u$ with $u=4^n$ for input $n\ge1$. The ignored variable can carry all the entropy, so $\beta\ge0$. The maximum is zero exactly when $u^2 A+B-3uZ\ge0$ universally, since every strict violation has positive joint entropy and may be normalized. This is the co-r.e.-complete nonhalting test of that theorem. All four pieces are fixed before $n$ is supplied, and the same diameter, order, size and tree-depth conclusions hold as above.

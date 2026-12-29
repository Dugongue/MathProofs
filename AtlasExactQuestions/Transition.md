# The piercing excess from weak nets up to a small change of parameter

This note sharpens the [threshold and stability argument](Piercing.md). It concerns [ProofAtlas 457](https://www.proofatlas.ai/data/open-problems/top500-v36-status-12.json). We relate the actual excess above the elementary answer to weak nets, retaining leading constants. Individual piercing numbers in the unresolved range are still undetermined.

## 1. Statement

Fix $d\ge2$. Use the definitions of $\mathrm{HD}_d$, $f_d$, $u$, $Q_d$, $h_{d-1}$ and $U(p)=\max_{1\le j\le p}j u(j)$ in [Piercing](Piercing.md). Here $\log$ without a subscript is natural. Write
$$
 E(p,q)=\mathrm{HD}_d(p,q)-(p-q+1),
 \qquad
 B(p,q)=\max_{q\le m\le p}\{f_d(q/m)-m+q-1\},
$$
where the maximum is over integers. Both quantities are nonnegative, for the term at $m=q$ is zero. The second quantity is defined using only point sets and weak nets.

**Theorem 1.** For a sufficiently large constant $C_d$, let $0<\delta\le1/4$ and suppose
$$
 q\le p,\qquad q\ge 4h_{d-1}(p)+4d+4,\qquad
 \delta^2 q\ge C_d\log(2p)\log(2/\delta).
 \tag{1}
$$
Set $r=\lfloor(1-\delta)q\rfloor$. Then
$$
 \boxed{\quad B(p,q)\le E(p,q)
 \le \max\{0,B(p,r)-\delta q/8\}\le B(p,r).\quad}
 \tag{2}
$$
A positive excess forces a quantitative excess among point-set examples at a slightly smaller intersection requirement.

Define $T(p)$ as the least $s\in[d+1,p]$ such that $B(p,q)=0$ for every integer $q\in[s,p]$. This exists since $B(p,p)=0$. Put $\ell=\log(2p)$.

**Theorem 2.** For fixed $d$,
$$
 U(p)\ \le\ T(p)\ \le\ Q_d(p),\qquad
 T(p)\sim U(p).
 \tag{3}
$$
The inequalities hold for $p\ge d+1$. Provided $U(p)/\ell\to\infty$ and $h_{d-1}(p)=o(U(p))$, the following stronger estimates hold.
$$
 \boxed{\quad
 0\le Q_d(p)-T(p)
   =O_d\!\left(\sqrt{T(p)\ell\log(2+T(p)/\ell)}\right),
 \qquad Q_d(p)\sim U(p).\quad}
 \tag{4}
$$
The growth hypotheses follow from the weak-net lower bounds specified in Section 5. The comparison is with the running maximum of $j u(j)$, avoiding a regularity assumption on the inverse. For example, if
$$
 f_d(x)\sim c x^{-s}\log^b(1/x),\qquad s\ge1,\quad c>0,
$$
then, whenever the growth hypotheses hold,
$$
 Q_d(p)\sim (c s^{-b})^{1/s}p^{1-1/s}\log^{b/s}p.
$$
Indeed monotone inversion gives that equivalent for $p u(p)$. Its running maximum has the same equivalent since the comparison function is eventually increasing and tends to infinity.

For comparison, [Keller, Theorem 2 and equation (13)](https://arxiv.org/pdf/2611.40068v2#page=5) relates the two exponents and gives a threshold comparison with a squared logarithm in the upper bound. The new ingredients for the leading constant are a nearly saturated packing, an adaptive choice of intersecting group size, and keeping track of the excess after deleting a family of small depth.

## 2. Near saturation

At a stage with parameters $P,Q$ use the packing program of [Piercing, Section 1](Piercing.md), with
$$
       a=(1-\delta/16)Q,\qquad s=(1+\delta/16)P.
$$
Assume $\delta^2 Q\ge C'_d\log(2P)$ for a sufficiently large constant. The maximum sum of weights is less than $s$.

Otherwise scale the weights to sum $s$ and independently select sets with these probabilities. With probability greater than $3/4$ at least $P$ sets are selected by the lower tail Chernoff bound, enlarging $C'_d$ if necessary. If $Q$ selected sets intersect, their first common point is specified by some $d$ of them by the Helly argument of Piercing. For each fixed intersecting $d$-tuple, conditional on its selection, the number of **other** selected sets containing this point has mean at most $a$. Reaching $Q-d$ is an upward deviation of at least $\delta Q/32$ from $a$ since $C'_d$ can ensure $d\le\delta Q/32$. The probability is at most $\exp(-c\delta^2 Q)$ by the Bernoulli upper tail bound, with $c>0$ absolute. The sum of selection probabilities of candidate tuples is at most $s^d/d!$. Thus the probability of any intersecting $Q$-tuple is less than $1/4$, a contradiction.

Take optimal primal and dual solutions, with the dual point weights $y_x$ and individual slacks $z_A$ of Piercing. There is an exceptional family
$$
              \mathcal E=\{A:z_A>0\},\qquad |\mathcal E|<s .
$$
Indeed complementary slackness makes the primal weight of each such set one. Every other member gets at least one unit of point weight. As $a\sum_x y_x<s$, a weak net at
$$
               \varepsilon=\frac{1-\delta/16}{1+\delta/16}\frac QP
               \tag{5}
$$
pierces all nonexceptional members after normalization of the dual point weights. If there are no such members no net is needed. For real $\delta$ the strict inequality on the objective permits rational approximation to the normalized finite point measure preserving the strictly larger mass than (5) on each required set.

## 3. Preserving the excess during deletions

Start at $(P,Q)=(p,q)$. We make reductions to smaller families with smaller first parameters. At each reduction a piercing costing at most the new elementary bound plus $b$ points gives one costing at most the old elementary bound plus $b$ points. The constant $b\ge0$ can therefore be kept fixed throughout.

The second parameter will always satisfy $Q\ge(1-\delta/8)q$. We justify this invariant below. Hence (1) ensures the hypotheses of Section 2 and of the shift in [Piercing, Section 2](Piercing.md) whenever $P>Q$. At any stage with $Q\ge P/16$ the coarse threshold theorem of Piercing gives the elementary bound, since $u(P)\to0$ and $P\ge Q$ is sufficiently large by (1). Terminate there. Otherwise write $\nu$ for maximum disjoint packing size in the present family.

**Large packing.** If $\nu\ge\delta P/64$, the shift either gives the elementary bound directly or guarantees the $(P-d-1,Q-d)$ property. In the latter case remove the packing and use
$$
                P'=P-d-1-\nu,\qquad Q'=Q-d-1.
$$
The packing contributes at most one member to an intersecting tuple. By the shifted property $\nu\le(P-d-1)-(Q-d)+1=P-Q$. Otherwise extend $P-Q+1$ disjoint members to $P-d-1$ members, whose depth is then at most $Q-d-1$. This proves $P'\ge Q'$, and $Q'\ge d+1$ follows from (1) and the invariant. Cover each removed member by one point. The cost identity $\nu+P'-Q'+1=P-Q+1$ proves the assertion on excess.

**Small packing.** Suppose $\nu<\delta P/64$. Consider the exceptional family of Section 2. We first try to cover it cheaply. Put $L=\log(2/\delta)$, $K=1024$, and for the current number $e$ of still uncovered exceptional members use
$$
                h(e)=\left\lceil\frac{K e L}{\delta P}\right\rceil .
$$
While $e\ge\delta P/16$, take an intersecting group of $h(e)$ if one exists, spend one point, and discard the group for this trial. If this succeeds until fewer than $\delta P/16$ remain, cover the remainder separately. The total trial cost is at most $\delta P/8$. In fact the count decreases by a fraction at least $K L/(\delta P)$ per successful step. From $e<2P$ the number of steps is at most
$$
        1+\frac{\delta P}{KL}\log(32/\delta),
$$
which is below $\delta P/16$ under (1) with large $C_d$. We can then terminate by the net argument below.

If the trial fails, forget all points spent in the trial. Let $\mathcal D$ be just the $e\ge\delta P/16$ exceptional members still present at failure. No point belongs to $h=h(e)$ of them. Condition (1) ensures $h<Q$ and $h\le e/4$, since $e<2P$, $P\ge Q$ and $\delta Q$ exceeds any needed constant multiple of $K L$ by the choice of $C_d$. Then $e<P$, and extending $\mathcal D$ to $P$ members shows $P-e\ge Q-h+1$. Delete only $\mathcal D$ from the original stage family and set
$$
                P'=P-e,\qquad Q'=Q-h+1 .
$$
The new property follows by adjoining $\mathcal D$ to any $P'$ remaining members. By pairing intersecting sets in a maximal matching the cost of piercing $\mathcal D$ is at most $(e+\nu)/2\le5e/8\le e-h+1$. Hence
$$
             (e-h+1)+(P'-Q'+1)=P-Q+1 .
$$

**Budget.** In both reductions the decrease of $Q$ is at most
$$
           C''_d \frac{L}{\delta}\log(P/P').
$$
For large packing use $P-P'\ge\delta P/64$. At a failed trial use $h(e)-1\le K e L/(\delta P)$ and $\log(P/P')\ge e/P$. Summing up to and including any next step starting with the invariant valid gives total loss at most $C''_d L\log(p)/\delta\le\delta q/8$ by (1). This proves the invariant by induction. Since $P$ decreases, the process terminates.

## 4. The terminal estimate and the reverse construction

The only terminal case left is a successful trial with $Q<P/16$. Take $m=\lceil(1-\delta/2)P\rceil$. Since $q\le Q/(1-\delta/8)<P/15$, one has $r\le m\le p$. Moreover
$$
 \frac{r}{m}\le \frac{1-\delta}{1-\delta/2}\frac{q}{P}
 \le (1-\delta/2)\frac{q}{P}
 \le \varepsilon
$$
by (5) and the invariant. So we can pierce the current family at cost at most $\delta P/8+f_d(r/m)$. Subtracting $P-Q+1$ gives an excess bounded by
$$
 B(p,r)+\delta P/8+(m-P)+(Q-r)
 \le B(p,r)-3\delta P/8+\delta q+2
 \le B(p,r)-\delta q/8 .
$$
For the last inequality use $q<P/15$ and the size condition (1). All other terminations give excess at most zero. Section 3 propagates these bounds back to the original family.

For the reverse inequality choose $q\le m\le p$. The weak-net construction in [Piercing, Section 3](Piercing.md) yields an $(m,q)$ family on at least $m$ sets with piercing number at least $f_d(q/m)$. Adjoin $p-m$ distinct singleton sets outside their union. In any $p$ members at least $m$ are old. The piercing number increases by exactly $p-m$, proving the required lower bound after maximizing. This proves (2). The lower bound itself uses no size hypotheses beyond $p\ge q\ge d+1$.

## 5. The threshold and its inputs

The lower bound gives $T(p)\le Q_d(p)$. If $m u(m)>T(p)$ for any $m\le p$, then $m>T(p)$ and $f_d(T(p)/m)>m$, contradicting $B(p,T(p))=0$. Thus $T(p)\ge U(p)$.

To prove $T(p)\sim U(p)$, note first that $U(p)$ diverges by the [Bukh–Matoušek–Nivasch lower bound](https://arxiv.org/abs/0812.5039) and $U(p)=o(p)$ by $u(m)\to0$. Fix $0<\eta<1$. Take any integer $q\ge(1+\eta)U(p)$ up to $p$. For each $q\le m\le p$ we show $f_d(q/m)\le m-q+1$.

* If $q/m\le\eta/2$, put $j=m-q+1$. Then $(q/m)j\ge (1-\eta/2)(1+\eta)U(p)>U(p)\ge j u(j)$. This proves the claim by monotone inversion.
* If $\eta/2<q/m\le d/(d+1)$, the left side is at most the constant $f_d(\eta/2)$ and $m-q\ge q/d$ tends to infinity.
* If $q/m>d/(d+1)$, any $d+1$ heavy convex sets share a point of the underlying multiset by counting. Applying Helly to the finite family of heavy hulls gives $f_d(q/m)=1$.

Hence $B(p,q)=0$ for every such $q$ for sufficiently large $p$. This proves (3).

Assume now the growth hypotheses of (4). Set $T=T(p)$ and
$$
             \delta=A_d\sqrt{\ell\log(2+T/\ell)/T}.
$$
This tends to zero. For $q\ge T$ the third condition of (1) follows from $\log(2/\delta)\le 2\log(2+T/\ell)$ for all large $p$ and sufficiently large fixed $A_d$. The second condition follows from $T\ge U(p)$. For $q\ge \lceil T/(1-\delta)\rceil$ we have $r\ge T$, so (2) gives $E(p,q)=0$. This proves (4) with the stated error.

The growth hypotheses separate the external inputs from the comparison argument.

* For $d\ge3$, [Bhore, Browne and Zheng](https://arxiv.org/abs/2610.40982) give a weak-net lower bound polynomial in $1/x$ of exponent strictly greater than one. Thus $U(p)$ grows at least as a positive power of $p$.
* For $d=2$, it suffices that $f_2(x)/(x^{-1}\log(1/x))\to\infty$. This follows from [Keller, Theorem 1.1](https://hexagonmath.org/pdf/2612.03333v1#page=1). A stronger result appears in [He, Theorem 2](https://hexagonmath.org/pdf/2612.09749v1#page=1). A lower bound for sets containing strictly more than the specified fraction also applies with the inclusive convention. Taking $x=C\log p/p$ for each fixed $C$ gives $U(p)/\log p\to\infty$.

In particular, using the recent planar bounds in [He, Theorems 1–2](https://hexagonmath.org/pdf/2612.09749v1#page=1) gives
$$
        \frac{\log^4 p}{(\log\log p)^3}
          \ll Q_2(p)\ll p^{1/3}.
$$
For the upper bound transfer from finite sets with strict thresholds to multisets with inclusive thresholds, perturb coincident points to distinct points converging to the originals, and apply the strict bound at half the target fraction. Nets for the perturbed heavy hulls may be assumed to lie in one fixed compact ball, replacing unused points by a fixed point there. Pass to a convergent subsequence of the bounded lists. Every original heavy submultiset has its hull pierced in the limit since its perturbed hulls converge and there are only finitely many choices of the piercing index. The lower bound follows by substituting a small constant times $(\log p)^4/(p(\log\log p)^3)$ in the point-set bound.

Theorems 1 and (3) do not use either recent planar estimate. Equation (4) relies on the growth hypotheses and the cited results supplying them. Neither the weak-net comparison nor the displayed planar range yields an exact evaluation of the remaining weak-net function.

## 6. A one-dimensional test and the rounding error

The auxiliary threshold has a simpler form. For each admissible $q$,
$$
 B(p,q)=\max_{1\le j\le p-q+1}\left\{
 f_d\left(\frac{q}{q+j-1}\right)-j\right\}.
$$
Each term is nonincreasing in $q$ and the index set shrinks. Hence $B(p,q)$ is nonincreasing, and its first zero gives $T(p)$. For each $j$ in the displayed range, the term is nonpositive if
$$
                  q>\frac{(j-1)u(j)}{1-u(j)}
$$
and positive for the reverse strict inequality. Equality is tested by $f_d(u(j))\le j$. The denominator is positive by the Helly argument in Section 5.

**Corollary.** Suppose $f_d(x)=O(x^{-s})$ with $s>1$. For large $p$, writing $U=U(p)$, one has
$$
 0\le T(p)-U\le 1+O\!\left(U^{(s-2)/(s-1)}\right).
$$
In particular, the planar bound with $s=3/2$ gives
$$
 \lceil U\rceil\le T(p)\le U+1+O(1/U).
$$
Whenever the interval from $U$ to $U+C/U$ contains no integer, for a sufficiently large fixed $C$, this pins down $T(p)=\lceil U\rceil$. The same planar input and the growth condition of Theorem 2 give the direct comparison
$$
 Q_2(p)=U(p)+O\!\left(\sqrt{U(p)\log(2p)
  \log(2+U(p)/\log(2p))}\right).
$$

Indeed, let $q=T(p)-1$, which is admissible for all large $p$ by (3). Choose $q\le m\le p$ witnessing $f_d(q/m)>j=m-q+1$. Necessarily $q/m\le d/(d+1)$, so
$$
      m/(d+1)\le j < f_d(q/m) \le C(m/q)^s.
$$
Thus $m\ge c q^{s/(s-1)}$. By monotone inversion $u(j)\ge q/m$. Consequently
$$
 U\ge j u(j)\ge q-q(q-1)/m\ge q-O(q^{(s-2)/(s-1)}).
$$
Use $q\sim U$ from (3) and add one. This controls the rounding for the point-set threshold. For the geometric threshold the additional error in (4) still applies.

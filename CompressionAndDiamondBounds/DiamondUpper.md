# A two-sided chain inequality for diamond-free families

Let $\mathcal F\subseteq 2^{[n]}$ contain no four distinct sets $A,B,B',C$ with

$$
A\subsetneq B\subsetneq C,\qquad A\subsetneq B'\subsetneq C.
$$

The two intermediate sets may be comparable. Write $M_n=\binom{n}{\lfloor n/2\rfloor}$.

**Theorem.** The maximum size of such a family satisfies

$$
\limsup_{n\to\infty}\frac{\operatorname{La}(n,Q_2)}{M_n}<2.2035 .
$$

The upper bound of [Grósz, Methuku and Tompkins](https://arxiv.org/abs/1601.06332) is $(3+\sqrt2)/2$ in this normalization. We use their bound for families above a fixed minimum. The added ingredient is an estimate on chains that hit a middle member but neither endpoint. It uses both directions of exposure of one random chain and applies without a three-layer assumption. The [construction of Tompkins](https://arxiv.org/abs/2607.09497) gives a lower bound of approximately $2.147908$, so the asymptotic constant remains undetermined.

## Chain events

We restrict to the band of ranks $[n/2-n^{2/3},n/2+n^{2/3}]$. The binomial tail bound gives at most $2^{n+1}\exp(-2n^{1/3})=o(M_n)$ sets outside. Recompute all minima and maxima after this restriction.

Partition the remaining family into $\mathcal A$ consisting of all minima, $\mathcal C$ consisting of the maxima which are not minima, and $\mathcal B$ consisting of all remaining members. Each part is an antichain. In fact two comparable members of $\mathcal B$, together with a member strictly below the first and one strictly above the second, would give a four-element chain. Every member of $\mathcal B$ has a strict predecessor in $\mathcal A$ and a strict successor in $\mathcal C$.

Use a uniform random maximal chain, formed by adding elements in uniform random order. Use the letters $A,B,C$ for the corresponding hit events, and set

$$
\begin{aligned}
a&=\Pr(A),& c&=\Pr(C),& h&=(a+c)/2,\\
p&=\Pr(ABC),& t&=\Pr(\bar A B\bar C),& e&=\Pr(\bar A\bar B\bar C),\\
x&=\Pr(AB\bar C),& y&=\Pr(\bar A BC),& q&=(x+y)/2,\\
w_A&=\Pr(A\bar B\bar C),& w_C&=\Pr(\bar A\bar B C),& w&=(w_A+w_C)/2 .
\end{aligned}
$$

The expected number of hits is the Lubell mass $\lambda=\sum_{S\in\mathcal F}\binom n{|S|}^{-1}$. Direct counting gives

$$
h=1-q-w-t-e,\qquad \lambda-2=p-2w-t-2e. \tag{1}
$$

## The cost of missing both endpoints

For each $S\in\mathcal B$, put $\mu_S=\binom n{|S|}^{-1}$. Conditional on passage through $S$, let $u_S$ and $v_S$ be the probabilities of missing $\mathcal A$ below $S$ and missing $\mathcal C$ above $S$, respectively. The two portions of the chain are conditionally independent. In particular

$$
p=\sum_S\mu_S(1-u_S)(1-v_S),\qquad
t=\sum_S\mu_S u_Sv_S. \tag{2}
$$

**Lemma 1.** For $0\le z\le1$,

$$
\sum_{S\colon\,v_S\le z}\mu_S(1-u_S)\le a(z+\gamma_n),\qquad
\sum_{S\colon\,u_S\le z}\mu_S(1-v_S)\le c(z+\gamma_n),
\tag{3}
$$

where one can take $\gamma_n=1/(n/2-n^{2/3})$ for large $n$.

**Proof.** Condition on a particular $A_0\in\mathcal A$ lying on the chain. Expose the chain upwards from $A_0$. Call a member $S$ of $\mathcal B$ eligible if $v_S\le z$. At any prefix $P$ before the first eligible hit let

$$
J(P)=\{j\notin P:P\cup\{j\}\text{ is eligible}\},
\qquad r(P)=\frac{|J(P)|}{n-|P|}.
$$

Here $P$ is the current set, and $r(P)$ is the conditional probability of an eligible hit at the next step. Stop at a hit or at the end of the chain.

Consider any realization which hits an eligible $S$. Include in the following sums all prefixes from $A_0$ through the immediate predecessor of $S$ on this chain. The sets $J(P)$ are disjoint, since repeating a candidate $j$ at two nested prefixes would give comparable members of $\mathcal B$. Exactly one candidate is in $S$, the element used for the final step. Indeed any earlier candidate later added would put a distinct member of $\mathcal B$ inside $S$.

Each remaining candidate $j$ rules out **every** member of $\mathcal C$ containing $S\cup\{j\}$. Such a member together with $A_0,S,P\cup\{j\}$ would be a diamond. Consequently a fresh random continuation from $S$ misses $\mathcal C$ whenever its next element is one of these candidates. It follows that

$$
\sum_P r(P)\ \le\ \frac{\sum_P |J(P)|}{n-|S|}
\ \le\ v_S+\frac1{n-|S|}\ \le\ z+\gamma_n .
$$

Now stop the exposure just before any step whose conditional probability $r(P)$ would take the running sum above $z+\gamma_n$. The decision to attempt that step depends only on the prefix. The preceding calculation shows that no realization resulting in a hit loses its hit under this stopping rule. The probability of a hit equals the expectation of the sum of the attempted conditional probabilities, by conditioning at each step and stopping at the first success. Thus the probability of a hit is at most $z+\gamma_n$.

Average over $A_0$ with its chain probability. Distinct $A_0$ give disjoint events, and the left side of the first inequality is precisely the probability of meeting both $\mathcal A$ and an eligible $S$. For the second inequality expose downwards from a member of $\mathcal C$. The argument only uses the ordering of the three antichains on a chain and the forbidden diamond, so the convention for isolated members makes no difference. $\square$

**Lemma 2.** Along any subsequence on which the event probabilities converge, denote their limits by the same letters. If $p>0$, then

$$
t\ \ge\ \frac{p^3}{6(h-3p/4)^2}. \tag{4}
$$

**Proof.** For the finite families put mass $\mu_S(1-u_S)(1-v_S)$ at $(u_S,v_S)$ in the unit square. The resulting measure has mass $p$. Write $F_v(z)$ for the mass where $v\le z$. If $G_v(z)$ is the first sum in (3), then

$$
F_v(z)=(1-z)G_v(z)+\int_0^z G_v(r)\,dr
\le a(z-z^2/2+\gamma_n).
$$

This identity follows by integrating the contribution of each atom. Likewise $F_u(z)\le c(z-z^2/2+\gamma_n)$. Taking $z=1$ yields $p\le\min(a,c)/2$ in the limit.

For this paragraph write $p_n,a_n,c_n,t_n$ for the finite probabilities. Let $v_n(s),u_n(s)$ be the increasing quantiles of the two marginals, using the mass parameter $0<s<p_n$, so $v_n(s)=\inf\{z:F_v(z)\ge s\}$ and similarly for $u_n$. Put $R(z)=z/(1-z)$. Atoms at 1 receive zero mass in the measure. By (2) and the opposite-order rearrangement inequality,

$$
t_n\ge\int_0^{p_n} R(v_n(s))R(u_n(p_n-s))\,ds .
$$

Indeed the integral of $R(v)R(u)$ against the actual joint measure counts the contributions to $t_n$ with $u_S,v_S<1$. For fixed marginals this integral is minimized by placing the increasing quantiles in opposite orders. To see this, for any two upper level sets of the factors the intersection mass is at least the positive part of the sum of the two masses minus $p_n$. Opposite order attains this lower bound at every pair of thresholds. Integrating over both thresholds proves the inequality.

For fixed $0<s<p$, the bound on $F_v$ gives

$$
\liminf_{n\to\infty}R(v_n(s))
\ge (1-2s/a)^{-1/2}-1
\ge \frac{s}{a-3s/2}.
$$

For the last inequality put $z=s/a<1/2$ and use
$(1-3z/2)^2-(1-2z)(1-z/2)^2=z^3/2$. The other factor has the analogous lower bound with $p-s$ and $c$, since $p_n-s\to p-s$. Extending the integrands by zero off $(0,p_n)$ and applying Fatou's lemma gives

$$
t\ge\int_0^p\frac{s(p-s)}{(a-3s/2)(c-3(p-s)/2)}\,ds
\ge\frac{1}{(h-3p/4)^2}\int_0^p s(p-s)\,ds .
$$

The last step uses the arithmetic-geometric mean inequality on the two positive denominator factors. This proves (4). $\square$

## Combining the two directions

We use [Grósz, Methuku and Tompkins, Lemma 1.14](https://arxiv.org/pdf/1601.06332#page=3). In the needed form, let a family in a Boolean lattice omit the empty set and all ranks above its dimension minus $n'$, and suppose no member contains two distinct other members. Let $r$ be the probability that a random maximal chain hits the family and its last hit is not a maximal member. Its Lubell mass is at most

$$
1+g(r)+O((n')^{-1/2}),\qquad
g(r)=\sqrt{\min(r,1/4)}-\min(r,1/4).
$$

Fix $A_0\in\mathcal A$ and consider the family strictly above it in the interval $[A_0,[n]]$, deleting $A_0$ from the ground set. The required containment condition holds by diamond avoidance. Here $n'$ can be taken of order $n$ by the band restriction. In this family the nonmaximal members are exactly the members of $\mathcal B$ above $A_0$, since all their strict successors in $\mathcal C$ also lie above $A_0$. Thus $r$ is the conditional probability of hitting $\mathcal B$ and missing $\mathcal C$. The conditional Lubell mass above $A_0$ equals one plus the conditional probability of hitting both parts minus that of missing both. Averaging and using concavity of $g$ gives

$$
p-w_A\le a\,g(x/a)+o(1).
$$

The reversed argument gives $p-w_C\le c\,g(y/c)+o(1)$. A term of zero weight is interpreted as zero. Averaging again by concavity, we obtain in the limit

$$
p-w\le h\,g(q/h). \tag{5}
$$

## Optimizing the bound

We keep the quadratic correction in the last step of Lemma 2. Put $M=h-3p/4$ and $z_s=(a-c)/2-3(s-p/2)/2$. The product of the denominators in that integral is $M^2-z_s^2$, and

$$
\frac{1}{M^2-z_s^2}\ge\frac{1}{M^2}+\frac{z_s^2}{M^4}.
$$

Under the density $6s(p-s)/p^3$ on $[0,p]$, the mean is $p/2$ and the variance is $p^2/20$ by integration. Thus

$$
t\ge \frac{p^3}{6M^2}\left(1+\frac{9p^2}{80M^2}\right). \tag{6}
$$

Suppose $D=\lambda-2\ge D_0=0.2035$ in the limit. By (1), $p>0$, so $h>0$. Put $l=(p-w)/h$, $r=q/h$ and $\alpha=t/h$. By (1) and (5),

$$
D_0\le l\le g(r)\le1/4,\qquad
D_0(1+r+\alpha)\le l-\alpha .
$$

Indeed $h\le1$ and $D=p-w-w-t-2e$, while $h(1+r+\alpha)=1-w-e\le1$. In (6) we have $p/h\ge l$ and $p/M\ge D_0/(1-3D_0/4)$. Hence

$$
\alpha\ge 1.006\,\frac{l^3}{6(1-3l/4)^2}
\ge 1.006\,\frac{3384l-576}{68921}.
$$

For the second inequality use the tangent to $x^3$ at $12/41$, evaluated at $x=l/(1-3l/4)$, then multiply by $(1-3l/4)/6$.

Set $v=\sqrt{\min(r,1/4)}$. Then $l\le v-v^2$ and $r\ge v^2$. All terminating decimals below are exact rationals. Substitution gives

$$
\begin{aligned}
D_0(1+v^2)
&\le l-(1+D_0)\alpha\\
&\le \left(1-\frac{1.2035\cdot1.006\cdot3384}{68921}\right)l
+\frac{1.2035\cdot1.006\cdot576}{68921}\\
&\le 0.9406(v-v^2)+0.01013 .
\end{aligned}
$$

Completing the square yields

$$
0.2035\le\frac{0.9406^2}{4(0.9406+0.2035)}+0.01013<0.2035,
$$

a contradiction.

Finally take a subsequence approaching the upper limit of the normalized extremal sizes and a further subsequence on which all event probabilities converge. The band restriction costs $o(M_n)$, and the remaining family has size at most $\lambda M_n$. Its limiting Lubell mass is strictly below $2.2035$, as required. $\square$

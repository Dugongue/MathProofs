# Almost all rows in every prescribed block, in every positive host

Suppose $a_i>0$ and $a_{i+1}\le q a_i$ for some $q<1$. Let $E\subset\mathbb R$ be Lebesgue measurable with $0<|E|<\infty$. Let $B_j$ be any prescribed nonempty finite subsets of the positive integers, with
$$
                  |B_j|/\log^6(j+2)\longrightarrow\infty .
                  \tag{1}
$$
The blocks can overlap and need not be intervals.

**Theorem.** For almost every $(x,t)\in E\times\mathbb R$,
$$
                  \frac{\#\{i\in B_j:x+t a_i\in E\}}{|B_j|}
                     \longrightarrow1.
                     \tag{2}
$$
Moreover fix any $\epsilon>0$ and any finite initial segment of the pattern. As $r\downarrow0$, the fraction of parameters in $E\times(0,r)$ satisfying **all** of the following conditions tends to one.

* The initial segment lies entirely in $E$ after applying the similarity.
* Every block simultaneously retains a fraction greater than $1-\epsilon$.
* The retained fractions tend to one as in (2).

For example, for almost every base in $E$ there are arbitrarily small positive scales giving no empty blocks, with density tending to one inside the blocks and an arbitrarily long prescribed initial segment intact. The quantifier “almost every” is for each prescribed block family. No adaptive choice of the blocks after seeing the parameters is allowed.

The pattern may still have missing points. In fact there are hosts with no complete copy at almost every scale, by a theorem of Kolountzakis recalled by Kulkarni and Mora Cuéllar in [Exceptional parameters in the Erdős similarity problem](https://arxiv.org/abs/2611.15734). The dilation variable matters in our assertion. For contrast with fixed translations see [Good functions for translations](https://nyjm.albany.edu/j/2022/28-36p.pdf).

More generally, replace the fraction in (2) by $\sum_i w_{j,i}1_E(x+t a_i)$ for arbitrary finitely supported probability weights. It suffices to have
$$
      \sigma_j\log^3(j+2)\longrightarrow0,\qquad
                 \sigma_j=\left(\sum_i w_{j,i}^2\right)^{1/2}.
                 \tag{3}
$$
We prove the weighted version. The scale of the logarithmic exponent comes from a general multiplier estimate and is not claimed optimal.

## 1. A quantitative estimate separating directions

Use the two-parameter Marcinkiewicz estimate of [Bakas and Parissis, Corollary 1.4](https://arxiv.org/pdf/2607.21153#page=3). Its needed scalar form gives $L^{p'}(\mathbb R^2)$ operator norm at most $C p^3$ for $p\ge2$, $p'=p/(p-1)$, for a uniformly bounded family of symbols with uniformly bounded Marcinkiewicz norm on dyadic frequency rectangles. In particular this holds when off the axes
$$
 |m|+|\xi\partial_\xi m|+|\nu\partial_\nu m|
                    +|\xi\nu\partial_\xi\partial_\nu m|\le C_0 ,
$$
since integration of the derivatives gives bounded coordinate and mixed variations on every such rectangle. The weaker assertion with $\sigma_j=O(j^{-\delta})$ for any $\delta>0$ only needs the classical fixed-exponent Marcinkiewicz theorem, by choosing $p>1/\delta$ and summing the moment bounds below.

Let $b_i=r a_i$ with $r>0$. Choose $0<\kappa<1/10$ so that $q(1+2\kappa)<1-2\kappa$. Let $\omega$ be a real smooth function supported on $(1-2\kappa,1+2\kappa)$, equal to one on $[1-\kappa,1+\kappa]$. Let $P_i$ have multiplier $\omega(\nu/(b_i\xi))$. Each finite signed sum of these symbols satisfies the displayed bounds uniformly in $r$ and in the signs. Indeed the supports are disjoint and the derivatives in logarithmic coordinates are uniformly bounded. Hence
$$
 \left\|\left(\sum_i|P_i h|^2\right)^{1/2}\right\|_{p'}
                           \le C_q p^3\|h\|_{p'} .
$$
For the finite sum, randomize the signs. At each point the expected absolute value of the signed sum dominates the square function up to a constant, by interpolating the second moment with the fourth moment, which is at most three times the squared second moment. Then use the triangle inequality for the expectation. Duality and Cauchy–Schwarz now give, for finite lists with $P_i G_i=G_i$,
$$
           \left\|\sum_i w_i G_i\right\|_p
       \le C_q p^3
           \left\|\left(\sum_i w_i^2 |G_i|^2\right)^{1/2}\right\|_p .
           \tag{4}
$$
Indeed one can move the real multiplier to the dual test in each summand.

## 2. Separating the local average from the oscillation

Put $f=1_E$. Choose a Schwartz function $\psi$ with Fourier support in $[-1,1]$ and $|\psi|\ge1$ on $[-1,1]$, possible by dilating and multiplying a smooth band-limited function nonzero at zero. Also choose a Schwartz function $\phi$ with smooth compactly supported Fourier transform equal to one on $[-1/\kappa,1/\kappa]$. Write $\phi_b(x)=b^{-1}\phi(x/b)$. Use
$$
 G_i(x,u)=\psi(u)(f-\phi_{b_i}*f)(x+b_i u).
$$
Its Fourier transform in $(x,u)$ is
$$
       \widehat f(\xi)(1-\widehat\phi(b_i\xi))
                                      \widehat\psi(\nu-b_i\xi).
$$
On the nonzero region, $|b_i\xi|\ge1/\kappa$ and $|\nu-b_i\xi|\le1$, so $P_i G_i=G_i$. By translation invariance and convolution,
$$
        \|G_i\|_p\le\|\psi\|_p(1+\|\phi\|_1)|E|^{1/p}
                          \le C_q |E|^{1/p},\qquad p\ge2 .
$$
Using (4) with the triangle inequality in $L^{p/2}$ gives
$$
 \left\|\sum_i w_{j,i}(f-\phi_{b_i}*f)(x+b_i u)\right\|_{L^p(\mathbb R\times[-1,1])}
                   \le C_q p^3\sigma_j |E|^{1/p}.
                   \tag{5}
$$
This is uniform in the dilation band $r$.

For each $\delta>0$ take $p=4\log(j+2)$ in (5). By (3), Markov's inequality bounds the area where the absolute value exceeds $\delta$ by $|E|(j+2)^{-4}$ for all sufficiently large $j$, uniformly in $r$. Thus the oscillatory part tends to zero almost everywhere for each fixed $r$.

At a Lebesgue point $x$ of $f$,
$$
     \sup_{|u|\le1}|(\phi_b*f)(x+b u)-f(x)|\to0
                       \qquad (b\downarrow0).
$$
Indeed use $\int\phi=1$, split the convolution into a fixed multiple of $b$ around $x$ and its complement, and use boundedness of $f$ and the uniform Schwartz tails for bounded shifts. For fixed $r$, $b_i\to0$ and the total weight in any fixed finite initial segment tends to zero by (3). This proves the almost everywhere assertion, taking integer $r$ tending to infinity to cover all dilations.

## 3. Simultaneous control of every block

As $r\downarrow0$, the smoothed values converge to $f(x)$ uniformly in $i$ and $|u|\le1$ at every Lebesgue point. For any fixed tolerance the fraction of $E\times[-1,1]$ where this uniform bound fails therefore tends to zero.

For the oscillatory part use (5) as above. The union of the bad events for $j\ge J$ has area at most $|E|\sum_{j\ge J}(j+2)^{-4}$, uniformly in $r$, when $J$ is sufficiently large depending on the tolerance. For the finitely many remaining blocks, translation continuity in $L^1$ gives convergence of the actual weighted averages to $f(x)$ in measure as $r\downarrow0$, and gives the same convergence for each requested individual initial row. Take the tolerance below $\epsilon/3$ and let $J\to\infty$ after the limit superior in $r$. This proves simultaneous control in relative measure on $E\times[0,1]$ in $(x,u)$, hence on $E\times(0,r)$ in $(x,t)$. Condition (2) has full measure there and may be imposed as well.

Finally take a subsequence of $r\downarrow0$ with summable relative failure probabilities. Fubini gives a vanishing conditional failure fraction for almost every $x\in E$ along that subsequence. Intersecting the full-measure conclusions for countably many initial segments and tolerances proves the stated small-scale consequence. $\square$

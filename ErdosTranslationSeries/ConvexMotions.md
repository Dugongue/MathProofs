# A common host for independent convex motions with prescribed decay

In [Rate families](../ErdosSimilarityHosts/RateFamilies.md) each point has its own linear velocity. We can replace those velocities by freely chosen convex motions, allowing corners, arbitrarily many changes in slope and intervals of initial rest. The same compact host keeps the null translation conclusion there.

**Theorem.** Prescribe countably many positive null envelopes $\beta=(\beta_i)$, a gauge $g$ with $g(r)/r\to\infty$ at zero, an error budget $\varepsilon>0$ and the countably many compact families of infinite compact patterns in the rate families theorem. There are a compact $E\subseteq[0,1]$ of length greater than $1-\varepsilon$ and a full-measure subset $X\subseteq E$ satisfying its fixed-scale translation conclusion and the following property.

Choose any finite list of bases $x_l\in X$. At each $(l,i)$ independently choose a sign and a nonnegative convex function $v_{li}$ on $[0,1]$ vanishing at zero. For each $l$ require only $v_{li}(1)=O(\beta_i)$ for one prescribed envelope. Then for every $\eta>0$ the set of parameters
$$
 \{0<t<\min(1,\eta):x_l\pm v_{li}(t)\in E\ \text{for all }l,i\}
$$
using the chosen signs has infinite Hausdorff $g$-measure and dimension one. All choices may be made after construction of $E,X$. For example one may use unrelated powers $a_{li}t^{r_{li}}$ with arbitrary exponents $r_{li}\ge1$ and $0\le a_{li}=O(\beta_i)$. One may require both signs by repeating bases. Applying the scalar result simultaneously to all coordinates gives the corresponding conclusion in every fixed finite dimension for $E^d$.

## A small net for convex functions

Let $\mathcal C_A$ consist of convex functions from $[0,1/2]$ to $[0,A]$ that are Lipschitz with constant at most $2A$. For every fixed $A\ge1$ the logarithm of the number of uniform balls of radius $\Delta/100$ needed to cover this class is $o(1/\Delta)$.

Here is an elementary bound. Put $\delta=\Delta/1000$ and split the domain dyadically wherever the interval length times the variation of the one-sided slopes in its interior exceeds $\delta$. On a final interval the chord differs from the function by at most $\delta$, since all interior secant slopes lie between the extremal slopes. The depth is $O_A(1+\log(1/\delta))$, since the total slope variation is at most $4A$. At level $j$ at most
$$
 \min\{2^j,4A\,2^{-j}/\delta\}
$$
intervals split, by monotonicity of the derivative. Summing gives $O_A(\delta^{-1/2})$ vertices. Record their locations, drawn from a dyadic grid of polynomial size, and their values rounded within $\delta$. The piecewise linear interpolant has error at most $2\delta$, and the logarithm of the number of codes is $O_A(\delta^{-1/2}\log(1/\delta))$. Taking one actual representative per occupied code preserves the required bound.

Every motion in the theorem with $v(1)\le A$ belongs on $[0,1/2]$ to this class, by convexity and nonnegativity. Moreover the function is increasing in the weak sense and whenever $0<s<t\le1/2$ and $v(s)\ge\gamma/2$, one has
$$
 v(t)-v(s)\ge (t-s)v(s)/s\ge\gamma(t-s).
$$
Thus no speed lower bound near zero is needed.

## Replacing the retention test

Use the two grids and notation of the rate families theorem. Keep its first grid, the open gate $V$, the buffer $\gamma$, and the fixed-scale translation estimates. At stage $h$ consider at most $h$ bases and the first $h$ envelopes with $v_{li}(1)\le h\beta_i$. Ignore indices with $h\beta_i<\gamma$. Their positions cannot reach $V$ for bases outside its closed $\gamma$-neighbourhood. Let $N$ bound the number of remaining terms and $A\ge1$ bound their endpoint values, both fixed before the second mesh and the starting depth. Use the same fraction
$$
 \sigma_h=\tfrac12(1-p)^{9N}.
$$

Take $b$ from that theorem. For $2\le j\le b$ write $t=2^{-j}u$ with $u$ in a depth-$b$ interval $J\subseteq[1,2]$. For a fixed list of bases and motions call a position active at $u$ if $v_{li}(t)\ge\gamma/2$. In the second grid mark cells independently with probability $p$. Test that every active position has distance greater than $3\Delta$ from the marked cells modulo one. The expected successful length in $J$ is at least $2\sigma_h|J|$ since at most nine marks per position can obstruct this at any $u$.

Changing one mark alters the successful length by $O_{h,A,N,b,\gamma}(\Delta)$. Indeed each active part has inverse Lipschitz bound $2^j/\gamma$ in the $u$ variable, and there are at most $A+3$ relevant integer translates of the marked interval with its margins. Thus the bounded differences estimate gives failure probability at most $\exp(-c_h/\Delta)$ for reaching length $\sigma_h|J|$, with $c_h>0$ fixed before $\Delta$.

Use representatives from the convex codes and mesh $\Delta/100$ in each base, retaining every sign choice. For the fixed finite number of positions and intervals the logarithm of the net size is $o(1/\Delta)$. The concentration bound therefore gives simultaneous success with probability tending to one, compatible with the fixed-scale translation test. For actual motions, a point that can enter $V$ has $v_{li}(t)>\gamma$, so its representative is active when $\Delta$ is small. At a retained $u$ it has distance greater than $2\Delta$ from the marked cells. For transfer to whole fine dyadic descendants, note that if the actual motion at the retained $u$ has value at least $3\gamma/4$, the representative was already active. The distance thus stays above $\Delta$ by the common upper Lipschitz bound. A motion below $3\gamma/4$ stays below $\gamma$ on a sufficiently short descendant. This establishes the required fraction $\sigma_h$ of safe descendants.

Continue the compact construction and cylinder mass estimates of [Rate families](../ErdosSimilarityHosts/RateFamilies.md) unchanged, using starting depths at least two. Earlier endpoint margins hold since $v_{li}(t)\le t v_{li}(1)$ and each fixed list of envelope bounds is bounded. The summable exclusions of bases, the gauge estimate on the limiting scale measure and the simultaneous translation estimates give all conclusions. $\square$


## Reversing the curvature

The analogous assertion with **concave** motions fails for every compact nowhere dense host, even for strictly increasing smooth positive motions with uniform bounds of every derivative order relative to the envelope.

Indeed fix such a host $E$, a base $x\in E$ and any positive null envelope $\beta$. Choose $e_i\in(0,\beta_i e^{-i^2}/4)$ with $x+e_i\notin E$. Choose $0<b_i<e_i$ so that $[x+e_i,x+e_i+b_i]$ is disjoint from $E$. Let $\psi$ be a smooth nonnegative nonincreasing function on $[0,\infty)$ supported on $[0,1]$ of integral one, and let $\Phi(s)=\int_0^s\psi(r)\,dr$. Put
$$
 v_i(t)=e_i\Phi(it)+b_i t .
$$
These functions vanish at zero, are strictly increasing and concave, have endpoint values below $\beta_i$, and for each $m$ satisfy $\sup_{[0,1]}|v_i^{(m)}|\le C_m\beta_i$ independently of $i$. But every $t>0$ in the parameter interval has $x+v_i(t)\notin E$ for all sufficiently large $i$.

Thus the quantifier allowing post-selection of motions is sensitive to curvature, even with strong smoothness hypotheses. The issue is the lack of a lower bound on speed when a motion is away from its base.

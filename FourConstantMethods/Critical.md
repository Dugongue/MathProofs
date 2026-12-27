# Two cylinder tests for local cancellation in square site percolation

Give even sites of the square lattice probability $a$ and odd sites probability $b$, independently, with $0<a,b<1$. For an open connection between two terminals let $F$ be its indicator and write
$$
 I_x F=F(x\gets 1)-F(x\gets 0),\qquad D=u\partial_a+v\partial_b .
$$
The question is whether the derivative of every connection probability can be moved entirely to the boundary by a finite local rule. We allow signed transfers and nonlinear functions of local response tables.

**Theorem.** Suppose the boundary identity below holds for all exterior wirings. Then
$$
 D[ab(1-a)(1-b)]=D[a^2b^2(1-a)(1-b)]=0.
$$
Thus $u=v=0$ if $a\ne b$, and $u+v=0$ if $a=b$.

This tests a possible strengthening of the checkerboard interpolation in [Xu, Sections 1 and 2](https://hexagonmath.org/pdf/2611.01212v4), whose inequalities redistribute influences across edges. We study **identical cancellation** of every interior conditional residual. An inequality can remain useful even if its residual sometimes has strict sign. We allow arbitrary wirings in our tests, including nonplanar ones. The theorem leaves open cancellation specific to planar exteriors, as well as asymptotic cancellation and the exact value of the homogeneous threshold.

## The boundary identity

Take a cylindrical strip of the square lattice in either orientation described below. Each strip has $n$ layers. At each end attach a distinct fixed port to each of $k$ designated sites by a single edge. Ports are always present. A closed random site loses all its incident edges. Name the first ports $A_1,\ldots,A_k$, the last ports $B_1,\ldots,B_k$, and introduce fixed terminals $s,t$. Add arbitrary fixed wires $W$ between these marked vertices. Write $F_W$ for $s$ connected to $t$.

For a fixed integer $h$, record the bits in the first $h$ layers and the full Boolean table giving $F_W$ as those bits vary with everything else held fixed. Call this observation $L$. Define $R$ at the last $h$ layers the same way. We test the identity
$$
 D\mathbb E F_W=\mathbb E B_L(L)+\mathbb E B_R(R).
 \tag{1}
$$
At each sufficiently large fixed circumference, $h$ and a bound for the absolute values of both functions must be independent of $n$. Functions may depend on the size, orientation, rates and direction. They are shared over all $W$. Dependence on $W$ through the response table is unrestricted.

For example, suppose each interior vertex has a fixed-radius local identity
$$
 \mathbb E\left[d_x I_x F+\sum_{y\sim x} T_{xy}\right]=0,\qquad
 T_{xy}=-T_{yx},
$$
where $d_x=u$ on even sites and $v$ on odd sites. Each uniformly bounded transfer uses local bits and the response to resampling a fixed neighborhood. Conditional identities imply this after averaging. If valid for every exterior wiring, the same identities hold in sufficiently wide cylinders away from their ends. Indeed a fixed patch lifts to the square lattice, and the fixed exterior induces a wiring on its boundary and the terminals. Sum over those interior vertices. Internal transfers cancel. The product derivative is the sum of $d_x\mathbb E I_xF$ over all sites, by differentiating one bit at a time. Thus only influences near the ends and transfers across the two cuts remain. At fixed circumference their number is bounded independently of length. A sufficiently large fixed $h$ contains their neighborhoods, giving (1). The same reasoning covers bounded-range transfers between nonadjacent sites.

## A signed test of all ports at once

Order the two lists
$$
 X=(t,A_1,\dots,A_k),\qquad Y=(s,B_1,\dots,B_k).
$$
Use the functional
$$
 \mathcal A H=\sum_{\sigma\in S_{k+1}}\operatorname{sgn}(\sigma)
 \sum_{U\subseteq\{0,\ldots,k\}}(-1)^{k+1-|U|}
 H\big(\{X_iY_{\sigma(i)}:i\in U\}\big).
$$
It alternates over matchings and also takes the full mixed difference in the wires of each matching.

Consider an observation from the first $h$ layers. Freeze the rest of the strip with no wires yet added. If two last ports are already connected in that frozen part, swapping their labels on the $Y$ list leaves every entry of the table unchanged and reverses the sign. If a last port is alone among last ports in its component and does not reach the layer adjacent to the observed part, toggling its one wire does nothing to the table, again reversing sign. These arguments apply to **any** function of the observation. The same holds from the other end, using the $X$ list. Thus each boundary term survives the test only if all $k$ far ports travel in distinct components across the unobserved strip.

Apply the same reasoning to the indicator on the full strip. It survives only if there are $k$ separate port-to-port strands. When the ports are numbered so that $A_i$ connects to $B_i$, contract the strands. Identifying $s,t$ momentarily for bookkeeping gives the cycles of $\sigma$ on $\{0,\ldots,k\}$. With the terminals separated, connection requires every wire of the cycle containing zero. Any other cycle makes the mixed difference vanish. A single full cycle contributes $(-1)^k$, so
$$
 \mathcal A F=(-1)^k k!
$$
on this strand event. In both strips below the event forces a unique configuration. We label the last ports in its matching order. The functional is a finite sum independent of the probabilities, so it commutes with expectation and $D$.

## Two rigid configurations

Take $n$ even and larger than $h+2$.

**Axial strip.** Use $n$ consecutive horizontal layers modulo a horizontal period $2k$ for $k\ge3$. Attach ports at the even columns at both ends. If $k$ components cross, each row has at least $k$ runs of open sites separated by closed sites, since one open run cannot serve two distinct components. This uses the full $2k$ positions, forcing alternation. Neighboring layers must use the same open columns to connect, giving exactly the configuration with even columns open. Its probability is
$$
 P_n=[ab(1-a)(1-b)]^{kn/2}.
$$

**Diagonal strip.** Use layers $x+y=0,\ldots,n-1$, modulo translation by $(3m,-3m)$ for $m\ge2$, and take $k=2m$. In each layer use index $j=x\bmod 3m$. Between consecutive layers the edges join $j$ on the first to $j$ and $j+1$ on the next. Their union is a cycle of length $6m$. There are no edges within a layer.

Each of $2m$ distinct crossing components needs an open edge in this cycle. Each therefore uses a different open run of length at least two. Counting one separating closed site per run exhausts all $6m$ positions. The pattern is two open and one closed, repeated. In each layer the closed indices form one residue class modulo three. If the first layer has closed class $c$, the next has closed class $c-1$ because the gap between the two open indices $c+1,c+2$ must be closed and has index $c+2$ on the next layer.

Put the first ports at indices outside class two. This fixes the pattern up to the last layer. Each consecutive pair of layers matches all its open sites by disjoint edges, giving exactly $k$ separate strands. Put the last ports at their ends. A whole layer has one parity, with $2m$ open and $m$ closed sites, so the unique configuration has probability
$$
 P_n=[a^2b^2(1-a)(1-b)]^{mn/2}.
$$

## Passing to long cylinders

For either orientation take the same configuration restricted to the $n-h$ layers far from the observation. The preceding counting argument applies there with just the far ports prescribed, since it only used $k$ disjoint components reaching the other extreme layer. The pattern propagates uniquely in either direction. Thus the probability of surviving a boundary test is at most $C P_n$, where $C$ depends on the fixed rates, circumference and $h$. Indeed deleting $h$ layers removes only a fixed number of factors bounded away from zero.

Apply $\mathcal A$ to (1). The number of terms in the sum and both boundary bounds are independent of $n$. We obtain
$$
 k!\,|DP_n|\le C'P_n .
$$
Dividing by $nP_n$ and letting even $n$ grow gives both equations in the theorem. Their logarithmic derivatives imply
$$
 bu+av=0,\qquad (1-b)u+(1-a)v=0 .
$$
This yields the stated conclusions. In particular no nonconstant differentiable interpolation away from equal probabilities can be explained by such a finite exact cancellation valid at every point with nonzero velocity.

[Finite checks](critical_checks.py) test the signed functional and enumerate the local layer patterns used above. The proof holds at arbitrary fixed sufficiently large circumference.

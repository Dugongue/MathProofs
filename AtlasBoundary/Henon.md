# A moment test for the classical Hénon attractor

Use $F(x,y)=(1-7x^2/5+y,3x/10)$. Let $Q$ be the closed quadrilateral from [Hénon's original paper](https://acoustique.ec-lyon.fr/chaos/Henon76.pdf), with vertices in clockwise order
$$
 (-1.33,0.42),\quad (1.32,0.133),\quad(1.245,-0.14),\quad(-1.06,-0.5).
$$
Let $A=\bigcap_{j\ge0} F^j Q$. Write $m$ for normalized area on $Q$ and
$$
 D_n(x)=\max(1,\|DF_x^n\|),\qquad
 P(q)=\lim_{n\to\infty}\frac1n\log\int_Q D_n^q\,dm\qquad(q\ge0).
$$
Use Euclidean operator norms and natural logarithms. We use the hyperbolic SRB convention on surfaces, namely an ergodic probability with positive top exponent $\chi$ and metric entropy equal to $\chi$. By the entropy formula characterization this gives absolutely continuous unstable conditionals, and hyperbolicity gives a positive-area physical basin. See [Buzzi, Crovisier and Sarig](https://arxiv.org/pdf/2201.03165), abbreviated BCS, and [Burguet](https://arxiv.org/abs/2111.06651).

**Results.** Every ergodic invariant probability on the plane except the negative fixed point mass lives on $A$. The limits defining $P$ exist. For all $q\ge0$,
$$
 P(q)=\max\left(0,\sup_\nu\{h_\nu(F)+(q-1)\chi_\nu\}\right), \tag{1}
$$
over ergodic probabilities on $A$ with $\chi_\nu>0$. Moreover
$$
 P'(0+)=\max\big(\{0\}\cup\{\chi_\nu : \nu\text{ is an ergodic SRB probability}\}\big). \tag{2}
$$
Thus (2) includes attainment if the derivative is positive. If there is no such measure, for every $a>0$ the area of $\{D_n\ge e^{an}\}$ decays at least exponentially in $n$. Even a subexponential lower bound along a subsequence at one fixed $a>0$ would suffice to prove existence. We do not decide the sign in (2).

## Global localization

Strict trapping follows by substitution. For each oriented edge $UV$ the maximum of $\det(V-U,F(z)-U)$ over $z\in Q$ is negative. In the displayed cyclic order upper bounds are $-0.0019,-0.00027,-0.046,-0.0058$, respectively. To verify, the function has no interior maximum since $DF$ is invertible. On each edge substitute the affine parametrization on $[0,1]$ and check the two endpoints and any internal quadratic vertex. In particular $A$ is compact, lies in the interior of $Q$ and attracts $Q$ by nested compactness. It has zero area by the constant absolute determinant $3/10$.

For a full orbit use coordinates $(x_t,x_{t-1})$ with $y_t=3x_{t-1}/10$. Almost every orbit for an invariant probability is recurrent in both directions. If $|x_t|\ge |x_{t-1}|$ and $|x_t|>10/7$, the forward recurrence gives $|x_{t+1}|\ge1.4|x_t|^2-1-0.3|x_t|>|x_t|$, whence forward escape. If $|x_{t-1}|>|x_t|$ and $|x_{t-1}|>10/7$, the inverse recurrence gives $|x_{t-2}|\ge(1.4|x_{t-1}|^2-1-|x_{t-1}|)/0.3>|x_{t-1}|$, whence backward escape. In each case the scalar lower bound is increasing above the threshold, with no fixed point above it.

Here is a small integer check localizing every bounded full orbit in this box that avoids the interior of $Q$. Partition the pair coordinates into closed squares indexed by $i,j=-72,\ldots,71$, each of side $1/N$ for $N=50$, lower left corner $(i,j)/N$. Retain squares having some corner outside the open quadrilateral in physical coordinates. Join $(i,j)$ to $(k,i)$ whenever the interval image in the first coordinate can meet $[k,k+1]/N$. Repeatedly remove squares without both a predecessor and a successor, simultaneously. The counts after rounds one through seven are
$$
 375,\ 69,\ 25,\ 12,\ 5,\ 2,\ 1.
$$
For reproducibility the following uses only integers. Pairs $U,V$ are the displayed consecutive physical vertices multiplied by 1000, including the closing edge.

~~~text
B = all pairs (i,j) in {-72,...,71}^2
S = {(i,j) in B with some r in {i,i+1}, s in {j,j+1}, edge UV
     satisfying det(V-U,(1000*r,300*s)-N*U) >= 0}
repeat 7 times:
    In = empty set
    Out = empty set
    for (i,j) in S:
        lo = 10*N*N - 14*max(i*i,(i+1)*(i+1)) + 3*N*j
        hi = 10*N*N - 14*min(i*i,(i+1)*(i+1)) + 3*N*(j+1)
        for k from -72 through 71:
            if (k,i) in S and 10*N*k <= hi and lo <= 10*N*(k+1):
                insert (i,j) in Out
                insert (k,i) in In
    S = intersection(In,Out)
~~~

The final square is $(-57,-57)$. Every orbit in question survives all rounds. Two such full sequences must coincide. Indeed with $M=\sup_t|x_t-x'_t|$ the recurrence gives $1.4(2.24)|x_t-x'_t|\le1.3M$ at every time. Taking the supremum forces $M=0$. The single possible sequence is constant by shifting, and the negative fixed point is a saddle by the quadratic characteristic equation. Invariance and strict trapping now give the localization assertion. The same calculation excludes any SRB measure away from $A$.

## Expansion records with an area cost

Work on a closed smooth surface with a smooth diffeomorphism agreeing with $F$ near $Q$ and a metric Euclidean there. For example write $F$ as interchange of coordinates followed by a triangular shear adding $1-1.4y^2$ to $x$, then vertical scaling. The last two factors are time-one flows. Cut off their vector fields beyond the compact tracks of a neighborhood of $Q$ under the successive factors. Interchange extends over the one-point compactification by reflection.

For a coordinate unit vector $e$ write $S_j(x)=\log\|DF_x^j e\|$. Consider sets $E_k\subset Q$ of positive area with times $n_k\to\infty$ satisfying
$$
 S_{n_k}\ge S_i\ (0\le i\le n_k),\qquad
 S_{n_k}/n_k\to u>0\ \text{uniformly there},\qquad
 n_k^{-1}\log m(E_k)\to -c>-\infty.
$$
Then there is an invariant probability $\mu$ on $A$ whose ergodic components almost surely have positive top exponent, and $0<\beta\le1$, such that
$$
 u=\beta\int\chi_\nu\,d\tau(\nu),\qquad u-c\le\beta h_\mu(F), \tag{3}
$$
where $\tau$ denotes ergodic decomposition of $\mu$.

We detail the modifications to BCS, Propositions 4 and 12. The desired bound uses their reparametrization count with the cost of selecting the expanding initial points retained. Remove periodic points of $F$ first, a null set by the nonidentity polynomial equations for each iterate (the first coordinate has degree $2^j$). Slice parallel to $e$ in a fixed bounding rectangle. Choose a line for each $k$ with intersection length at least a fixed multiple of $m(E_k)$. Use a fixed length unit-speed parametrization on these parallel lines, extending across the bounding rectangle as necessary. We may take the metric Euclidean on the rectangle.

Lift a point with direction $e$ to the projective tangent bundle, with direction advanced by the derivative. The observable $\varphi$ is the logarithmic expansion of the current direction, so its sums give $S_j$. The record hypothesis is exactly nonnegativity of all terminal sums. For the lifted empirical measure and its restrictions to unions of neutral intervals as in BCS §1.3, use the following simultaneous selection. For each $l$ cover the compact space of subprobability measures by finitely many balls of radius $1/l$. Classify by the ball containing the full empirical measure and the balls for neutral portions for the first $l$ pairs $(1/j,j)$, $1\le j\le l$. Keep a largest class in length. Let $l$ increase so slowly that the total number of classes is $\exp(o(n_k))$. Thus the retained lengths are at least $\exp(-cn_k-o(n_k))$.

Choose one representative per retained class and pass to a subsequence by BCS Proposition 4. The full limiting measure splits into neutral and positive parts of masses $1-\beta,\beta$. The neutral part integrates $\varphi$ to zero, and the positive part has positive time averages almost everywhere. All retained points obey the same convergence to the required accuracy for any fixed sufficiently late pair $(1/j,j)$ by the simultaneous selection. This suffices since the reparametrization construction chooses its neutral parameters only after fixing its accuracy. The limiting measures project to $A$ by trapping. In particular there are no sources, as the exponents sum to $\log(3/10)$ there. A positive direction exponent must be the top exponent by Oseledets' theorem. Project the normalized positive part to obtain $\mu$ and the first identity of (3).

For clarity about uniformity, the proof of BCS Proposition 12 gives covers of the retained parameters with at most
$$
 \exp((\beta h_\mu(F)+\zeta)n_k)
$$
pieces for each $\zeta>0$ and large $k$, with bounded final image length on each piece. Its use here permits varying lines and exponentially short selected sets. Indeed the decomposition into neutral, typical and leftover segments in §1.6 uses just the indicated empirical neighborhoods, the terminal sums and nonperiodicity. The local bounds of their Theorem 9 and Propositions 10 and 11 hold for **every** regular curve below the prescribed size. Initial subdivision into that size costs a bounded number of pieces independent of the parallel translate, since even the initial direction lifts are uniformly smooth. The concatenation and count in Proposition 12 then apply unchanged, with its error made smaller than $\zeta$ before taking $k$ large. Neither the number of pieces nor admissibility uses a lower bound on the retained length. The length enters now. On retained parameters the final speed is at least $\exp((u-o(1))n_k)$. Integrating speed over each covering interval and summing gives $u-c\le\beta h_\mu(F)+\zeta$. This proves (3).

## Upper bound and zero slope test

If $m\{D_n\ge e^{an}\}$ has a subsequence of exponential rate zero for $a>0$, choose on each such set a coordinate column with norm at least $e^{an}/\sqrt2$ on at least half the area. Take a time $j\le n$ maximizing its $S_j$ and bin its maximum in intervals of width one. There are $O(n^2)$ time-bin pairs. A largest part retains exponential rate zero and $j$ is at least a positive multiple of $n$ by bounded one-step expansion. Pass to a subsequence with common column and limiting rate $S_j/j=u\ge a$. Thus (3) holds with $c=0$. Ruelle's inequality on each component forces equality almost everywhere, so these components are SRB probabilities and at least one has exponent at least $u$.

For $q>0$ take a subsequence realizing the upper exponential rate of the moment. If it is positive, dominate the moment by a constant times the sum over the two columns, record times and unit bins as above, using the maximum up to $n$ and allowing time zero. A largest weighted term has positive exponential rate at least the moment rate. Extract a subsequence with $j/n\to t>0$, $S_j/j\to u>0$ and area rate $-c$ per unit $j$ finite. By (3) the upper rate is at most
$$
 t(qu-c)\le t\beta\int (h_\nu(F)+(q-1)\chi_\nu)\,d\tau(\nu).
$$
This proves the upper half of (1). The same inequality is immediate at $q=0$.

## Lower bound

Fix a component candidate $\nu$ of positive top exponent $\chi$, entropy $h$ and other exponent $\chi'<0$. Fix a sufficiently small $\delta>0$. On a regular set of measure above $3/4$, along each orbit there are linear Lyapunov coordinates $L_i$ mapping the coordinate axes to the unstable and stable lines at time $i$ with
$$
 \|L_i\|\le2,\quad \|L_i^{-1}\|\le C_\delta e^{\delta i},\qquad
 L_{i+1}^{-1}DF_{F^ix}L_i=\operatorname{diag}(a_i,b_i),
$$
where $\log|a_i|,\log|b_i|$ are within $\delta$ of $\chi,\chi'$ respectively. To see this use on each line of exponent $\lambda$ the norm given by the supremum over $k\in\mathbb Z$ of $\|DF^kv\|e^{-k\lambda-\delta|k|}$. For unit vectors at the orbit origin write their log lengths at time $l$ as $\lambda l+O_x(1)\pm\delta|l|/4$ by Oseledets. Taking ratios between $i+k$ and $i$ shows the new norm of a unit vector at time $i$ is at most $C_x e^{\delta i/2}$. The reciprocal sine of the angle grows subexponentially by the determinant identity. Restrict to a set of uniform constants.

For any sufficiently small fixed separation scale there are at least $e^{(h-3\delta)n}$ points in that set separated up to time $n$ for all large $n$. Here is the usual entropy argument. Choose a finite partition of entropy rate above $h-\delta$ with null boundaries, using increasingly fine shifted grids. Restrict to points with at most $\rho n$ visits near the boundaries and name probabilities at most $e^{-(h-2\delta)n}$. This retains measure above $1/2$ for large $n$ by ergodicity and Shannon–McMillan–Breiman. First take $\rho$ small enough that Hamming balls of relative radius $\rho$ have at most $e^{\delta n/2}$ names, then a boundary neighborhood of measure below $\rho$. A dynamical ball centered on a retained point at sufficiently small scale uses only these neighboring names. Maximal separation gives the claim.

About each selected orbit use the affine charts $F^ix+L_i z$ on squares of radius $r=e^{-2\delta n}$ for $0\le i\le n$. In these coordinates each step is
$$
 (u,v)\mapsto(a_i u,b_i v)+g_i(u,v)
$$
with $g_i(0)=0$ and derivative uniformly $O_\delta(e^{-\delta n})$ by bounded second derivatives. For any $v_0,u_n$ in $[-r/2,r/2]$ solve for the orbit inside the squares. Indeed the simultaneous updates
$$
 u_i\gets (u_{i+1}-g_i^1(u_i,v_i))/a_i,\qquad
 v_{i+1}\gets b_i v_i+g_i^2(u_i,v_i)
$$
preserve the closed product of squares and are a strict contraction in sup norm. For large $n$ the horizontal cone $|dv|\le|du|$ is forward invariant and its horizontal expansion per step lies between $e^{\chi-2\delta}$ and $e^{\chi+2\delta}$, directly by the derivative bounds. Thus for each fixed $v_0$ the interval of $u_0$ obtained as $u_n$ varies has length at least $r e^{-(\chi+2\delta)n}$ by continuity, injectivity and the mean value theorem. In physical coordinates the initial set has area at least $c_\delta e^{-(\chi+6\delta)n}$, and the operator norm there is at least $c_\delta e^{(\chi-3\delta)n}$ by taking the horizontal initial vector.

All these sets are inside $Q$ for large $n$ because $A$ is compactly inside it. They are disjoint by separation, since their full orbit segments stay within $O(r)$ of the selected centers. Summing the moment lower bounds and letting $\delta$ decrease gives the lower rate $h+(q-1)\chi$. The floor $D_n\ge1$ supplies zero as well, proving (1).

## Detecting the boundary value

Convexity gives a finite right derivative at zero and (1) bounds it below by every SRB exponent. If $0<a<P'(0+)$, the event $D_n\ge e^{an}$ cannot have strictly negative upper area rate. Otherwise splitting the moment there would give $P(q)\le\max(qa,q\log C-c)$ for some $c>0$, $C\ge\sup_Q\|DF\|$, and all $q>0$, a contradiction for small $q$. Choose $a$ increasing to the derivative and a diagonal sequence of times tending to infinity with area rates tending to zero. The same column and record selection leading to (3) gives an SRB exponent at least the derivative. This proves (2).

In particular one can work entirely with finite rational counts before the limiting test. Take mesh $2^{-10n}$ and count the proportion of grid points of $Q$ for which the squared Frobenius norm of $DF^n$ exceeds $b^{2n}$ for a fixed rational $b>1$. The existence of a rational $b$ with upper exponential rate zero for these proportions is equivalent to existence of an SRB probability. Indeed $\|DF\|\le5$ on $Q$ and the derivative product rule gives a Lipschitz bound $3n25^n$ for $DF^n$ there. Thus the norm oscillation at mesh distance tends to zero. Frobenius and operator norms differ by at most $\sqrt2$. For $1<b_-<b<b_+$, area above $b_+^n$ is bounded by a constant times the counted proportion plus an exponentially small boundary strip, while the proportion is bounded by a constant times area above $b_-^n$ plus that strip, by tiling with mesh squares. This proves the equivalence with slack in the rational threshold. No finite cutoff for this limiting condition is established here.

# Exact escape profiles of polynomial flows with uniformly rectifiable forward orbits

Fix a rational polynomial vector field and a rational affine segment $E(x)$ of equilibria, $0\le x\le1$. Stability is in the whole ambient space. Define the capped escape profile
$$
 H(x)=\lim_{\delta\downarrow 0}\ \sup_{\|z-E(x)\|<\delta,\, t\ge0}
             \min(1,\|\Phi_t(z)-E(x)\|),
$$
using Euclidean norm and times in the maximal forward interval. Stability is exactly $H(x)=0$ by bounded continuation. Write $K$ for the halting oracle. An open subset relative to a box is effectively open in $K$ if it is a union of rational open boxes enumerable with that oracle.

**Theorem.** The possible functions $H:[0,1]\to[0,1]$ are precisely the functions whose hypographs
$$
 \{(x,y)\in[0,1]^2:y\le H(x)\}
$$
have complement effectively open in $K$. All occur for **one fixed homogeneous integer polynomial field**, by selecting different rational parallel unit segments. For this field every forward solution converges to an equilibrium and the entire forward arc length from $z$ is at most $C\|z\|$, uniformly in the initial condition. The code-to-segment map is computable.

Consequently the exact stable sets are intersections of uniformly $K$-effectively open sets. One fixed **homogeneous quadratic** integer field also realizes every one of these stable sets. For the quadratic version the conclusion concerns stability only. The equilibria tested are nonzero.

This extends the frequency test in [the third-level stability argument](Third.md). The new ingredients are rational samples of a closed hypograph, a bounded-amplitude filter with finite variation, and a programmable saturation level. The profile proof is independent of earlier differential equation simulations.

## 1. Upper bound and sampling

For rational $0<s\le1$ test whether some rational open ball of starts containing $E(x)$ has all its forward trajectories in a closed rational ball of center $c$ and radius $a$ with $\|c-E(x)\|+a<s$. For fixed balls the orbit requirement is co-enumerable. A violation occurs on a finite segment and persists at rational starts and rational time. Polynomial solutions on compact time segments can be approximated effectively by globally Lipschitz cutoffs on increasing balls, certifying that the approximation remains inside the cutoff. Blowup must leave the prescribed ball first. Thus the oracle enumerates the open tests. Their union is exactly $\{H<s\}$ since strict slack permits rational approximation. Taking the union of these sets times $\{y>s\}$ gives the upper bound.

Index all oracle enumerations of rational open rectangles by $i\ge0$. Each union is uniformly a list of rectangles, some subsequently canceled by an ordinary enumerable procedure. List finite output transcripts once all affirmative oracle answers have been confirmed, and cancel if any negative answer becomes false. Use computable slots indexed by stage and transcript, allowing empty slots. The uncanceled union is exact.

Replace each rectangle by an effective union of smaller rational open rectangles whose closures lie inside it, inheriting its cancellation. For each resulting slot compute a positive rational lower bound on the distance to the complement of the parent (in ambient space). Delay its index until this bound exceeds $3/n$ for every $n$ at or beyond that index. Use strictly increasing new indices, filling gaps with empties.

For a code for the complement of the desired hypograph form the ordinary enumerable relation
$$
 (i,n,a,c),\qquad n\ge1,\quad 0\le a\le n,\quad 1\le c\le n .
$$
Accept when every one of the first $n$ slots containing $(a/n,c/n)$ has been canceled. Any limit of accepted samples with $n\to\infty$ lies in the hypograph since an uncanceled rectangle excludes an entire neighborhood eventually. Conversely for $(x,y)$ in it with $y>0$, a nearest grid point avoids every uncanceled smaller rectangle among the first $n$ by the clearance convention. Its second coordinate is positive for large $n$, so these samples are accepted.

By the Davis–Putnam–Robinson–Matiyasevich theorem take one nonconstant integer polynomial $P$ whose integer zeros project exactly to these tuples. Use four squares to impose nonnegativity and a sum of squares to join equations. Write the integer tuple as $(i,n,a,c,h)$ with $h$ the extra witnesses. Write $P^*$ for homogenization to degree $d$ with variable $r$.

## 2. The normalized system

Use frozen real variables $p,x,r,b,g$ with $b$ a vector indexed like the tuple. At the equilibrium of interest only $p=1/(i+1)$ and $x$ may be nonzero. Write $b_i,b_n,b_a,b_c$ for the designated slots, independent of the numerical index $i$. The frequency list consists of a carrier $r$, the entries of $b$, and three additional tests
$$
 P^*(r,b),\qquad p b_i-(1-p)r,\qquad x b_n-b_a.
$$
For each frequency $\omega$ use a complex coordinate $Z_\omega$ (two real coordinates, keeping repeated entries separate). Call the carrier $w$. With $e\ne0$ set
$$
 D=e^8+\sum|Z_\omega|^2,\qquad
 \chi=e^8/D,\qquad \lambda=\chi/(1+\sum\omega^2),
 \quad \dot e=-e^3,\quad
 \dot Z_\omega=(\mathrm i\lambda\omega-4e^2)Z_\omega.
$$
Both $\chi,\lambda$ are constant along an orbit. Write
$\tau=\int_0^t e^2dt=\tfrac12\log(1+2e(0)^2t)$.
Then $Z_\omega(t)=Z_\omega(0)e^{-4\tau}\exp(\mathrm i\lambda\omega t)$.

For every noncarrier use the signal
$$
 q=\frac{e^4\operatorname{Re} Z_\omega}{2D-e^4\operatorname{Re} w}
$$
for entries of $b$, and use $q=e^4\operatorname{Re}Z_\omega/D$ for the three additional tests. Each signal has its own pair of real variables
$$
 \dot s=-2e^2s+e^3 q,\qquad
 \dot J=e^2\left(g\frac{se}{s^2+e^2}-J\right).
$$
Thus $I=s/e$ satisfies $I'=q-I$ in $\tau$ time, and $J'=g\phi(I)-J$ with $\phi(u)=u/(1+u^2)$. Set $V=\prod J^2$.

Use the increasing homeomorphism $L(t)=t/\sqrt{t^2+(1-t)^2}$ on $[0,1]$. In Section 1 sample the hypograph of $L^{-1}\circ H$ throughout. Its complement is uniformly enumerable in $K$ by taking preimages under $(x,t)\mapsto(x,L(t))$. Add
$$
 \dot T=-e^2 V r^6 T,\qquad
 \dot y=e^2 V r^2 b_n^2 T^2
 [b_c^2-(b_c^2+(b_n-b_c)^2)y^2]y .
$$
Multiply the entire field by a product of all denominators, positive for $e\ne0$, with an extra factor $e^2$ after clearing, so the polynomial field is zero at $e=0$. For $e\ne0$ the displayed time is valid up to a speed change. Boundedness below keeps the multiplier bounded above and each finite original segment is reached since on it the multiplier has positive minimum.

## 3. Uniform length estimates

Constants may depend on the list size. The variables $T,y$ are monotone individually by scalar uniqueness at the zero and saturation levels. Their variations are at most $|T(0)|$ and $1+|y(0)|$. Each oscillator has length bounded by
$$
 |Z_\omega(0)|+
 \frac{|Z_\omega(0)|\chi}{2 e(0)^2}
$$
by integration using $\lambda|\omega|\le\chi$. The second term is absolutely bounded since $u/(1+u^2)\le1/2$ for $u=|Z_\omega(0)|/e(0)^2$.

Each signal is a sum of exponentials in original time with total absolute coefficient sum at most $C\sqrt\chi$. Indeed $e^4 Z_\omega/D$ rotates with constant modulus at most $\sqrt\chi$, and we expand the reciprocal of $2-e^4\operatorname{Re}w/D$ geometrically. For a slot $b_\ell$ the frequencies are $\lambda(b_\ell+kr)$ and their negatives, $k\in\mathbb Z$. For extra tests only the two signs occur. Hence $|I(\tau)|\le |I(0)|e^{-\tau}+C$. Integrating $|ds/d\tau|\le2|s|+|e q|$ bounds the variation of $s$ by $C(|s(0)|+|e(0)|)$.

For a single harmonic $\exp(\mathrm i\nu t)$ its zero-initial response under $I'=q-I$ differs in $L^1(d\tau)$ by at most an absolute constant from the indicator of $[0,A]$, where
$$
 A=\max(0,\tfrac12\log(e(0)^2/|\nu|)).
$$
Use $A=\infty$ for zero frequency. Up to $A$ the pointwise difference is at most $e^{-\tau}+e^{2(\tau-A)}$ by comparison with constant forcing. For $\tau>A$ the old contribution is at most $e^{A-\tau}$. For the fresh contribution integrate by parts against the decreasing weight $e(0)^2(1+2e(0)^2t)^{-1/2}$ in the variation of constants formula. The bound is $2e^{-\tau}e(0)^2 e^{-A}/|\nu|\le2e^{A-\tau}$. This proves the claim.

Thus $I=I(0)e^{-\tau}+B+R$ where $B$ has uniformly bounded supremum and total variation by summing the steps, and $\|R\|_1\le C$. Take real parts. Since $\phi$ is 1-Lipschitz, $\phi(I)$ is a function of uniformly bounded variation plus a uniformly bounded $L^1$ error. Indeed for $u=I(0)e^{-\tau}$, changes in $B$ cost at most its variation, and changes from the monotone $u$ cost at most
$\int_{\mathbb R}\sup_{|b|\le C}|\phi'(v+b)|\,dv<\infty$.
Convolution with the causal kernel $e^{-\tau}1_{\tau\ge0}$ carries the first term to bounded variation by its unit mass and the second to bounded variation by the kernel's finite variation, extending inputs by zero to the left. Thus $J$ has variation at most $|J(0)|+C|g|$.

All estimates hold on finite segments and give forward completeness and length at most $C(1+\|\text{initial state}\|)$, including the monotone $e$. Every orbit has a limit, necessarily stationary. From starts tending to the test segment, every coordinate other than $y$ stays uniformly close to its starting value.

## 4. Excluding spurious gains

Work near a fixed point of the test segment. Suppose in one signal every unscaled harmonic frequency has absolute value at least $\Delta>0$. Then
$$
 \int_0^\infty V\,d\tau\le C(1+\log^+(1/\Delta)).
$$
Indeed the zero-initial part of its $I$ has $L^1$ norm at most
$C\sqrt\chi(1+\log^+(1/(\lambda\Delta)))$
by the step estimate. Frequencies before scaling are bounded for the oscillator list, so $\lambda$ is comparable to $\chi$ and the factor absorbs the extra logarithm. Also $\int_0^\infty|\phi(I(0)e^{-\tau})|\,d\tau\le\pi/2$ by substitution. The Lipschitz bound and convolution give the desired estimate for $J$ in $L^1$, hence for $V$ since all filters are bounded.

When $r=0$ the output is frozen. Otherwise if the stated separation holds with $\Delta=|r|^{d+2}$, the logarithmic gain of $|y|$ is bounded above by
$$
 C r^2 b_n^2 b_c^2 T(0)^2(1+(d+2)\log^+(1/|r|)),
$$
which is uniformly bounded. A zero start stays zero. In the remaining case take a nearest integer tuple $k$ to $b/r$. Then $\|b-rk\|_\infty\le |r|^{d+2}$, and all three additional tests are at most that small. By bounded derivatives on a fixed box,
$$
 |r|^d |P(k)|\le C|r|^{d+2},\qquad
 |p(k_i+1)-1|+|x k_n-k_a|\le C|r|^{d+1}.
$$
Consequently near the chosen equilibrium $P(k)=0$ and $k_i$ equals the prescribed code since $p$ is near its positive reciprocal parameter.

For any sequence approaching this equilibrium with a positive limiting escape, pass to the remaining case. In the clock $\sigma=r^6\int_0^\tau V\,d\tau$ we have $T=T(0)e^{-\sigma}$, so the logarithmic gain is at most $(b_n/r)^2(b_c/r)^2 T(0)^2/2$. Thus $k_n$ must tend to infinity since $k_c\le k_n$. The samples $k_a/k_n$ tend to the test coordinate and after a subsequence $k_c/k_n\to t$. The output magnitude cannot exceed the larger of its initial magnitude and
$$
 |b_c|/\sqrt{b_c^2+(b_n-b_c)^2}\ \longrightarrow\ L(t).
$$
By the sampling property this proves the desired upper bound.

Conversely take samples tending to $(x,L^{-1}(H(x)))$ when $H(x)>0$. Start at their rational abscissae with exact code and $b=r k$ for integral witnesses, choosing $r>0$ sufficiently small to send all these coordinates to zero. The three extra frequencies vanish. Choose all oscillator starts real positive and small, $e(0),g>0$ small and filters initially zero. Each signal has strictly positive mean by the geometric expansion (use the harmonic of order $|k_\ell|$) or is a positive constant. The nonconstant part has bounded primitive for each fixed instance by periodicity. Thus $I$ tends to the positive mean by the estimate in Section 3 or integration by parts, $J$ tends to a positive limit and $\sigma$ is unbounded.

Take $T(0)=y(0)=k_n^{-1/2}$. Until any fixed level strictly between zero and $H(x)$ is reached, the logarithmic growth per unit $\sigma$ is at least
$C k_n^2 k_c^2 T(0)^2 e^{-2\sigma}$
for all sufficiently late samples with a constant $C>0$ depending on the level. Its integral dominates $\log k_n$, forcing crossing. This proves equality.

## 5. Homogeneity, degree two and consequences

Homogenize the polynomial field at a frozen variable $h$ to an odd degree strictly larger than its degree. Clear rational denominators by a positive factor. For $h\ne0$ division of all other coordinates by $h$ recovers the old flow with positive constant speed change. Thus length is bounded by $C(|h|+\|z_{\rm other}\|)$ and the slice $h=0$ is stationary. The profile at $h=1$ is unchanged since nearby scales tend to one and the normalized trajectories stay uniformly bounded near the segment by the length estimate.

The stable sets are precisely the stated intersections. Necessity follows from $H=0$. For any uniformly $K$-effectively open sequence $U_j$, $j\ge1$, take $H(x)$ to be the supremum of zero and $1/j$ over $j$ with $x\notin U_j$. Its hypograph meets the upper bound condition since at a positive rational threshold only finitely many $U_j$ are involved.

For the quadratic conclusion alone set $\lambda=\chi$. This leaves all local estimates and the profile proof on the test segments unchanged since the frequencies are bounded there. After clearing the remaining denominators the system is affine in the pair of frozen parameters $(p,x)$, as the denominators now involve neither. Apply [the triangular graph extension of Resonance, §3](Resonance.md) with these two frozen parameters before homogenization. The proof works verbatim with monomials containing at most one frozen factor and at least one other factor. Its compact tube covers both parameters in $[-2,2]$. All added coordinates are zero along the test segments and a common integer damping constant works throughout. This proves the quadratic statement.

**Existence on a segment.** For either fixed field, deciding whether an input rational test segment contains even one stable equilibrium is lightface $\Sigma^1_1$-complete. Membership follows by existential quantification of a real with an arithmetical condition, by Section 1. For hardness use a uniformly recursive family of trees on finite sequences of naturals with $\Sigma^1_1$-complete infinite-branch problem (the effective tree normal form, see Sacks, *Higher Recursion Theory*). Encode a branch by ternary digits from $\{0,2\}$ in blocks $0^n2$. Require membership in the Cantor set and, for each $j$, membership in a cylinder for some allowed string of $j$ completed blocks. These cylinders are uniformly effectively open relative to the Cantor set by separation of the finite closed intervals. The Cantor set itself is effectively a countable intersection of open sets by its finite approximations. Thus these requirements give uniform codes of the indicated kind. A point meeting all of them is exactly an infinite branch code. The reduction varies only the offset of the segment.

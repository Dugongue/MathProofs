# Free motion in three dimensions from one mean velocity

We remove the plane restriction on sensor velocities and all regularity restrictions on the distribution of starting positions. The main difficulty is that real Fourier data produce many unwanted signed sums of the inserted frequencies. Their contribution to a high velocity moment can grow like a large power of the frequency scale. We cancel these sums by taking differences in the lengths of the waves. A pole of the desired pressure interaction, visible after complexifying the lengths, ensures that the differences preserve the signal.

## 1. Observation theorem

We use [An unknown continuum of clock speeds](../Clockless/Speed.md) (S), [Unknown clocks, viscosities and moving observation points](../Clockless/Motion.md) (M), and [Removing every timestamp](../Clockless/Arcs.md) (A). Let $B$ be the weak unit ball of real $\ell^2$. Let $L$ be a real linear map into horizontal solenoidal fields on $\mathbb R^3$, small in operator norm into $H^{1/2}$ and bounded into the Fourier $L^2$ spaces with weights $e^{j|\xi|}$ for every positive integer $j$. Write $u_x$ for the global unforced incompressible Navier–Stokes velocity at viscosity one from $Lx$.

Take a finite signed measure $\mu$ on $(0,\infty)\times B\times\mathbb R^3\times\mathbb R^3$, with coordinates $(a,x,z,w)$. Its clock speeds $a$ lie in an arbitrary compact nowhere dense subset of $(0,\infty)$. Assume

$$
\int e^{\delta |w|\log(2+|w|)}\,d|\mu|<\infty
\qquad\text{for some }\delta>0 .
$$

In particular all bounded velocities are allowed. There is no support or density condition on $z$. Put

$$
V_\mu(t)=\int u_{x,3}(at,z+tw)\,d\mu,\qquad
\Pi_s(a,x,z,w)=(a,x,z+sw),\qquad
\mu^*=\mu|_{x\ne0}.
$$

**Theorem 1.** Given any positive sequence $\epsilon_d\to0$, a dense countable intersection of open sets of families $L$ in the topology of S, §1 works simultaneously for all these measures. If $(\Pi_s)_*\mu^*$ is nonzero for some real $s$, then

$$
g_d=\left(\frac{|V_\mu^{(d)}(0)|}{(d!)^2}\right)^{1/d}
\longrightarrow 0,\qquad
\limsup_{d\to\infty}g_d/\epsilon_d=\infty .
\tag{1}
$$

Otherwise $V_\mu$ vanishes identically. One can keep a prescribed compatible small low band and impose equal radial energy spectra on unit inputs, as in S.

Thus any sequence of samples tending to zero determines all the joint laws of clock, input and current position off zero input, at every real time. These are exactly the laws accessible by averaging arbitrary instantaneous observables of those variables. For bounded velocities even the timestamps can be lost. Among visible laws, meaning that some displayed pushforward is nonzero, the unordered pairs

$$
\{(F(t),F'(t)):t\in T\},\qquad F=V_\mu+b,
$$

for any infinite bounded set $T$ of distinct positive times determine the same laws and the whole disturbance $b$ if it is real analytic near every point of $[0,\infty)$. Here one increases $\epsilon_d$ if necessary to at least $1/\log(d+2)$. The proof in A, §2 applies verbatim by (1) and positive-time analyticity for bounded $w$ from M, §2, uniform on compact positive clock intervals. In both observations the difference of two admissible laws is admissible.

Section 7 gives full joint recovery in particular when starting positions lie in an unknown compact totally disconnected set, even one of positive volume.

## 2. The coefficient to preserve

Fix a parameter degree $m\ge3$, write $r=m-1$, and use positive lengths $A=(A_1,\ldots,A_r)$. For a subset $J$ of $[r]=\{1,\ldots,r\}$ put

$$
S_J=\sum_{i\in J} A_i,\qquad E_J=S_J^2+\sum_{i\in J}A_i^2,\qquad
S_*=S_{[r]},\qquad E=E_{[r]} .
$$

Take $e=(1,0,0)$ and $\zeta=(d_0,b,c)$ with $bc\ne0$. For $\rho=1/\lambda$ use the scaled frequencies

$$
A_i e,\qquad -S_*e+\rho\zeta
$$

and their negatives. Their horizontal polarizations are $(0,1,0)$ and $(\rho b,S_*-\rho d_0,0)$, respectively. One common phase multiplies the special wave, with conjugate phase for its reflection.

In the ordered tree formula of M, §2 take the residue at the leaf heat rate for one copy of each wave with the displayed signs. The nominal rate, at $\rho=0$, is $E$. After removing the phases and scalar leaf amplitudes and dividing by $\rho^r$, the limiting vertical coefficient is a fixed nonzero complex factor independent of $A$ times

$$
B(A)=\frac{N_r(A)}{E},\qquad
N_r(A)=\sum_{\pi\in\mathfrak S_r} A_{\pi(r)}
\prod_{j=1}^{r-1}
\frac{1+2 A_{\pi(j)}/S_{J_j}}{E-E_{J_j}},
\qquad J_j=\{\pi(j+1),\ldots,\pi(r)\}.
\tag{2}
$$

Indeed two ordinary waves have zero interaction. Attaching ordinary waves in order $\pi$ to the special one gives the successive nominal rates $E_{J_j}$ and finally zero. In M, §4, (6) the longitudinal component starts at $b$ after normalization and gains the factors $b(1+2A_{\pi(j)}/S_{J_j})$. The last projection contributes the vertical factor $-2cb A_{\pi(r)}/|\zeta|^2$. The omitted factors, including the common sign of the $r$ rate differences and the $r$ copies of $-i$, are independent of the order and lengths. The same limit holds uniformly for shifts of the scaled frequencies by $O(\rho^2)$ and horizontal reprojection, by the perturbation argument there.

**Pole lemma.** The irreducible real polynomial $E$ occurs in the reduced denominator of $B$.

The positive definite quadratic form $E$ is irreducible over $\mathbb R$ for $r\ge2$. We exhibit a complex point on $E=0$ with $N_r$ finite and nonzero, with every nonempty $S_J$ and every nonempty proper $E_J$ nonzero. For $r=2$ and lengths $x,y$,

$$
N_2=\frac{x^2+4xy+y^2}{2xy(x+y)} .
$$

Take $y=1$ and $x^2+x+1=0$.

For the step from $r-1$ to $r$, append a length $t$ tending to zero and vary one old coordinate holomorphically to keep $E=0$. This is possible because the old quadratic has nonzero gradient at the previous point. The old full rate is now $-2t S_{[r-1]}-2t^2$, with a simple zero. All required sums and proper rates stay nonzero for small nonzero $t$ by the induction hypotheses, this formula and $E_{\{r\}}=2t^2$.

In (2) the orders ending in $t$ have last factor, including the terminal length, equal to

$$
t\frac{1+2A_{\pi(r-1)}/t}{-2t^2}.
$$

The earlier factors converge to those in the old expression. Consequently after multiplication by $t^2$ these orders sum in the limit to $-N_{r-1}$ at the previous point. If $t$ is not last then no tail is the singleton $\{r\}$, and only a first attachment of $t$ can give a vanishing tail rate, of order one. All these terms disappear after multiplication by $t^2$. This proves the induction and the pole lemma.

## 3. Which denominators occur at a nonzero nominal output?

Fix a velocity order $n\ge0$. We describe the finite part of the perturbation argument before choosing the lengths. Use one copy of each wave, with arbitrary signs, and at most $n$ additional background leaves. Background frequencies in scaled variables are $\rho\eta$ with $|\eta|\le M$ for a fixed bound $M$. A packet frequency differs from its displayed signed center by $\rho^2 y$ with $|y|\le1$. Use identical even smooth scalar bump densities of integral one in $y$ for all waves, and project their polarizations onto the horizontal perpendicular at the actual frequency.

At an ordered tree with $k$ leaves write $\xi$ for its scaled total frequency and $E_i(\rho)$ for the sum of squared group frequencies after the first $i-1$ splittings. We consider the scalar factor

$$
\frac{1}{2\pi i}\oint\prod_{i=1}^k(v+E_i(\rho))^{-1}\,dv
\tag{3}
$$

around a small circle centered at $-E$, enclosing just the stages with nominal rate $E$. Multiply this by the vector multipliers of M, §2, by the vertical projection and by $(i\lambda\xi\cdot w)^n/n!$. The physical phase $e^{i\lambda\xi\cdot z}$ and the scalar masses are kept separate. For generic lengths, no proper nonempty sublist of the signed waves has nominal sum zero.

Up to simultaneous reflection, a nonbalanced sign list keeps the special wave and reverses a nonempty subset $U\subset[r]$ of ordinary waves. The nominal output is $-2S_U e$. Every group containing at least one packet has a nonzero nominal frequency in this case. We claim that, after extracting $\rho^{-n}$ from the velocity factor, the Taylor coefficients through degree $r+n$ in $\rho$ of the indicated product are rational in $A$ with a **common real polynomial denominator $R(A)$ relatively prime to $E$**. This denominator and a bound on the degrees of the cleared polynomials can be chosen using just $m,n$. Other variables, including the background vectors, are parameters of the coefficients.

Here are the details.

* The horizontal projections and the Leray projections at nonzero nominal frequencies have expansions with denominators powers of nonzero linear forms in $A$. At background-only vertices the symbol is exactly $\rho$ times the unscaled symbol at the background sum, including at zero. Those sums introduce no length denominator.
* In (3) expand the factors on the circle at $\rho=0$ and take the residue. A nominal factor with rate $E$ contributes a power of $(v+E)^{-1}$, even when several stages coincide. The only possible length denominators are powers of differences $E_i(0)-E$ for other stages. Each $E_i(0)$ is a nonzero quadratic form since the total is nonzero. None of the differences for other stages is divisible by $E$. Indeed proportionality of a nominal rate to $E$ forces the packets to be in separate groups, hence the rate is $E$, by S, §3. This argument is a polynomial identity argument with the lengths as variables.
* The prefactor after extraction is $(i\xi\cdot w)^n/n!$, polynomial in the frequencies. There are only finitely many trees, sign lists and coefficients under consideration. Taking products of their denominators proves the claim, including for the reflected lists.

On any fixed finite set of generic lengths these expansions have remainders $O(\rho^{r+n+1})(1+|w|)^n$ after extraction for bounded input vectors, uniformly over the bump and background frequencies. This follows by the uniform nonzero denominators on the circles and at all nonzero nominal projections. Background-only symbols are bounded on the fixed band. By multilinearity one may use unit background vectors and integrate their magnitudes separately.

The physical phase of each nonbalanced term is exactly

$$
e^{\pm 2i\lambda S_U e\cdot z}\ e^{i q\cdot z}
\tag{4}
$$

with $q$ independent of $A$ when the leaf variables and signs are fixed. The second factor includes the transverse shift, background and bump deviations. In particular one need never expand a spatial phase on an unbounded set of positions.

## 4. A common grid and separate clock tests

Choose an integer $D$ larger than the degree bound on all cleared polynomials of §3. For every nonempty $U\subset[r]$ take $D$ independently variable vectors in $\ker S_U$, meaning the hyperplane where the coordinates indexed by $U$ sum to zero. These hyperplanes have positive dimension. Write $(h_l)_{l\in\mathcal L}$ for the whole collection. Take a positive base vector $X$ and small increments so that

$$
A^\alpha=X+\sum_{l\in\mathcal L}\alpha_l h_l,\qquad
\alpha\in\{0,1\}^{\mathcal L}
$$

have positive coordinates. Use weights

$$
d_\alpha=(-1)^{|\alpha|}R(A^\alpha).
$$

For each nonbalanced term of §3 the sum with these weights cancels every Taylor coefficient retained there, **including** the phase (4). Indeed, hold fixed all coordinates of $\alpha$ except the $D$ assigned to $U$. The phase is constant on the resulting cube. The alternating sum of a polynomial of degree less than $D$ is zero by successive first differences.

In contrast, for generic parameters

$$
C_B=\sum_\alpha d_\alpha B(A^\alpha)\ne0 .
\tag{5}
$$

Choose increments with all subset sums distinct, which is possible by avoiding finitely many proper linear subspaces. As a rational function of $X$ the term at $\alpha=0$ has the irreducible denominator factor $E(X)$ by the pole lemma. All possible denominator factors of $B$ come from homogeneous polynomials. For a nonzero translation $h$, no nonzero homogeneous polynomial $P$ of degree at most two can have $P(X+h)$ divisible by $E(X)$. Equality up to a scalar would force $P$ proportional to $E$ by the top degree, then $h=0$ by nonsingularity. This excludes cancellation by every other vertex and proves (5) on a dense open set.

**Mixed lists.** Insert one wave for each distinct ordinary length among all the vertices, and one special wave for each distinct total $S_*$. Lengths equal identically at different vertices of the same type are shared, with no multiplicity. We must check that a filter at $E(A^\alpha)$ selects precisely the intended list even though the vertices are related.

Form the rates of all partitions of at most $m$ signed waves from this union, with repetitions allowed. Treat $X$ and free linear coordinates of the increments as independent variables. Suppose a rate is proportional to $E(A^\alpha)$. Setting the increments to zero reduces to S, §3, forcing proportionality one and $m$ separate waves, one of each type, up to signs. Write their unsigned lengths as a vector $T X+v$ with

$$
T X=(X_1,\ldots,X_r,\textstyle\sum_i X_i).
$$

The intended vector is $TX+v_0$ with $v_0\in\operatorname{im} T$. Comparing the squared lengths as polynomials in $X$ gives $v-v_0\perp\operatorname{im} T$ and $\|v\|^2=\|v_0\|^2$. Thus $v=v_0$ for every choice of increments. This is exactly the list for the vertex, since repeated lengths were shared. In particular different vertices give nonproportional distinguished rates. Choose parameters generically to avoid all accidental equalities, zero denominators and the exceptional set in (5).

**Clock localization.** Write $\mathcal R$ for the mixed rates including zero, and $E_\alpha=E(A^\alpha)$. For any compact nowhere dense speed set $K$ and $a_0\in K$, parameters can additionally be chosen so that

$$
a_0 E_\alpha\notin E' K\qquad
(\text{all }\alpha,\ E'\in\mathcal R\setminus\{E_\alpha\}).
$$

For each nonzero other rate the ratio is nonconstant on every open parameter box by the mixed-list argument, so avoidance of the closed nowhere dense set follows as in S, §3. There are only finitely many requirements.

Use the countable tests consisting of finite unions $J$ of disjoint closed intervals with rational positive endpoints and a component $I$ such that for one choice of the grid

$$
E_\alpha I\ \cap\
\left(E_\alpha(J\setminus I)\ \cup\
\bigcup_{E'\in\mathcal R\setminus\{E_\alpha\}} E' J\right)
=\varnothing\qquad\text{for every }\alpha .
\tag{6}
$$

Fix one witnessing grid satisfying all the preceding generic conditions per test. For any $K$ we have arbitrarily fine finite partitions into pieces $K\cap I$ with $K\subset J$ for each test, by the same compactness argument as S, §3. Explicitly the strict separations at each $a_0$ persist on a neighborhood. Refine a finite such cover by sufficiently short intervals with rational endpoints outside $K$, and cover the remaining compact portion for each piece by intervals sufficiently close to it to keep every separation strict.

## 5. Approximating the velocity moments

Fix a test (6), a unit input direction $f$, phase $\phi$, spatial radius $R_0$, and weight

$$
W_\gamma(w)=e^{-\gamma |w|\log(2+|w|)},\qquad \gamma>0.
$$

We approximate

$$
\mathbf 1_I(a)\langle x,f\rangle^m
(\zeta\cdot w)^n\cos(\zeta\cdot z+\phi)
\tag{7}
$$

by real linear combinations $\sum_{d>N}c_d J_{d,\ge n}^a$ of M, (3), the derivatives of $u_{x,3}(at,z+tw)$ at zero retaining at least $n$ spatial differentiations along $w$. Require arbitrarily small error in supremum weighted by $W_\gamma$ for $a\in J$, $x\in B$, $|z|\le R_0$, $w\in\mathbb R^3$, a global weighted supremum of the approximant below $2+\sup_w W_\gamma(w)|\zeta\cdot w|^n$, and

$$
\sum_{d>N}|c_d|(d!)^2(N\epsilon_d)^d<1/N .
\tag{8}
$$

We show density for any fixed positive integer $N$ by an arbitrarily small perturbation of any bounded band-limited background.

Insert the packets of §§2–4, each physical center equal to $\lambda$ times its scaled center, with scalar mass $\lambda h$, $h=e^{-\beta\lambda}$, times $\langle x,f\rangle$. Choose $\beta>1+H R_1$ with $H$ a fixed bound for all scaled packet lengths with margin and $R_1$ the largest requested exponential norm index. As in S, §5 the perturbation vanishes in those norms. At each vertex use the polynomial filter of S, §4 for (6), equal up to $e^{-A_0\lambda}$ to one near $-E_\alpha I$ and zero near the negative of the remaining set. Take $A_0>m\beta+2$ and the arbitrarily small growth parameter $\eta$ in S, (5) satisfying

$$
\eta(3+\sqrt{\max J}\, H j)<\beta(j-m)/2\qquad (j>m).
$$

Use the sum $p$ of these filters with weights $d_\alpha$. Thus on small neighborhoods the replacement constants are $d_\alpha$ or zero, with error $O(e^{-A_0\lambda})$. The fixed finite sum changes the growth estimate by only a constant factor.

As in S, §5 take the $n$-fold primitive $P$ of $p$ with zero integration constants and apply the scaled jet combination with coefficients

$$
\rho^{-2n}\lambda^{-1-2d}[v^d]P(v).
$$

For $n=0$ take $P=p$. In the contour (3) enclosing all rates at first, the numerator for $n>0$ becomes

$$
\frac{(i\chi)^n}{(n-1)!}\int_0^1(1-\theta)^{n-1}
p(av+i\theta\rho^2\chi)\,d\theta,\qquad
\chi=\lambda\xi\cdot w ,
\tag{9}
$$

by M, (4)–(5) after changing the contour variable by the clock. For $n=0$ the numerator is $p(av)$.

### Contour estimates with unrestricted directions

We give the changes to S, §5 explicitly. Write $j$ for the number of packet leaves, $k\le C_1\lambda$ for all leaves and $S_0$ for the sum of their scaled lengths. We have

$$
S_0\le Hj+Mk/\lambda,\qquad
|\chi|\le\lambda S_0|w|,\qquad
\text{leaf, shape and choice cost}\le C_2^k h^j\lambda^{-(k-j)} .
$$

The symbol costs summed over time orders for a shape are at most $S_0^{k-1}$. On a thin fixed contour about $[-S_0^2,0]$ the denominators are bounded below individually by the width and contour length is $O((1+j)^2)$. For $j\le m$, $k<\alpha_0\lambda$ with $\alpha_0$ sufficiently small, instead use disjoint fixed small circles about the negative nominal rates. Every rate error is $O(k/\lambda)$ by summing leaf deviations before squaring. Thus the denominator lower bounds persist there too.

Using just the coefficient and degree bounds in S, §4 gives on either contour

$$
|p(av+i\theta\rho^2\chi)|\le
\exp\big(C_3\lambda(1+\log(1+j))\big)
(1+C_3 |w|/\lambda)^{C_3\lambda}.
$$

A quarter of $W_\gamma$ absorbs the last factor at cost $e^{O(\lambda)}$ by maximizing in $|w|/\lambda$, and another quarter absorbs $|w|^n$. Including all other costs, the weighted bound per $j,k$ is

$$
h^j\lambda^{-(k-j)}
\exp\big(C_4\lambda(1+\log(1+j))\big) W_\gamma(w)^{1/2}.
\tag{10}
$$

For $j$ above a sufficiently large fixed $j_0>m$ this is negligible compared to $h^m\rho^r$ even after summing the $O(\lambda^2)$ pairs, by exponential decay in $j\lambda$. For $j\le j_0$ the same holds if $k\ge\alpha_0\lambda$ by the power of $\lambda$. Crucially it also holds for $|w|>b_0\lambda$ for **any** fixed $b_0>0$ by the last factor in (10).

On the remaining range take $b_0$ small enough that the shift in (9), at most $(Hj_0+MC_1)b_0$, keeps the arguments on the thin contour in the tube of S, (5) and on the small circles in the stated replacement neighborhoods. The widths can be chosen small in advance. For $m<j\le j_0$ the tube bound costs at most $C\exp(\beta(j-m)\lambda/2+O(k))$, since the square root of the modulus of the shifted argument is bounded by $1+\sqrt{\max J}\,S_0$. Apart from the leaf cost, all other weighted factors cost at most $\lambda^n C^k$. Summing geometrically in $k-j$ gives negligibility. For $j\le m$ the same conclusion for the replacement error follows from $A_0>m\beta+2$ and the same geometric sum.

### Cancellation at the selected circles

We are left with $a\in I$, $j=m$, exactly the vertex lists specified in §4, and numerator $d_\alpha(i\chi)^n/n!$. At $k>m+n$ use the $r$ mergers with packet leaves in both children, as in S, §5. Each gains $O(k\rho)$ by solenoidality since both child frequencies have nonzero nominal longitudinal components and are within $O(k\rho)$ of their nominal vectors. We may take $\alpha_0$ small enough to keep these components bounded away from zero. After extracting the gains the sum of symbol costs available at a split stays bounded, using a constant per marked vertex and $S_0$ for the others. The total after division by $h^m\rho^r$ is bounded by

$$
\lambda^n\sum_{k>m+n} C^k k^r\lambda^{-(k-m)}=o(1).
$$

For the finitely many sizes $m\le k\le m+n$, match the leaf slots by type across vertices, using the same bump and background variables. For each nonbalanced sign list §4 cancels the Taylor polynomials in §3 exactly, for every $z$. The remainder after restoring $\rho^{-n}$ is $O(\rho^{r+1})(1+|w|)^n$ before scalar masses, uniformly on the fixed bands. Integration and normalization thus give $o(1)$ in the global weighted supremum.

For the two balanced lists the physical output is bounded for these sizes, so the $r$ merger gains already make every term with background negligible. For $k=m$ the physical output on the positive list is exactly $\zeta+\rho\sum y_i$ in the common bump coordinates. The limit (2) is uniform before the spatial phase. Hence the normalized leading coefficient is the fixed complex factor of §2 times $C_B$, times the common special phase and $i^n/n!$. This is nonzero by (5). The negative list gives the conjugate. Choose the common phase to give argument $\phi$ and divide by twice the modulus of the leading coefficient, in addition to $h^m\rho^r$. The resulting expression converges to (7) on bounded balls in the weighted norm. The global bound follows because the remaining bump average of $e^{i\rho\sum y_i\cdot z}$ has modulus at most one and is common to all vertices. The ignored region $|w|>b_0\lambda$ has vanishing weighted target.

The normalization costs $e^{O(\lambda)}$ including all fixed constants. Only degrees $c_0\lambda\le d\le C_1\lambda$ occur. The left side of (8) is at most

$$
e^{O(\lambda)}\max_{c_0\lambda\le d\le C_1\lambda}
(C_1^2 N\epsilon_d)^d=o(1)
$$

by $d!\le d^d$. This finishes the density argument. For equal spectra, complete the new band by the angular isometry of M, §5 after fixing the finitely many coefficients. All caps approach $\pm e$. The proof there applies directly since every polynomial in $w$ is bounded after weighting and $J$ is compact.

## 6. From moments to laws

Use the countable choices of §4 for each $m,n$, dense countable unit directions $f$ and frequencies $\zeta$ with $bc\ne0$, both phases $0,\pi/2$, positive reciprocal integer $\gamma$, and $N\ge1$ with $R_0=N$ and error less than $1/N$. The requirements are open by continuity of the fixed finite jets, uniform with the weight, as in S, §6. Band truncation is dense using a higher exponential norm and preserves the optional restrictions. Section 5 and Baire's theorem in the spaces of S, §1 give a common family.

The upper bound $g_d\to0$ is S, §5, whose derivative estimate uses only an exponential moment of the velocity norm, independently of direction. Suppose the limsup in (1) is finite. Induct on $n$ to obtain

$$
\int H(a)G(x)e^{i\zeta\cdot z}(\zeta\cdot w)^n\,d\mu=0
\tag{11}
$$

for every $H\in C(K)$, $G\in C(B)$ vanishing at zero and every $\zeta$. As in S, §6 the lower orders imply that every omitted term of $J_{d,\ge n}^a$ integrates to zero. Indeed first project $x$ to finitely many coordinates. At each output frequency the omitted terms have the lower velocity powers in (11), a clock power and a polynomial in the input with zero constant term. Fourier moments justify Fubini and the common polynomial bounds in velocity allow removal of the coordinate cutoff.

For $N$ sufficiently large the integral of the approximant is therefore smaller than $1/N$ in modulus by (8) and the assumed limsup. Take $\gamma<\delta$ and $K\subset J$. Dominated convergence gives the vanishing integral of (7), using the global weighted bound. The two phases and the partitions in §4 give all continuous clock factors. Extend by continuity in the directions and polarize the parameter powers. Degrees at least three suffice since $t^j(1-(1-t^2)^l)$ converges uniformly to $t^j$ on $[-1,1]$ for $j=1,2$. Stone–Weierstrass on $B$ proves (11).

The integral of $H(a)G(x)e^{i\zeta\cdot(z+sw)}$ is entire in $s$ and all its derivatives at zero vanish by (11). Fourier uniqueness and product tests in $a,x$ give $(\Pi_s)_*\mu^*=0$ for all real $s$, proving Theorem 1. The converse follows immediately from evaluation at $s=t$ and the zero solution at $x=0$. For visible differences the first nonzero derivative gives strict sign for all sufficiently small positive times.

## 7. When the sensor trajectory itself is identifiable

**Theorem 2.** For a probability law in Theorem 1 the same observations determine the full joint law of $(a,x,z,w)$ off zero input if the starting positions there lie in either of the following sets.

* An arbitrary compact totally disconnected subset of $\mathbb R^3$.
* A Lipschitz graph over a line, meaning $\{s e_0+g(s):s\in\mathbb R\}$ for a unit vector $e_0$ and a Lipschitz function $g$ taking values in $e_0^\perp$.

Neither set has to be known. The competing probability law need satisfy only the general assumptions on observations in Theorem 1.

Indeed the projected law at $s=0$ already forces the competitor off zero input to be carried by the same set. Let $\tau$ be the difference restricted to nonzero input. We have $(\Pi_t)_*\tau=0$ for every $t$. We may multiply throughout by an arbitrary bounded Borel function of $(a,x)$, which we suppress.

Let $Z$ be the compact totally disconnected set. It has a basis of relatively clopen sets. To see this, the intersection of the clopen neighborhoods of a point is connected. Otherwise separate the two compact parts by disjoint open sets. A finite intersection of the neighborhoods lies inside their union by compactness, and its part in the open set containing the point is a smaller clopen neighborhood excluding the other part, a contradiction. Thus the intersection is a singleton and compactness gives the basis assertion.

For each relatively clopen $C\subset Z$ choose a smooth cutoff $\psi$ equal to one near $C$ and zero near $Z\setminus C$, with compact support. For every vector $\theta$ and integer $l\ge0$,

$$
0=\left.\frac{d^l}{dt^l}\right|_{t=0}
\int \psi(z+tw)(\theta\cdot(z+tw))^l\,d\tau
=l!\int_{z\in C}(\theta\cdot w)^l\,d\tau .
$$

The derivatives pass through the integral by the moment bound. The exponential moment and Fourier uniqueness give zero velocity measure on each such piece. The clopen basis generates the Borel sets, proving $\tau=0$. For example, a product of three compact nowhere dense positive-length subsets of a line is admissible and has positive volume.

For the graph, let $\theta$ run through the open cone

$$
\theta\cdot e_0>\operatorname{Lip}(g)\,|P_{e_0^\perp}\theta| .
$$

Projection onto $\theta$ along the graph has a Lipschitz inverse on its image by the lower bound on scalar increments. The projected laws give

$$
\int e^{i p\theta\cdot z+i q\theta\cdot w}\,d\tau=0
$$

for every $p\ne0$ and every $q$ by taking $t=q/p$, hence for all $p,q$ by continuity. Fourier uniqueness in $p$ and the inverse projection give zero integral of $f(z)e^{i\theta\cdot w}$ for every bounded Borel $f$ on the graph. Analyticity in the velocity frequency extends this from the open cone to all frequencies. Fourier uniqueness proves the claim.

Both conclusions remain true if the support condition holds separately for almost every conditional law given $(a,x)$ off zero input, with sets allowed to vary. Disintegrate the two positive laws there over their common marginal. Equality of the projected conditional laws holds simultaneously for rational times outside one null set, and then for all real times by weak continuity. The moment hypothesis holds conditionally almost everywhere. The preceding pointwise arguments therefore apply without any choice of a measurable family of sets.

Finally the unknown viscosity reduction in M, §7, (13) commutes with every projected law used above. For unit inputs prepared as $\nu_0 Lx$ and viscosities in $[\nu_0,\nu_1]\subset(0,\infty)$ it suffices that the effective rates $a\nu$ have compact nowhere dense support. Weight by $\nu$ and pass to $(a\nu,(\nu_0/\nu)x,z,w)$. The transformed input norm recovers $\nu$, so both the change of variables and the weight can be undone. In the general case the exact ambiguity of Theorem 1 persists, as illustrated by the smooth mixed-derivative example of M, §7. The two support conditions above remove that ambiguity.

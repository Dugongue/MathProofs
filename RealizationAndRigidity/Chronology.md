# Full second-order arithmetic in the chronology of a complete analytic vacuum spacetime

Write $p\ll q$ if a future-directed timelike curve joins $p$ to $q$. The language of **chronology** consists of this one binary relation and equality. In particular it has no metric values, names for events, geodesics, clocks or observers.

**Theorem.** For each subset $A\subseteq\mathbb N$ there exists a real analytic, geodesically complete, strongly causal Ricci-flat Lorentzian metric on $\mathbb R^4$ whose chronology and the structure

$$
(\mathbb N,\mathcal P(\mathbb N),+,\cdot,\in,A)
$$

interpret one another by uniform parameter-free first-order interpretations. Here $A$ is a named subset in the arithmetic structure. All complete contractions of products of curvature tensors and their covariant derivatives with the inverse metric, with at least one curvature factor, vanish identically.

Thus even with all those scalar invariants fixed at zero there are continuum many elementarily inequivalent chronologies. Taking $A$ empty gives a single analytic vacuum example with the full power set in the interpretation. The interpretations in opposite directions need not be inverses.

The metrics are linearly polarized plane waves. For background on causality and conjugacy in plane waves see [Flores and Sánchez](https://arxiv.org/abs/gr-qc/0211086), on the structure of caustics see [Harte and Drivas](https://arxiv.org/abs/1202.0540), and on the distinction between scalar and frame invariants see [Coley, McNutt and Milson](https://arxiv.org/abs/1210.0746). We give the geometric arguments used for the interpretation below. Strong causality also follows directly from the at-most-quadratic criterion of Flores and Sánchez. Global hyperbolicity is not asserted.

The key is to extract an affine plane and a family of ellipses from chronology. The ellipses determine secant slopes of a curve made from two independent optical coordinates. Its Schwarzian derivative detects the times of vanishing curvature, and one optical coordinate places those times on an arithmetic scale.

## 1. Prescribing the optical coordinate

Set

$$
\delta=\frac14+\frac1{12}\sum_{j\in A}2\cdot 3^{-j-1},\qquad
W(a)=\sin^2\left(\frac{\pi}{1-a}\right)
       \sin^2\left(\pi\left(\frac1{1-a}-\delta\right)\right)
\qquad(0<a<1).
$$

In particular $1/4\le\delta\le1/3$. Let $V$ solve $-V''=W$ with zero endpoint values, explicitly

$$
V(a)=(1-a)\int_0^a tW(t)\,dt+a\int_a^1(1-t)W(t)\,dt.
$$

The integrals converge since $0\le W\le1$. The function is positive and analytic inside the interval. Its one-sided derivatives at zero and one are respectively $\int_0^1(1-t)W(t)\,dt>0$ and $-\int_0^1 tW(t)\,dt<0$. Thus $V$ is comparable near either endpoint to distance from that endpoint.

Use the increasing analytic bijection

$$
u=\int_{1/2}^a V(t)^{-2}\,dt
$$

onto the real line and write its inverse as $a=a(u)$. Put $f(u)=V(a(u))^3W(a(u))$. This is analytic, nonnegative, positive except at isolated zeros, and $O(|u|^{-3})$ at both ends since the distance from $a(u)$ to the nearer endpoint is comparable to $1/|u|$ there. The functions

$$
h(u)=1/V(a(u)),\qquad h(u)a(u)
$$

are independent solutions of $y''=fy$. Indeed $a'=V^2$, $h'=-V'(a)$, $h''=WV^2=fh$ and $h^2a'=1$. The zeros of $f$ in the coordinate $z=1/(1-a)$ are exactly the integers and the integers plus $\delta$ lying in $z>1$.

Use coordinates $(u,v,x,y)$ and the metric

$$
g=dx^2+dy^2-2\,du\,dv+H\,du^2,\qquad
H=f(u)(y^2-x^2).
$$

Choose increasing $u$ for future timelike curves. For transverse indices $i=x,y$ the only possibly nonzero Christoffel symbols, up to lower-index symmetry, are

$$
\Gamma^i_{uu}=-H_i/2,\quad
\Gamma^v_{uu}=-H_u/2,\quad
\Gamma^v_{ui}=-H_i/2 .
$$

Consequently $u$ is affine along geodesics. For nonconstant $u$ the transverse equations in that parameter are $x''=-fx$, $y''=fy$. They are linear with global smooth coefficients, and then the equation for $v''$ has a prescribed smooth right side. For constant $u$ all equations are affine motions. This gives completeness. The curvature components up to symmetry are $R_{uiuj}=-H_{ij}/2$ in the convention with $\operatorname{Ric}_{uu}=-(H_{xx}+H_{yy})/2=0$. Every nonzero fully covariant component of every iterated curvature derivative is independent of $v$, has no $v$ index and at least two $u$ indices. This follows inductively from the displayed connection, since a term inserting a transverse index into the old tensor uses two lower $u$ indices in the connection. Each $u$ needs a $v$ for contraction, proving the scalar assertion.

## 2. The first focus from chronology

For $p,q$ at times $s<t$, with transverse endpoints prescribed, one has $p\ll q$ exactly when

$$
v_q-v_p>\inf I_{s,t},\qquad
I_{s,t}=\frac12\int_s^t (x'^2-fx^2+y'^2+fy^2)\,du
$$

over piecewise smooth transverse paths. This follows by integrating the strict timelike inequality for $v'$ and conversely distributing any positive slack as a positive constant in $v'$. At nonincreasing times chronology is impossible.

For either equation $w''=\kappa w$, $\kappa=-f,+f$, write $C_\kappa(s,t),S_\kappa(s,t)$ for the solutions as functions of $t$ with initial data $(1,0),(0,1)$ at $s$. The Wronskian is one. In subscripts use $-,+$ for the two choices. Then $S_+>0$ for $t>s$ by convexity while positive. Call the first zero of $S_-(s,t)$ after $s$, if any, the first focus from $s$.

To order the foci, take a global solution pair of the minus equation with Wronskian one. Its nonzero value vector has a continuous lifted angle $\theta$ with derivative the reciprocal squared length. The determinant at $s,t$ equals $S_-(s,t)$, so the first focus occurs at angle increment $\pi$. This gives uniqueness both forward and backward.

Before this focus the minimum is unique and follows the two differential equations. For a single coordinate with endpoint values $X,X'$ its contribution is

$$
\frac{C_\kappa(s,t)X^2-2XX'+(\partial_t S_\kappa(s,t))X'^2}
{2S_\kappa(s,t)}.
$$

Indeed the endpoint solution exists uniquely and integration by parts gives the formula. For a variation $w$ vanishing at the endpoints the cross term vanishes, and with $S=S_\kappa(s,\cdot)$ the quadratic integrand is

$$
w'^2+\kappa w^2=S^2((w/S)')^2+(S'w^2/S)' .
$$

Boundary terms vanish even at a simple zero of $S$ because $w$ vanishes there. Thus before the focus the variation form is positive definite. At the focus its minus part has kernel exactly the multiples of $S_-$.

At the first focus, the minus endpoints are compatible precisely when $x_q=C_-(s,t)x_p$. In that case any corresponding endpoint solution minimizes and all minimizers differ by multiples of $S_-$ in the minus coordinate. In the incompatible case adding multiples of $S_-$ gives infimum $-\infty$, since the linear coefficient is $x_q\partial_t S_-(s,t)-x_p\ne0$ by the Wronskian. Beyond the first focus the infimum is always $-\infty$. Extend $S_-$ by zero after its first zero. This variation has quadratic form zero but nonzero pairing with a variation nonzero at that zero, by integration by parts and simplicity. A small signed perturbation therefore gives a negative direction, which can be scaled.

Define from chronology

$$
p\preceq q\quad\Longleftrightarrow\quad
\forall r\ (q\ll r\ \Longrightarrow\ p\ll r).
$$

This inclusion relation is transitive. Before the first focus at increasing times it is the weak action inequality: equality suffices by concatenation with a later timelike segment, and necessity follows by testing $r$ just to the future of $q$ with the same transverse coordinates and $v_r\to v_q$, using continuity of the minimum. At or beyond the focus inclusion always holds since every later event is timelike from $p$. At equal times it means equal transverse coordinates and $v_p\le v_q$. Indeed for different transverse coordinates the minimum to the test events tends to infinity by the short-interval formula, where $S_\kappa\sim t-s$, $C_\kappa,\partial_tS_\kappa\to1$. For identical coordinates it tends to zero, using $C_\kappa,\partial_tS_\kappa=1+O((t-s)^2)$. Reversed times are excluded by testing events before the time of $p$.

Write $p\mathrel{\mathcal F}q$ if $p\preceq q$, $p\not\ll q$, and the interval $p\preceq r\preceq q$ contains two elements incomparable under $\preceq$. This is exactly the first focus with compatible endpoints and $v_q-v_p$ equal to the minimum action.

Indeed equal-time intervals are chains. Before the focus equality of action forces every intermediate point at a strictly intermediate time onto the unique minimizing path with $v$ given by accumulated action. This follows by joining the two minimizers and comparing their sum to the minimum, and at the endpoint times no vertical slack is possible. Hence again there is a chain. At the focus with equality, the independent choices of the minus solution give incomparable points at any one interior time. With compatible endpoints and strict deficit no interior time can occur since both subintervals are before a focus by the angle test. Only the two vertical endpoint chains remain, and every element of the earlier one precedes every element of the later one under $\preceq$. All other cases were excluded by chronology.

## 3. A definable tail of layers

There are no conjugate pairs wholly in either sufficiently distant tail. On the right, for a variation vanishing at $s$ use

$$
\int_s^t f w^2\le
\left(\int_s^\infty (u-s)f(u)\,du\right)\int_s^t w'^2 .
$$

The factor tends to zero by the decay estimate. Reflect the argument on the left. On the other hand some finite interval admits a negative minus variation. Take a function identically one on a fixed interval of positive integral of $f$, with linear ramps to zero on both sides sufficiently long to make the derivative cost smaller than that integral. The angle increment on this larger interval exceeds $\pi$ by the variation identity above.

The events admitting an incoming $\mathcal F$ pair and no outgoing $\mathcal F$ pair thus form a nonempty final interval of times, bounded below and unbounded above. Indeed the angle must allow subtraction of $\pi$ in its range but not addition, and the endpoint equations always allow a partner for each event since $C_-$ at a focus is nonzero. The two remote tails and the negative variation give exactly these eventual and lower-bound assertions. Call this set of events the tail.

For events in the tail define a relation by sharing an $\mathcal F$ predecessor, quantified over all events. Its two-step composition is exactly equality of $(u,x)$. Necessity follows from uniqueness of the focal time and the compatible minus endpoint. Conversely fix $(u,x)$ and two different $y$ values with arbitrary $v$ values. At the common past focal time the predecessor's $x$ is fixed. The difference of the two required minimum actions is affine in its $y$ with nonzero coefficient, by the cross term $-XX'/S_+$ of the plus formula. Thus choose this $y$ to fit the difference of the prescribed $v$ values, and then choose the predecessor's $v$. An intermediate event with $y$ different from both given ones handles all pairs in two steps.

Between two such $(u,x)$ classes existence of a chronological pair in the indicated order is precisely strict increase of $u$, by freedom in $v$. Hence the layers of constant $u$ and their ordering are definable. In a layer, comparability under $\preceq$ identifies exactly a vertical fiber of constant $(x,y)$. The quotient is the full transverse plane, with the family of lines $x=\text{constant}$ already distinguished.

## 4. Lines, ellipses and secant slopes

Fix any reference layer $s$ in the tail and work on its transverse quotient. All later times precede any focus from $s$. For two events $q,q'$ in later layers, take the set of transverse points admitting a single representative $p$ in layer $s$ such that

$$
p\preceq q,\quad p\not\ll q,\qquad
p\preceq q',\quad p\not\ll q'.
$$

This equates the two values of $v_p$ from the action formula. If $q,q'$ are in the same later layer, the nonempty proper sets obtained are exactly all affine lines. Indeed the quadratic terms cancel and the two endpoint cross terms give arbitrary linear coefficients, while the difference of the $v$ values sets the constant. Lines and incidence are therefore definable, using equality of sets to identify line codes.

Choose any affine frame whose second axis is in the distinguished direction. The field and affine coordinates are first-order in this frame. Explicitly take an origin and unit points on two distinct axes. Parallelism allows equality or disjointness of lines. Transfer a number from one axis to the other by parallels to the line joining the unit points. To add $a,b$, form $(a,b)$ by axis-parallels and project along that same diagonal onto the first axis. To multiply, intersect the line from the origin through $(1,b)$ with the vertical at $a$ and read its second coordinate. These constructions include zero inputs. Nonzero squares give the positive order.

Put

$$
L(t)=C_-(s,t)/S_-(s,t),\qquad B(t)=C_+(s,t)/S_+(s,t)\qquad(t>s).
$$

For distinct later times $t,t'$ the common-front sets have quadratic part proportional to

$$
(L(t)-L(t'))x^2+(B(t)-B(t'))y^2 .
$$

Both functions have derivative $-1/S_\pm^2$, by the Wronskian. Thus the quadratic part is definite, and a nondegenerate ellipse always occurs by varying the constant. In frame coordinates $X,Y$ the original coordinates have the form $x=x_0+cX$, $y=y_0+dX+eY$, with $ce\ne0$. Fit a quadratic with quadratic part $\alpha X^2+2\beta XY+\gamma Y^2$ to any such ellipse. This is first-order by quantifying its six coefficients, requiring definiteness, at least two points, and equality of its zero set with the indicated common-front set. The equation is unique up to scale, since after changing an ellipse to a circle, restriction of a quadratic to the circle and comparison of harmonics of orders zero through two gives only multiples of the circle equation in the kernel. Consequently we recover

$$
R(t,t')=\frac{\alpha\gamma-\beta^2}{\gamma^2}
=\frac{c^2}{e^2}\frac{L(t)-L(t')}{B(t)-B(t')}.
$$

These are the secant slopes of a strictly convex or strictly concave graph in the coordinate $B$. In fact

$$
\frac{dL}{dB}=(S_+/S_-)^2,\qquad
\partial_t(S_+' S_- - S_+ S_-')=2f S_+ S_- .
$$

The expression differentiated starts at zero and is strictly positive for $t>s$, so the slope increases strictly with $t$. No three points are collinear.

Choose any $s<t_1<t_2$. Normalize the horizontal coordinate $B$ to take values zero and one there by an affine change, and translate and scale the vertical coordinate $(c^2/e^2)L$ by the corresponding translation to zero at $t_1$ and the same scale factor. Denote the resulting coordinates by $b,l$. For any other $t>s$ the equations

$$
l(t)=R(t,t_1)b(t),\qquad
l(t)-R(t_2,t_1)=R(t,t_2)(b(t)-1)
$$

recover both uniquely by noncollinearity. At the anchors the values are already specified. We have thus defined the graph of $l$ as a function of $b$ on an open interval in the frame field.

## 5. A canonical arithmetic scale

For a function $g$ with nonvanishing derivative put

$$
\mathcal S(g)=g'''/g'-\tfrac32(g''/g')^2 .
$$

The first three derivatives of the recovered function are definable by repeated ordered-field limit formulas. Direct differentiation gives $\mathcal S(C_\kappa/S_\kappa)=-2\kappa$ by the derivative formula above, and the chain rule

$$
\mathcal S(g\circ h)=(\mathcal S(g)\circ h)(h')^2+\mathcal S(h).
$$

Therefore $(\mathcal S(l\text{ as a function of }b)\circ b)(b')^2=4f$, since affine changes leave the Schwarzian unchanged on the output side. Its zeros in the recovered chart are exactly the times with $f(t)=0$.

On the interior of the tail, meaning layers with an earlier tail layer, these zeros are intrinsically definable. Quantify any earlier reference layer, frame and two anchors as above. Each possible choice gives the same test. There is a first such zero $s_0$, since the tail is bounded below and zeros are isolated with no finite accumulation, and infinitely many zeros occur towards infinity.

Now use $s=s_0$ and take $t_1,t_2$ the next two zeros. The plus solutions in Section 1 give

$$
S_+(s,t)=h(s)h(t)(a(t)-a(s)).
$$

Since $B'=-1/S_+^2$ and $a'=1/h^2$, it follows that $B$ is a constant plus $1/(h(s)^2(a(t)-a(s)))$. Thus $b(t)$ increases from $-\infty$ to a finite supremum $b_*$, definable by the order of the frame field. The function

$$
J(t)=1/(b_*-b(t))
$$

is a positive constant times $(a(t)-a(s))/(1-a(t))$, hence a positive constant times $z(t)-z(s)$ in the coordinate $z$ of Section 1. In particular it bijects $t>s$ onto the positive reals. Consecutive zeros in $z$ have alternating gaps $\delta,1-\delta$, so $z(t_2)-z(s)=1$.

Use the layers $t>s$ themselves as positive numbers via $j(t)=J(t)/J(t_2)$. The value is precisely $z(t)-z(s)$, independent of all frame choices. Transport addition, multiplication and order by quantifying a common frame and testing these operations on the corresponding field values. This removes the frame parameters altogether. The ordered field is then represented by differences of positive numbers with the usual equality of differences.

Within it $\delta=\min(j(t_1),1-j(t_1))$. The positive integers are exactly the positive coordinates of zeros whose next zero gap equals the first gap $j(t_1)$, since the gaps alternate and are distinct. Adjoin zero to obtain $\mathbb N$. Now $12(\delta-1/4)$ is the ternary code of $A$.

## 6. Full sets and the reverse interpretation

For any subset of $\mathbb N$ use the same ternary coding with digits zero and two as for $A$. Require membership at each finite level in one of the closed ternary intervals with allowed prefixes. Their disjointness at each level and shrinking lengths give unique digits and represent exactly all subsets. Membership is read by the prefix through the requested digit. The finite prefix tests are first-order over the field with $\mathbb N$. To see this, a finite list of naturals can be read as residues of a single natural modulo $1+(i+1)b$ at indices $i$ starting at zero. Choose $b$ larger than the entries and divisible by the factorial of the length. Any common prime of two moduli would divide the index difference and hence $b$, an impossibility. The Chinese remainder theorem therefore supplies the code. This permits quantification of finite digit lists and checks of the recursions for powers and prefix numerators. These definitions give the asserted full two-sorted interpretation with the distinguished set.

Conversely full second-order arithmetic with $A$ represents reals by rational cuts and sequences of reals by a single set using pairing. The displayed definitions of $\delta,W,V,u(a)$ and its inverse and $f$ are uniform in these codes. Indeed $\pi$ and sine can be given by their usual convergent series, integrals on compact interior intervals by limits of uniform mesh sums and endpoint integrals by one-sided limits. All such limits use only quantification over numbers and coded reals or sequences. To define chronology use the strict action test of Section 2. It suffices to quantify polygonal transverse paths on finite uniform subdivisions with the given endpoints, since piecewise smooth paths can be approximated by those interpolants uniformly and in squared-integral derivative norm. On each smooth piece this follows by uniform continuity of the derivative, and the finitely many mesh intervals containing corners have vanishing total length and bounded slopes. The action is continuous under this approximation and the inequality is strict. These tests define chronology on real quadruples without further parameters.

Finally, different $A$ give different truths about membership of standard numerals in the named set. Uniformity transfers these distinctions to sentences of chronology alone. This completes the proof.
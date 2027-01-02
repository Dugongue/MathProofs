# A holonomy dichotomy for first-order chronology in complete flat spacetimes

For a connected, time-oriented, boundaryless Lorentzian manifold $M$ write $\mathcal C(M)=(M,\ll)$, where $p\ll q$ means that a future-directed timelike curve goes from $p$ to $q$. We give the structure no coordinate functions, constants or names for geodesics. Holonomy means the full linear holonomy of the Levi-Civita connection.

**Theorem.** Let $M$ be flat, globally hyperbolic and geodesically complete, of spacetime dimension four. Exactly one of the following holds.

1. Holonomy is finite. Chronology has a semialgebraic presentation, with real coefficients allowed. It cannot interpret even a countably infinite set, including with finitely many parameters.
2. Holonomy is infinite. Chronology interprets full second-order arithmetic without parameters. In fact it interprets, and is interpretable in,
   $$
   (\mathbb R,+,\cdot,<,\mathbb N,c)
   $$
   for one intrinsically recovered real $c$. Both interpretations are uniform and parameter-free. On each axis clock, chronology with parameters defines exactly the boldface projective sets of tuples of times.

A **single first-order sentence** about chronology distinguishes the cases. In the infinite case $c$ classifies the complete first-order theory and even the chronology up to isomorphism. Every subset $A\subseteq\mathbb N$ can be encoded so that chronology and $(\mathbb N,\mathcal P(\mathbb N),+,\cdot,\in,A)$ interpret each other uniformly. These examples are analytic, with zero curvature tensor, on one fixed manifold diffeomorphic to $\mathbb R^3\times S^1$. In lower spacetime dimensions only the finite case occurs under the same assumptions.

The geometry here is global. A screw identification invisible on small patches contributes integer winding numbers to a lower envelope of squared travel times. We recover the unbounded integers using a first-order test for a constant value on an interval. The construction combines the use of chronological interval chains in [the plane-wave construction](../RealizationAndRigidity/Chronology.md) with the removal of coordinate choices and coding of full sets in [the mutual orthogonality construction](../UnexpectedRealizations/Orthogonality.md). All local models in this construction are identical. For background on different completeness hypotheses in Lorentzian geometry see [Barbot, Globally hyperbolic flat spacetimes](https://arxiv.org/abs/math/0402257). We give the reduction to Euclidean space forms explicitly.

## 1. Global hyperbolicity forces a static splitting in these dimensions

We work in dimension $1+n$ with $1\le n\le3$. The one-dimensional case is simply a time line. On the universal cover a parallel orthonormal frame exists by simple connectivity and flatness. Its fields commute by vanishing torsion and are complete by geodesic completeness. Their flows give a transitive $\mathbb R^{1+n}$ action, since all orbits are open. The isotropy is discrete and trivial by simple connectivity, identifying the cover isometrically with Minkowski space. The deck transformations form a group $\Gamma$ of time-orientation preserving affine isometries (parallel fields map to parallel fields).

Two consequences of global hyperbolicity will be used.

* For $\gamma\ne1$, every displacement $\gamma p-p$ is spacelike, since otherwise the segment projects to a closed causal curve, up to reversal.
* For fixed points $p,q$ upstairs, only finitely many $\gamma$ satisfy $p\ll\gamma q$. Indeed the projected curves lie in the compact causal diamond between the projections. Cover this compact set by finitely many causally convex open sets, each inside a relatively compact coordinate neighborhood with compact lifted closure in an evenly covered chart. This uses strong causality, in its causally convex neighborhood formulation. Each such open set meets a future causal curve in a parameter interval. Starting with a set containing the initial point, the curve can therefore be covered in order by a chain of overlapping sets of length at most the size of the cover, with no repetitions. Starting from $p$, there are only finitely many lifted choices at each overlap by proper discontinuity on compact sets. Only finitely many lifts of the last endpoint result.

Write $H$ for the linear parts of $\Gamma$. For $A\in H$, the image of $A-I$ contains no timelike vector, since a large scalar multiple in the displacement would otherwise violate the first consequence. Its Lorentz orthogonal complement is $\ker(A-I)$ and contains a nonzero causal vector. Indeed a nonnegative subspace is spacelike or has a null radical. Hence $|\operatorname{tr} A|\le n+1$. If a timelike vector is fixed, restrict to its Euclidean perpendicular. If a null vector is fixed, use the flag of its line inside its perpendicular, with two outer diagonal entries one and an orthogonal action on the middle quotient.

We show $H$ is bounded. Otherwise choose $A_j\in H$ with Euclidean matrix norm tending to infinity, and pass to a nonzero limit $B$ of $A_j/\|A_j\|$. Its image is totally null by invariance of the Lorentz form. The same holds for its Lorentz adjoint, by applying the same normalization to $A_j^{-1}$. Thus $Bx=v\langle w,x\rangle$ for nonzero null $v,w$, using the Lorentz pairing. For every $C\in H$ the trace bound gives
$$
0=\operatorname{tr}(BC)=\langle w,Cv\rangle .
$$
Orthogonal null vectors are proportional. Taking $C=I$ first, we see that every $C$ preserves the line of $v$. It fixes $v$ itself since it fixes some nonzero causal vector, either on that line or with nonzero pairing against $v$.

Use coordinates $(u,x,v_0)$ with metric $|dx|^2-2\,du\,dv_0$ and fixed null vector $\partial_{v_0}$. Preservation of the form gives the linear maps
$$
 (u,x,v_0)\longmapsto
 (u,Rx+au,v_0+a\cdot Rx+|a|^2u/2),
 \qquad R\in O(n-1).
$$
They act faithfully as the Euclidean motions $x\mapsto Rx+a$ on $u=1$ modulo the fixed null direction. This Euclidean group cannot contain a nontrivial translation. In fact, for such a translation $a\ne0$ take a deck lift with additional affine part $(b,h,k)$. The displacement squared contains $-2b\,a\cdot x$ as its only dependence on $x$, forcing $b=0$. Under iteration $j$ the transverse increment is $j(au+h)$ and the last-coordinate increment is
$$
 j(a\cdot x+|a|^2u/2+k)+\tfrac{j(j-1)}2\,a\cdot(au+h).
$$
Hence the squared separation of $p$ and $\gamma^j q$ has quadratic coefficient
$$
 (au_q+h)\cdot(au_p+h).
$$
Take $u_p=-T$, $u_q=T$ for large $T$. This coefficient is negative and the separation is future timelike for all large $j$, contradicting the finiteness above.

In dimension at most two a Euclidean motion group without nontrivial translations has a common fixed point. In dimension two its orientation-preserving part is abelian since commutators are translations. If it is nontrivial its rotations therefore have the same center, preserved by the full group by normality. Otherwise the group has order at most two, as also in dimension one. The dimension-zero case is immediate. Conjugating that fixed point to zero makes the displayed linear group bounded, a contradiction.

Average a future unit timelike vector over the compact closure of $H$ and normalize. The result is fixed and timelike by convexity of the future timelike cone. In adapted coordinates the deck maps are
$$
 (t,X)\longmapsto(t+\tau_\gamma,g_\gamma X),
$$
where $\tau$ is a homomorphism and the $g_\gamma$ are Euclidean isometries. Their action is faithful and free by spacelikeness. It is proper since a bound on $|g_\gamma 0|$ bounds $|\tau_\gamma|$ and then properness upstairs gives finiteness.

There is an invariant affine $k$-plane $E$ on which the Euclidean action is cocompact. For a compact spatial quotient take the whole space. Otherwise apply the [Cheeger–Gromoll soul theorem](https://annals.math.princeton.edu/1972/96-3/p01) to the complete flat spatial quotient. The compact totally geodesic soul induces an isomorphism on fundamental groups, so its preimage is connected and invariant, and is an affine plane by total geodesy and completeness. Choose the origin on $E$. Restriction to $E$ is faithful and free and its translation subgroup is a full lattice of finite index by the [first Bieberbach theorem](https://arxiv.org/pdf/1705.08431#page=4). For $k=0$ the group is trivial.

On the lattice $\tau$ extends uniquely to a linear functional $\ell$ on $E$, invariant under the tangential linear parts by conjugation. For any $\gamma$ its time shift equals $\ell(g_\gamma 0)$ since both are homomorphisms agreeing on a finite-index subgroup. Spacelikeness on lattice vectors implies $\|\ell\|\le1$ by density of rational directions. In case of equality choose lattice vectors $\lambda_j$ within bounded distance of $j\ell^\sharp$, using the Euclidean dual unit vector. Then $|\lambda_j|-\ell(\lambda_j)\to0$ by decomposing parallel and perpendicular to that unit vector. For $p=(0,0)$ and $q=(1,0)$ the corresponding deck maps violate finiteness. Thus $\|\ell\|<1$. The function $t-\ell(\operatorname{proj}_E X)$ is invariant with timelike gradient. A final Lorentz change of coordinates gives a product
$$
 M=\mathbb R\times(\mathbb R^n/\Gamma'),\qquad -dt^2+ds_{\rm Eucl}^2 ,
$$
where the deck maps now have zero time shift.

## 2. Holonomy and rays

Reapply the invariant plane argument to $\Gamma'$, writing $E$ for the resulting $k$-plane through the origin and $D=E^\perp$ in the spatial space. The action on $D$ is orthogonal. If $k\ge2$, the linear action on $E$ is finite and $\dim D\le1$, so linear holonomy is finite. For $k=1$ the free cocompact action on $E$ is generated by one translation. Thus infinite holonomy occurs only for $n=3$ and, up to a positive common scaling of all coordinates and choice of orientation, the generator is
$$
 (t,z,x)\mapsto(t,z+1,R_\alpha x),\qquad
 x\in\mathbb R^2,\quad 0<\alpha<\pi,\quad \alpha/(2\pi)\notin\mathbb Q ,
 \tag{1}
$$
where $R_\alpha$ rotates by $\alpha$. Reflections in the normal plane have finite order. Linear holonomy is the group of linear parts up to inversion, by parallel transport in the cover. The common scaling used in (1) does not change chronology.

In the product description, chronology means that elapsed time strictly exceeds spatial distance. Necessity follows by the speed bound and sufficiency by a minimizing spatial geodesic. Conversely all such complete static products are globally hyperbolic. A future causal curve parametrized by time has spatial speed at most one, so cannot be inextendible at a finite end of its time range, by completeness. Thus constant-time sections are Cauchy. The quotients (1) are analytic and geodesically complete by the covering construction. Coordinates $t,z\bmod 1,R_{-\alpha z}x$ give the claimed diffeomorphism.

In the finite case the kernel of the action on $D$ inside the translation subgroup on $E$ is a full lattice of finite index acting by pure translations. Choose a bounded half-open parallelepiped in $E$ for it, allow all of $D$, then choose lexicographically first representatives for the remaining finite quotient after reducing back into the parallelepiped. These operations are semialgebraic. For each of the finitely many cosets only bounded lattice corrections are needed in distance minimization since the two $E$-coordinates range over bounded sets and the lattice does not move $D$. Chronology is therefore semialgebraic. Any definable quotient has a semialgebraic set of representatives. Indeed first put each coordinate into $(0,1)$ semialgebraically. In the first coordinate projection of a class choose its infimum if attained. Otherwise choose the midpoint of the maximal initial open interval starting at that infimum, which exists by one-dimensional semialgebraicity. Repeat in successive fibers. This definition depends only on the class. An infinite semialgebraic set has an infinite coordinate projection and hence cardinality continuum. This proves the finite case, with parameters allowed.

We now define a first-order test for the infinite case. Set
$$
 p\le q\quad\Longleftrightarrow\quad\forall r\ (q\ll r\ \Rightarrow\ p\ll r).
$$
By the triangle inequality and testing arbitrarily short future time translations of $q$, this means that time difference is at least spatial distance. Say $p\to q$ if $p\le q$, $p\ne q$ and $p\not\ll q$. A null pair $p\to q$ has its closed order interval a chain exactly when the spatial minimizer is unique. Indeed its interval is precisely the union of unit-speed minimizers lifted to spacetime, by equality in the triangle inequality, and points differing at the same time are incomparable.

Say $p\rightsquigarrow q$ if $p\to q$, its interval is a chain, and
$$
 \forall r\ ((q\le r\ \land\ p\to r)\ \Rightarrow\
 \exists s\ (r\le s,\ r\ne s,\ p\to s)).
 \tag{2}
$$
This says that the unique minimizing segment lies on a future ray from $p$ minimizing forever. Indeed, every extension through $q$ must continue the same geodesic by smoothness of minimizing paths. The set of minimizing lengths is an initial interval closed at every finite supremum by continuity of distance. A finite last length contradicts (2), and an endless ray has unique minimizers at every finite length, since two different minimizers cannot both continue along the same longer minimizing path. With the start fixed, two ray witnesses represent the same ray exactly when comparable by $\le$. All definitions work in reverse time as well.

Any such spatial ray lifts to a straight line in a unit direction $w$ in $D$. In fact its $E$ component must vanish since the terminal $E$-coordinate can be brought into a bounded region by a deck map, and its $D$-component then has norm at most the original norm plus the ray length times $|w_D|$. A nonzero tangential component would therefore allow a shortcut for large lengths. Writing $x$ for the starting $D$-coordinate and $K$ for the normal action, the exact remaining condition is
$$
 w\cdot x\ge w\cdot kx\quad(k\in K).
$$
Indeed compare the lifted endpoint with each translate of the lifted start. The difference of squared distances from the direct squared length $s^2$ is a nonnegative constant plus $2s\,w\cdot(x-kx)$.

In finite holonomy, for $\dim D\le1$ there are at most two rays per event. For $\dim D\ge2$ there are infinitely many at every event. If $x\ne0$, the direction $x/|x|$ beats all distinct images strictly and this persists on an open cap by finiteness. If $x=0$ every direction works. In (1) the powers of the irrational rotation are dense. Exactly one direction works off the axis, namely $x/|x|$, and every direction works on the axis $x=0$. Consequently the promised sentence is

> Some event starts exactly one future ray, and some event starts at least three future rays.

Here all counts through three use the witness comparison following (2). This proves the first-order distinction.

## 3. A clock, with no chosen origin or unit

Work now in (1). Axis events $(t,z,0)$ are defined by having more than one future ray. Call two axis events members of the same clock if they are equal, or in increasing time order $a,b$ after possibly interchanging them, and some off-axis event lies on a future ray from $a$ and a past ray from $b$. This is exactly equality of $z\bmod 1$. In fact such rays preserve $z$ and for identical $z$ one can take any transverse direction and radius half the time difference. Every off-axis event $P$ at time $t$ and radius $r=|x|$ has a unique such pair of axis origins, at $t-r,t+r$ on its clock. Each clock is ordered by chronology.

For clocks $L,L'$ let $T_{LL'}$ send $a\in L$ to the least $b\in L'$ with $a\le b$. These maps are first-order, and are translations in time by the circle distance $d\in[0,1/2]$ between the clock positions. In particular, the return $T_{L'L} T_{LL'}$ adds $2d$. On any clock, the possible returns for a fixed starting event fill exactly the closed interval of durations from zero to one. This defines the unit shift by the greatest return. The antipodal clock realizes that shift. Two nonnegative durations at most one on the same clock are equal precisely when they are obtained by the same return. One may compare across clocks by transferring both endpoints of one interval with a single map $T$.

For an arbitrary positive duration $l$ represented by $a<b$ on $L$, let $P$ be any common off-axis ray witness as above, and $L'$ the antipodal clock. Let $b'$ be the least event on $L'$ weakly above $P$. Take the duration from $b$ to $T_{L'L}(b')$. By the distance to the axis it is
$$
 e(l)=\tfrac12+\sqrt{(l/2)^2+1/4}-l/2\ \in (1/2,1).
$$
This strictly decreasing quantity permits equality tests for all positive durations by the already defined short comparison. Zero durations are identified separately.

Form the quotient of ordered pairs on a clock by equality of signed durations (allowing the clock to vary). Time differences realize exactly $\mathbb R$. Adjacent intervals on one clock define addition, reversing a pair gives negation, and order follows by sign. The unit is the greatest return. Finally $s=e(l)-1/2$ satisfies $s^2+ls=1/4$. As $0<l<\infty$ varies it covers $(0,1/2)$, so the graph of reciprocation there is $s\mapsto4(l+s)$. At $1/2$ the reciprocal is two. For $1/2<x<2$ use $x/4$ and divide the output by four. For $x\ge2$ invert the graph on $(0,1/2]$, and use signs for negative inputs. The identity
$$
 x^2=\left(1/x-1/(x+1)\right)^{-1}-x
$$
off $0,-1$, with their squares given separately, and polarization now define multiplication. This is the actual ordered real field. All choices of observer and coordinate frame disappear from the definitions.

## 4. Detecting winding numbers

The radius of an off-axis event is now definable as half its duration between axis origins. Take $a<b$ on one clock at duration $L$ and a future ray from $a$ and a past ray from $b$. Name the rays by witnesses in (2). For each $r,s>0$ take $P(r)$ and $Q(s)$ at those radii on the two rays respectively. With a common lifted $z$, these have transverse coordinates $ru,sv$ for two unit vectors $u,v$. The times relative to $a$ are $r,L-s$.

When $r+s<L$, the condition $P(r)\to Q(s)$ says exactly
$$
 (L-2r)(L-2s)=
 \min_{j\in\mathbb Z}\bigl(j^2+2rs(1-u\cdot R_\alpha^jv)\bigr).
 \tag{3}
$$
Indeed spatial distance squared is the minimum of $j^2+|ru-sR_\alpha^jv|^2$. Subtract $(r-s)^2$ from both sides of the null equation. No uniqueness of the minimizer is needed here.

Apply the following field test to $h>0$. Require some such $a,b$ and pair of rays and a nonempty open interval inside $0<r<L/2$ on which, for every $r$, the value
$$
 s(r)=\frac12\left(L-\frac{h}{L-2r}\right)
$$
is positive and $P(r)\to Q(s(r))$. Automatically $s(r)<L/2$, and the left side of (3) is $h$. This is first-order since it quantifies only endpoints, events and elements of the interpreted field.

**Claim.** This test holds exactly for positive integer squares.

In any witness the minimizing integers satisfy $j^2\le h$, giving finitely many candidates. The product $r s(r)$ is nonconstant on every interval. Indeed, equating it to a constant and clearing the denominator gives a nonzero quadratic with leading coefficient $-2L$ when multiplied by $2(L-2r)$. Thus one of the finitely many right-hand branches must have zero slope in this product. It follows that $u=R_\alpha^j v$ and $h=j^2$.

Conversely given a positive integer $n$, choose $u=R_\alpha^n v$. Every branch with $|j|<n$ then has strictly positive slope by irrationality. Once $rs$ is large enough they all exceed $n^2$ and the remaining branches cannot undercut $n^2$. Choose $L$ large and $r=s=(L-n)/2$. Both radii are positive and $rs$ exceeds this threshold. The same holds near $r$ along the prescribed $s(r)$ with $h=n^2$. Thus the interval test succeeds. Taking nonnegative square roots and adjoining zero defines exactly the standard natural numbers.

**Recovering the twist.** In every witness for $h=1$ one has $u\cdot v=c=\cos\alpha$, because the slope-zero branch has index $1$ or $-1$. Keep those rays. Choose any sufficiently small $r>0$ and vary $s$ between $0$ and $L/2$. The left side of (3) starts strictly positive and ends at zero. The minimum on the right starts at zero, and at $L/2$ is positive since $c<1$. For $r$ small the product satisfies $4rs<1$ throughout. Hence only the zero-index branch minimizes there and equality occurs at some $s>0$. Conversely any such null pair with $r,s<L/2$ and $4rs<1$ yields
$$
 c=1-\frac{(L-2r)(L-2s)}{2rs}.
$$
Thus existentially quantifying the witnesses defines one field element. Equality of $c$ identifies the normalized quotients (1), and unequal $c$ are separated by comparison with rational constants. This proves the asserted classification within the infinite case.

## 5. Full sets and reverse definitions

In the ordered real field with standard naturals, all finite lists of naturals can be coded uniformly. Take the residues of one number modulo $1+(i+1)b$, with $b$ larger than all entries and divisible by the factorial of the length. The moduli are pairwise coprime because a common prime would divide the index difference and thus $b$. The Chinese remainder theorem gives the code. Hence powers with natural exponents for integer bases and all elementary finite digit recursions are definable.

Code a subset $U$ of $\mathbb N$ by the real number
$$
 \sum_{i\in U}2\cdot3^{-i-1}.
$$
Membership in closed ternary intervals for prefixes using only zero and two, required at every finite length, defines the code set. Such intervals at each fixed length are pairwise disjoint, so the digit test is unambiguous and every subset occurs. Thus the interpretation is of full second-order arithmetic. Conversely that arithmetic codes the reals by rational cuts, with arithmetic by rational bounds. It codes sequences of reals by pairing indices with cut entries. In particular the field with standard naturals can itself use these codes for arbitrary real sequences, by the digit representation of sets. All of this uses only first-order formulas in the respective structures, with subsets represented by elements of a sort.

Inside $(\mathbb R,+,\cdot,<,\mathbb N,c)$ take events with $z\in[0,1)$ and arbitrary real $t,x_1,x_2$. Use the rotation with cosine $c$ and positive sine $\sqrt{1-c^2}$. Its integer powers are definable by finite sequences as just explained, using the transpose for negative exponents. Chronology is the condition that the time difference be positive and its square exceed
$$
 (z'-z+j)^2+|x-R_\alpha^j x'|^2
$$
for at least one integer $j$. This gives the reverse interpretation.

Finally given $A\subseteq\mathbb N$, let $\alpha=2\pi\theta$, where the fractional binary digits of $\theta$, numbered from one, are one exactly at the positions
$$
 2^{i+2}+\mathbf 1_A(i),\qquad i\ge0.
$$
The gaps tend to infinity and there are infinitely many ones, so $\theta$ is irrational and lies strictly between zero and $1/2$. The function $\cos$ on $[0,\pi]$, and $\pi$ itself, are definable in full second-order arithmetic using sequential limits, for instance the alternating arctangent series at one and the cosine series. Thus each direction of the coding is uniform. From $A$ obtain $c$, and from $c$ recover the unique $\theta$ in this interval by monotonicity and read the bits. This finishes the proof.

Mutual interpretation here makes no assertion about the definability of isomorphisms with the composite interpretations. In particular the chronology retains continuous time translations, whereas the real field is rigid. The difference here is already visible among locally identical spacetimes with the same fundamental group. A rational twist has finite holonomy and an irrational twist exposes every winding number.

## 6. Two consequences

**A fixed example with rational affine data.** Use the deck map (1) with rotation
$$
 \begin{pmatrix}3/5&-4/5\\4/5&3/5\end{pmatrix}.
$$
The angle is an irrational fraction of a turn, as otherwise twice its cosine would be a sum of roots of unity and hence an algebraic integer, impossible for $6/5$. The complete chronology theory of this single example and full second-order arithmetic truth are many-one equivalent. Both translations are effective substitutions of fixed interpretations, since here $c$ is rational. This does not require encoding any nonrecursive set into the metric.

**Exact definable sets on a time line.** In any infinite case fix a clock and choose a time origin on it. Identify its points with signed durations from that origin. For every $m\ge 1$, the sets of $m$ such times definable in chronology with arbitrary finite tuples of event parameters are exactly the boldface projective subsets of $\mathbb R^m$. Here the projective sets are generated from Borel sets by finitely many Boolean operations and real projections, allowing additional real coordinates.

For the upper inclusion, use the half-open representative domain of Section 5. The chronology relation there is Borel as a countable union of relatively open tests, one for each integer. The clock parametrization is affine in time, and finite parameters just enter the initial Borel tests as constants. The first-order logical operations give precisely operations under which the projective sets are closed.

For the converse it suffices to define every Borel predicate in the interpreted field with real parameters, because real quantifiers and Boolean operations then give the rest. A Borel set admits a description by a countable well-founded tree with leaves labeled by rational open boxes, and internal nodes labeled by countable union or complement with one child. Indeed the sets with such descriptions contain all opens by the countable basis and are closed under complement and countable union by adjoining a root. Number the nodes by naturals. The tree, labels and distinguished root can be packed into one subset of the naturals by pairing. For input coordinates, ask for a set of nodes giving truth values with the root true, leaf values determined by box membership, complement values by negation, and union values by existence of a true child. This is a formula in the interpreted structure. For each valid description the assignment exists and is unique by well-founded recursion. The code real itself may be named by an event on the clock, as can every real parameter, and the signed duration map is definable with the chosen origin. This proves the lower inclusion.

# Recovering Hilbert space from a graph of entire functions

For an infinite dimensional real Hilbert space $H$ take all 1-Lipschitz functions $f:H\to[0,1]$ that are entire in the following sense. They are sums of continuous homogeneous polynomials $P_n$ of degrees $n$ satisfying

$$
\sum_n\|P_n\| R^n<\infty\qquad (0<R<\infty)
$$

with norms on the unit ball. Join $f,g$ if $\|f-g\|_\infty=1$. This simple graph $G(H)$ has no evaluation or distance symbols.

We treat two variants in the same language. The full graph is as above. In the supported version $G(\rho,I)$ put $H=\ell^2(I)$ for $|I|\ge\rho$ and $\rho$ an uncountable cardinal. Retain a function if some $J\subset I$ with $|J|<\rho$ satisfies

$$
x|J=y|J,\quad \|x\|=\|y\|\quad\Longrightarrow\quad f(x)=f(y).
$$

One scalar, the residual norm, is available beyond the coordinate support. In the class version take all ordinals for labels and allow every set support. Vectors have set support, necessarily countable by the square sum bound. Use classical set theory with choice. Statements about the class structure are interpreted formula by formula.

A supported rule is exactly an entire 1-Lipschitz function on $\ell^2(J)\oplus\mathbb R$ with the same range restriction and even in the last variable, evaluated with the residual norm in that variable. Restrict to one fresh axis for one direction. For the converse each homogeneous polynomial is even there by uniqueness along rays. Replace each even power by the corresponding power of the squared residual norm. Polynomial norms are unchanged and the reverse triangle inequality preserves the Lipschitz bound. This gives actual set codes even in the class version. On a finite tuple of rules all joint values are already realized using the union of their supports and one fresh axis. In particular all distance tests reduce to sets.

**Theorem.** In all versions the graph first-order interprets two copies of $H$ with closed distance-two balls on each. In the full graph the induced action of graph automorphisms on these points consists precisely of common affine isometries and an optional exchange of copies. [Affine geometry](Affine.md) removes even the choice of sign.

The series class is closed under products, scalar entire composition and, before imposing the support condition, affine isometric substitutions. For translations, the symmetric multilinear norm associated to $P_n$ is at most $n^n\|P_n\|/n!$ by expanding the signed sum of $P_n(\sum_i\epsilon_i x_i)$ with weights $\prod_i\epsilon_i$ and dividing by $2^n n!$. The loss is at most $e^n$, so binomial expansion at any center is absolutely summable on bounded balls. Products and composition follow by absolute majorants.

For the support condition, the functions used below add at most countably many coordinates to a finite union of supports. This is allowed even at singular $\rho$. Sequences approaching a given supremum may be taken on the common support plus one extra axis. In particular all weak limits, countable projections and separating vectors in the proof can be taken inside set spaces. The elementary examples involving squared distances to individual points only need their coordinates and the total norm.

## Minimal neighborhoods

Order the nonempty graph neighborhoods $N(f)$ by inclusion, identifying equal neighborhoods. Their minimal elements are precisely the poles

$$
B(x,i)=\{g:g(x)=1-i\}\qquad (x\in H,\ i=0,1).
$$

For $i=0$ use $a(1-\exp(-\|t-x\|^2))$ for small $a>0$. Its only approach to zero is at $x$, its range lies below $1/2$ and its derivative has norm at most one. Complement for $i=1$. These functions also distinguish any two poles in both directions. If $f(x)=i$ then $B(x,i)\subseteq N(f)$.

Suppose $N(f)$ is nonempty and $f$ attains neither endpoint. After complementation if necessary take $x_n$ with $f(x_n)\to0$. We construct an entire 1-Lipschitz $g$ valued in $[0,1/2]$ approaching zero along one subsequence and a constant $c>0$ along another.

* If the sequence is unbounded, choose $v$ with $|\langle x_n,v\rangle|$ unbounded. In any open ball this expression exceeds any prescribed bound somewhere for a sufficiently late $n$, by moving in the direction of a long $x_n$. Nest closed balls of shrinking diameters inside successive such open choices and use completeness. Likewise choose $s$ by nested closed intervals of positive length inside $(0,1)$ so that $\cos(s\langle x_n,v\rangle)$ tends alternately to $1$ and $-1$ along selected terms. A high enough frequency traverses a period in any current interval. Use $g(t)=a(1+\cos(s\langle t,v\rangle))$ with small $a>0$.
* Otherwise pass to a weakly convergent subsequence with limit $p$. Diagonal extraction in a countable orthonormal basis of the closed span suffices, since the coordinate limits have bounded square sum and truncations approximate every test vector in that span. Pass further so $\|x_n-p\|\to r>0$, with zero excluded by continuity. The normalized differences are weakly null. Select successively so the projection onto the span of earlier selections has norm below $2^{-j}$ at step $j$. Removing that projection and normalizing gives orthonormal vectors differing from the selections by a norm tending to zero. Let $Q$ project onto the closed span of the even vectors. Use $g(t)=a(1-\exp(-\|Q(t-p)\|^2))$ with small $a>0$.

Then $h=(f+g)/2$ has a nonempty neighborhood by the first subsequence and the constant one. It is contained in $N(f)$ because $h\le3/4$ and approaching zero forces both summands to approach zero. The function $1-\epsilon(g-c)^2$ for small $\epsilon>0$ is adjacent to $f$ by the second subsequence but cannot be adjacent to $h$. This excludes minimality. Also $1-f/2$ is adjacent to $f$ yet belongs to no pole, since neither endpoint is attained (undo complementation if used). Thus such a neighborhood cannot lie inside a pole. Together with incomparability this proves the assertion.

## Distances and rigidity

Two poles are incompatible if disjoint as neighborhoods. Equal signs are compatible by constants. Opposite signs are incompatible exactly when their centers have distance at most one. A shorter distance violates the Lipschitz bound and equality would force a linear transition along the segment, impossible since the derivative at an attained extremum vanishes.

For distance $d>1$ project onto the oriented line through the points with coordinates $0,d$. Use the primitive starting at zero of the entire function

$$
h_N(s)=\frac{2}{\sqrt\pi}\int_0^{N\sin(\pi s/d)}e^{-v^2}\,dv .
$$

This integrand for the primitive has absolute value below one on the real line and reverses sign after translation by $d$. Its integral on $[0,d]$ tends to $d$ by bounded convergence and the Gaussian integral (square it and use polar coordinates). Divide the primitive by that integral for large $N$. It oscillates between zero and one, is 1-Lipschitz and realizes the required values.

Choose two vertices such that every pole contains at least one of them. They must take opposite extreme values everywhere, hence by connectedness are the two constants. This defines the signs up to exchange. On one sign distance at most two means having a common incompatible opposite pole, by taking a midpoint. Distance four is equivalent to having exactly one common closed distance-two neighbor. At equality this is the midpoint by the parallelogram law, below equality a ball fits and above equality the intersection is empty.

For the automorphism assertion consider the full graph. After a possible exchange the action $A$ on one copy preserves distances at most $2m$ in both directions for every positive integer $m$, by chains. Thus it distorts distances by at most two. For $\|u\|=2$ the unique midpoint rule gives

$$
A(x+nu)=A(x)+n(A(x+u)-A(x))\qquad(n\ge0)
$$

by induction on successive triples. Parallel rays starting at two points stay a bounded distance apart, so the increments agree. Every vector is a finite sum of vectors of length two, by subdivision and expressing any vector of norm at most four as a sum of two such vectors using a perpendicular. Hence $A-A(0)$ is additive. Apply the distortion bound to integer multiples and divide to obtain exact isometry, giving real linearity after translation. The opposite copy has the same action since a closed unit ball determines its center. Conversely precomposition by affine isometries and complementation realize all claimed actions. No faithfulness on other vertices is assumed.

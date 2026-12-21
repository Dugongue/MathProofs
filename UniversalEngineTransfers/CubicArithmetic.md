# Arithmetic, heights and field size in the smooth cubic construction

This note complements [Every nonempty projective scheme is the full scheme of largest planes on a smooth cubic](SmoothCubicUniversality.md). We give a quantitative choice of parameters, identify the exact polarization of the plane scheme, and explain the resulting transfers across fields. These conclusions use no assumption about rational points on arbitrary varieties.

## 1. A fixed-dimensional family

Suppose a nonempty projective $k$-scheme $X\subseteq\mathbb P^{N-1}$ is given by $e$ quadrics. In the notation of the construction take
$$
 r=N+10,\quad n=rN,\quad m=\binom r2\binom N2+re,\quad
 f=100(m+n+1),\quad b=f+n,\quad d=f+r .
$$
Then $s=f-m\ge0.99 f$, $n\le f/100$ and $b\le1.01 f$. Thus $s^2/6>b+s$ and $d^2/6>dn+3b$, as required. The number of ambient vector coordinates is $2b$, and the required planes have vector dimension $d$. Both depend only on $N,e$. In particular these dimensions grow polynomially in the dense quadratic presentation.

## 2. An explicit open over small fields

Take the cubic
$$
       F=\sum_{i=1}^m a_i q_i(v)+G(a,v,y)
$$
of the construction, where each cubic monomial involving at least one $y$ coordinate has its own free coefficient in $G$. Define
$$
 D=bf+b+2b\,4^{2b+1}
       +2^{2b}(1+2bd)\,4^{1+\binom{d+2}{3}} .
$$

**Proposition.** There is a nonzero polynomial of degree at most $D$ in the free coefficients, over the algebraic closure of $k$, whose nonvanishing suffices for all conclusions of the construction. Consequently any finite subset $\Sigma\subseteq k$ of cardinality greater than $D$ contains choices for every coefficient giving the result. For independent uniform choices the failure probability is at most $D/|\Sigma|$. When $k$ is finite, extension degree at most $1+\lceil\log_{|k|}(2D)\rceil$ suffices for the existence theorem over that extension. The bound on the extension degree is polynomial in $N,e$.

*Proof.* Use the elementary degree bounds for affine algebraic sets, taking the sum of the degrees of their irreducible components. Intersecting with a hypersurface of degree at most $c\ge1$ multiplies this bound by at most $c$, by projective Bézout on components not contained in the hypersurface. Linear projection followed by closure does not increase it. For the latter bound one may first intersect an irreducible source with general affine linear equations to make it generically finite and dominant over the image, then count points over a general linear section of the image. These are the standard degree inequalities of Heintz, also recalled in [*Uniform bounding in partial differential fields*, Section 2](https://pure.manchester.ac.uk/ws/portalfiles/portal/49100380/EffectiveNFCP.pdf#page=8). A proper closed subset of total degree $D'$ is contained in a nonzero polynomial of degree at most $D'$. Indeed project each component generally to one more than its dimension and pull back the resulting hypersurface equation, then multiply the equations.

The absence of linear syzygies is certified by one nonzero minor of size $bf$ in the multiplication matrix of the $b$ quadrics in $f$ variables. Linear independence after restriction uses one minor of size $b$. The proof of the open conditions gives the existence of such minors.

For ambient singularity, use the $2b$ affine coordinate charts of projective space. On each, vanishing of the cubic and all first derivatives gives at most $2b+1$ equations of total degree at most four in the affine variables and the coefficients. Each projected bad set has closure of degree at most $4^{2b+1}$. These closures are proper by the incidence estimate in the construction.

For a new $d$-plane use one of at most $2^{2b}$ graph charts. The $\binom{d+2}3$ coefficients of the restricted cubic have total degree at most four in the graph entries and cubic coefficients. The nonzero projection to the added space is the union of conditions that one of at most $2bd$ matrix entries is nonzero, or it holds identically. Encode such a condition by an inverse variable with one equation. The bad projection closures are proper by the plane incidence estimate, and their degrees sum to at most the last term in $D$. Multiplying all these polynomial certificates proves the bound.

The grid estimate follows by induction on the number of variables using the univariate root bound, valid even for coefficients in a larger field. This gives all the claims. $\square$

Over $\mathbb Q$ the proposition gives choices of positive integer coefficients for $G$ with polynomial bit length. This is an existence and sampling bound. It does not by itself certify a particular sampled table. An exact search can keep the successful choices only, using the two minors, the singularity equations, and the finitely many plane charts with inverse variables. Emptiness over an algebraic closure is equivalent to the unit ideal on each affine chart. Over an infinite effective field with exact polynomial ideal operations this yields a terminating construction, without a polynomial bound on the verification time.

## 3. The precise Plücker coordinates

The map from $X$ to the plane scheme sends a line $[x]$ to the sum of the fixed $a$-space and $r$ independent copies of that line in separate rows of the matrix space, with zero new coordinates. Thus the tautological rank $d$ subbundle pulls back to
$$
                        \mathcal O_X^f\oplus\mathcal O_X(-1)^r .
$$
The Plücker line bundle pulls back to $\mathcal O_X(r)$. More precisely the nonzero coordinate positions in the universal exterior product are indexed by one coordinate from each of the $r$ rows together with every fixed axis. Their values are the monomials $x_{j_1}\cdots x_{j_r}$ up to signs, including every monomial of degree $r$. Other coordinates vanish. This is the degree $r$ Veronese embedding followed by a linear embedding with repetitions and signs.

Consequently for a point over a number field and the absolute multiplicative projective height defined by local maximum norms one has the exact identity
$$
                       H_{\rm Pl}(W_x)=H([x])^r .
$$
At each place the largest product has absolute value $(\max_i|x_i|)^r$, achieved by choosing the same largest coordinate in every row. The identity holds before multiplying over places. Over $\mathbb Q$, taking primitive integral coordinates, the largest absolute primitive Plücker coordinate is likewise the $r$th power of the largest absolute input coordinate. The products have gcd one because the list contains every $x_i^r$.

## 4. What transfers

After a successful choice over $k$, the same cubic works simultaneously over all field extensions $K/k$. Its geometric maximum plane size is fixed. The $K$-rational planes of that size are in bijection with $X(K)$, with the inverse obtained by projecting to any one row. In particular the set of degrees of finite extensions admitting a plane is exactly the set of degrees admitting an $X$-point. Over a finite ground field where the construction is defined, all point counts over finite extensions agree with the corresponding largest-plane counts, so their generating series agree term by term.

The isomorphism of schemes also preserves maps from local Artin rings, including compatible lifts across nilpotent thickenings. One may therefore prescribe, with the same construction, arithmetic fields of definition, exact height growth, and singular infinitesimal behavior of the planes. These are claims about planes of the geometric maximum size. Rational points of the ambient cubic itself satisfy a different question.

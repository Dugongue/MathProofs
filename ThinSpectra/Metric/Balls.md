# Forgetting the vector operations

Use the notation and results of [the Banach transfer](Proof.md). Write $B_X$ for the closed unit ball of $X=X(M,h)$ with its native norm distance. These balls are complete, bounded and noncompact. The language here consists of **the metric alone**, with diameter bound two. One may divide the distances by two for a unit-bounded convention.

## 1. All separable models of the metric theory

**Theorem.** For each of the complete theories constructed in the Banach transfer, the closed unit balls form, up to isometry, exactly the separable models of one complete pure metric theory when the original models range over its separable Banach models. The reconstruction is Borel on presentations. The isometry group of each ball is exactly the group of restrictions of surjective linear isometries of the space.

**Proof.** Elementary equivalence of the balls follows by restricting to the unit ball sort and forgetting operations. A separable model of the metric theory embeds elementarily into an ultrapower of one ball. Such an ultrapower is the closed unit ball of the Banach ultrapower. Indeed representatives of vectors of norm at most one in the ultralimit can be clipped into the balls at vanishing cost. Denote the ambient ball by $B$ and the closed elementary substructure by $Y$.

The centre is the unique minimizer of $\sup_z d(x,z)=1+\|x\|$, so it belongs to $Y$ and is uniformly definable. Midpoints are also uniformly definable. For $u,v,w\in B$, set $r=d(u,v)$ and suppose both distances from $w$ to the endpoints are at most $r/2+e$. The squared norm estimate in §2 of the Banach transfer, applied to $w-u$ and $w-v$ with a sign change on the latter, gives
$$
 q\bigl(w-(u+v)/2\bigr)^2/2\le(r/2+e)^2-r^2/4.
$$
Indeed the general midpoint inequality for the squared norm subtracts $q(a-b)^2/8$ from the average of the endpoint squares. Thus approximate midpoint witnesses converge to the exact midpoint. Elementarity and completeness put it in $Y$. Negation is recovered from the equation that the midpoint of $x$ and $-x$ is zero, again with stable error. These operations are definable by approximation with penalties, as in §4 of the Banach transfer.

Dyadic convex combinations and uniform limits recover every fixed convex combination. In particular $Y$ is convex and symmetric. If $y\in Y$ and $0<r=\|y\|$, the formula minimizing $d(rz,y)$ has value zero in $B$. Fixed scalar multiplication by $r\in[0,1]$ is available by uniform approximation. Approximate witnesses in $Y$ must converge to $y/r$. Hence $Y$ is the full unit ball of its closed real span. Indeed each finite linear combination can first be scaled into $Y$ by convexity and symmetry, then normalized. Take limits.

Finally the closed span is elementary in the Banach ultrapower. A ball of any positive integral radius can be represented by the unit ball using rescaling. Every norm of a linear combination in a formula is obtained by normalizing the coefficients to have sum of absolute values at most one and using convex combinations with signs and zero. Quantifiers over the larger sorts correspond to quantifiers over the unit ball. Thus Banach formulas translate to uniformly definable metric predicates. This proves exhaustion. Isometries of balls preserve the recovered operations, hence extend uniquely by scaling to surjective linear isometries. On dense-sequence presentations, the unique approximate constructions above are Borel by taking the first point from the sequence meeting each prescribed error tolerance, and then taking limits. Rational combinations of the resulting dense sequence present the recovered Banach space.

## 2. A quantitative estimate for bounded noncompact balls

Use the Gromov–Hausdorff pseudodistance defined by half the infimum of distortions of correspondences surjective on both sides, with no compactness hypothesis. There are absolute constants $c,C>0$ such that for $X=X(M,h)$ and $X'=X(N,k)$,
$$
 c\epsilon d(M,N)
 \le d_{\rm GH}(B_X,B_{X'})
 \le C\epsilon d(M,N).
$$

**Upper estimate and bi-Lipschitz maps.** Suppose a linear isomorphism has small log distortion $\eta$. Pull back the second norm and scale so that $\|x\|\le\|x\|'\le e^\eta\|x\|$. On the first unit sphere the ratio $\lambda(x)=\|x\|/\|x\|'$ differs from one by $O(\eta)$ and has derivative of operator norm $O(\eta)$. Indeed the difference of the two eighth powers is a degree-eight homogeneous polynomial bounded by $O(\eta)$ on the first ball. Its derivative on the sphere has the same bound by polarization. The first eighth power and its derivative have absolute bounds there. Apply the chain rule to $(1+(P'-P)/P)^{-1/8}$. Homogeneity gives $\|D\lambda(x)\|\le C\eta/\|x\|$ for $x\ne0$.

The radial bijection $x\mapsto\lambda(x)x$, extended by zero, thus differs from the identity by a map of Lipschitz constant $O(\eta)$ in the first norm. Integrate along segments, splitting at zero when necessary. This carries the first ball onto the second with both Lipschitz constants at most $1+C\eta$ in the respective metrics, for small $\eta$. Undo the identification by the scaled linear map. The upper bound follows from the Banach transfer.

**A linear midpoint estimate.** Take a correspondence of distortion at most $\delta>0$ and select maps $f,g$ in the two directions on its graph. The composites differ from the identity by at most $\delta$. The maps distort distances by at most $\delta$ and take zero within $\delta$ of zero, by the farthest-distance formula and surjectivity of the correspondence. We work at sufficiently small $\delta$ and $\epsilon$, independently of the models.

Fix a point $m$ of native norm at most $1/4$. On the native ball of radius $1/2$ put
$$
 U(a)=f(m+a)-f(m),\qquad E(a)=\tfrac12(U(a)+U(-a)),\qquad
 W(a)=\tfrac12(U(a)-U(-a)).
$$
Write $A=\sup_a q'(E(a))$ with $q'$ the target Hilbert norm. The midpoint inequality of §1 gives $A=O(\sqrt\delta)$ since the distances to $f(m)$ are within $3\delta/2$ of half the new endpoint distance. We will improve this to $A=O(\delta)$.

The target squared native norm equals $q'^2+D$ with $D$ even and of Lipschitz constant $O(\epsilon)$ on the radius-three Hilbert ball. This follows from the derivative estimate of §2 of the Banach transfer by homogeneity, including at zero. Compare the squared distances for $a,b$ and $-a,-b$, translated by $m$. Their images have squared distances differing by $O(\delta)$. In the difference of the $D$ terms reverse the second vector by evenness. The two arguments then differ by $2(E(a)-E(b))$. Expanding the Hilbert squares gives
$$
 |\langle E(a)-E(b),W(a)-W(b)\rangle'|
 \le C(\delta+\epsilon A).
$$
Take $b=0$ to bound the diagonal terms. Subtract those terms and repeat with $b$ negated. Adding and subtracting the resulting estimates gives
$$
 |\langle E(a),W(b)\rangle'|\le C'(\delta+\epsilon A).
$$
For each nonzero $E(a)$ choose $v=E(a)/(8q'(E(a)))$. The point $f(m)+v$ belongs to the target ball since $\|f(m)\|'\le1/4+2\delta$. Its correspondent $m+b$ satisfies $\|b\|\le\|v\|'+\delta\le1/2$ and $q'(U(b)-v)\le\delta$. Hence
$$
 A/8\le C'(\delta+\epsilon A)+A(\delta+A).
$$
The preliminary bound and sufficiently small absolute $\epsilon$ allow absorption. This proves
$$
 \|f((u+v)/2)-(f(u)+f(v))/2\|'\le C\delta
 \quad(\|u\|,\|v\|\le1/4). \tag{1}
$$
The same holds for $g$. This argument only used local approximate surjectivity, the midpoint inequality and small Lipschitz deviation of the target squared norm from a quadratic form.

**Recovering coefficients.** Write $F(x)=16f(x/16)$ and $G(y)=16g(y/16)$ on the rescaled balls. For $q(x),q(y)\le2$ we obtain
$$
 \big|[t^j]P'(F(x)+tF(y))-[t^j]P(x+t y)\big|
 \le C\delta\qquad(0\le j\le8). \tag{2}
$$
Here primes denote target data. Use $t=0,1/8,\ldots,1$. The vector $(x+t y)/32$ is a dyadic convex combination of $x/16,y/16,0$, all within native radius $1/4$. Repeated use of (1) puts its image within $O(\delta)$ of $(F(x)+tF(y))/32$. Norms are preserved to $O(\delta)$ on the balls. Rescale, take eighth powers on the bounded range and interpolate.

Take a Hilbert orthonormal sequence $y_n$ with a subsequence along which $F(y_n)$ converges weakly to $z$. For each fixed $q(x)\le2$ the degree-one coefficient on the source side tends to zero by weak convergence. In the target we obtain
$$
 |D P'(F(x))[z]|\le C\delta . \tag{3}
$$
Here $D P'$ denotes the derivative of the target polynomial. If $z\ne0$, put $v=z/q'(z)$ and take $x=G(v)$. Then $q(x)\le2$ and $q'(F(x)-v)\le16\delta$. By homogeneity $D P'(v)[z]=8q'(z)P'(v)\ge8q'(z)$. Bounded second derivatives on bounded balls and (3) imply $q'(z)=O(\delta)$. This supplies the weak-limit estimate without a continuity assumption on $F$.

Subtract $z$ from $F(y_n)$, changing the coefficients in (2) by $O(\delta)$ on the bounded sets. Pass to a further subsequence on which $q'(F(y_n)-z)^2\to b$. Applying (1) of the Banach transfer to the weakly null sequences, with $j=2,6$ in (2), gives for $q(x)\le2$ and $A=q'(F(x))^2$
$$
 A^3 b=q(x)^6+O(\delta),\qquad
 A b^3=q(x)^2+O(\delta).
$$
Using one Hilbert unit $x$ gives $b=1+O(\delta)$ for sufficiently small $\delta$. The second relation then gives $A=q(x)^2+O(\delta)$ uniformly, with no division by $q(x)$. The same argument applies in reverse.

For Hilbert unit vectors the inner products are therefore preserved to $O(\delta)$, by applying this assertion to the midpoint and using (1). The same proof applies to vectors of Hilbert norm at most two. Subtraction of the Hilbert eighth powers in (2) now preserves every coefficient for $R$ up to $O(\delta/\epsilon)$, also in reverse. Finally $G(F(x))$ differs from $x$ by at most $16\delta$ on the Hilbert unit ball and likewise for $F(G(y))$.

For clarity, these estimates suffice for the matching argument of §5 of the Banach transfer without assuming linearity. Take $\Delta=C_0\delta/\epsilon$ with a sufficiently large absolute $C_0$. In the induction, if $x=F(e)$ and $e_i'$ is a higher matched axis, then
$$
 |\langle x,e_i'\rangle'|
 \le |\langle e,G(e_i')\rangle|+O(\delta)
 \le \sqrt{11\Delta/a_i}+2\Delta .
$$
Here $q'(x)\le2$, and we used inner products for $G$ and the approximate inverse identity. The mass and eighth-power estimates are unchanged. The two matchings are inverse since $G$ preserves native distances up to $16\delta$, $G(F(e))$ is within $16\delta$ of $e$, and $G(-e_i')=-G(e_i')+O(\delta)$ by (1). In fact the distance to the matched signed vector on each leg is at most $(1+\epsilon)^{1/8}\sqrt{21\Delta/a}$ in native norm, so a round trip cannot reach a different orthogonal axis for the indicated threshold and sufficiently small $\delta$. The mixed coefficient comparison uses (2) after subtraction as above. Thus every vertex and digit of weight above an absolute multiple of $\Delta$ matches, forcing $\epsilon d(M,N)\le C\delta$. Large $\delta$ satisfy the same inequality by enlarging $C$. Taking infima finishes the proof.

## 3. A single metric theory

Under the two preprint inputs stated in §6 of [the Banach transfer](Proof.md), this gives one complete theory in the language of distance alone with exactly $\aleph_1$ separable models up to isometry and no perfect antichain. They are all bounded, complete, noncompact and uniquely geodesic by strict convexity. Every two admit bijections with both Lipschitz constants arbitrarily close to one. All pairwise Gromov–Hausdorff pseudodistances vanish. Nevertheless there is no Borel complete invariant in a standard Borel space and hence no Borel choice of a canonical representative. The conclusions about perfect sets and invariants follow by the Borel recovery in §1 and the argument in §6 of the Banach transfer. There is no conflict with separation of compact metric spaces by Gromov–Hausdorff distance.

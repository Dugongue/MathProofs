# Simultaneous correction of group cocycles along a profinite tower

Let $G$ be a compact metrizable group with normalized Haar measure. Let
$$
 A_1\longleftarrow A_2\longleftarrow\cdots
$$
be a finite or countable tower of finite discrete abelian $G$-modules with continuous actions and surjective equivariant maps. Write $A=\varprojlim A_i$. For a cochain $z$ into $A$, write $z_i$ for its projection and $m_i(z)=\Pr[z_i\ne0]$. Arguments are independent with Haar distribution. Use Borel cochains modulo equality almost everywhere. For profinite $G$ we also consider continuous cochains, with identities everywhere.

Put $D_1=2$, $D_p=1+96(p+1)D_{p-1}$ for $p\ge2$.

**Theorem 1.** Suppose $z$ is a $p$-cocycle, $p\ge1$, and $m_i(z)<1/D_p$ for every $i$. Then $z=\partial u$ for a single cochain into $A$ with
$$
 m_i(u)\le D_p m_i(z)\qquad\text{for every }i.
$$
If $G$ is profinite and $z$ continuous, $u$ can be taken continuous with $D_p+1$ in the conclusion.

In particular a proposed continuous $d$-cochain on a metrizable profinite group, with projected cocycle failure probabilities $\eta_i<1/D_{d+1}$, can be changed to a continuous cocycle with at most $(D_{d+1}+1)\eta_i$ disagreement at every level. Apply the theorem to the coboundary and subtract the primitive. Exact levels are preserved. This controls each error by its own original value even when those values have very different sizes.

For example take the additive coefficients $\mathbb Z_\ell$ with any continuous scalar action. The estimate controls every tail probability of the $\ell$-adic size of the correction by the corresponding probability for the defect. No bound involves the depth of the tower or the sizes of its quotients.

The starting point is the regularization argument of Tim Austin and Calvin C. Moore, [Continuity properties of measurable group cohomology](https://arxiv.org/abs/1004.4937), Section 3.3. Related algebraic operations occur in the anonymous [coinduced dimension shift](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/ArtinConjecture/AllFieldsProofs/HomologicalAlgebra/AcyclicModules/DimensionShifting.lean). The issue here is to control all quotient errors with compatible lifts. Taking a minimizing lift separately in each quotient need not produce a cochain into the inverse limit.

## 1. Metric modules and measurable choices

For the proof allow each $A_i$ to be a separable complete metric abelian group with translation-invariant distance bounded by one, with continuous isometric action. Assume the maps are surjective metric quotients, so the norm (distance to zero) of an element downstairs is the infimum of the norms of all lifts. This includes our finite tower with discrete metrics.

For any such quotient a lift within any positive slack of the infimum can be chosen Borel measurably. Here are details. Fix a countable dense sequence upstairs. For desired slack $\alpha$, choose the first term of norm below the target norm plus $\alpha/4$ whose image has error less than $\alpha/8$. Correct the residual in the same way with half the slack and continue. The series converges by completeness, its image is exact, and the sum of the norm bounds is below the target norm plus $\alpha$. These are countably many Borel choices even with varying positive slack. Lift zero by zero. In particular an element at level $i$ has a Borel lift to all later levels with supremum norm at most twice its norm, by taking successive positive slacks summing to at most its initial norm when nonzero.

Use the modules
$$
 B_i=L^0(G,A_i),\qquad
 d_{B_i}(f,k)=\int_G d_{A_i}(f(t),k(t))\,dt,\qquad
 C_i=B_i/A_i,
$$
with $A_i$ embedded as constant functions and $(g f)(t)=g\cdot f(g^{-1}t)$. Give $C_i$ the quotient metric. These are again towers of the allowed kind. Indeed simple functions from countable dense values and a countable generating algebra of Borel sets are dense in the mean metric. A Cauchy sequence has a subsequence with summable successive distances, converging pointwise almost everywhere and in the mean. Continuity of the action follows first on simple functions by continuity of translation in measure on Haar measurable sets (approximate their indicators in $L^1$ by continuous functions), then by isometry. The constants are closed. The quotient by them is separable and complete, the latter by lifting a rapidly Cauchy subsequence using summably small lifts of the successive differences. The maps $B_{i+1}\to B_i$ are metric quotients by pointwise measurable lifting. The same follows for $C_{i+1}\to C_i$ by first taking nearly optimal representatives in $B_i$ and lifting those.

We use equivariant homogeneous cochains, maps on $G^{p+1}$ with diagonal translation, with differential the alternating sum of omissions starting with plus. One can use Borel representatives defined by equivariance from tuples with first coordinate one. These are just the usual inhomogeneous cochains in different coordinates. Haar product measure corresponds to independent first coordinate and successive increments, so mean and essential maximum of the norm are the same in both descriptions. All cochain lifts below may be chosen on the normalized tuples and extended equivariantly.

## 2. A lift controlling all levels

**Lemma.** A measurable cochain $v$ into $\varprojlim C_i$ has a lift $f$ into $\varprojlim B_i$ with
$$
 |f_i(X)|_{B_i}\le96\, |v_i(X)|_{C_i}
$$
simultaneously for all $i$ and almost every argument tuple $X$.

Choose preliminary compatible lifts $F_i$ measurably. After $F_i$ is chosen, any lift of $v_{i+1}$ projects to $F_i$ plus a constant. Subtract a lift of that constant using the preceding measurable choices. For a fixed tuple put $r_i=|v_i|$, an increasing sequence in the weak sense. We seek compatible constants $a_i$ with
$$
 \int d_{A_i}(F_i(t),a_i)\,dt\le96r_i.
$$
Subtracting these constants gives the lemma.

At zero levels the functions are constant and determine $a_i$ exactly. Group the positive levels in consecutive intervals according to
$$
 \alpha\le r_i<8\alpha,\qquad \alpha=8^j,\quad j\in\mathbb Z.
$$
There are only finitely many occupied intervals at this tuple, since there is a first positive level if any. The successive values of $\alpha$ grow by at least a factor of eight.

For an interval with last index $j'$ take a provisional constant there with error at most $2r_{j'}$, using a nearly optimal representative of $v_{j'}$ and its difference from $F_{j'}$. For a final infinite interval one can take a compatible sequence of provisional constants with supremum of the mean errors at most $3\sup r_i$. Indeed use $F_i(t)$ at one common sample $t$. The expected error
$$
 \int\!\int d_{A_i}(F_i(s),F_i(t))\,ds\,dt
$$
is at most $2r_i$ by comparison with any constant and taking an infimum. Since the distances increase with $i$, the expected supremum of the mean errors is at most $2\sup r_i$. The claimed choice succeeds with probability at least $1/3$.

Here and below this sampling argument gives measurable choices on the normalized tuple space. The maps to $L^0$ admit jointly Borel representatives in the tuple and function variables. Approximate them by the first element of a dense sequence of simple functions within $2^{-j}$ at step $j$ and take the pointwise limit wherever it exists, using zero elsewhere. Summable successive mean distances give the correct representative. Enforce compatibility by replacing all levels by zero on the exceptional set of samples where compatibility fails. For a countable independent sequence of samples the first successful one exists almost surely for each tuple requiring it. Fubini gives a fixed sequence working on almost every such tuple, and taking its first success is measurable. The interval choices and the exact constants at zero levels are Borel as well, the latter by the isometric embedding of constants.

Now process the intervals in increasing order. The provisional error on the current interval is at most $24\alpha$. Project the provisional constant to the last previously settled level, if there is one. Its distance from the required constant there is at most
$$
 24\alpha+96\alpha/8=36\alpha
$$
by the triangle inequality, monotonicity of projected distances, and the preceding interval bound. The same estimate holds for an initial run of zero levels. Add a lift of the difference with supremum norm at most $72\alpha$. The adjusted error at the current endpoint, or uniformly over the infinite tail, is at most $96\alpha$. Projection covers every intermediate level in the interval and preserves earlier choices. This completes the induction and the lemma.

## 3. Regularization

Let $z$ be any measurable homogeneous $p$-cocycle into a tower of the metric modules of Section 1. Write $\|\,\|_{1,i}$ for the mean norm and $\|\,\|_{\infty,i}$ for the essential supremum norm of its projection. We show
$$
 z=\partial u+w,\qquad
 \|u\|_{1,i}\le D_p\|z\|_{1,i},\qquad
 \|w\|_{\infty,i}\le D_p\|z\|_{1,i}
$$
simultaneously at all levels. For $p=1$ take $u=0$. For almost every pair $x,y$, the identity $z(x,y)=z(x,t)+z(t,y)$ holds for almost every $t$. The mean of each norm on the right in $t$ is the global mean by equivariance.

Inductively insert a first argument by setting
$$
 a(x_0,\ldots,x_{p-1})(t)=z(t,x_0,\ldots,x_{p-1}).
$$
These functions form an equivariant cochain in the tower $B_i$. Measurability into the mean metric follows by integration of distances to a countable dense family. We have $\partial a=z$ as constant functions by the cocycle identity and Fubini. Moreover $\|a\|_{1,i}=\|z\|_{1,i}$ exactly.

The image $\bar a$ in the tower $C_i$ is a cocycle with no larger mean norms. By induction write $\bar a=\partial\bar b+\bar r$ with the claimed mean bound for $\bar b$ and supremum bound for $\bar r$ in degree $p-1$. Lift both by Section 2, obtaining $b,r$ with the same respective bounds multiplied by 96. Then
$$
 u=a-\partial b-r,\qquad w=\partial r=z-\partial u
$$
take values in the constants almost everywhere, hence define cochains in the original tower. Since the two displayed differentials of $b,r$ use $p$ and $p+1$ terms respectively, the bounds follow by the triangle inequality and the definition of $D_p$.

For the finite discrete levels of Theorem 1 these supremum bounds force $w_i=0$ almost everywhere for each $i$. Countability gives simultaneous vanishing, proving the measurable assertion.

## 4. Keeping continuity on a profinite domain

Suppose $z$ continuous. When $p=1$ the preceding proof gives $z=0$ almost everywhere, hence everywhere by continuity. For $p\ge2$ start with the measurable primitive $u$ and make its projections continuous successively, working in inhomogeneous coordinates.

Suppose the levels below $i$ are already continuous up to null sets. Take the previous level to be zero at $i=1$. Use the continuous representative at the previous level. If $m_i(z)=0$, this is part of the initial zero segment and we can keep $u_i=0$. Otherwise approximate $u_i$ arbitrarily closely in disagreement measure by a locally constant cochain $a_i$ projecting exactly to the previously fixed cochain. Indeed lift the previous finite values by a set section, then approximate the remaining kernel-valued function by clopen partitions. This is possible by regularity of Haar measure and the clopen basis.

Now $\partial a_i-z_i$ is a continuous cocycle in $\ker(A_i\to A_{i-1})$ with arbitrarily small support measure, since changing a cochain on a fraction $\rho$ changes its differential on at most $(p+1)\rho$ in this degree. It factors through a finite quotient of $G$ through which the action also factors. This follows from compactness and the basis of open normal subgroups. On the finite quotient the measurable assertion for a single level corrects $a_i$ to a locally constant primitive $b_i$ still projecting to the prescribed previous value, arbitrarily close to $u_i$.

The difference $b_i-u_i$ is a measurable kernel-valued $(p-1)$-cocycle of arbitrarily small norm. Apply the measurable assertion again, now on $G$, obtaining a primitive of arbitrarily small norm in that kernel. Lift this primitive to $A$ by a set section into $\ker(A\to A_{i-1})$ sending zero to zero. Add its differential to $u$. This preserves $\partial u=z$ almost everywhere and all earlier projections, and makes the $i$th projection agree almost everywhere with $b_i$. At every finer level the change in support measure can be made at most $2^{-i}m_i(z)$, since the differential uses only $p$ terms. This includes the case of a zero difference in degree one, for which a zero primitive works.

The fixed continuous projections are compatible everywhere since their equalities hold almost everywhere. They give a continuous cochain into $A$. Each differential equation holds everywhere for the same reason. At level $j$ the accumulated extra cost is at most
$$
 \sum_{i\le j}2^{-i}m_i(z)\le m_j(z).
$$
This proves Theorem 1.

## 5. Continuous factor sets

Let $K$ be a metrizable profinite group with a descending basis of open normal subgroups $N_i$. Let $G$ be metrizable profinite. Suppose given a continuous family $\alpha_g$ of automorphisms of $K$ preserving the $N_i$, and a continuous $c:G^2\to K$ with
$$
 \alpha_1=1,\qquad c(1,g)=1,\qquad
 \alpha_g\alpha_h=\operatorname{Inn}(c(g,h))\,\alpha_{gh}.
$$
Consider $(a,g)*(b,h)=(a\alpha_g(b)c(g,h),gh)$. For independent uniform arguments let $\epsilon_i$ be the probability of nonassociativity after reducing the $K$ coordinate modulo $N_i$.

**Corollary.** If every $\epsilon_i<1/D_3$, there is a continuous factor set $c'$ defining a profinite group extension with the same action lifts. At each level $i$ the probability that $c'$ and $c$ differ modulo $N_i$ is at most $4(D_3+1)\epsilon_i$.

For details let $Z=Z(K)$ and define
$$
 \alpha_g(c(h,k)) c(g,hk)
   =z(g,h,k)c(g,h)c(gh,k).
$$
Comparing the two expansions of $\alpha_g\alpha_h\alpha_k$ shows that $z$ lies in $Z$, on which the automorphisms act as a group. Moreover $z$ is a three-cocycle. Expanding
$\alpha_g\alpha_h(c(k,l))\alpha_g(c(h,kl))c(g,hkl)$
first inside $\alpha_g$ or first using the inner action discrepancy yields
$$
 \alpha_g(z(h,k,l))z(g,hk,l)z(g,h,k)=z(g,h,kl)z(gh,k,l)
$$
after cancelling $c(g,h)c(gh,k)c(ghk,l)$ on the right. Direct multiplication shows $\epsilon_i=\Pr[z\notin N_i]$.

Use the tower of **images of $Z$** in $K/N_i$. Its bonding maps are surjective and its limit is $Z$ by compactness. Theorem 1 gives $z=\partial u$ for a continuous central two-cochain with $\Pr[u\notin N_i]\le(D_3+1)\epsilon_i$. Since $z(1,g,h)=1$, $u(1,g)$ is constant, say $r$. If $r\ne1$, let $j$ be the first level at which $r$ projects nontrivially. There is a clopen neighborhood $U$ of the identity of measure at most $\Pr[u\notin N_j]$. The latter is positive by continuity, and in the finite case it is at least $1/|G|$. Divide $u$ by the coboundary of the one-cochain equal to $r$ on $U$ and one elsewhere. This makes $u(1,g)=1$ and changes nothing at earlier levels. At levels $i\ge j$ the change has measure at most three times the measure of $U$, giving the asserted factor four.

Set $c'=u^{-1}c$. Centrality preserves the action lifts and cancels the associator. The new law is associative with left identity and bijective translations, hence a group law. It has continuous inversion by solving the displayed multiplication equation, and its compact totally disconnected topology is profinite. This proves the corollary.

The use of compatible levels was suggested by the anonymous [filtered cocycle comparisons](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/AnabelianGeometry/Foundations/ProfiniteGroups/FilteredModuleCocycle/StepStatements.lean). The estimates concern independent Haar arguments. They do not assume a density assertion about any arithmetic sampling set.

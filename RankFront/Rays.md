# Elliptic integrals and π as fractional Haemers offsets

Write $h_k$ for the fractional Haemers bound over $k$, the infimum of rank divided by block size for fitting matrices with identity diagonal blocks and zero blocks on distinct nonedges. Throughout, fields have characteristic different from two.

**Theorem.** Let $F$ be the smallest real closed subfield of $\mathbb R$ closed under the complete elliptic integrals $K(u),E(u)$ of the first and second kinds for $0<u<1$ in the field. For every $z\in F$ there are one finite simple graph $G$ and an integer $N$ with
$$
 h_k(G)=N+z
$$
simultaneously over all indicated fields. In particular this holds for $\pi$, $\Gamma(1/4)$ and $\Gamma(1/3)$.

We prove a transfer for arbitrary one-sided input values as well. It uses a branching version of a discounted shift. Two independent walks on the integers give the elliptic series. Marking one step gives its derivative. The complementary-modulus relation then removes the normalization by $\pi$.

## 1. Endpoints

Use the [sign presentation and graph conversion](Appendix.md). An upper endpoint $x\in[0,1]$ has a finite system of polynomial equations over the dyadic rationals in involutions, including all reversals, and an event $B=(I+b)/2$ for one of the involutions, with
$$
 \operatorname{rank}B\le xD+C\eta
$$
in dimension $D$ if every residual has rank at most $\eta$. Models with $\eta=o(D)$ approach equality in normalized rank. We require the same system and constant across the stated fields unless a field is explicitly fixed. A two-sided endpoint requires also the reverse inequality with error $C\eta$ on that system. No symmetry condition on the matrices is assumed.

Having both $x$ and $1-x$ as upper endpoints suffices for two-sided control. Impose both systems with complementary events. For the approximating models one can identify the event in one system with the complement in the other up to negligible rank by conjugating both into coordinate form. Dimensions can be synchronized by repetitions to a common multiple. The estimates are unchanged by adding the identification equation.

Call a real $y$ controlled if some rational affine rescaling of positive slope into $(0,1)$ is a two-sided endpoint. The controlled numbers form a real closed field $L$. Here are details using the [implicit function lemma](Control.md). It gives upper endpoints for rational increasing affine rescalings into $(0,1)$ of simple implicit roots with positive partial derivatives in all the inputs used. Its constants are independent of the field for common input systems with uniform constants. Indeed the estimates use rational rank comparisons, real bounds on a fixed recurrence and finite polynomial operations in the defining equations. Rational endpoints also follow by matching sums of copies of an event with whole spaces as in that lemma.

Take algebraically independent controlled inputs $x_i$ and a real $y$ algebraic over their field. Its minimal polynomial over the rational function field has simple root $y$. If an input appears in a coefficient of that monic polynomial, the corresponding formal derivative of the polynomial in that input is nonzero and has smaller degree in the root variable. Thus the derivative does not vanish at $y$. Omit unused inputs. Clear denominators and apply the lemma, orienting each rescaled input by complementation to give positive implicit derivatives. Do the same separately for the complementary rescaled output. This gives two-sided control, including the case of no inputs for real algebraic numbers. Any finite tuple of controlled numbers has a maximal algebraically independent subtuple, proving the field assertion and allowing arbitrary rational affine rescalings into $(0,1)$.

For $z\in L$ take integers $a,m$, $m>0$, with $0<(a-z)/m<1$. The graph conversion with readout weight $m$ gives the desired integer translate of $z$. The remaining task is to produce controlled numbers.

## 2. Branching on lattice steps

Let $v_1,\ldots,v_b\in\mathbb Z^d$ be a finite list of steps, allowing repetitions, and let $a\in\mathbb Z^d$. Write $N_t$ for the number of words of length $t$ whose steps sum to $a$, including the empty word when appropriate. For every integer $c>b$ and every upper endpoint $x$, the number
$$
 (1-b/c)\sum_{t\ge0}N_t(x/c)^t \tag{1}
$$
is an upper endpoint. It is two-sided for two-sided $x$. This assertion works over a fixed field or uniformly. The constant $c$ here only has to exceed the branching number, since each walk update is multiplication by fixed words.

We use the counter test of [the universal graph proof, Section 5](Universal.md). In its notation $A,B_0$ are signs and $L_0,R,V$ products of pairs of signs, writing $B_0,L_0$ to distinguish them from our readout and field. Its polynomial
$$
 Z(C,C^-)=\tfrac12\big(I-(CAC^-)B_0(CAC^-)B_0\big)
$$
on $C=L_0^n,C^-=L_0^{-n}$ agrees with $\mathbf1_{n=0}I$ up to rank $O((|n|+1)^2\eta)$. To cover negative integers too, use the same relations with $L_0,R$ replaced by their inverses as additional relations. The same approximating models work, since translation by two on the odd integers has inverse carrying $-1$ to $-3$, and doubling conjugates translation by minus one to translation by minus two. All reversed equations are included. For the rest of this argument use a separate copy of the counter test, disjoint from the endpoint generators.

The tuple $\mathbf Y$ consists of the fixed test operators and inverses, and pairs $C_i,C_i^-$ of products of two signs and their inverses, one pair per lattice coordinate. The initial tuple $\mathbf Y^0$ sets the variable pairs to identity. Let $f_j$ preserve the fixed operators and send the variable pairs to
$$
 (L_0^{v_{j,i}} C_i,\ C_i^- L_0^{-v_{j,i}}).
$$
Use the report polynomial
$$
 M(\mathbf Y)=\prod_{i=1}^d Z(L_0^{-a_i} C_i,\ C_i^- L_0^{a_i})
$$
in that order. The polynomials obtained after any $t$ step substitutions have size $O(t+1)$, and on the initial tuple each is its zero or identity answer up to rank $O((t+1)^2\eta)$.

Introduce an event $P$ and $b$ events $T_j$ partitioning identity with $P$ by both-order zero products and the sum equation. They commute with every tuple entry and with a new event $W$. Impose
$$
 P\mathbf Y=P\mathbf Y^0,\qquad PW=P.
$$
Use the endpoint system for $x$ with readout $B$, requiring every generator of that system to commute with $\mathbf Y$ and $W$. Those generators are **not** tuple entries.

For each branch $j$ take a separate partition $Q_{j,1},\ldots,Q_{j,c}$ of identity, put $U_{j,l}=u_{j,l}v_{j,l}T_j$ for fresh pairs of signs, and impose
$$
 U_{j,l}=Q_{j,l}U_{j,l}T_j,\qquad U_{j,l}^*U_{j,l}=T_j,\qquad
 U_{j,l}U_{j,l}^*=Q_{j,l}.
$$

Here $*$ is formal word reversal. Define $\Phi_j(Y)=\sum_l U_{j,l}Y U_{j,l}^*$, and impose
$$
 \Phi_j(\mathbf Y)=f_j(\mathbf Y),\qquad
 \Phi_j(W)=WB .
$$
The readout event $J$ is required to equal $WM(\mathbf Y)$. This completes a finite list of polynomial equations. Include all their reversals.

## 3. Rank estimates

Write $r(Y)=\operatorname{rank}Y$. Use $O(\cdot)$ for errors in rank distance or in numerical ranks, with constants allowed to depend on all fixed presentation data. We give the argument for approximate partitions too.

For a fixed partition into events $H_i$ the sum map from their external image sum to the ambient space and the column map of projections back compose in either order to identity up to rank $O(\eta)$. This follows from the sum equation and the off-diagonal products. Consequently any $Y$ commuting with each part up to rank $q$ has
$$
 r(Y)=\sum_i r(H_i Y H_i)+O(\eta+q).
$$
Indeed composing on the left by the column map and on the right by the sum map changes the rank by at most $O(\eta)$ by multiplying back. Off-diagonal entries then have rank $O(\eta+q)$ and may be deleted.

The row of the $U_{j,l}$ and column of their reversals compose to identity and $\operatorname{diag}(T_j,\ldots,T_j)$ up to rank $O(\eta)$ by inserting the $Q_{j,l}$. As in [the universal graph proof, Section 7](Universal.md), this gives
$$
 r(\Phi_j(Y))=c\,r(T_j Y T_j)+O(\eta)
$$
for any $Y$, and $r(P)=(1-b/c)D+O(\eta)$ by the identity case and first partition. Moreover $\Phi_j$ is multiplicative to rank error $O(\eta)$ on pairs of factors that commute with $T_j$ up to rank $O(\eta)$, by inserting $T_j$ between factors.

Write $M_w$ for a report after a word $w$ of substitutions, using $M_{wj}=M_w\circ f_j$, and $Y_w=W M_w(\mathbf Y)$. If $|w|=t$, then
$$
 r\big(\Phi_j(Y_w)-B Y_{wj}\big)=O((t+1)^2\eta).
$$
Indeed any subexpression of length $l$ commutes with $T_j$ within rank $O(l\eta)$ by the product rule, so multiplicativity costs at most $O((t+1)\eta)$ per node. Substituting the coordinate equations and commuting $B$ across $W$ then gives the estimate. On the root one has
$$
 r(PY_w P)=\mathbf1_{\sum_{j\in w}v_j=a}\ r(P)+O((t+1)^2\eta),
$$
where the sum counts occurrences. Move $P$ through the factors to replace each by its initial entry, at cost at most quadratic in expression length, then use the counter test.

For every word $w$ we also have
$$
 r(BY_w)\le x\,r(Y_w)+O((t+1)\eta), \tag{2}
$$
with a matching lower estimate for two-sided input. Indeed each endpoint generator $g$ commutes with $Y_w$ up to rank $O((t+1)\eta)$, so the component of $g$ taking the image of $Y_w$ outside itself has this rank bound. In an adapted basis zero out those components and restrict to the image. All endpoint equations and sign squares hold there within the same order of rank error by telescoping. Repair each restricted generator to a sign by keeping it on the invariant kernel of its square defect and extending by identity on a complement. The rank of the repaired readout differs from $r(BY_w)$ by $O((t+1)\eta)$ since this latter rank measures the original action on the image. Applying the endpoint bound gives (2), including the trivial zero-dimensional case.

The estimates combine to give
$$
 r(Y_w)\le
 \mathbf1_{\sum_{j\in w}v_j=a}\,(1-b/c)D
 +\frac{x}{c}\sum_{j=1}^b r(Y_{wj})
 +O((t+1)^2\eta).
$$
Iterating from the empty word gives the required upper bound for $r(J)$, since the depth $m$ remainder is at most $D(b/c)^m$ and $\sum_t(t+1)^2(b/c)^t<\infty$. The lower estimate follows in the same way for two-sided inputs.

## 4. Simultaneous models

Use a rooted tree of depth $m$ with one node per word, a node at depth $t$ carrying $c^{m-t}$ copies of a common space. The children of a node are numbered by the step taken from it. Let $P$ select the root, $T_j$ all children numbered $j$. For each fixed $j$ identify $c$ duplicates of each child's copies with its parent's copies by coordinate matchings. This defines the $U_{j,l}$ on the respective $T_j$, with range events partitioning identity except for the last level. Each partial bijection extends to a permutation, a product of two involutions by reflecting its cycles, so these words have exactly the prescribed form with reversed partial inverses. The partitions for different $j$ need not be disjoint from one another.

The common space consists of an independent counter-test factor and $m+1$ tensor factors each carrying the same approximate endpoint model. Choose a basis in which its readout is coordinate. On depth $t$ use the endpoint generators on factor $t+1$ and let $W$ be the product of the coordinate readouts on the first $t$ factors, identity at the root. Thus each child has exactly the parent's $WB$ under the matching. This explains why the endpoint operators must remain outside the copied tuple. Their relations have unchanged relative errors, and the commutations are exact.

On each node use the accumulated counter powers on the test factor, with their inverse pairs. They are permutations and hence products of two involutions. The tuple updates are exact off the missing last level. Put $J=W$ on nodes returning the desired answer one, and zero elsewhere. For fixed $m$ the readout relation holds to arbitrarily small relative error by choosing the counter model sufficiently accurate. All reversed relations are satisfied to vanishing relative error too. Indeed the test and copy data use symmetric signs, and the endpoint factors enter the extra equations only through commutations and the coordinate readout. The proportion of the last level tends to zero. If the endpoint readout fraction is $x_m\to x$, then the total fraction of $J$ is
$$
 \frac{\sum_{t=0}^m N_t(x_m/c)^t}{\sum_{t=0}^m (b/c)^t}.
$$
Geometric domination gives (1). This proves the branching assertion.

## 5. Complete elliptic integrals

Use modulus $0<u<1$ and put $F_0(u)=2K(u)/\pi$. The standard [elliptic series](https://dlmf.nist.gov/19.5) gives
$$
 F_0(u)=\sum_{n\ge0}\binom{2n}{n}^{\!2}(u/4)^{2n}.
$$
Use the four steps $(\pm1,\pm1)$ with signs independent and target zero. The number of returns in $2n$ steps is the square of the central binomial coefficient and there are no odd returns. Alternatively add a third coordinate, appending either zero or one to each step, with target $(0,0,1)$. This marks exactly one step, multiplying the length-$t$ return count by $t$. Using $c=9$ in both cases proves that for any upper endpoint $x$, with $u=4x/9$, the numbers
$$
 \frac59 F_0(u),\qquad \frac19 u F_0'(u)
$$
are upper endpoints, where prime denotes the ordinary derivative.

For $0<u<4/9$ in $L$, take $x=9u/4$. Both outputs are controlled, so $F_0(u),F_0'(u)\in L$. For larger $u\in L$ below one use the [descending Landen identity](https://dlmf.nist.gov/19.8#ii)
$$
 v=\frac{1-\sqrt{1-u^2}}{1+\sqrt{1-u^2}},\qquad
 F_0(u)=(1+v)F_0(v).
$$
Here $0<v<u^2$, and $v$ and $dv/du$ belong to $L$. Iteration eventually reaches the smaller interval. Differentiating the identity and working back up gives $F_0(u),F_0'(u)\in L$ for the full interval.

For clarity let $E(u)$ denote the complete elliptic integral of the second kind. The [derivative relation](https://dlmf.nist.gov/19.4) gives
$$
 \frac{2E(u)}{\pi}=(1-u^2)\big(F_0(u)+uF_0'(u)\big).
$$
At $u_*=1/\sqrt2$ the complementary modulus is the same, so [Legendre's relation](https://dlmf.nist.gov/19.7#E1) gives
$$
 2K(u_*)E(u_*)-K(u_*)^2=\frac{\pi}{2}.
$$
Consequently $u_*F_0(u_*)F_0'(u_*)=2/\pi$, giving $\pi\in L$. Both complete integrals therefore belong to $L$ for every $u\in L\cap(0,1)$.

Finally $\sin\theta=\sqrt2\,s/\sqrt{1+s^2}$ in the defining integral for $K(u_*)$ gives
$$
 K(u_*)=\sqrt2\int_0^1\frac{ds}{\sqrt{1-s^4}}
 =\frac{\sqrt2}{4}\operatorname{Beta}(1/4,1/2)
 =\frac{\Gamma(1/4)^2}{4\sqrt\pi},
$$
by the beta integral and gamma reflection formula. Thus $\Gamma(1/4)\in L$.

For the other gamma value substitute $1+x=\sqrt3\,y^2$ and then $y=\tan\theta$. This gives
$$
 \int_{-1}^\infty \frac{dx}{\sqrt{1+x^3}}
 =\frac{2}{3^{1/4}}\int_0^\infty\frac{dy}{\sqrt{y^4-\sqrt3\,y^2+1}}
 =\frac{2}{3^{1/4}}K\left(\sqrt{\frac{2+\sqrt3}{4}}\right),
$$
since dividing the quartic by $(1+y^2)^2$ gives $1-(2+\sqrt3)\sin^2(2\theta)/4$. On the other hand splitting at zero and using the cube of the absolute value as variable gives
$$
 \frac{\operatorname{Beta}(1/3,1/2)+\operatorname{Beta}(1/3,1/6)}3
 =\frac{\Gamma(1/3)\Gamma(1/6)}{2\sqrt\pi}
 =\frac{\sqrt3\,\Gamma(1/3)^3}{2^{4/3}\pi}
$$
by [reflection and duplication](https://dlmf.nist.gov/5.5). Therefore $\Gamma(1/3)\in L$, proving the theorem.

## 6. One-sided consequences

For a fixed field, let $0<u<1$ be an arbitrary upper endpoint, without assuming two-sided control. Then any rational increasing affine rescaling into $(0,1)$ of either $F_0(u)$ or $F_0'(u)$ is again an upper endpoint. For $F_0$ this follows directly from the small-modulus construction and Landen's identity by the [implicit function lemma](Control.md), since the modulus update has strictly positive derivative. For the derivative at a small modulus we avoid dividing by an unknown input. Replace the marked walk by walks **starting after a prescribed first step** and targeting its negative displacement. To count the factor $t$ on a word of original length $t$, either the prescribed first step was marked or exactly one of the remaining $t-1$ steps is marked. For each of the four first-step choices use (1) on the eight steps with third coordinate appended, targeting the appropriate remaining displacement and respectively zero or one in the last coordinate. Summing these eight series evaluates
$$
 \frac19\sum_{t\ge1}t N_t (u/4)^{t-1}=\frac49 F_0'(u)
$$
where $N_t$ counts unmarked returns. The series use $x=9u/4$ for $u<4/9$, available by the implicit function lemma. All summands are positive. Hence rational increasing rescalings of the derivative are available by the same lemma.

To go back up, $dv/du=2u/(\sqrt{1-u^2}(1+\sqrt{1-u^2})^2)$ is positive and strictly increasing with positive derivative. The differentiated identity uses only sums and products of positive quantities with increasing dependence on each separate input. When needed, use a rational increasing affine rescaling into $(0,1)$ at each step and undo that change in the next implicit polynomial.

In particular $u=1/h_k(G)$ for a graph with $h_k(G)>1$ is an upper endpoint by [the reciprocal construction](Control.md). The result therefore supplies graph values $N-F_0(u)$ and $N'-F_0'(u)$ for suitable integers. Over the rationals each of these has the same Turing degree as the original value: the power series are computable on $(0,1)$ and strictly increasing there, with effective inversion by searching for pairs of rational arguments bracketing the requested value strictly and sufficiently closely. The theorem supplies explicit transcendental constants and a one-sided transformation, without claiming a noncomputable initial graph value.


# Undecidability of the existence of any nonconstant morphism

## A fixed smooth projective source, no marking and no dimension requirement

**Theorem.** Let $I\subseteq\mathbb N$ be any computably enumerable set. There are a smooth projective geometrically integral variety $X$ over $\mathbb Q$, an abelian variety $T/\mathbb Q$ with a rational point $P$ of infinite order, and a smooth projective family $Y\to T$ with geometrically integral fibres, with the following properties. For $n\ge0$ and $Y_n=Y_{[n]P}$,
$$
 n\in I
 \quad\Longleftrightarrow\quad
 \text{there is a nonconstant morphism } X\to Y_n
 \quad\Longleftrightarrow\quad
 \text{there is a closed immersion } X\hookrightarrow Y_n .
$$
The equivalences hold over every field of characteristic zero. **Every** nonconstant morphism in this question is a closed immersion. Both $X$ and every $Y_n$ have irregularity zero. The complex manifolds $Y_n(\mathbb C)$ are mutually diffeomorphic. If $0\in I$, all of them admit smooth embeddings of $X(\mathbb C)$.

Choose a computably enumerable complete $I$ containing zero. With only $n$ varying, existence of any nonconstant holomorphic map is then computably enumerable complete. No boundary values, action on cohomology, degree, dimension of the image or commutation with any group action is part of the input. In contrast, nonconstant rational maps always exist in this construction. One can compose a nonconstant rational function on $X$ with a line in a projective fibre of the covering variety of $Y_n$ and then the finite quotient.

The [preceding containment paper](https://github.com/Dugongue/MathProofs/blob/183b1e85cf441d042705dc08a61de19d8a14c574/ManinGanzProjectiveContainment/README.md) used a condition on image dimension. There were always morphisms with curve image. Here the elimination of all small images is the essential new step. We include the projective bundle argument to make explicit why equivariance cannot be evaded by choosing a different map of bases.

## 1. A simple abelian variety and a free finite action

We will choose a large dimension $g$ after fixing some ranks. We need a $g$-dimensional abelian variety $A/\mathbb Q$ with $\operatorname{End}(A_{\mathbb C})=\mathbb Z$ and $P\in T(\mathbb Q)$ of infinite order for $T=\widehat A=\operatorname{Pic}^0(A)$. Such $A$ is simple since a proper abelian subvariety would give a nontrivial rational idempotent by complete reducibility.

Here are details ensuring the ground field. Start with the Jacobian of $y^2=f(x)=x^{2g+1}-x-1$, $g\ge2$. Its geometric endomorphism ring is $\mathbb Z$ by [Zarhin, *Hyperelliptic jacobians without complex multiplication*](https://arxiv.org/abs/math/9909052), using the [symmetric Galois group](https://kconrad.math.uconn.edu/blurbs/gradnumthy/galoisselmerpoly.pdf). The points of integral abscissa give infinitely many distinct classes $[(x,y)-\infty]$ of degree of definition at most two. Only finitely many can be torsion. Indeed reduction at a good rational prime $p$ injects the prime-to-$p$ part of any such torsion group into the points over $\mathbb F_{p^2}$, since the residue degree is at most two. Two distinct good primes bound the order, and the torsion of bounded order is finite. Fix an integer $a$ giving a nontorsion class. Replacing the curve by $f(a)y^2=f(x)$ makes $(a,1)$ rational and preserves that class geometrically. Take the Jacobian of this twist and use its principal polarization to get $P$. No search for this point is required in the reduction with fixed data.

Choose a symmetric ample line bundle $L$ over $\mathbb Q$ on $A$, for instance by tensoring an ample bundle with its pullback under inversion. Write $\xi_v$ for the rigidified degree-zero bundle at $v\in T$, supplied by the Poincaré bundle. We use $[m]^*L\simeq L^{m^2}$ and $[m]^*\xi_v\simeq\xi_{[m]v}$, with translations preserving the latter class and changing $L$ only by a degree-zero class. See [Milne, *Abelian Varieties*](https://www.jmilne.org/math/CourseNotes/AV.pdf).

Let $H=A_5$ be the alternating group, $G=H\times C_2$, and $U$ the four-dimensional representation of $H$ on the sum-zero subspace of the permutation representation on five symbols. It has no one-dimensional quotient even over $\mathbb C$, since $H$ is perfect and the only invariant linear forms in the permutation representation are multiples of the coordinate sum. Moreover $H=[G,G]$ is characteristic.

For any $l\ge3$ there is a smooth geometrically connected projective $l$-fold $Z/\mathbb Q$ with free $G$-action such that $Z(\mathbb C)$ is simply connected, has Picard number one and has ample canonical bundle. Use a sufficiently large sum of regular representations. In its projective space every nonidentity fixed locus is a union of projective eigenspaces of codimension greater than $l$. Cut by general invariant hypersurfaces of sufficiently large degree divisible by $|G|$ to dimension $l$. The system is basepoint free by products over the group of linear forms and their powers. Bertini and dimension counting give smoothness and avoidance of all fixed loci, and the open choices contain rational points. Lefschetz gives connectedness, simple connectivity and $H^2(Z,\mathbb Z)=\mathbb Z$, while adjunction gives ampleness of $K_Z$. This is the [Godeaux–Serre construction, compare Lemma 6 here](https://msp.org/gt/2015/19-1/gt-v19-n1-p06-s.pdf). Put $S=Z/G$.

## 2. The arithmetic before quotienting

Choose homogeneous integral quadratics $Q_1,\ldots,Q_q$ in $x=(x_0,\ldots,x_{N-1})$, with one input index $u\ne0$, such that
$$
 I=\{ x_u : x\in\mathbb Z^N,\ x_0=1,\ Q_i(x)=0\text{ for all }i\}.
$$
Use [Davis–Putnam–Robinson–Matiyasevich](https://www-math.mit.edu/~poonen/papers/diophantine.pdf), enforce nonnegativity by four squares including on the input, introduce sum and product gates, and homogenize each gate with $x_0$. Thus the displayed set has no negative elements.

Put $b=q+3$, $a=b+5$ and $r=4(a+b+4)$. Choose $l=r+1$ and $g=l+1$ in §1. On $B=A^N$ with projections $p_i$ write $D=p_0^*L$. For the line bundle $J(Q)$ use the multiplicative extension of
$$
 x_i^2\longmapsto(p_i^*L)^2,\qquad
 x_i x_j\longmapsto(p_i+p_j)^*L\otimes(p_i^*L)^{-1}\otimes(p_j^*L)^{-1}\quad(i\ne j).
$$
For $f:A\to B$ of the form $z\mapsto(c_i+[x_i]z)_i$, the numerical class of $f^*J(Q)$ is $2Q(x)$ times that of $L$. If all $c_i=0$, there is an actual isomorphism with $L^{2Q(x)}$. This follows term by term from the formulas in §1.

Define rank $r$ bundles by
$$
\begin{aligned}
 V={}&\left(\mathcal O^{\oplus a}\oplus L^{\oplus b}
  \oplus\bigoplus_{\pm}(L\otimes\xi_{\pm P})
  \oplus(L^2)^{\oplus 2}\right)\otimes U,\\
 W_t={}&\left(\mathcal O^{\oplus a}\oplus D^{\oplus 3}
  \oplus\bigoplus_{i=1}^q(D\otimes J(Q_i))
  \oplus\bigoplus_{\pm}(D\otimes p_0^*\xi_{\pm P})
  \oplus\bigoplus_{\pm}(D^2\otimes p_u^*\xi_{\pm P}\otimes p_0^*\xi_{\mp t})\right)\otimes U.
\end{aligned} \tag{1}
$$
Here $t\in T$. Let $H$ act only on $U$. The involution acts by inversion on $A$ or $B$, fixing $t$, by the normalized symmetric structures on the symmetric summands and by exchanging the paired summands. In particular inversion exchanges the two copies of $L^2$ in $V$. More explicitly use rigidifications at the origins. The pullback of each line by inversion identifies uniquely with the indicated partner by an isomorphism preserving rigidifications, so the composite of the two exchanges is the identity. The normalized Poincaré bundle ensures the same construction in families.

Write $M=\mathbb P_A(V)$ and $N_t=\mathbb P_B(W_t)$ in the quotient convention. The $H$-action on $N_t$ has no fixed point, since each fibre of $W_t$ is a direct sum of copies of $U$. Define
$$
 X=(Z\times M)/G,\qquad Y_t=(Z\times N_t)/G
 \tag{2}
$$
using diagonal actions. These are free actions by the choice of $Z$, giving smooth projective varieties and a smooth projective family. Both sides have irregularity zero. Indeed pullback to the étale cover injects holomorphic one-forms into the invariants. The forms upstairs come from the abelian factors, on which inversion negates them.

## 3. Maps of positive fibre degree

We work over $\mathbb C$ until the descent at the end. Every map $F:M\to N_t$ induces a map $f:A\to B$ since abelian varieties contain no rational curves and the source bundle has a section. The base map has exactly the form above by rigidity and $\operatorname{End}(A)=\mathbb Z$. The fibre degree $d$ of $F$ is constant and nonnegative, with $d=0$ precisely for maps factoring through $A$.

For $d>0$, the induced map to $\mathbb P_A(f^*W_t)$ has pullback hyperplane bundle $\mathcal O_M(d)\otimes\pi^*R$ for a line bundle $R$ on $A$. Then
$$
 \{\text{line summands of }f^*W_t\}
 =\{R\otimes F_j^d: F_j\text{ a line summand of }V\}
 \tag{3}
$$
as multisets of line classes, using the displayed splittings and forgetting group actions.

Here are the details of this comparison in arbitrary base dimension. Measure degree by intersection against $c_1(L)^{g-1}$. Sort the two lists by degree. A coefficient of a degree-$d$ monomial in the output for a target line $J$ is a section of $R\otimes\prod F_j^{\nu_j}\otimes J^{-1}$. A nonzero section forces nonnegative degree and in degree zero forces triviality. On the first $k$ source coordinates at least $k$ output forms must survive, since fewer positive-degree homogeneous forms in $k$ variables have a projective common zero. Thus each sorted target degree is at most the corresponding sorted degree on the right of (3).

The sums agree. Restrict to a smooth complete intersection curve of sufficiently ample multiples of $L$. Pull back the relation $\eta^r=\eta^{r-1}c_1(f^*W_t)$ on the restricted target bundle with hyperplane class $\eta$, substituting $d\zeta+c_1(R)$ for $\eta$ with $\zeta$ the source hyperplane class. Integration gives $\deg f^*W_t=d\deg V+r\deg R$ after cancelling the common curve multiplier. So equality holds termwise in sorted degrees.

For a line $F_*$ occurring $k$ times with $j$ lower-degree entries, restrict to these $j+k$ coordinates. Exactly $j$ target lines have strictly lower corresponding degree. Among the others, survival requires monomials on the $k$ copies alone, with a coefficient of degree zero. Thus at least $k$ target lines equal $R\otimes F_*^d$. The distinct line classes in $V$ have distinct $d$th powers by the infinite order of $P$, proving (3).

The $4a$ trivial summands force $R$ trivial since there are fewer than $4a$ other slots. All zero-degree slots are now occupied. Normalize degrees by $\deg L$. The $12$ copies of $f^*D$ must be the class $L^d$, since the only other classes of positive degree are two classes of multiplicity four and one class of multiplicity eight. Therefore $x_0^2=d$. The two pullbacks with the twists $\pm P$ in coordinate zero are distinct from this class and each other. Their twists must be exactly $\{\xi_{dP},\xi_{-dP}\}$. Thus $|x_0|=d$, forcing $d=1$ and $x_0=\pm1$.

The degree-two slots from the last pair must be $L^2$. Cancelling $(f^*D)^2$ gives $[x_u]P=[x_0]t$. The remaining slots have degree one, giving $Q_i(x)=0$ for all $i$. At $t=[n]P$ we get $n=x_u/x_0\in I$ by normalization. Also $p_0 f$ is an automorphism and the fibre-degree-one map is an isomorphism onto the pulled-back bundle, so $F$ is a closed immersion.

Conversely if $n\in I$, choose slopes with $x_0=1$, $x_u=n$, and zero translations. Then $f^*W_{[n]P}\simeq V$ termwise, with matched copies of $U$. Choose rigidified line isomorphisms. They commute with inversion by uniqueness, including on the paired summands. This gives a $G$-equivariant closed immersion over $\mathbb Q$. Taking its product with the identity of $Z$ and descending gives a closed immersion $X\to Y_n$ since this can be checked after the étale base change $Z\to S$.

## 4. Why an arbitrary nonconstant map has positive fibre degree

The decisive issue is that a map of the quotients in (2) is under no obligation to respect any fibration. We prove that it does so automatically in the required sense.

**First observation.** Every map from $M$ to a projective variety of dimension less than $g$ is constant. Indeed the pullback of an ample line has the form $\mathcal O_M(k)\otimes\pi^*J$, where $k\ge0$ and $J$ is nef by restriction to a trivial quotient section. All summands of $V$ are nef, so $\zeta=c_1(\mathcal O_M(1))$ is nef, as seen by testing line quotients on curves. Moreover
$$
 \int_M\zeta^{r-1+g}>0 .
$$
By the projective bundle formula this is the integral of the complete homogeneous polynomial of degree $g$ in the Chern roots of $V$. All roots numerically are nonnegative multiples of $c_1(L)$ and some are positive. If $k>0$ the top self-intersection of the pullback is positive, impossible for the stated dimension. If $k=0$ the map factors through $A$. Any nonconstant map from $A$ has image of dimension $g$. Indeed the pullback of an ample class is nonzero and nef and hence ample on a simple abelian variety. Equivalently $\operatorname{NS}(A)_{\mathbb Q}$ has rank one by the injection via a polarization into $\operatorname{End}(A)_{\mathbb Q}$. This proves the observation.

**Second observation.** Every map $Z\to N_t$ is constant. Its projection to $B$ is constant by simple connectivity, using the lift to the vector space covering $B$. Its remaining image is in $\mathbb P^{r-1}$. The Picard number of $Z$ is one and $l>r-1$, so the pullback of a hyperplane under a nonconstant map would be ample with zero top self-intersection.

**Third observation.** Every nonconstant map $\alpha:S\to S$ is an automorphism lifting to an automorphism $\widetilde\alpha$ of $Z$ normalizing $G$. Indeed $\alpha$ composed with the cover lifts by simple connectivity. A nonconstant self-map of $Z$ is finite surjective by Picard number one. The ramification formula gives $K_Z=\widetilde\alpha^*K_Z+\mathcal R$ with $\mathcal R$ effective. Since $K_Z$ is ample and the numerical space is one-dimensional, the scaling of this ample class is at most one, while its $l$th power is the positive integral degree. The degree is therefore one. The resulting automorphism conjugates deck transformations to deck transformations, hence normalizes the finite group and descends as asserted.

Now let $\Psi:X\to Y_t$ be any morphism. Its projection to $S$ is constant on each fibre $M$ by the first observation and $l<g$. It therefore induces some $\alpha:S\to S$, as can also be seen by pulling back to $Z$ and evaluating at one point of $M$.

If $\alpha$ is constant then $\Psi$ takes values in a single fibre $N_t$. Its composite to $B$ is constant by irregularity zero of $X$. The remaining map to $\mathbb P^{r-1}$ is constant by the first two observations applied on $Z\times M$ separately. Thus $\Psi$ itself is constant.

Otherwise use the lift in the third observation. The pullback of $\Psi$ is of the form
$$
 (z,m)\longmapsto(\widetilde\alpha(z),F(m)).
$$
Indeed the second component is independent of $z$ by the second observation. The identity $F(\gamma m)=\varphi(\gamma)F(m)$ holds for $\varphi$ the automorphism of $G$ induced by conjugation. If $F$ factored through $A$, then $H$ would act trivially on its input there, so every point of its image would be fixed by $\varphi(H)=H$. This contradicts absence of $H$-fixed points on $N_t$. Thus $F$ has positive fibre degree. By §3 it is a closed immersion, and so is $\Psi$ by étale descent after identifying the bases by $\alpha$.

This proves necessity over $\mathbb C$. All holomorphic maps in the question are algebraic by projectivity. A morphism over another characteristic-zero field descends to a finitely generated subfield of that field, which embeds into $\mathbb C$. Constancy in the sense of zero-dimensional geometric image and the closed immersion property can both be checked after extending scalars. The explicit rational witnesses already give sufficiency. Finally the complex family is a proper smooth submersion over a connected base, so its fibres are diffeomorphic by Ehresmann's theorem. This completes the proof.

**Scope.** The fixed source and family depend on $I$, and all data are algebraic over $\mathbb Q$. For the decision lower bound one fixes them once for a complete set. Evaluating a fixed algebraic family at $[n]P$ is effective. The varieties are high dimensional. They have different dimensions, with difference $(N-1)g$. This theorem concerns everywhere-defined morphisms. It leaves equal-dimensional dominance and the general projective isomorphism problem open.

## 5. A single variety and two iterations

**Theorem.** We can choose the data so that every nonconstant endomorphism of either $X$ or $Y_n$ is an automorphism and there is no nonconstant morphism $Y_n\to X$. Yet for the single smooth projective variety $C_n=X\times Y_n$ each of the following is equivalent to $n\in I$ over every characteristic-zero field.

* There is a nonconstant endomorphism $e$ of $C_n$ such that $e^2$ is constant.
* There is an endomorphism $e$ of $C_n$ for which $e^2(C_n)$ has strictly smaller dimension than $e(C_n)$.
* There is an endomorphism $e$ of $C_n$ for which no endomorphism $b$ satisfies $ebe=e$.

Here products of maps denote composition. One can ask the first question of a single complex projective manifold without specifying a map or a product decomposition.

**Preparation.** Include a new variable $h$ among the coordinates, along with the equations $h^2=0$ and $h x_i=0$ for every other variable. This leaves the integer problem unchanged. Remove identically zero and duplicate quadratics before setting all dimensions. The mixed rows detect every direction in $B$, even though they impose no further restriction on solutions.

Choose $Z$ with a rational point. In §1 take the free orbit of a rational point in the ambient projective space and impose vanishing on the entire orbit. In sufficiently high degrees the full system separates first jets there by Serre vanishing. Average prescribed equivariant jets over the group. This allows arbitrary first derivatives at the chosen point while vanishing on the orbit, since its stabilizer is trivial. Away from the orbit the invariant system is basepoint free in sufficiently large multiples of $|G|$, by taking products of translates of forms vanishing on the chosen orbit and nonzero on the orbit to be separated. Such forms exist uniformly by products of hyperplanes. Thus Bertini works away from the orbit and independent derivatives ensure smoothness on it. This gives rational points on $X$ and $Y_n$ using rational points of the projective bundles over their origins.

**All four directions.** The proof in §4 works also with $N_t$ as the source bundle in place of $M$. For the first observation restrict a map to a projective variety of dimension less than $g$ along each quotient section of $N_t$, over the copy of $A$ in coordinate zero. Each restriction is constant by simplicity of $A$. If the pullback of an ample line is $\mathcal O(k)\otimes\pi^*J$, the trivial and $D$ sections show that $J$ and $L^k\otimes J$ both have degree zero there, so $k=0$. The resulting map from $B$ is constant by restricting to translates of each factor. The second observation works for either target bundle. The action of $H$ has no fixed point in either bundle. Consequently every nonconstant map between any of the two quotients lifts as in §4, with positive fibre degree $d$ on the bundle component.

The multiset argument (3) applies on either source, using any ample polarization. For $W_{[n]P}$ distinct line classes have distinct positive powers. To check this, measure each line by the degree on all slope maps $A\to B$ of vector $v$, normalized by the degree of $L$. The resulting polynomials are
$$
 0,\qquad v_0^2,\qquad v_0^2+2Q_i(v),\qquad 2v_0^2 .
$$
The gate polynomials are distinct from each other and from the other three by integrality and the removal of zero and duplicate rows. Within each group with twists, distinct twists differ by a nontorsion point, as seen on coordinate zero or coordinate $u$. This proves the assertion. In every comparison $R$ is trivial because more than half the slots on each side before twisting are trivial. The two sets of indices of these slots must overlap under any matching.

For a map with source bundle $N_{[n]P}$ let $K$ be the integral matrix of the linear part on the base. If $Kw=0$, the numerical polynomials of all pulled-back target lines are constant along $v+sw$ for varying integer $s$, since the slopes of the composites are constant. By the matching this holds also for each source polynomial. Subtracting the polynomial of $D$ and using the added rows, first $h^2$ forces $w_h=0$ and then each $h x_i$ forces $w_i=0$ by taking $v_h=1$. Thus $K$ has full column rank. This excludes every nonconstant map $Y_n\to X$.

For a self-map with positive fibre degree the matching is a permutation up to taking $d$th powers. Iterating the base map $f$ some positive number $j$ of times therefore gives
$$
 (f^j)^*J\simeq J^{d^j}
$$
for every listed line $J$. For $Y_n$ take $D$ and $D\otimes p_0^*\xi_P$. Dividing the identities and restricting to coordinate factors, the zeroth row of $K^j$ must be $d^j e_0^t$ since $P$ has infinite order. Comparing the numerical polynomial of $D$ then gives $d^{2j}=d^j$, so $d=1$. The added rows imply that $K^j$ preserves $h^2$ and each $h x_i$. In the polynomial ring the first identity fixes the linear form $h$ up to sign and the others fix all the other coordinates with that same sign. Hence $K^j=\pm I$. The base map is an automorphism, as is the bundle map of fibre degree one. This descends to an automorphism of $Y_n$. For $X$ the same comparison with $L,L\otimes\xi_P$ on the one base factor gives $d=1$ and a base automorphism, with the same conclusion.

**Conclusion.** When $n\notin I$, restricting to factor slices shows that every endomorphism of $C_n$ is a product of two endomorphisms. Each is constant or invertible. The image is unchanged by a second iteration and $ebe=e$ holds by choosing the inverse on invertible factors and the identity on constant factors. These conclusions over a characteristic-zero field follow by base change, with the splitting defined over that field by evaluating at rational points.

When $n\in I$, take a closed immersion $i:X\hookrightarrow Y_n$ and a rational point $x_*\in X$. Then
$$
 e(x,y)=(x_*,i(x))
$$
has positive-dimensional image and constant square. For any $b$, the first component of $b(x_*,i(x))$ is constant because all maps $Y_n\to X$ are constant. Hence $ebe$ is constant and cannot equal $e$. This proves all three equivalences.

**The entire parameter locus.** In fact among all complex parameters $t\in T(\mathbb C)$, the locus where $X\to Y_t$ admits a nonconstant map and the locus where $X\times Y_t$ admits a nonconstant endomorphism with constant square are both exactly
$$
 \{[n]P:n\in I\}.
$$
Indeed §3 forces $[x_0]t=[x_u]P$ with $x_0=\pm1$. The self-map and reverse-map arguments above work unchanged for arbitrary $t$, since the difference of the two last twists restricts on coordinate $u$ to $\xi_{2P}$. When $I$ is infinite these loci are countable and Zariski dense. By the [Mordell–Lang theorem, Theorem 3.1](https://math.unm.edu/~buium/Mazurmordelllang.pdf#page=7), the Zariski closure of any subset of the cyclic subgroup is a finite union of translates of abelian subvarieties. Simplicity of $T$ leaves only points and $T$ itself.

## 6. Fixed targets, equal dimensions and birational type

**Fixed target.** One can instead fix $Y_0$ and vary the source in a single smooth projective family. Replace the two $L^2$ slots of $V$ in (1) by the pair $L^2\otimes\xi_{\pm s}$ to obtain $X_s$. At $s=[n]P$ the distinct classes again have distinct positive powers, including when the two slots coincide. The proof through $d=1$ is unchanged. Matching the last pair now gives $x_u=\pm n$. Normalization by $x_0=\pm1$ and the nonnegativity constraint force $x_u/x_0=n$. Conversely the matching with zero translations is again equivariant for a witness with $x_u=n$. Thus the existence of any nonconstant morphism $X_{[n]P}\to Y_0$ realizes the same set, and all such morphisms are closed immersions.

**Equal dimensions.** In the original problem put $m=(N-1)g$ and replace the fixed source by $X\times\mathbb P^m$. Every map from $\mathbb P^m$ to $Y_n$ lifts over $\mathbb C$ to $Z\times N_{[n]P}$ by simple connectivity. Its $Z$ component is constant since $m>l$. The other component projects constantly to $B$ and is then constant since $m>r-1$. Hence every morphism from the enlarged source factors through $X$, by evaluation at a rational point of $\mathbb P^m$. This gives undecidability for nonconstant morphisms between varieties of equal dimension. All positive images have dimension exactly $\dim X$, strictly smaller than the common dimension. This argument does not give dominance.

**Birational type.** The $Y_n$ are mutually birational over $\mathbb Q$. Over the function field of $B$ each of the two varying lines in the last pair of (1) is one-dimensional. Choose a nonzero rational section of the first line and use inversion to supply the partner. This gives a rational frame exchanged by the involution, with the same $H$ representation after tensoring by $U$ for every parameter. The remaining summands are unchanged. These equivariant generic identifications induce birational maps after taking projective bundles, products with $Z$ and quotients. The same argument applies to the varying sources above and to $C_n$. Thus the single-variety question in §5 can be posed inside one birational class and one diffeomorphism type.

## 7. Every finite reduction can give the opposite impression

Choose a computably enumerable complete set $I$ containing every nonsquare and zero, with membership of $(j+1)^2$ encoding membership of $j$ in a complete set. Every residue class modulo any positive integer meets $I$, since gaps between consecutive squares tend to infinity.

There is a finite set of primes $\Sigma$ such that for **every** $n$ and every nonzero finite commutative $\mathbb Z[\Sigma^{-1}]$-algebra $R$, there is a closed immersion of the reductions $X_R\hookrightarrow (Y_n)_R$. Moreover $(C_n)_R$ admits an endomorphism with constant square which is nonconstant on every geometric fibre.

Here is the uniformity argument. Spread the fixed data of §§1–5, including the smooth projective models, abelian schemes, rigidifications, actions, free quotients and chosen points, over the localized integers, enlarging $\Sigma$ finitely. This uses only finite presentation and openness of the good conditions for the fixed proper families. Every integer multiplication and every slope map with zero translations is then defined over this base. For each positive witness the line identifications on $A$ used in §3 extend over the entire model without inverting any further primes. Indeed the rigidified ratio of the two lines is trivial on the generic fibre. The divisor of its normalized rational trivialization is vertical on the regular model, so is a sum of whole special fibres by geometric integrality and smoothness. It comes from the base, and restriction along the origin shows that the divisor is zero. All equivariance identities extend by density. The resulting bundle isomorphism over the graph gives the closed immersion over the base by the same étale descent.

Now $P$ has finite order in $T(R)$. Choose $m\in I$ congruent to $n$ modulo that order. The model fibres at $[m]P$ and $[n]P$ are identical over $R$. Apply the preceding integral construction at $m$ and then the formula for $e$ in §5. This works simultaneously on any finite list of such rings by taking their product.

If $n\notin I$, there is no compatible system even of morphisms $X\to Y_n$ modulo all $p^j$ with nonconstant special fibre at any single $p\notin\Sigma$. Nor can the endomorphisms with constant square above be chosen compatibly. Indeed the graphs have a fixed Hilbert polynomial determined by the special fibre. In the open graph locus of the corresponding relative Hilbert scheme, an affine neighborhood of the special point contains all infinitesimal points of a compatible system, producing a morphism over $\mathbb Z_p$ by completeness. See [Brion, §2](https://www-fourier.univ-grenoble-alpes.fr/~mbrion/autend_final.pdf). Nonconstancy persists on the generic fibre, since a constant generic map must agree with evaluation at our fixed section and that equality extends by density. Likewise the identity asserting that the square agrees with its value at the fixed section extends from all thickenings, by separatedness of the morphism scheme and $\bigcap_j p^j\mathbb Z_p=0$. This contradicts the characteristic-zero theorem over $\mathbb Q_p$.

Consequently every finite level admits witnesses, yet the existence of a compatible tower at even one good prime is computably enumerable complete on this sequence. The construction uses no conjectural arithmetic input.

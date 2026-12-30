# Uniform Diophantine constants on branched covers via valuation amplification

The point of this construction is to allow branch divisors of unbounded complexity, even when the source is of general type. Two ingredients are a recursive existential test forcing divisibility of geometric orders by **arbitrarily high powers of two**, and a descent of top exterior differentials using the conjugates of just one function. The latter works over any Campana-special base, including bases of unbounded dimension.

Fix integers $D,e\ge1$ and $q\ge0$. Use smooth projective geometrically integral models in characteristic zero. For an algebraically closed ground field of finite or countable transcendence degree over $\mathbb Q$ use complexification to test specialness. We work over countable algebraically closed fields below.

**Theorem 1.** There is one integer polynomial $P_{D,e,q}(X,\mathbf Y)$ defining the algebraic constants by
$$
    L\cap\overline{\mathbb Q}=\{x\in L: \exists \mathbf y\in L^N,\quad
                                      P_{D,e,q}(x,\mathbf y)=0\}
$$
on the following class of characteristic-zero fields $L$. The degree of the algebraic constants over $\mathbb Q$ is at most $e$. Every finite subset of $L$ must lie in a subfield admitting a field embedding into an ambient field of the following kind.

Take a finite extension $M/\overline{\mathbb Q}(S)$ of degree at most $D$ with $S$ Campana-special. Write $Y$ for a smooth projective model of $M$. Assume **either** of the following two conditions.

1. The excess irregularity $\dim\operatorname{Alb}(Y)-\dim\operatorname{Alb}(S)$ is at most $q$. More generally, at most $q$ distinct geometric elliptic isogeny classes occur in the connected kernel of $\operatorname{Alb}(Y)\to\operatorname{Alb}(S)$.
2. There is a finite morphism $Y\to S$ inducing this extension, and the Albanese morphism of $Y$ is surjective and equidimensional.

One can also use the towers in §5. The abelian varieties and varieties of Kodaira dimension zero in the special case are covered by taking $D=1$. Already for $S$ a line this result includes hyperelliptic curves of arbitrarily large genus with geometrically simple Jacobian of dimension at least two. An example in higher dimensions is a smooth cyclic cover of projective space of dimension at least two branched along a smooth hypersurface of arbitrarily high divisible degree, with covering degree at most $D$. Its irregularity is zero by the decomposition of the direct image of the structure sheaf into line bundles and the vanishing of their first cohomology.

We use [Jaswal and Ryan on Diophantine constants, §3](https://hexagonmath.org/pdf/2612.03500v1#page=7), including their arithmetic preprint input on rational witnesses. No Diophantine definition of $\mathbb Z$ in $\mathbb Q$ is needed here. The Albanese geometry builds on [the special-variety argument](../ComponentsAndArithmetic/Tower43.md). The covering degree bound is used together with one of the two Albanese hypotheses.

## 1. Raising the valuation modulus

Fix an elliptic curve $E/\mathbb Q$ of positive rank in a global minimal integral equation. For each $k\ge0$ we construct an existential predicate $T_k(t)$ on nonzero elements with the following properties.

* Every nonzero rational passes with rational witnesses.
* Suppose $v$ is a discrete valuation trivial on $\mathbb Q$ and every elliptic point used in the witnesses has abscissa a $v$-unit. Then $2^k$ divides $v(t)$, with the value group normalized to $\mathbb Z$.

Only the unit condition concerns the elliptic witnesses. Their number is finite for fixed $k$, and they all use the same curve.

Recall the predicate $\Phi(b)$ of the cited §3, used here only for $b\ne0$. Choose $\epsilon$ among $1,2,3,5,6,7,10,14$ and their products with $17$. Write
$$
       a=\epsilon b,\quad H=a(a-b^2).
$$
Require $r,\omega,H$ nonzero and allow arbitrary $z_1,z_2$ with
$$
       z_1^2=a(a-r)(a+r),\qquad
       z_2^2=a(a\omega^2-rH)(a\omega^2+rH).
$$
The rational witness input, [Jaswal–Ryan, *Hilbert's tenth problem over every number field*, Lemma 2.10(b)](https://doi.org/10.5281/zenodo.25309042) as stated in [the constants paper, p. 3](https://hexagonmath.org/pdf/2612.03500v1#page=3) and used in Proposition 3.3 there, gives $\Phi(b)$ for rational $0<b<1$ with square reduced denominator, $v_2(b)\ge4$, and $v_p(b)\ge3$ at the other primes dividing $3570$.

Let $T_0$ impose just nonvanishing. To impose $T_{k+1}(t)$, for **both** $w=t,t^{-1}$ independently take
$$
      B=\pm 3570^j w,\qquad 1\le j\le26,
      \qquad \eta=1/x(P),\quad
      u=\frac B{B+\eta^2},\quad b=\frac{2B}{(B+u^2)^2}
$$
with $P$ an affine point of $E$, requiring nonzero denominators. Impose $\Phi(b)$ and on its actual witnesses impose
$$
            T_k(r),\quad T_k(\omega),\quad (z_1=0\ \lor\ T_k(z_1)),\quad (z_2=0\ \lor\ T_k(z_2)).
$$
These are finite formulas by induction.

For rational $w\ne0$, choose $B>0$ with $|v_p(B)|\ge3$ at each prime dividing $3570$. Each of the five primes excludes at most five choices of $j$ since $3570$ is squarefree. At every finite prime with $v_p(B)>0$ choose $P$ sufficiently close to the identity so that $2v_p(\eta)>v_p(B)$. Also choose $P$ close to the identity in the real topology so that $0<b<1$, possible because the limiting value as $\eta\to0$ is $2B/(B+1)^2<1$. These simultaneous conditions hold for suitable multiples of a nontorsion rational point by recurrence in the finite product of the compact local groups. The multiples can be chosen away from the finitely many excluded points.

At positive orders of $B$ we have $v_p(u)=0$ and $v_p(b)=v_p(2)+v_p(B)$. At negative orders $v_p(b)=v_p(2)+v_p(B)-2v_p(B+u^2)$. If $v_p(B)$ is odd, then $v_p(B+\eta^2)\le v_p(B)$, so $v_p(u)\ge0$ and $v_p(b)=v_p(2)-v_p(B)$. To avoid cancellation at **even** negative orders at the five specified primes, require also $P$ close to the identity there. Then again $v_p(b)=v_p(2)-v_p(B)$. At every remaining finite prime with even order of $B$, the order of $b$ is even. Thus the rational witness input applies, and all the recursive tests pass by induction.

Now assume the geometric unit condition. For $v(t)\ne0$ use the choice with $v(B)=m=|v(t)|>0$. Then $v(u)=m$, $v(a)=v(b)=-m$ and $v(H)=-3m$. In at least one of the two pairs
$$
                     (a,r),\qquad (a\omega^2,rH)
$$
the orders differ, unless $2v(\omega)=-3m$ which already proves $2^{k+1}\mid m$ by induction. For a pair $(x,y)$ of unequal orders the corresponding square root $z_i$ is necessarily nonzero, and the square equation gives
$$
                    2v(z_i)=-m+2\min(v(x),v(y)).
$$
Here $\min(v(x),v(y))$ need not a priori be divisible by $2^k$. But the four possible right sides are
$$
       -3m,\quad -m+2v(r),\quad -3m+4v(\omega),\quad -7m+2v(r).
$$
The coefficients of $m$ are odd and the other terms as well as $2v(z_i)$ are divisible by $2^{k+1}$. This proves the two assertions of the predicate.

## 2. Descent from a finite cover

Here is the geometric estimate. Let $S$ be a smooth projective special variety over an algebraically closed field of characteristic zero as above. In particular if $\mathcal L$ is a line subsheaf of $\Omega_S^p$ for $p>0$ then $\kappa(\mathcal L)<p$, using [Campana's definition and criterion](https://arxiv.org/pdf/2109.07147#page=1).

Let $f$ be algebraic over $K=k(S)$ of degree $n\le D$. In this section $k$ denotes the algebraically closed ground field. Let $f_1,\ldots,f_n$ be its distinct conjugates. Set
$$
                   R=20(D+1)^2,\qquad G(T)=\prod_{j=1}^R(T-j).
$$
Suppose that for every prime divisor on $S$ and an extension of its order to the splitting field, normalized to restrict to the original order, one has
$$
              v(f_i-j)>0\quad\Longrightarrow\quad v(f_i-j)\ge2       \tag{1}
$$
for all $i,j$ in these ranges. This condition for one extension per divisor suffices, since all conjugates are included.

**Lemma.** Then $f$ is constant.

**Proof.** Suppose $f$ is nonconstant. The coefficient field of the monic polynomial $\prod_i(T-f_i)$ over $k$ has transcendence degree $p\ge1$, equal to that of $k(f_1,\ldots,f_n)$. The differentials of its coefficients span a $p$-plane in $\Omega^1_{K/k}$, whose base change to the splitting field is the span of the $df_i$ by separability. Saturate the top exterior line of this plane in $\Omega^p_S$, obtaining a line bundle $\mathcal L$ by reflexivity on the smooth variety.

Take all independent $p$-subsets $I$ of the differentials, in any internal order, and put
$$
        U=\prod_I\left(\bigwedge_{i\in I}df_i\right)^{\otimes 2}.
$$
Products here are taken inside tensor powers of a **single line**. Each index occurs in the same number $t\ge1$ of subsets by transitivity. If there are $b_0$ subsets then $U$ descends to a nonzero rational section of $\mathcal L^{\otimes 2b_0}$ by invariance. With the discriminant $\Delta=\prod_{i<j}(f_i-f_j)^2$, put
$$
          A=2tn+1,\qquad
          \Theta=\frac{\Delta^A U}{\prod_i G(f_i)^t}.
$$
We prove that $\Theta$ and its products by **every coefficient** of $\prod_i(T-f_i)$ are regular.

At a prime divisor use a regular differential basis given by a uniformizer and lifts of a separating transcendence basis of the residue field. Measure the order of differentials over the splitting field by the minimum order of their coefficients in this base basis. Then
$$
                       v(dg)\ge v(g)-1
$$
for any nonzero $g$. Indeed, at the corresponding divisor on the normal finite cover in the splitting field, smooth at that generic point, use the same residue parameters and a uniformizer $z$ upstairs. If the ramification index is $r$, the old parameter is a unit times $z^r$. Differentiating expresses $dz$ with coefficients of order at least $-(r-1)/r$ in the old basis, since the leading derivative has nonzero coefficient in residue characteristic zero. Writing $g$ as a unit times a power of $z$ proves the estimate. Saturation ensures that lower bounds computed using exterior coordinates give the same lower bounds on the line.

Put $c_i=\max(0,-v(f_i))$ and $c=\sum c_i$. A positive $v(G(f_i))=m$ occurs at a marked value, and $v(df_i)\ge m-1$ by subtracting that value. Its contribution from the differential and denominator is at least $t(2(m-1)-m)\ge0$ by (1). A pole contributes at least $t((R-2)c_i-2)$, and any remaining index at least $-2t$. Also $v(\Delta)\ge-2(n-1)c$, and every polynomial coefficient has valuation at least $-c$. Consequently if $c>0$ the required sections have valuation at least
$$
           \big(t(R-2)-2A(n-1)-1\big)c-2tn\ \ge\ 0,
$$
using $c\ge1/n$ by the ramification bound for the field generated by a single root and $R=20(D+1)^2$.

For $c=0$ a positive order of $\Delta$ is at least one, since $\Delta\in K$, and pays for the possible loss $2tn$. If the discriminant is a unit, the polynomial has regular coefficients and all roots are simple in the residue field. Implicit differentiation gives $v(df_i)\ge0$, with the stronger estimate above at the marked values. Thus all sections are regular in codimension one and therefore everywhere.

Their ratios generate a field of transcendence degree $p$, giving $\kappa(\mathcal L)\ge p$, a contradiction. This proves the lemma.

## 3. From the test on a cover to the descent lemma

Choose $q+2$ pairwise geometrically nonisogenous elliptic curves of positive rank over $\mathbb Q$, in minimal equations, as in [the earlier simultaneous tests](../ShortestListsAndSmoothPoints/Arithmetic42.md). Fix $k_0$ with $2^{k_0}\ge2D$. On an input $f$ accept the marked rational values separately. Otherwise impose $T_{k_0}(f-j)$ for each marked $j$ and each test curve independently.

All rationals pass. Suppose a transcendental element passes in $M$. For a prime divisor of $S$ normalize the extensions of its order to restrict to that order. If at any one of these valuations in $M$ all the elliptic witnesses for just one curve have unit abscissae, at that valuation each positive order of $f-j$ is at least $2^{k_0}/D\ge2$, by §1 and the ramification bound. The good curve may depend on the valuation. If this works at **every** extension in $M$ over the given divisor, it gives (1) for all conjugates of $f$, by extending valuations in a normal closure.

**Case 2 of Theorem 1.** Work on the given finite model. The witnesses give actual morphisms to their elliptic curves by Weil's extension theorem, factoring through the Albanese map up to translation. If there are nonconstant witnesses from two distinct test curves, their joint map from the Albanese variety is surjective with fibres of codimension two by nonisogeny. Equidimensionality and surjectivity of the Albanese map imply that the simultaneous inverse image on $Y$ of the finite bad abscissa sets has codimension at least two. Constant witnesses are automatically units. Thus no prime divisor on $Y$ can be bad for all test curves. The extensions over divisors of $S$ are divisorial on this finite model. Section 2 gives the contradiction.

**Case 1.** Here no finiteness of the morphism on smooth models is needed. Resolve its indeterminacy if required. The dominant map to $S$ induces a surjection on Albanese varieties. Indeed the image of the Albanese map of $S$ generates its Albanese variety up to translation. For at least two of our test curves, all maps from $Y$ factor, **after multiplication by a positive integer**, through $A=\operatorname{Alb}(S)$. In fact any homomorphism to either such test curve kills the connected kernel by the hypothesis, and a multiple kills the finite component group as well. The translations are absorbed into the maps from $A$.

We use exactly the following Albanese facts from [Campana's correction, Theorem 2.2](https://arxiv.org/pdf/2109.07147#page=1) and [Campana–Claudon, Theorem 2.4](https://arxiv.org/pdf/1410.2958#page=3). The Albanese map $\pi:S\to A$ is surjective with connected fibres, over each prime divisor of $A$ there is a multiplicity-one component dominating it, and the general fibre is special. We may pass to complex numbers here. Geometric integrality preserves the field degree of the cover and all identities.

At any divisor of $S$ dominating $A$ the witnesses on the two chosen test curves are units at every extension. Indeed for a nonconstant abscissa to be zero or infinite in reduction, its multiplied point would need to meet a fixed finite set, impossible at the generic point of $A$. Thus (1) holds on horizontal divisors.

Write $F(T)$ for the minimal polynomial of $f$ over the function field of $S$. If some coefficient is nonconstant on the geometric generic fibre of $\pi$, restrict to a smooth special general fibre. On that fibre $F$ still has its degree and nonzero discriminant, and some coefficient remains nonconstant. Condition (1) holds for its roots there. To justify this precisely, take the finite normalization of $S$ in a splitting field. On it each positive horizontal divisor of a root minus a mark has coefficient at least twice the ramification index over $S$. Equivalently, for each such divisor $B$ with downstairs divisor $D_B$, the coefficient in that zero divisor is at least twice the coefficient in the pullback of $D_B$. Restrict to a general fibre over $A$, avoiding vertical divisors and working in codimension one. The horizontal prime divisors upstairs and downstairs restrict to generically reduced divisors by characteristic zero, and distinct ones on the same space have no common divisorial part on this fibre. The upstairs general fibre is normal, possibly disconnected, by geometric normality of the generic fibre. Thus the coefficient comparisons persist. Every component upstairs is finite and dominant over the downstairs fibre and contains all the restricted roots in its function field. Applying §2 to each irreducible factor on the downstairs fibre forces all the roots constant, a contradiction.

Otherwise the coefficients belong to the function field of $A$ by connectedness and normality. At any prime divisor of $A$ at least one of the two chosen curves has all its nonconstant multiplied witnesses avoiding their finite forbidden sets at the generic point. Otherwise two translated homomorphisms to nonisogenous elliptic curves would send that divisor into a finite set of pairs, contradicting surjectivity of the pair and codimension two of its fibres. Choose a multiplicity-one prime divisor of $S$ dominating it. At all extensions to $M$ over that divisor the original abscissae on the good test curve are units. This gives (1) for the polynomial downstairs on $A$, since the order chosen on $S$ restricts without ramification and extensions to the splitting field simply permute the roots. The abelian variety $A$ is special, so §2 again gives a contradiction. For $A$ a point the coefficients are already constant. This concludes both cases.

## 4. One polynomial

For a field $L$ as in the theorem, all passing inputs are algebraic over $\mathbb Q$. Indeed the finite collection of witnesses can be included in the subfield used in the hypothesis and the identities preserved by embedding. To accept every algebraic constant, require the input to be a root of a monic degree-$e$ polynomial with coefficients passing the test. This works because minimal polynomials over $\mathbb Q$ can be padded by powers of the variable. All formulas use only existential quantifiers and integer coefficients after clearing the fixed denominators and replacing inequations by inverse variables. Disjunctions use products. For conjunctions use a prime $\ell>e$ and merge the equations $a=b=0$ into $a^\ell-2b^\ell=0$ as in Jaswal–Ryan, Proposition 3.4. This is valid by Eisenstein and the bound on the degree of the constants. The resulting single polynomial proves Theorem 1.

## 5. Arbitrarily long towers and covers with bad reduction

One may further enlarge the ambient fields $M$ of Theorem 1 by any finite number of the following steps, using the **same polynomial**. Starting with $F=M$, replace $F$ by $F(W)$ where $W/F$ is smooth projective geometrically integral and satisfies the following two conditions.

* Over an algebraic closure of $F$, the function field of $W$ is a cover of a special variety as in Theorem 1 with the same bound $D$, and $W$ admits **no** nonconstant geometric map to any of the fixed test elliptic curves.
* For every discrete valuation on $F$ trivial on $\overline{\mathbb Q}$, $W$ has odd index over the fraction field of the completed strict henselization of the valuation ring.

For instance the second condition holds if there is an odd-degree zero-cycle over $F$. It also holds when $\chi(W,\mathcal O_W)$ is odd by [Esnault, Levine and Wittenberg](https://arxiv.org/abs/1207.1883) in residue characteristic zero. Thus the steps may include curves of **unbounded even genus** admitting a geometric map of degree at most $D$ to a line and having simple geometric Jacobian of dimension at least two. Neither good reduction nor a uniform genus bound is required. In the first condition one can omit the two Albanese restrictions of Theorem 1 on the fibre, since absence of nonconstant maps to the test curves is enough in that argument.

To prove this, retain the stronger obstruction of §§2–3. Given a transcendental $f$ in the ambient field and arbitrary finite lists of elliptic points with defined nonzero abscissae, there is a discrete valuation trivial on $\overline{\mathbb Q}$ at which all abscissae for one test curve are units and some normalized order $v(f-j)>0$ is **not** divisible by $2^{k_0}$. Indeed otherwise the proof of §3 applies without change. This obstruction is sufficient for the test by §1. The stronger statement holds over the original countable algebraically closed ground field even where the proof used complexification. In that argument a failure of the obstruction over the original field already imposes (1) on horizontal divisors over the original field. On the normalization in the splitting field the divisor coefficients of the roots minus marks, and the ramification indices over the images of their prime components, are unchanged by algebraically closed extension. Likewise in the descending case one can check (1) over the original Albanese variety itself since the prime components of the finitely many functions in question are defined over the original algebraically closed field. This uses only divisorial valuations on the cover.

If $f$ is nonconstant on $W$, apply the geometric argument over $\overline F$ and contract the resulting prime divisor back to $W$. The constant extension is separable so orders are preserved. In this argument the abscissae are all constant on the geometric model and units, so only §2 and the ramification bound are needed. Otherwise $f\in F$ and all elliptic points come from $F$, by geometric integrality and the no-map condition. Apply induction on $F$ and lift the resulting valuation with odd ramification index. This preserves both the units and failure of divisibility by the given power of two.

For clarity, such a lift follows by the local argument of [§3 of the special-variety proof](../ComponentsAndArithmetic/Tower43.md). Over the fraction field of the completed strict henselization take a finite odd-degree extension $B$ with a $W$-point, possible by odd index. Its ramification index is odd by residue characteristic zero and algebraically closed residue field. In étale coordinates centered at this point of $W_B$, prescribe $\pi^m U_i$ with $\pi$ a uniformizer of $B$ and $U_i$ independent variables of Gauss value zero. In the completion of the Gauss field such a point lifts by Hensel for large $m$, by the local inverse theorem over a complete valued field. It is generic by algebraic independence of the coordinates. Restrict the valuation to $F(W)$. Its ramification index over the original valuation divides that of $B$, hence is odd, as asserted.

Two variants follow by retaining the same obstruction.

* The no-map requirement at a step may instead be replaced by the two Albanese alternatives of Theorem 1 on that geometric cover, if $W$ has smooth projective models with geometrically connected fibres over the relevant valuation rings and all maps to the constant test curves extend there. In the nonconstant case use §3 over $\overline F$. For a descending function use induction with the descended points only, filling unused slots with rational points with good abscissae. On lifting at the generic point of the smooth special fibre, ramification is one. Each nonconstant test map stays nonconstant there, by constancy and positivity of the intersection degree of the pullback of an ample divisor with a suitable power of a relative ample divisor. Consequently the additional abscissae are units. This includes smooth projective families over smooth projective models of $F$, by taking centres and applying Weil extension on the smooth total space.
* At no-map steps one may allow even local indices with a bounded cumulative loss. Fix $b_0\ge0$. For each such step assign $b_i\ge0$ so that the index at every indicated local field has $2$-adic order at most $b_i$, with $\sum_i b_i\le b_0$. Increase the recursion depth for the entire class from $k_0$ to $k_0+b_0$. Start with the obstruction modulo $2^{k_0}$. After each step increase the exponent of the obstructing modulus by $b_i$. When lifting a valuation take a closed point of degree of $2$-adic order at most $b_i$, possible by the definition of index. Its ramification index, and hence the index of the valuation lift, have $2$-adic order at most $b_i$. Thus a failing order remains failing for the new modulus. A new nonconstant geometric case already gives failure modulo $2^{k_0}$. This proves the claimed variant, including unrestricted parity of indices at a bounded number of curve steps admitting degree-$D$ maps to the line over the preceding fields, by pulling back a rational point of that line.

## 6. An algebraicity detector for tensor rank over these covers

All three conclusions of [the one-coefficient rank theorem](../ComponentsAndArithmetic/Constants43.md) hold for the fields of Theorem 1 and §5. In particular, fix in addition $d\ge3$ and a bound $B\ge1$. There is a rational pencil of concise absolutely irreducible degree-$d$ forms varying in one monomial coefficient, with ordinary polarization rank and weighted Waring rank both equal to
$$
               r+\mathbf 1_{\{a\text{ transcendental over }\mathbb Q\}}
$$
at input $a\in L$, even after any constant extension of degree at most $B$. Over every completion at a nontrivial absolute value the ranks are $r$, and the lower-rank list schemes have zero-cycles of degree one. The corresponding multiplication and fixed-rank smooth-list versions there use the same field class.

Indeed use Theorem 1 with constant bound $eB$. The only new issue in applying the cited rank theorem is the auxiliary curve removing obstructions at valuations trivial on the constants. Choose the Fermat curve $C$ there with geometric gonality greater than $2\max(eB,D)$ and genus at least two. No field in the ambient construction has a nonconstant point on this curve.

To see this, over an algebraically closed field, a point on $C$ over an extension of degree $n\le D$ of the function field of a special variety $S$ gives a rational map $S\dashrightarrow\operatorname{Sym}^n C$ by taking all conjugates with multiplicity. The Abel map on this symmetric power is injective on geometric points by gonality. Its image contains no translate of a positive-dimensional abelian subvariety. Otherwise adding opposite translates about the center gives infinitely many pairs of effective divisors with linearly equivalent sums of degree $2n$, impossible by gonality and the finiteness of the subdivisors of one fixed effective divisor. The composite map to $\operatorname{Pic}^n C$ factors through a translated homomorphism on the Albanese, since rational maps into abelian varieties extend on smooth varieties. That Albanese map is surjective by specialness. Consequently the composite is constant, hence so are the divisor and each point in it. This applies also to the geometric generic fibre of each step in §5, so points descend the tower by geometric integrality.

The constant extensions used in the assertion still admit the local embeddings because adjoining a finite extension of the algebraic constants is linearly disjoint from the regular function field over them, and the ambient field contains all the algebraic constants. Thus every point on $C$ over a tested field is algebraic of degree at most $eB$. As in the cited proof, remove the finitely many such closed points by Frey's argument, then add the alternative of a point on the remaining open. This preserves the test and supplies the required local witnesses by Hensel lifting at the rational point of the original Fermat curve. The constant alternatives of coprime prime degrees, the tensor and algebra transfers, and the smooth-list construction of the cited proof now apply unchanged.

# Uniform Diophantine constants through towers of unrestricted height and dimension

Fix integers $g\ge 0$ and $e\ge 1$. Work over $\overline{\mathbb Q}$ for the following geometric condition. Start with a point and take any finite tower of smooth projective surjections with geometrically connected fibres. Require each geometric generic fibre to be of one of the following kinds, independently at each step.

* A curve of genus at most $g$.
* A smooth projective variety with numerically trivial canonical class.
* A smooth projective rationally connected variety.

Allow a field $L$ of characteristic zero if its subfield $k$ algebraic over $\mathbb Q$ has degree at most $e$ and every finite subset of $L$ lies in a subfield admitting a field embedding into the function field at the top of some such tower. In particular this permits subfields of the function fields of varieties geometrically dominated by such towers, and directed unions with the indicated bound on constants.

**Theorem 1.** There is one polynomial $P_{g,e}\in\mathbb Z[X,\mathbf Y]$ such that for every allowed field
$$
               k=\{x\in L: \exists\mathbf y\in L^s,\ P_{g,e}(x,\mathbf y)=0\}.
$$
The same polynomial works in arbitrary dimension and at arbitrary tower height. For example it works on products of arbitrarily many genus-one torsors with unrestricted Jacobians and on arbitrary-dimensional abelian varieties. For $e=1$, assuming the Diophantine definition of $\mathbb Z$ in $\mathbb Q$ cited in §3, one fixed existential formula also defines $\mathbb Z$ throughout the class.

We use the preprint [Jaswal and Ryan, *The constant field is Diophantine in every finitely generated field of characteristic zero*](https://hexagonmath.org/pdf/2612.03500v1). They give uniformity for bounded genera of curve sections, and for subfields of rational function fields. Here those sectional genera may grow without bound. In particular no elliptic curve of positive rank can have only constant points over every field considered here. We will test the **same** input against several elliptic curves, requiring rigidity only along a common divisor. We will also use the new uniformity to prescribe existential spectra on products of torsors.

## 1. The arithmetic test

Set $m=\max(3,g+2)$ and $G(X)=\prod_{j=1}^{2m}(X-j)$. Choose $h=\max(2,g+1)$ pairwise geometrically nonisogenous elliptic curves $E_i/\mathbb Q$ of positive rank, in globally minimal integral equations. For instance take curves $y^2=x^3+a x+1$ with $a$ a positive odd integer, before minimalization. The double of $(0,1)$ has nonintegral abscissa $a^2/4$, giving infinite order by Nagell–Lutz. At each stage one can choose $a$ with $4a^3+27$ divisible by a prime greater than three of good reduction for the preceding curves, by Schur's theorem on prime divisors of nonconstant polynomial values applied to odd arguments. The new $j$-invariant is nonintegral there. Potential good reduction is invariant under geometric isogeny, so this suffices.

For $\xi$ require the test of Jaswal–Ryan §3 simultaneously for all $E_i$. In detail, put $D=3570G(\xi)\ne0$. For each $i$ choose an affine point $P_i$ on $E_i$ with nonzero abscissa and set
$$
     \eta_i=1/x(P_i),\qquad
     u_i=\frac{D}{D+\eta_i^2},\qquad
     c_i=\frac{2D}{(D+u_i^2)^2}.
$$
Require nonzero denominators and the existential predicate $\Phi(c_i)$ of their Lemma 3.1. We use precisely these two inputs.

1. By their Proposition 3.3 all rationals $\xi>2m+1$ with negative valuation at every prime dividing $3570$ pass, with rational witnesses.
2. By their Lemma 3.1, at a discrete valuation trivial on $\mathbb Q$ a pole of $c_i$ has even order. In particular, at **any** positive odd valuation $a$ of $D$, one must have $v(\eta_i)\ne0$ for **every** $i$. Indeed if $v(\eta_i)=0$ then $v(u_i)=a$ and $v(c_i)=-a$.

This last implication applies in any containing field, since all witnesses persist.

## 2. A geometric divisor lemma

On any tower top $X$ as above, take a nonconstant function $f$ and arbitrary rational maps $P_i:X\dashrightarrow E_i$ with generic values in the indicated charts. There is a prime divisor $B$ such that
$$
        \operatorname{ord}_B G(f)>0\text{ is odd},\qquad
        \operatorname{ord}_B(1/x(P_i))=0\ \text{for some }i.       \tag{1}
$$

All the $P_i$ extend to morphisms by Weil's extension theorem for maps from smooth varieties to abelian varieties. First consider one geometric generic fibre $V$ on which $f$ is nonconstant, over the algebraic closure of the function field of the base. In each argument here, embed this countable algebraically closed field into $\mathbb C$ when needed. Components and orders of divisors of the given rational functions are unchanged by such an extension of algebraically closed fields.

**Curve case.** If all zeros of $G(f)$ had even orders, each of the $2m$ marked values would contribute at least $\deg(f)/2$ to ramification. Riemann–Hurwitz would imply
$$
           (m-2)\deg(f)\le 2g(V)-2 .
$$
But $\deg(f)\ge2$ in this case and $m\ge g+2$. Moreover at most $g$ of the maps can be nonconstant, since each such map supplies a distinct elliptic isogeny factor of the Jacobian. A constant map has the required unit coordinate everywhere.

**The two other cases.** Suppose all zeros have even orders. Consider the rational symmetric differentials
$$
                \omega=\frac{(df)^{\otimes (m-1)}}{G(f)},\qquad f\omega .
$$
They are regular. At a zero of $f-j$ of order $a\ge2$, the order of the first is at least $(m-1)(a-1)-a\ge0$. At a pole of order $b\ge1$ the second has order at least
$$
               2mb-(m-1)(b+1)-b=mb-(m-1)\ge1 .
$$
No other divisors can give a pole. Extend across codimension two by local freeness on the smooth variety.

In the rationally connected case there are no nonzero such tensors, by restriction to very free rational curves through general points, whereas $\omega\ne0$ in characteristic zero. In the numerically trivial case, holomorphic tensors are parallel by the [Bochner principle, Theorem 8.2](https://arxiv.org/abs/1704.01408), here used only on smooth projective varieties. Parallelism of both tensors and the product rule force $df=0$ wherever $\omega$ is nonzero. Again this is impossible.

Thus an odd zero divisor exists. Rationally connected varieties have only constant maps to elliptic curves. In the numerically trivial case, if two of the maps are nonconstant, the product map to the two elliptic curves is a submersion. Indeed the two pulled-back invariant differentials are linearly independent as global forms. The homomorphism from the Albanese onto the product is surjective since the factors are nonisogenous and both projections are surjective, and the Albanese pullback identifies global one-forms. The two forms are parallel, hence independent in every cotangent space. Consequently the simultaneous inverse image of the two finite sets of zeros and poles of the abscissae has codimension two if nonempty. No prime divisor is contained in it. This proves (1) on $V$ in all cases.

**Induction up the tower.** Write $X\to Y$ for the last step. If $f$ is nonconstant on the geometric generic fibre, apply the fibre argument and take the closure on $X$ of the divisor over the generic point. More explicitly, contract from the geometric generic fibre to the generic fibre and then close up. Scalar extension to the algebraic closure is separable, so the orders of the given functions are preserved. If $f$ is constant there, then it belongs to the base field $\overline{\mathbb Q}(Y)$ by geometric integrality.

In this second case, any $P_i$ constant on the geometric generic fibre likewise descends to $Y$. Apply induction there with those maps, filling any unused slots by arbitrary constant maps with good abscissa over $\overline{\mathbb Q}$. The full pullback of the resulting prime divisor is generically reduced and irreducible by smoothness and geometric connectedness, so the order stays odd. A descended map with a unit abscissa retains that property. If the unit in the inductive conclusion came from a filled slot, use instead the corresponding actual $P_i$ on $X$. Its restriction to the generic fibre over the divisor remains nonconstant. Indeed the intersection degree of the pullback of an ample line bundle from $E_i$ with a relative ample class to the fibre dimension minus one is constant in a smooth projective family, and positive exactly for nonconstant maps to the curve. Thus this $P_i$ also gives a unit at the generic point of the divisor. This proves (1), starting with the vacuous case of a point.

## 3. The uniform polynomial

If $\xi\in L$ passes all tests, embed it together with all witnesses in a tower function field as in the hypothesis. A transcendental $\xi$ contradicts (1) by §1. Hence all passing elements belong to $k$.

The difference set of passing elements contains $\mathbb Q$. For $\beta\in\mathbb Q$, choose a rational number $s$ sufficiently large that both $s$ and $s+\beta$ exceed $2m+1$, with $v_p(s)<\min(0,v_p(\beta))$ at each prime dividing $3570$. Both pass simultaneously. As in Jaswal–Ryan Proposition 3.4, ask that the input be a root of a monic degree-$e$ polynomial with coefficients in the difference set. This is equivalent to membership in $k$, by padding minimal polynomials. It is an existential system with integer coefficients. For a prime $\ell>e$, $2$ cannot be an $\ell$th power in $L$ by Eisenstein. Thus $a^\ell-2b^\ell=0$ merges the two equations $a=b=0$. Disjunctions use products, and inequations use inverse variables. This gives the claimed polynomial. When $e=1$, relativize a fixed Diophantine definition of $\mathbb Z$ over $\mathbb Q$ to this uniformly defined field, as in [Jaswal–Ryan, Corollary 1.4](https://hexagonmath.org/pdf/2612.03500v1#page=4).

In particular the uniform arithmetic for genus one uses neither a real point nor a Mordell–Weil rank hypothesis. The direct real argument in [the constant-coefficient test](../WaringAndCurveArithmetic/Constants41.md) avoids the recent Diophantine-definition input in that setting.

## 4. Existential spectra on powers of a single geometric elliptic curve

Take the genus-one torsors $C_i/\mathbb Q$ of [the common Jacobian construction, §1](../WaringAndCurveArithmetic/Fields41.md). For finite $J\subset\mathbb N_{>0}$ put
$$
       K_J=\mathbb Q\left(\prod_{j\in J}C_j\right),\qquad K_\varnothing=\mathbb Q ,
$$
with the natural field inclusions from projections. For infinite $J$ take the union over finite subsets.

**Theorem 2.** Under the same integer-definition input, on this family, the predicates defined by existence of solutions to polynomial systems over $\mathbb Q$ are exactly
$$
           \exists I\in\mathcal W\qquad I\subseteq J                 \tag{2}
$$
for computably enumerable families $\mathcal W$ of finite sets, with no bound on their cardinalities. A fixed single polynomial with one integer parameter suffices for all the tests. The systems can simultaneously be soluble over **every** completion of **every** $K_J$ at a nontrivial absolute value. In particular, at each finite cardinality $n$ the test fields are function fields of varieties with one Albanese variety over $\mathbb Q$ and one geometric isomorphism type, that of the $n$th power of one elliptic curve.

Indeed write $d_i=\ell_i q_i$ as in the cited construction, with all these primes distinct and three modulo four and every $d_j$ a square modulo $\ell_i$ for $j\ne i$. Recall that $C_i$ is the smooth projective model of $\mathbb Q(E)(\sqrt{d_i x})$ with $E:y^2=x^3+x$. Thus $d_i$ is a sum of two squares there because $x$ is, by
$$
                x=\left(\frac{y}{1+x^2}\right)^2+
                   \left(\frac{xy}{1+x^2}\right)^2.
$$

For a finite set $I$ put $M_I=\prod_{i\in I}d_i$. Then
$$
                 M_I\text{ is a sum of two squares in }K_J
                     \quad\Longleftrightarrow\quad I\subseteq J .
$$
One direction is multiplicativity. For the other, assume $h\in I\setminus J$ and reduce to finite $J$ by finite presentation of a witness. The product has a rational point over $\mathbb Q_{\ell_h}$, by lifting the origin on each elliptic quotient, since $d_j$ is a square there. Its local points are Zariski dense by smoothness and geometric integrality, including the zero-dimensional case. Hence one may evaluate a putative identity away from its poles. But $M_I$ has valuation one at $\ell_h$, impossible for a sum of two squares there.

Now $K_J$ has constants $\mathbb Q$ by geometric integrality and satisfies Theorem 1 with $g=1$, $e=1$. Use the uniform integer definition and the integer Diophantine representation theorem to ask for a scalar in $\{M_I:I\in\mathcal W\}$ which is a sum of two squares. This is precisely (2). Conversely a witness to any fixed polynomial system lives over a finite subproduct, and finite subproducts admitting witnesses are computably enumerable by enumeration of rational functions and testing field identities in the explicit models. This proves exactness. A universal enumeration with a program number as input fixes the system. Introduce a new variable pinned to this integer by a single equation before merging, so that only one coefficient of the system varies.

For the local assertion first add two alternatives, independently of the program number. The first says that $2$ is a square or $-1$ is a sum of four squares. This fails in all $K_J$ by regularity and the existence of real points on every finite product. It succeeds in any extension of any completion of $\mathbb Q$, by the real square root or the four-square property of nonarchimedean local fields. The second asks for a point of $H\setminus H(\mathbb Q)$ where $H/\mathbb Q$ is a fixed smooth projective curve of genus at least two with a rational point. This is a finite-type open by Faltings. It has no $K_J$-point, since any rational map from a finite product to $H$ is constant. Indeed on every geometric generic one-factor slice this follows by Riemann–Hurwitz, hence the differential vanishes in all directions. The constants are rational. At any nontrivial completion trivial on $\mathbb Q$, the absolute value is nonarchimedean. An étale chart at the rational point gives infinitely many points over the completion by Hensel lifting along sufficiently small values of the coordinate. This works also for nondiscrete value groups. Thus at least one alternative holds at every indicated completion. Convert the alternatives to a finite system before merging, using sums of squares over the formally real $K_J$. The merging preserves the implication from local witnesses to local solubility even when the completion is not formally real.

**Rank and singularity consequence.** Fix a degree at least three and a pointed affine finite-type scheme $(Z,z)$ over $\mathbb Q$ with rational marked point. One rational pencil of concise absolutely irreducible forms, with a single varying monomial coefficient, realizes all tests (2) by attainment of its geometric minimum rank, simultaneously for ordinary polarization rank and weighted Waring rank. At every successful field and at every completion as above, a shortest weighted list has the prescribed completed local ring up to field extension and formal variables. Apply [the shortest-list construction, §5](../WaringAndCurveArithmetic/Waring41.md) to the affine total space of the uniform system. Its finite affine stratification with smooth fibres preserves existence over all fields, and taking the product with $Z$ inserts the required local geometry. Local witnesses guarantee nonempty geometric fibres at all integer inputs. For the alternatives of two consecutive costs, without prescribing the local geometry, apply [the symmetric rank transfer](../CurveTestsAndOptimalLists/Transfer40.md) to the original system.

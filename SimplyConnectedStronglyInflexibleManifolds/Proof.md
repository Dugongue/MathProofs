# Simply connected strongly inflexible manifolds

A closed connected oriented $n$-manifold $T$ is **strongly inflexible** if for each closed connected oriented $n$-manifold $M$ the set $D(M,T)$ of degrees of continuous maps is finite.

**Theorem.** The simply connected closed smooth manifolds with the Crowley–Löh model in dimension $64$ and those with the Arkowitz–Lupton model of dimension $208$ specified below are strongly inflexible. Both classes of manifolds are nonempty. In either dimension there is a finite functorial seminorm on real singular homology taking value one on a simply connected manifold's fundamental class.

The theorem contradicts [Costoya, Muñoz and Viruel, Conjecture 1.1 and the corresponding cases of Theorems 5.2 and 5.4](https://arxiv.org/pdf/2101.01961). We give independently checkable differential identities for both examples and identify a sign issue in their computation. It gives a negative answer to the finite version of Gromov's vanishing question as formulated in [Crowley and Löh, §7](https://loeh.app.uni-regensburg.de/preprints/funcseminorms.pdf).

**Update 2026-12-17.** This note is superseded by the paper "Simply connected strongly inflexible manifolds" (D. Ganz). The paper locates the error in Costoya–Muñoz–Viruel: a Leibniz sign in ∂(αβ) for α, β odd, made while checking hypothesis (3) of their Theorem 4.7. The false results are Theorem B, Theorems 5.2, 5.4, 6.4, Conjecture 1.1 and Corollaries 7.2, 7.4, 7.7; Theorem A, Theorem 4.7 and Propositions 7.1, 7.3, 7.5, 7.6 stand. Every simply connected manifold with rationally inflexible minimal model is strongly inflexible, and such manifolds exist in every even dimension ≥ 36 and every dimension ≥ 106.

The issue for the degree-set realization problem in [Ganz, §10.5](https://hexagonmath.org/pdf/2612.00860v1) is that a target can impose a uniform restriction even when its fundamental group is trivial. Here all possible pullbacks of its rational orientation class to any one finite complex form a finite set. The mechanism is differentiation of a polynomial family of maps on cochains.

## 1. Detecting finite sets of pullbacks

We use cohomological grading over $\mathbb Q$. Let $R$ be a Sullivan algebra freely generated as a graded-commutative algebra by finitely many homogeneous generators $v_1,\ldots,v_r$ of positive degrees. Their differentials involve earlier generators only.

Let $\Omega_R$ be the free graded $R$-module with basis $\dot v_i$ of degree $|v_i|$. Write $\partial:R\to\Omega_R$ for the **degree zero** derivation $v_i\mapsto\dot v_i$. In particular there is no sign in its product rule before reordering. Put $d\dot v_i=\partial(dv_i)$ and extend by the differential module rule. Then $d\partial=\partial d$ and $d^2=0$.

**Lemma.** Suppose $\nu\in R^n$ is a cocycle and $\partial\nu$ is exact in $\Omega_R$. Let $B$ be any commutative differential graded algebra whose cohomology is finite dimensional in degree $n$ and in each generator degree. As $f:R\to B$ ranges over all differential graded algebra maps, the classes $[f(\nu)]\in H^n(B)$ form a finite set.

**Proof.** First we reduce to maps whose generator images belong to fixed finite-dimensional vector spaces. Induct on the generators. Once the earlier images belong to such spaces, all possible values of $f(dv_i)$ lie in a finite-dimensional space $E_i$ by multilinearity. Choose a linear section of $d$ on $E_i\cap\operatorname{im}d$, and choose a fixed finite-dimensional space of cocycle representatives of $H^{|v_i|}(B)$. Up to adding a boundary, $f(v_i)$ is a sum of a value of the section and one of these representatives.

The boundary adjustment does not affect the induced cohomology map. Holding earlier images constant, replace $f(v_i)$ by $f(v_i)+d(tw)$ in $B[t,dt]$ to change it by $dw$ at the other endpoint. Extend this homotopy successively over later generators. For each later $v_j$ the prescribed image of $dv_j$ minus $d f(v_j)$ is closed and vanishes at $t=0$, hence has a primitive vanishing at $t=0$ by polynomial integration. Add that primitive to $f(v_j)$. The two endpoint maps agree on cohomology, again by integration. This completes the induction.

In coordinates on the resulting finite-dimensional spaces the equations $df(v_i)=f(dv_i)$ are finitely many polynomial equations. Indeed each side lies in a fixed finite-dimensional subspace of $B$. On their real solution set the coordinates of $[f(\nu)]$ are polynomial functions, using linear functionals on the span of the possible values to read off cohomology on cycles. Here we extend scalars to $\mathbb R$.

Along a differentiable path $f_t$ in this set, differentiation gives a degree-zero derivation relative to $f_t$. Equivalently there is a map of differential modules
$$
L_t : \Omega_R\longrightarrow B_{\mathbb R},\qquad
L_t(a\dot v_i)= f_t(a)\frac{d}{dt} f_t(v_i),
$$
where the module action on the right uses $f_t$. Compatibility with $d$ follows by differentiating the generator equations. Hence
$$
\frac{d}{dt} f_t(\nu)=L_t(\partial\nu)
$$
is exact. Thus all the cohomology coordinates are constant along the path. A real algebraic set has finitely many connected components, each connected by piecewise smooth semialgebraic paths. Consequently there are finitely many values even on this real set. Extension of scalars is injective on rational cohomology. This proves the lemma.

For a space $T$ choose a Sullivan model map $R\to A_{\rm PL}(T)$ into Sullivan's polynomial forms. Composing with pullback for $X\to T$ and applying the lemma to $B=A_{\rm PL}(X)$ proves finiteness for the class corresponding to $\nu$ whenever $X$ has finite Betti numbers in the indicated degrees. We use only the natural cohomology identification of polynomial forms with ordinary rational cohomology. In particular **no condition on the fundamental group of the source** is required.

## 2. Why the differential test works for Poincaré duality models

There is a general way to find the certificates of Section 3. Suppose $H^*(R)$ satisfies Poincaré duality in dimension $n$ with orientation represented by $\nu$. Then
$$
[\partial\nu]=0
\quad\Longleftrightarrow\quad
[\theta(\nu)]=0\quad\text{for every degree-zero derivation }
\theta:R\to R\text{ commuting with }d.
$$

Indeed evaluation by a derivation proves the forward implication. To prove the reverse choose a linear functional on $R^n$ killing boundaries and taking $\nu$ to one. It induces by multiplication the quasi-isomorphism of differential $R$-modules
$$
R\longrightarrow \operatorname{Hom}_{\mathbb Q}(R,\mathbb Q[-n])
$$
by Poincaré duality. Here $\mathbb Q[-n]$ is concentrated in degree $n$, and the map is the $R$-linear extension of the chosen functional as image of $1$. Applying $\operatorname{Hom}_R(\Omega_R,-)$ preserves this quasi-isomorphism, since the filtration by the first $i$ dotted generators has successive quotients shifted free modules with zero differential on the new basis element. By tensor–Hom adjunction, in degree-zero cohomology this gives
$$
H^0\operatorname{Hom}_R(\Omega_R,R)
\ \cong\ \operatorname{Hom}_{\mathbb Q}(H^n(\Omega_R),\mathbb Q).
$$
The left-hand cycles are just the derivations in the criterion. The pairing with $[\partial\nu]$ evaluates the chosen functional on $\theta(\nu)$. This proves the equivalence.

In particular, if the algebra has only finitely many real self-map degrees then the criterion holds. Exponentiating a real degree-zero derivation on each finite-dimensional graded piece gives a one-parameter family of differential algebra automorphisms. Finite degree image forces the action on top cohomology to have zero derivative. The explicit calculations below need no assumption on self-map degrees.

## 3. Two exact differential identities

In both examples use generators in the order $x,y,a,b,c,z$, with $x,y$ even and all others odd. Put
$$
dx=dy=0,\qquad da=x^3y,\quad db=x^2y^2,\quad dc=xy^3,\qquad
w=y^2ab-xyac+x^2bc.
$$
Thus $dw=0$. Use upper-case letters $X,Y,A,B,C,Z$ for the corresponding dotted generators. For either list of coefficients below put
$$
P=P_X X+P_Y Y+P_A A+P_B B+P_C C+P_Z Z .
$$

### Dimension 64

Take generator degrees $(2,4,9,11,13,35)$ and
$$
dz=y^2w+x^{18}+y^9,\qquad \nu=y^{16}.
$$
This is [Crowley and Löh, Example 8.1, Proposition 8.6 and Theorem 6.8](https://loeh.app.uni-regensburg.de/preprints/funcseminorms.pdf). They show that $\nu$ represents the nonzero top class and that the model occurs on a simply connected closed smooth manifold.

For the following $P$ of degree $63$ we have $dP=y^{15}Y$.
$$
\begin{aligned}
P_X&=36x^{14}y^{6}a-4yacz+10xbcz,\\
P_Y&=-19x^{15}y^{5}a+19y^{6}z-6yabz+2xacz,\\
P_A&=2x^{15}yab-2x^{16}ac+2y^{2}bz-2xycz,\\
P_B&=2x^{16}ab-2y^{7}bc-2y^{2}az+2xybz,\\
P_C&=2y^{7}ac-2xy^{6}bc,\\
P_Z&=-2y^{7}-\tfrac59y^{2}ab+\tfrac59xyac-\tfrac59x^{2}bc.
\end{aligned}
$$
Consequently $\partial\nu=d(16P)$.

### Dimension 208

Take generator degrees $(8,10,33,35,37,119)$ and
$$
dz=x^4w+x^{15}+y^{12},\qquad \nu=x^{26}.
$$
This is the Arkowitz–Lupton example as specified in [Costoya, Muñoz and Viruel, Definition 5.1](https://arxiv.org/pdf/2101.01961). See also [Crowley and Löh, Example 8.3, Proposition 8.6 and Theorem 6.8](https://loeh.app.uni-regensburg.de/preprints/funcseminorms.pdf) for the top class and manifold realization. We use the closed term $x^4w$, whose middle monomial is $-x^5yac$ as required by the grading.

For the following $P$ of degree $207$ we have $dP=x^{25}X$.
$$
\begin{aligned}
P_X&=-61x^{7}y^{11}a+61x^{10}z+4yacz-12xbcz,\\
P_Y&=48x^{8}y^{10}a+20yabz-8xacz,\\
P_A&=-4x^{12}yab+4x^{13}ac,\\
P_B&=-4x^{13}ab+4y^{10}bc-4xybz+4x^{2}cz,\\
P_C&=-4y^{10}ac+4xy^{9}bc+4xyaz-4x^{2}bz,\\
P_Z&=-4x^{11}-\tfrac53y^{2}ab+\tfrac53xyac-\tfrac53x^{2}bc.
\end{aligned}
$$
Consequently $\partial\nu=d(26P)$.

### Checking the identities

For clarity, the following coefficient rules suffice to verify both displays without manipulating any dotted products. Write $F=dz$ and let $F_x,F_y$ be its usual partial derivatives in the even variables. Let $F_a,F_b,F_c$ be the coefficients of $A,B,C$ in $\partial F$ with the dots moved to the right. Thus if $F=hw+$ polynomial in $x,y$, these three coefficients are respectively
$$
h(-y^2 b+xyc),\qquad h(y^2a-x^2c),\qquad h(-xya+x^2b).
$$
By the differential product rule the six rightmost-dot coefficients of $dP$ are
$$
\begin{aligned}
X : \ &dP_X+3x^2yP_A+2xy^2P_B+y^3P_C+P_Z F_x,\\
Y : \ &dP_Y+x^3 P_A+2x^2yP_B+3xy^2P_C+P_Z F_y,\\
A,B,C : \ &dP_A+P_ZF_a,\quad dP_B+P_ZF_b,\quad dP_C+P_ZF_c,\\
Z : \ &dP_Z .
\end{aligned}
$$
Substitution using the displayed $da,db,dc,dz$ gives respectively $(0,y^{15},0,0,0,0)$ and $(x^{25},0,0,0,0,0)$. In particular $P_Z$ is a linear combination of a pure power and $w$ in both calculations.

Applying Section 1 to the two top classes proves strong inflexibility. In fact all pullbacks of the rational top class to any fixed finite complex form a finite set.

## 4. Comparison with the earlier calculation

In [Costoya, Muñoz and Viruel, proof of Theorem 5.2, between (10) and (11)](https://arxiv.org/pdf/2101.01961), their $\alpha,\beta,\gamma$ are $xb-ya,xc-yb,w$ in our notation. The coefficient of $\dot x_1=X$ in $\dot\gamma=\partial w$ is
$$
2xbc-yac=-\beta b+\alpha c.
$$
This agrees with their formula (9). In the expansion of $x_1^{15}\dot\gamma$ after (10) the corresponding coefficient inside the parentheses is written $\beta b+\alpha c$. That expression equals $-yac$, because $cb=-bc$. Moving $\beta$ across the odd generator $b$ requires the minus sign. The same issue affects the $Y$ term. The subsequent comparison therefore cannot be made as written. The two exact identities above are independent of that argument.

## 5. Finite functorial seminorms

For either manifold $T$ take its real orientation class $\omega$ normalized to evaluate to one. On every space $X$ define
$$
p_X(\xi)=\sup_{f:X\to T}|\langle f^*\omega,\xi\rangle|,
\qquad \xi\in H_n(X;\mathbb R).
$$
This is finite. Indeed every singular homology class is the image of a class on a finite complex, by taking the simplicial subset with finitely many nondegenerate simplices generated by the simplices of a representing cycle in the singular simplicial set and using its realization. The finite pullback statement bounds the supremum there. Homogeneity and subadditivity follow from the formula and functoriality follows by composition. On $[T]$ the identity gives one and no self-map has degree of absolute value greater than one, since its iterates would contradict finiteness. Thus $p_T([T])=1$.


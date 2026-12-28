# Maximal planes, Frobenius orbits and cubic sections

Fix a prime $p$, put $k=\mathbb F_p$, $K=\mathbb F_{p^2}$, and let $n\ge3$, $q\ge n$, $m=n+q$. Take columns $x,u,w$ of lengths $n,n,q-n$ and write $z=(x,u,w)$. Let $y$ have length $m$. For any homogeneous form $P$ of degree $p+1$ over $k$, set
$$
 R_P(z)=P(x)+(x^{[p]})^t u,\qquad
 F_P(z,y)=R_P(z)+(z^{[p]})^ty-z^t y^{[p]},\qquad
 X_P=V(F_P)\subset\mathbf P^{2m-1}.
$$
The brackets indicate entrywise powers. Write $\mathcal F_r$ for the scheme of **vector rank** $r$ linear spaces on $X_P$, hence projective $(r-1)$-planes. Set $N_r(P)=|\mathcal F_r(k)|$.

**Results.** Assume $2m>p+1$ for the Fano assertion.

* The maximal scheme $\mathcal F_m$ is finite étale and splits over $\mathbb F_{p^{2p}}$. We describe it up to isomorphism and in the ordinary Grothendieck ring. Even its geometric cardinality varies at fixed format.
* One count $N_m$ with $q=4(n+1)^2$ determines every $N_r$ at every padding $q'\ge n$ for the same $P$. The geometric maximal count encodes an analogous restriction profile over $K$.
* Counting **all unmarked maximal planes** is $\#\mathsf P$-complete under deterministic polynomial-time Turing reductions for every fixed prime, over every fixed extension of $k$ and geometrically. This holds even with $q=n$ after adding unused variables to $P$. The same holds for the first varying rational rank, which is $3$ at $p=2$ and $2$ otherwise. In characteristic two the hard examples can be taken rational over $k$.
* Over $\mathbb F_2$ the variation in the number of ordered embeddings with prescribed ternary cubic section is determined by a single coefficient of that cubic. In particular, at fixed format, the changes in the numbers of twisted cubics and geometrically integral singular plane cubics are respectively $-336$ and $+336$ times the change in the number of contained planes.

The smoothness and motivic background are recalled below. For the pure case compare [Cheng, *q-bic hypersurfaces and their Fano schemes*](https://arxiv.org/abs/2307.06160). The nonpure summand will govern which projection subspaces survive.

## 1. What stays fixed

The $y$ derivatives force $z=0$ at a critical point, after which the $z$ derivatives force $y=0$. Hence $X_P$ is smooth, geometrically integral by projective intersection, and Fano under the displayed inequality by adjunction. It contains the plane $z=0$.

At fixed $p,n,q$ the $X_P$ have the same class in the modified Grothendieck ring and isomorphic Chow motives over $k$ with $\mathbb Z[1/p]$ coefficients, including multiplication, the hyperplane class and trace. Here we invoke [the projection and correspondence argument, Sections 1–3](../PlaneExtensionsMotivesAndArithmeticOfSmoothHypersurfaces/structure.md). To check the extra coordinates, on the finite set $\mathbf P^{m-1}(K)$ the relevant cover is $c^p-c=R_P(z)$ with the first nonzero coordinate of $z$ normalized to one. For $x\ne0$ with first such index $j$, pass from $P$ to $P'$ by replacing $u_j$ by $u_j+P(x)-P'(x)$ and leaving $c$ fixed. For $x=0$ use the identity. This gives an isomorphism of the diagrams of finite étale schemes by Frobenius equivariance. The shifts leave $w$ unchanged. In particular all extension point counts agree.

Even the functors of points on finite commutative $k$-algebras are noncanonically isomorphic. Match the closed points degree by degree using the extension counts and Möbius inversion. The completed local rings at matched points are isomorphic over $k$ by smoothness, since both are power series rings of the same dimension over isomorphic finite residue fields. On a finite local test algebra every point factors through an infinitesimal neighborhood of its closed image. The chosen completion isomorphisms thus work naturally on these tests. Decomposition into local factors extends the comparison to all finite tests.

In characteristic two suppose every monomial of $P$ involves both colors in a red-blue coloring of the variables. Give $u_i$ the opposite color to $x_i$, color $w$ arbitrarily, and color $y$ oppositely to $z$. The two coordinate planes are complementary and contained. The two mixed bidegrees are both nonzero because of the $z,y$ terms. On a general line joining points of the planes the third intersection point is rational in the endpoints, and the endpoints are recovered by projection. This proves rationality.

## 2. The full finite étale scheme in the ordinary Grothendieck ring

First, for a smooth degree-$d$ hypersurface in $\mathbf P^{2m-1}$ with $d\ge3$, the rank is at most $m$. Indeed the $2m-r$ normal derivatives on a rank-$r$ space have no common projective zero by smoothness. Their positive degree implies $2m-r\ge r$. At equality these $m$ polynomials form a homogeneous system of parameters in a polynomial ring in $m$ variables over the algebraic closure, hence a regular sequence. The tangent space of the Fano scheme is their space of linear syzygies, by deforming the plane as a graph over the dual numbers. The Koszul resolution gives no such syzygies since $d-1\ge2$. This proves finiteness and étaleness by the vanishing of all geometric tangent spaces and projectivity. In the present family rank $m$ occurs.

Call a homogeneous form of degree $p+1$ **pure** if it is in the span of $t_i^p t_j$ in any linear coordinates. This condition is stable under linear substitutions. In particular it is a polynomial condition, independent of the size of the field on which one evaluates.

For each $0\le s\le m$ take the $s$-spaces $U\subset K^m$ with $R_P|_U$ pure. Choose the reduced echelon basis $z_i$ of $U$ so that Frobenius respects the choice. Write
$$
 R_P\left(\sum_i t_i z_i\right)=\sum_{i,j} b_{ij}t_i^p t_j.
$$
Over each $U$ put the finite set of matrices $C=(c_{ij})$ over $\bar k$ satisfying
$$
 c_{ij}-c_{ji}^p=-b_{ij}. \tag{1}
$$
The disjoint union with coordinatewise Frobenius is precisely the set of geometric points of $\mathcal F_m$ with the $p$-power Frobenius action.

Indeed let a maximal plane project to $U$ in $z$-space and have vertical kernel $A$ in $y$-space, initially over $\bar k$. Vanishing of the mixed terms in the projected and vertical variables requires
$$
 A\perp U^{[p]},\qquad A^{[p]}\perp U.
$$
Complementary dimensions force $A=(U^{[p]})^\perp$ and $U^{[p^2]}=U$. Thus $U$ descends to $K$. The lifts $y_j$ of the $z_j$ modulo $A$ are specified freely by $c_{ij}=(z_i^{[p]})^t y_j$. Since $z_i^{[p^2]}=z_i$, the residual equations are exactly purity and (1). Conversely these conditions suffice, proving the equivariant bijection.

There are $p$ choices per diagonal and $p^2$ per unordered off-diagonal pair, by separable additive equations. In fact
$$
 c_{ij}^{p^2}-c_{ij}=b_{ij}+b_{ji}^p.
$$
The right side is in $K$, so the $p^2$-power map translates the labels by constants of additive order dividing $p$. This proves the splitting bound. If $D_e$ counts the fixed labels, including their subspaces, under the $e$th Frobenius power, the **ordinary** class is
$$
 [\mathcal F_m]=\sum_{d\mid 2p}\frac1d
       \left(\sum_{e\mid d}\mu(d/e)D_e\right)
         [\operatorname{Spec}\mathbb F_{p^d}]. \tag{2}
$$
This is the orbit decomposition itself. Conversely all these coefficients are recovered from the ordinary class by extension point measures. No localization or identification of universally homeomorphic varieties is needed here.

## 3. Two subspace profiles and their recovery

For $L=k,K$ let $I_t(L)$ count $t$-subspaces of $L^n$ on which $P$ restricts to a pure form. Write $\,\genfrac{[}{]}{0pt}{}{a}{b}_Q$ for Gaussian binomial coefficients at $Q$, with value zero for impossible dimensions.

**Geometric count.** From (1) each eligible $U$ of dimension $s$ contributes $p^{s^2}$. Project $U$ to a $t$-space in the $x$-column with kernel of dimension $c=s-t$. Purity is exactly purity on the projected space, since the pairing term is pure and a linear section of the projection exists. Each eligible projection gives $\,\genfrac{[}{]}{0pt}{}{q}{c}_{p^2}p^{2t(q-c)}$ choices of kernel and lifts. Thus
$$
 |\mathcal F_m(\bar k)|
 =\prod_{i=1}^{q}(1+p^{2i-1})\,
       \sum_{t=0}^n I_t(K)\,p^{t^2}(p^{2q})^t. \tag{3}
$$
Indeed $(t+c)^2+2t(q-c)=t^2+2tq+c^2$, and the sum over $c$ is the finite binomial product at base $p^2$.

**Rational counts.** Let $J_s$ count $s$-spaces $U\subset k^m$ on which $R_P$ vanishes as a function on the rational vectors. Then
$$
 N_r(P)=\sum_{s=0}^r J_s \genfrac{[}{]}{0pt}{}{m-s}{r-s}_p
           p^{s(m-r)+s(s+1)/2}, \tag{4}
$$
$$
 J_s=\sum_{\substack{t+c=s\\0\le t\le n\\0\le c\le q-t}}
        I_t(k)\genfrac{[}{]}{0pt}{}{q-t}{c}_p\,
             p^{t(q-t-c)+\binom t2}. \tag{5}
$$
For (4) fix the projected space $U$ and choose the vertical $(r-s)$-space $A\subset U^\perp$. The matrix of pairings $C$ between the basis of $U$ and its lifts modulo $A$ is arbitrary, with $p^{s(m-r)}$ lifts per matrix. To cancel $R_P|_U$ requires its expression as a linear combination of $t_i^p t_j-t_j^p t_i$. This is precisely vanishing on rational vectors. In fact, reducing by $t_i^p=t_i$, the nonpure monomials keep their distinct exponents and degree $p+1$, whereas the pure terms reduce to $t_i t_j$, with $t_i^2$ reducing further to $t_i$ at $p=2$. The reduced monomials are linearly independent functions by univariate interpolation in successive variables. For an admissible restriction the solutions for $C$ are a translate of the symmetric matrices. This proves (4).

For (5) project $U$ to a $t$-space $T$ in $x$. Its vertical kernel $B$ of dimension $c$ in the $(u,w)$ coordinates must annihilate $T$ under the pairing $x^tu$, giving the Gaussian factor. A lift $T\to k^q/B$ determines an arbitrary bilinear form on $T$, with $p^{t(q-c-t)}$ lifts per form. Its diagonal function must be $-P|_T$. The same reduced monomial argument says this is possible precisely when $P|_T$ is pure. The kernel of taking the diagonal function consists of alternating forms, also in characteristic two. This proves (5).

At $r=m$ the exponent in (4) and (5) simplifies to $tq+\binom{c+1}2$, giving
$$
 N_m(P)=\sum_{t=0}^n I_t(k)\,p^{tq}\prod_{i=1}^{q-t}(1+p^i). \tag{6}
$$
Both finite binomial products used here follow by expanding $\prod_{i=0}^{a-1}(1+vQ^i)$, whose degree-$c$ coefficient is $\,\genfrac{[}{]}{0pt}{}{a}{c}_Q Q^{\binom c2}$ by induction.

**Strict variation.** Let $r_0=3$ for $p=2$ and $r_0=2$ otherwise. Every form in fewer than $r_0$ variables is pure. The first nonpure examples are $x_1x_2x_3$ in characteristic two and $x_1^2 x_2^{p-1}$ for odd $p$. Compare these with $P=0$. Each $I_t$ is weakly smaller and $I_{r_0}$ is strictly smaller, over both fields. By (4)–(6) every $N_r$ for $r\ge r_0$ drops strictly, and (3) drops strictly too. The same argument works comparing any nonpure form to zero at ranks $r\ge n$, by the $t=n$ term. Consequently even on this family the assignment of the ordinary class of the maximal plane scheme cannot factor through the ambient modified class, the Chow algebra motive with the indicated data, or the finite-algebra point functor. The distinction persists over $\bar k$ by compactly supported Euler characteristics of the finite sets. This argument leaves open equality of the ambient **ordinary** classes.

**Recovery from one padded count.** Take $q=4(n+1)^2$. In (3), after division by the product, the base-$p^{2q}$ digits are exactly $p^{t^2}I_t(K)$, since $I_t(K)\le p^{2n^2}$. In (6) divide by $\prod_{i=1}^{q-n}(1+p^i)$ and multiply by $p^{\binom n2}$. The result is the value at $Y=p^q$ of
$$
 p^{\binom n2}\sum_{t=0}^n I_t(k)Y^t
                    \prod_{j=t}^{n-1}(1+Yp^{-j}). \tag{7}
$$
Its coefficients are nonnegative integers, each at most $(n+1)p^{n^2}2^n p^{\binom n2}<p^q$. Thus their base-$Y$ digits are available without carries. The summands have distinct lowest degrees and a common nonzero diagonal factor, so triangular substitution recovers every $I_t(k)$. Formulas (4) and (5) then apply with any padding. All operations have polynomial bit cost in the explicit dimensions and the output counts. A single padded rational count thus suffices for the entire rational rank profile, and a single padded geometric count determines the $K$-purity profile.

## 4. Every extension degree and the ordinary class

There are just two further cases for (2). For the quadratic field one has
$$
 D_2=\sum_{t=0}^n I_t(K)\,p^{2tq}
             \prod_{i=1}^{q-t}(1+p^{2i-1}). \tag{8}
$$
Indeed (1) has solutions over $K$ precisely when $B=(b_{ij})$ is skew-Hermitian, by the translation formula following (1). Then all $p^{s^2}$ solutions lie over $K$. For a projection $T$ of dimension $t$ in $x$ it remains to impose skew-Hermitian symmetry on the pure restriction. The kernel of dimension $c$ in $(u,w)$ must annihilate $T^{[p]}$, since only the projected-to-kernel block can have nonzero entries in the pairing term. This gives $\,\genfrac{[}{]}{0pt}{}{q-t}{c}_{p^2}$ choices. For each kernel the lifts realize every $t$ by $t$ pairing matrix with $p^{2t(q-c-t)}$ lifts per matrix. Adding the fixed matrix of $P|_T$ preserves that uniformity. There are $p^{t^2}$ skew-Hermitian matrices, by the trace equation on the diagonal and a free choice per off-diagonal pair. Together with the solution factor $p^{(t+c)^2}$ the exponent is $2tq+c^2$. The binomial product gives (8).

For odd $p$ one also has
$$
 D_p=\prod_{i=1}^q(1+p^i)
          \sum_{t=0}^n I_t(k)\,p^{tq+\binom{t+1}2}. \tag{9}
$$
A fixed subspace for the $p$th power of Frobenius must descend to $k$ since it is already defined over $K$. For each such eligible subspace there are $p$ solutions per diagonal entry in $\mathbb F_{p^p}$, since the right hand side of the Artin–Schreier equation is in $k$ and has zero trace. There are also $p$ solutions per unordered pair. In fact $c_{ij}^{p^2}-c_{ij}=b_{ij}+b_{ji}$ is soluble with this multiplicity since the square of Frobenius generates the cyclic Galois group of order $p$, and the other entry is determined by (1). Equivalently, the difference map has a one-dimensional kernel and image the trace-zero subspace. Thus the factor is $p^{s(s+1)/2}$. Arbitrary kernels and lifts of the projection contribute $\,\genfrac{[}{]}{0pt}{}{q}{c}_p p^{t(q-c)}$, giving (9).

These formulas, (3) and (6) specify every extension count, since $D_e=D_{\gcd(e,2p)}$. They determine (2) solely from the two profiles. Conversely **the single ordinary maximal class at the stated padding determines both profiles** by (3) and (6). The same base expansion works with (9) in place of (6), or (8) in place of (3). For clarity, in (8) divide by $\prod_{i=1}^{q-n}(1+p^{2i-1})$, set $Y=p^{2q}$ and multiply by $p^{n^2}$. The polynomial becomes
$$
 p^{n^2}\sum_{t=0}^n I_t(K)Y^t
                     \prod_{j=t}^{n-1}(1+Y p^{-2j-1}).
$$
Its coefficients are integral by the sum of the first $n$ odd numbers and bounded by $(n+1)2^n p^{3n^2}<Y$. In (9) the coefficients after dividing out the product are bounded by $p^{n^2+\binom{n+1}2}<p^q$.

**Reduction to the original equal-column family.** One can even insist on $q'=n'$ in the single query. Take $h=4(n+1)^2$, $n'=n+h$, and extend $P$ by $h$ unused variables to $P'$. Its profile over $L$ of size $Q=p^\delta$ is
$$
 I_s'(L)=\sum_{t+c=s} I_t(L)\genfrac{[}{]}{0pt}{}{h}{c}_Q\, Q^{t(h-c)}
$$
by projection to the original variables, with $0\le c\le h$ and $0\le t\le n$. In (6), (8), (9) and (3) respectively, the coefficient of $I_s'(L)$ at $q'=n'$ is
$$
 p^{\delta s n'+f(s)}u_s,\qquad p\nmid u_s,
$$
where $(\delta,f(s))$ equals $(1,0),(2,0),(1,\binom{s+1}2),(2,s^2)$ respectively. Substitution gives a coefficient of $I_t(L)$ with exact valuation
$$
 v_t=\delta t(n'+h)+f(t).
$$
In fact the term $c=0$ has that valuation and all $c>0$ add at least $\delta c(n'-t)>0$. The gaps $v_{t+1}-v_t$ exceed $\delta n^2$. Subtract the contributions already recovered, divide by $p^{v_t}$, and invert the remaining known unit multiplier modulo $p^{\delta n^2+1}$. The residue is $I_t(L)$ itself by its size bound. This proves recovery with only the original four columns, for which the binary line varieties also share the Chow motive and modified class by [the line comparison, Section 5](../PlaneExtensionsMotivesAndArithmeticOfSmoothHypersurfaces/structure.md).

## 5. Counting complexity

Fix either $L=k$ or $L=K$ and set $Q=|L|$, $r=r_0$. We prove hardness of $I_r(L)$ even when the coefficients of $P$ belong to $k$. This will handle the two profiles separately. For a graph $G$ take
$$
 P_G=\sum_{e=vw} x_v x_w\prod_{i=1}^{p-1} z_{e,i}
$$
where the $z_{e,i}$ are fresh variables of the form, independent for every edge occurrence. In this display they are part of the $n$ input variables of $P$. Add unused variables to ensure $n\ge3$ and the Fano inequality. In the binary case use red vertex variables and blue edge variables.

Count assignments of $n$ linear forms on $L^r$ for which the substituted $P_G$ is pure. Rank-deficient assignments always work by minimality of $r$. Full rank assignments are ordered bases of the eligible subspaces. The count is therefore
$$
 Q^{nr}-\prod_{i=0}^{r-1}(Q^n-Q^i)+|\mathrm{GL}_r(L)| I_r(L). \tag{10}
$$
Let $H$ be the quotient of the space of degree-$(p+1)$ forms in $r$ variables over $L$ by the pure subspace. Use an additive character $\psi$ of $L$ which is nontrivial. The orthogonality identity for zero in $H$ shows that (10) times $|H|$ is
$$
 \sum_{\lambda\in H^*} Z_{W_\lambda}(G),\qquad
 W_\lambda(a,b)=\sum_{c_1,\ldots,c_{p-1}}
     \psi\big(\lambda(a b c_1\cdots c_{p-1})\big). \tag{11}
$$
Here $a,b,c_i$ range over linear forms on $L^r$, products denote their classes in $H$, and $Z_W$ sums over vertex assignments the product of the edge entries of $W$. Unused variables in (10) contribute an extra known factor $Q^r$ each on the right in (11), which we divide out.

Summing first over $c_{p-1}$ shows that each $W_\lambda$ is symmetric and nonnegative integral. For $\lambda\ne0$ its zero row and column are constant $Q^{r(p-1)}$ and some entry is strictly smaller, since products of linear forms span the quotient. Consequently the support is connected with a loop and a two-by-two minor is nonzero. The [Bulatov–Grohe dichotomy for nonnegative symmetric partition functions](https://www.sciencedirect.com/science/article/pii/S030439750500530X) gives $\#\mathsf P$-hardness of this fixed $Z_{W_\lambda}$.

To isolate one such summand, group the finitely many functionals into classes according to equality of their partition functions on graphs. Choose a target class $A$ with a nonzero functional. For every other class $B$ choose a fixed graph $G_B$ distinguishing the two functions $Z_A$ and $Z_B$. Multiply the term for each class $C$ in the sum by
$$
 \prod_{B\ne A}\big(Z_C(G_B)-Z_B(G_B)\big).
$$
Expanding implements the resulting sum by a constant number of queries on disjoint unions with the fixed graphs, since the partition functions are multiplicative. Only $A$ survives with known nonzero multiplier including its multiplicity. All choices are constants for the fixed field and rank. This proves hardness of (10) and $I_r(L)$.

For $L=k$ the first varying $N_r$ determines $I_r(k)$ by (4) and (5), since the lower terms are fixed and the diagonal is positive. For the maximal scheme, the recovery arguments give hardness for the point count over **every fixed finite extension of $k$**, and for the geometric count. Membership in $\#\mathsf P$ uses an explicit ambient dimension and the unique reduced echelon frame over the indicated fixed field, testing the restriction by coefficients. For the geometric count use the fixed splitting field. The conclusions hold with the input given as a form $P$ and explicit dimensions, or as a hypersurface in the displayed format. All hardness assertions use deterministic polynomial-time Turing reductions. They give no unconditional separation of complexity classes.

## 6. Binary ternary sections and the exact curve exchange

Take $p=2$ and write $\Delta$ for the difference between any two choices of $P$ at the same $n,q$. For each ternary cubic $C$ over $k$ let $E_C$ count the injective linear maps $\iota:k^3\to k^{2m}$ with $F_P\circ\iota=C$ as polynomials. We claim
$$
 \Delta E_C=168\,(-1)^{[t_1t_2t_3]C}\Delta N_3. \tag{12}
$$
In particular the variation for every specified section is known from the count of planes on the hypersurface.

To prove this, first count all maps, with coordinates in a space $T$ of linear forms of dimension at most three. Fourier-expand the polynomial identity using the functionals $\lambda$ on the space of cubics on those variables. The term for $C$ has the factor $(-1)^{\lambda(C)}$. For the other factor put
$$
 M(a,b)=\lambda(a^2 b),\qquad
 U=\operatorname{rad}(M-M^t),\qquad
 S=\operatorname{rad}(M|_{U\times U}).
$$
The last restriction is symmetric. Indeed summing all $y$ coordinates first forces the $z$ coordinates into $U$. Summing the $u$ coordinates then forces the $x$ coordinates into $S$. The $w$ coordinates give a free factor. Up to factors independent of $P$, the remaining sum is over $x\in S^n$ of $(-1)^{\lambda(P(x))}$. The trilinear form $\lambda(abc)$ on $S$ is alternating since $\lambda(a^2 b)=0$ there. A varying term requires $\dim S\ge3$. Thus $S=U=T$ has dimension three, $M=0$, and the only possible nonzero functional reads the coefficient of $t_1t_2t_3$. All other monomials have a squared factor. The count of maps killing any prescribed nonzero subspace of the source is independent of $P$, being either zero or a count on a smaller quotient. Inclusion-exclusion gives the same variation for injective maps. Taking $C=0$ fixes the common multiplier since $E_0=|\mathrm{GL}_3(k)|N_3=168 N_3$. This proves (12).

For a geometrically integral singular plane cubic the singular point is unique by Bézout with the joining line and hence rational. Fix this point as $[0:0:1]$. Its equation is
$$
 ZQ(X,Y)+G(X,Y)
$$
with $Q$ a nonzero quadratic, $G$ a cubic, and $\gcd(Q,G)=1$. These conditions suffice for geometric integrality by primitivity and linearity in $Z$. The sign in (12) is invariant under changes of frame because the quotient by pure forms is one-dimensional over $\mathbb F_2$. Here the sign is positive exactly when $Q$ is a square. There are three nonzero squares, each admitting eight coprime $G$. There are three products of distinct linear factors, each admitting four $G$ by two independent evaluation conditions. The single irreducible quadratic admits twelve $G$, since its multiples form a two-dimensional space. Thus across the seven possible singular points there are $168$ positive and $168$ negative equations, without a scalar ambiguity.

A plane not contained in $X_P$ contributes its unique plane section if this is geometrically integral and singular. By (12), summing over the $336$ equations and dividing by the frame count, the number of such planes is constant. The two tangent-cone types separately vary by $+168\Delta N_3$ and $-168\Delta N_3$. Every contained plane contributes all $336$ singular integral cubics. Each curve spans its plane, so if $B$ counts the geometrically integral singular plane cubics on $X_P$ we obtain
$$
                 \Delta B=336\Delta N_3. \tag{13}
$$

Finally, for the number $A$ of twisted cubics on $X_P$,
$$
                 \Delta A=-336\Delta N_3. \tag{14}
$$
Here are details of the constancy needed for (14), following [the binary morphism argument, Section 4](../UniversalIncidenceOnSmoothFanoHypersurfaces/matrix.md). For arbitrary tuples of binary forms of degree $d\le3$ use $T=\langle1,t,\ldots,t^d\rangle$ after dehomogenizing and take $\lambda$ on degree $3d$ binary forms. The preceding summation still applies with products now taken as binary forms. For $d<2$ an alternating trilinear form on $S$ vanishes. At $d=2$, variation would require $M=0$, forcing $\lambda=0$ since $2i+j$ covers all exponents through $3d$ for $0\le i,j\le d$.

At $d=3$ the condition $\dim S\ge3$ forces the alternating matrix $M-M^t$ to vanish by even rank. Hence $M$ is symmetric of rank at most one. Rank zero again forces $\lambda=0$. In rank one write $M=vv^t$. Overlaps in the entries $\lambda(t^{2i+j})$ yield
$$
 v_i v_2=v_{i+1}v_0,\qquad v_i v_3=v_{i+1}v_1 \qquad(0\le i\le2).
$$
If $v_0=1$ the first recurrence gives either the first coordinate vector or the all-ones vector. Reversal handles $v_3=1$. If both endpoints vanish the equations force $v_1=v_2=0$. Thus $\lambda$ is evaluation at $0,1$ or $\infty$ in homogeneous coordinates. Its residual trilinear form vanishes since $S$ consists of forms vanishing at that point. This proves constancy for all tuples. Removing the zero tuple and partitioning by the normalized homogeneous common factor proves constancy for base-point-free tuples by induction. One may normalize each homogeneous factor by its first nonzero coefficient.

For degree three the span of the coordinate forms of a base-point-free tuple has dimension two, three or four. Dimension two contributes a fixed number per contained line, with line count constant by (4)–(5). Dimension three gives the normalization of a geometrically integral singular plane cubic by degree and genus. Dimension four gives a twisted cubic. Conversely the normalizations are split genus-zero curves over the finite field, and each image in these last two cases contributes exactly $|\mathrm{PGL}_2(k)|=6$ tuples. Thus $A+B$ is constant and (13) gives (14). The result relates three unmarked incidence counts by exact affine identities on this family.

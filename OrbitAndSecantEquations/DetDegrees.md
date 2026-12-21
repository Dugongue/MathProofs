# Equations for the determinant orbit closure require degree exponential in the square of the matrix size

Work over $\mathbb C$. Let $X_d$ be the closure of the orbit of the determinant under $\mathrm{GL}_{d^2}$ acting on degree-$d$ forms in $d^2$ variables.

**Theorem.** For every sufficiently large $d$ there exists an affine line $F_\theta=F_0+\theta F_1$ defined over $\mathbb Q$ in this space such that
$$
              2^{\Omega(d^2)}\le |\{\theta:F_\theta\in X_d\}|<\infty .
$$
The line consists of homogeneous forms divisible by $w^{d-4}$, obtained by homogenizing polynomials of degree at most four in $2d+1$ variables, with unused variables appended. The direction can be taken to have bounded monomial support independent of $d$. At each point of intersection the form is an exact linear substitution in the determinant.

In particular every equation vanishing on $X_d$ and nonzero at **any** fixed outside point on this line has degree at least $2^{\Omega(d^2)}$. Every set-theoretic defining family, hence also any ideal generating set, must contain an equation of this degree or higher. Since the number of ambient coefficients is $\binom{d^2+d-1}{d}=\exp(O(d\log d))$, the bound is superpolynomial even in that number. The same lower bound holds for the equations needed to define the degree-at-most-four slice of border determinantal complexity at most $d$ in $2d+1$ variables.

The proof encodes subspace incidences by determinants, counts solutions by Schubert calculus, then tests the solutions with one pencil of hyperplanes. We first give the encoding, including its behavior under limits.

## 1. Subspaces encoded by a quartic

Take finitely many labels $i$ with vector spaces $L_i$ of dimension $m_i\ge1$. On some triples of distinct labels prescribe a trilinear form $T_{ijk}$ on $L_i,L_j,L_k$, at most one form per unordered triple. Write
$$
             d=1+3\sum_i m_i+h,\qquad h\ge0 .
$$
We construct a polynomial $f$ of degree at most four, affine linear in the data, with these properties.

* If $L_i=V_i\oplus W_i$ for every $i$, and every $T_{ijk}$ vanishes both on $V_i\times V_j\times V_k$ and on $W_i\times W_j\times W_k$, then $f$ is a size-$d$ determinant of affine linear forms.
* If $f$ is a coefficientwise limit of such determinants, then there are subspaces satisfying these vanishing conditions and
$$
                  \dim V_i+\dim W_i=m_i.
$$
We will not need complementarity in the second statement.

### Markers

Work with three-dimensional marker spaces having basis $e_0,e_1,e_2$. Give each label a distinct positive integer $\lambda_i$. Put
$$
 A=E_{01}+E_{12},\qquad B=E_{10}-E_{21},\qquad
 P_i=tA+s\lambda_i B,\qquad D_i=I+P_i.
$$
Here $t,s$ are two variables. Direct multiplication gives $P_i^3=0$, so $\det D_i=1$ and $D_i^{-1}=I-P_i+P_i^2$. Set
$$
 a_i=e_0/\lambda_i,\qquad b_i=e_2,\qquad c_i=e_1,\qquad
 \gamma_i=D_i^{-1}c_i=c_i-P_i c_i.
$$
Then $D_i^{-1}a_i=a_i-s\gamma_i$ and $D_i^{-1}b_i=b_i-t\gamma_i$.

For each prescribed triple choose a cyclic ordering. For each cyclic shift $(i,j,k)$ form marker tensors, writing juxtaposition in the prescribed slots,
$$
 U_i=(a_i b_j+b_i a_j)c_k-(a_i b_k+b_i a_k)c_j,\qquad
 H_i=D_j^{-1}D_k^{-1}U_i.
$$
The last expression means applying the two inverses in their own slots. Substitution gives
$$
 H_i=(a_i b_j+b_i a_j)\gamma_k-(a_i b_k+b_i a_k)\gamma_j .
$$
Thus the three $H_i$ sum to zero and have degree at most one in $t,s$. Choose one of them as $H_{ijk}$. Its value at $t=s=0$ is nonzero and it is a linear combination with constant coefficients of any two of the three.

### Polynomial and representation

Take variables $x_i$ valued in $L_i\otimes\mathbb C^3$, $y_i$ in $L_i^*\otimes\mathbb C^3$, $h$ extra pairs $u_\ell,v_\ell$, and $z,t,s$. Put
$$
 f=z-\sum_i x_i^{\mathsf T}(I_{m_i}\otimes D_i^{-1})y_i
       -\sum_{\ell=1}^h u_\ell v_\ell
       +\sum_{ijk} (T_{ijk}\otimes H_{ijk})(x_i,x_j,x_k).
$$
Marker tensors act by ordinary coordinate pairing, and the last sum takes one term per prescribed triple. There are $2d+1$ variables. Each entry of a prescribed form affects only a bounded number of coefficients.

For the first assertion use bases of $L_i$ adapted to the splits and dual bases on the $y$ sides. Each basis label now indexes a block of size three of color $V$ or $W$. Every nonzero trilinear entry involves both colors.

Stack column vectors $\alpha,\beta$ with block pair $(x,y)$ in color $V$ and $(y,x)$ in color $W$, using the corresponding three entries of the variables. Stack the extra pairs as $(u_\ell,v_\ell)$. Let $D$ have diagonal blocks $D_i$ in color $V$, $D_i^{\mathsf T}$ in color $W$, and identity on the extra coordinates. Use a matrix $C$ of linear forms supported only in color-$V$ rows and color-$W$ columns. Since $CD^{-1}C=0$ and $\det(D+C)=1$, we have
$$
 \det\begin{pmatrix} D+C&\beta\\ \alpha^{\mathsf T}&z\end{pmatrix}
     =z-\alpha^{\mathsf T}D^{-1}\beta+\alpha^{\mathsf T}D^{-1}CD^{-1}\beta .
$$
The first two terms already agree with the first three terms of $f$. For each nonzero trilinear entry, exactly two pairs among its three positions have different colors. Express $H_{ijk}$ using the two $H$'s whose untouched positions are opposite these pairs. For a pair $j,k$ of colors $V,W$ respectively and untouched position $i$, put into $C_{jk}$ the contraction of $U_i$ with the corresponding three $x$ variables at position $i$, ordered with $j$ in the row slot and $k$ in the column slot, times the required scalar. The resulting term has exactly the marker tensor $H_i$, since the two inverses acting on its coefficient slots are $D_j^{-1}$ and $D_k^{-1}$. This works in either ordering by arranging the slots as stated. These additions do not interact. This proves sufficiency.

### Limits of representations

Let size-$d$ affine determinants tend coefficientwise to $f$. At the origin $f=0$ with derivative $dz$. Restrict the approximants to the $z$ line and choose zeros tending to zero, possible by continuity of a simple root. Translate to these zeros and parametrize each tangent hyperplane by solving for $z$. The coordinate maps converge to the inclusion of $z=0$. Since each matrix at the chosen point eventually has corank one by smoothness, constant row and column operations put the matrix on its translated tangent in the form
$$
         \begin{pmatrix}I_{d-1}+M&b\\ a^{\mathsf T}&0\end{pmatrix}
$$
with homogeneous linear entries in $M,a,b$. The last entry vanishes by the tangent equation. Up to a common nonzero scalar the actual tangent quadratic and cubic are
$$
               -a^{\mathsf T}b,\qquad
          a^{\mathsf T}M b-\operatorname{tr}(M)a^{\mathsf T}b.
$$

The limiting quadratic has rank $2(d-1)$, so the entries of $a,b$ together are eventually linearly independent. Their common kernel is the quadratic radical and converges to the span of $t,s$. Both spaces $a=0$ and $b=0$ lie in the translated hypersurface, and on quotienting out the radical they are complementary. Differentiate the tangent cubic along two radical vectors tending to the $t,s$ directions. The resulting two quadratics descend to the quotient and are bilinear across the split. Consequently the two operators obtained by multiplying their polar matrices on the left by the inverse polar matrix of the tangent quadratic preserve both subspaces on the quotient. Identify all quotients using the complement $t=s=0$, possible by convergence.

In the limit, after negating both operators, the pair on the $y_i$ coordinates is $(A,\lambda_i B)$ with multiplicity $m_i$, on the $x_i$ coordinates it is the transposed pair with that same multiplicity, and it is zero on the extra coordinates. This follows immediately by differentiating the $x,y$ term of $f$, since the trilinear terms involving a marker variable have degree four. The algebra generated by the pair contains all matrix units on each of the separate three-dimensional types, acting identically in all copies of that type and by zero elsewhere. Indeed after reversing basis on the transposed type, the pairs have the form $(A,\mu B)$ with distinct nonzero $\mu=\pm\lambda_i$. The square $A^2$ supported across these types has image in the first coordinate on each type. The product $A\mu B$ acts on that coordinate by $\mu$, so interpolation applied on the left isolates a single type's $E_{02}$. Multiplying on both sides by powers of the second operator gives all matrix units of that type.

Pass to limits of the two subspaces in the Grassmannian. Both limits are invariant, so their projections to the $x_i$ coordinates are contained in the respective limits and have the forms $V_i\otimes\mathbb C^3,W_i\otimes\mathbb C^3$. This uses the individual type projections and all their matrix units. For every noncommutative polynomial in the two operators its trace on the whole quotient is the sum of traces on the two subspaces before taking limits. This identity passes to the limit by continuity in subspace charts. Apply it to the type projections on the $x$ side to obtain $3m_i=3\dim V_i+3\dim W_i$, even if the limits intersect.

The limiting subspaces in the complement lie on $f=0$ because the corresponding translated subspaces do. Set all coordinates to zero except three specified $x$ blocks. The sole trilinear term has a nonzero marker tensor at $t=s=0$, so evaluating on decomposable vectors proves each required vanishing. This finishes the encoding.

## 2. A finite incidence problem with many solutions

For $a\ge1$ let $U,U'$ each have dimension $n=7a$. Take twelve general bilinear forms on $U\times U'$. There are finitely many pairs
$$
                P\in\operatorname{Gr}(a,U),\qquad Q\in\operatorname{Gr}(a,U')
$$
on whose product all twelve vanish. Their number $N$ is at least $2^{\Omega(a^2)}$. Different pairs have different first coordinates.

Indeed on the product of Grassmannians with tautological bundles $S,S'$ we are taking sections of $(S^*\otimes (S')^*)^{\oplus 12}$. The bundle rank $12a^2$ equals the dimension. The sections in question generate every fiber, so the universal zero incidence over the Grassmannians is a vector bundle and is smooth of dimension equal to that of the parameter space. Generic smoothness in characteristic zero gives a finite reduced zero scheme, possibly empty at this stage. Its cardinality is the top Chern number
$$
              \int\prod_{i,j=1}^a(x_i+y_j)^{12},
$$
where $x_i,y_j$ are the Chern roots of $S^*,(S')^*$. If two solutions shared $P$, then all $a$-planes in the sum of their two different second coordinates would give solutions, contradicting finiteness.

This is the two-vertex, twelve-arrow instance of a quiver count, with the second subspace taken by annihilator. See [Derksen, Schofield and Weyman](https://arxiv.org/abs/math/0507393). We give the growth estimate directly. Use the dual Cauchy identity
$$
          \prod_{i,j}(x_i+y_j)=\sum_{\lambda\subseteq a^a}
                  s_\lambda(x)s_{(\lambda^c)'}(y),
$$
where complement in the square includes a half-turn, prime denotes transpose and $s$ denotes a Schur polynomial. We use the ordinary Schubert calculus of the Grassmannian and the Littlewood–Richardson rule, as in W. Fulton, *Young Tableaux*. The Schur classes in the dual tautological roots inside the $a$ by $6a$ rectangle give the Schubert basis. Terms outside vanish, and the top class integrates to one. All contributions to the integral are therefore nonnegative.

Keep the staircase $\lambda=(a-1,a-2,\ldots,0)$ in six factors and its complement in the other six. On the $x$ side, write $s_\lambda(x)^6=\sum_\mu c_\mu s_\mu(x)$. All labels have at most $a$ rows and at most $6a$ columns by the highest-weight bound. The sixth power of the complement has the same expansion with shapes complemented in the $a$ by $6a$ rectangle, by the dual character formula
$$
 s_{\lambda^c}(x)=(x_1\cdots x_a)^a s_\lambda(x^{-1}).
$$
Consequently the integral on that side is $\sum_\mu c_\mu^2$, by Schubert duality. On the $y$ side the two shapes are again complementary, so the integral there is at least one.

Weyl's dimension formula gives
$$
  \sum_\mu c_\mu s_\mu(1^a)=2^{3a(a-1)},\qquad
  \log s_\mu(1^a)
       \le \sum_{j=1}^{a-1}(a-j)\log(7a/j)
       \le a^2\left(\frac{\log7}2+\frac34\right).
$$
For the first equality the staircase contributes a factor two per pair of rows. For the inequality each numerator is bounded by $7a$, and the last bound follows by integrating the decreasing function $(1-u)\log(7/u)$ on $(0,1]$. Logs here are natural. Since $(\log7)/2+3/4<3\log2$ and there are at most $\binom{7a}{a}$ shapes, some $c_\mu$ grows at least exponentially in $a^2$. This proves the count.

Choose $a-1$ fixed linear forms on $U$ whose common kernel cuts each $P$ in a line $\ell_P$, with all these lines distinct. A general choice works, since each intersection of two different $P$'s has dimension at most $a-1$ and can be avoided projectively. Choose two more linear forms $g_0,g_1$ such that $g_1$ is nonzero on each line and the ratios $g_0/g_1$ at those lines are pairwise distinct. Then the existence of a solution with
$$
                   (g_0-\theta g_1)(\ell_P)=0
$$
cuts out exactly $N$ different values of $\theta$. All choices including the twelve forms may be made over the rationals by Zariski density, since each step imposes only finitely many nonempty open conditions. The solutions themselves need not be rational.

## 3. Realizing the incidence problem

We specify trilinear tests for Section 1, distinguishing the two subspace families as $V,W$ once and for all by a choice of names. Each one-dimensional label belongs wholly to one family, even in a limit. We call this its color. A nonzero product of three singleton coordinates forbids all three labels having the same color.

To require two singleton labels to have opposite colors, introduce three fresh singletons. Forbid monochromatic triples formed by the two labels and each fresh one separately, and also forbid the triple of the three fresh labels. If the two colors agree, all fresh labels must have the other color, impossible. If they differ, any nonmonochromatic choice on the fresh triple works. First make two reference labels opposite, then obtain any needed supply of distinct singletons of either color by opposition to the other reference. This uses at most a constant number of labels per requested singleton.

We can now impose a linear equation on a subspace of color $V$ by multiplying by two singleton variables of that color, and a bilinear equation on two different subspaces of color $V$ by multiplying by one such singleton. Likewise for $W$. Use fresh singletons in every test.

For any variable subspace $P$ of prescribed dimension $b$ in an $n$-space $U$, take two labels with spaces $U,U^*$. On their $V$ spaces impose vanishing of the evaluation pairing. Restrict their $W$ spaces to chosen fixed subspaces of dimensions $n-b,b$ respectively by linear equations. This forces the $V$ spaces to have dimensions at least $b,n-b$, hence exactly those dimensions by the pairing. They are $P$ and $P^\perp$, where $\perp$ denotes annihilator. The argument does not assume complementarity between colors. Conversely, for any finite list of possible $P$'s, the fixed spaces for $W$ can be chosen over the rationals so as to complement all the corresponding $V$ spaces simultaneously, by nonempty open conditions.

Implement $P,Q$ and a one-dimensional subspace $R$ of $U$ by three such pairs of labels. Impose the twelve tests on $P,Q$, impose $R\subseteq P$ by vanishing against $P^\perp$, and impose on $R$ the $a-1$ fixed equations and the one moving equation from Section 2. All of these are tests on the $V$ side. Choose the fixed $W$ spaces as above for the finite list of solutions before the moving equation. Take a rational basis on the label of $R$ making $g_1$ a single coordinate. This last choice gives bounded monomial support for the direction of the pencil by Section 1.

By necessity in Section 1, membership in the border determinantal complexity locus forces $R=\ell_P$ at a solution of Section 2, hence one of the $N$ parameters. By sufficiency each of the $N$ parameters gives an exact determinant. The sum of all label dimensions is $O(a)$ since the number of linear and bilinear tests is $O(a)$. Thus for every sufficiently large $d$ choose $a=\lfloor c d\rfloor$ for a sufficiently small fixed $c>0$, using nonnegative $h$ for the unused capacity.

## 4. Equation degrees

Homogenize the resulting $f_\theta$ to degree $d$ with $w$ and include unused variables to reach $d^2$. This gives the asserted $F_\theta$. Homogenization of an affine determinant of size $d$ gives a linear substitution in the determinant, in $X_d$ by density of invertible substitutions. Conversely if $F_\theta\in X_d$, dehomogenizing at $w=1$ and setting unused variables to zero gives a coefficientwise limit of affine determinants of size $d$. This uses that the orbit is constructible and its Euclidean and Zariski closures agree over $\mathbb C$.

A polynomial in the coefficients vanishing on $X_d$ restricts on the line to a polynomial in $\theta$ with all $N$ roots, so if nonzero anywhere on the line it has degree at least $N$. There are rational points outside the finite intersection. This proves all asserted degree bounds. The same reasoning works for *any* family containing all exact representations in the line and excluding at least one other point, when tested by vanishing equations.

The result also rules out polynomial-size formulas in the ambient coefficient count, because a binary arithmetic formula of size $s$ computes a polynomial of degree at most the number of leaves. More generally any division-free circuit with binary product gates separating an outside point on this line has multiplicative depth $\Omega(d^2)$. Squaring allows circuits of linear depth to reach exponential degree. The degree argument alone makes no superpolynomial unrestricted circuit claim and gives no lower bound on the size of determinants representing the permanent.

### Context

The use of two complementary kernel spaces refines the linear-space obstruction in [Ju](https://arxiv.org/abs/2612.16495). The three-dimensional nilpotent matrices let the degree of the dehomogenization stay at most four while recording many distinct subspace constraints. The full orbit closure has equations at much smaller degrees, for instance via [Landsberg, Manivel and Ressayre](https://arxiv.org/abs/1004.4802). The bound concerns equations needed to define the **entire** closure, or to exclude the particular outside points above. For broader context on the complexity of equations see [variety membership testing and algebraic natural proofs](https://arxiv.org/abs/1911.02534).

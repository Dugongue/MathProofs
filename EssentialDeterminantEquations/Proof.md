# High-degree determinant equations at forms with many essential variables

Let $X_{d,n}$ be the complex Zariski closure of all determinants of $d$ by $d$ matrices of homogeneous linear forms in $n$ variables. For $n=d^2$ this is the determinant orbit closure by density of the invertible substitutions. A form is concise in $n$ variables if its $n$ first partial derivatives are linearly independent over the constants.

**Theorem.** Fix $0<\rho<1$. For all sufficiently large $d$ and every integer
$$
                   2d+2\le n\le \rho d^2
$$
there is an integral degree-$d$ form concise in $n$ variables outside $X_{d,n}$ at which every polynomial equation of $X_{d,n}$ of degree below $2^{c_\rho d^2}$ vanishes, for some $c_\rho>0$. The coefficients have polynomial bit length and the form has a polynomial-size arithmetic circuit. For $\rho<1/2$ one can in addition give the entire monomial list in polynomial bit length.

Appending unused variables gives the same lower bound on separating equations of the full determinant orbit closure, because both restriction and extension by unused variables preserve the respective determinant loci. The theorem does not give concision at $n=d^2$. The constant in the degree exponent depends on the fraction.

The construction starts with a quartic incidence test. Its unused matrix capacity is occupied by paired variables to keep the tangent quadratic at maximum rank. The main step here is to replace the identity block for these pairs by a matrix with independently variable entries. At the incidence solutions the determinant identity persists. Setting the entries back to zero recovers the obstruction in the reverse direction. The new variables are detected by separate cubic coefficients. A bounded number of triangular blocks gives the sparse version. We include the incidence and counting arguments to make the proof self-contained apart from the cited Schubert calculus.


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

## 2. Realizing the incidence problem

We specify trilinear tests for Section 1, distinguishing the two subspace families as $V,W$ once and for all by a choice of names. Each one-dimensional label belongs wholly to one family, even in a limit. We call this its color. A nonzero product of three singleton coordinates forbids all three labels having the same color.

To require two singleton labels to have opposite colors, introduce three fresh singletons. Forbid monochromatic triples formed by the two labels and each fresh one separately, and also forbid the triple of the three fresh labels. If the two colors agree, all fresh labels must have the other color, impossible. If they differ, any nonmonochromatic choice on the fresh triple works. First make two reference labels opposite, then obtain any needed supply of distinct singletons of either color by opposition to the other reference. This uses at most a constant number of labels per requested singleton.

We can now impose a linear equation on a subspace of color $V$ by multiplying by two singleton variables of that color, and a bilinear equation on two different subspaces of color $V$ by multiplying by one such singleton. Likewise for $W$. Use fresh singletons in every test.

For any variable subspace $P$ of prescribed dimension $b$ in an $n$-space $U$, take two labels with spaces $U,U^*$. On their $V$ spaces impose vanishing of the evaluation pairing. Restrict their $W$ spaces to chosen fixed subspaces of dimensions $n-b,b$ respectively by linear equations. This forces the $V$ spaces to have dimensions at least $b,n-b$, hence exactly those dimensions by the pairing. They are $P$ and $P^\perp$, where $\perp$ denotes annihilator. The argument does not assume complementarity between colors. Conversely, for any finite list of possible $P$'s, the fixed spaces for $W$ can be chosen over the rationals so as to complement all the corresponding $V$ spaces simultaneously, by nonempty open conditions.

## 3. Counting the Schubert intersections

Let $k$ be a positive multiple of 32. Put $U=\mathbb C[z]_{<2k}$ and
$$
          E_j(u)=\{p\in U: \operatorname{ord}_u p\ge j\}.
$$
Here the zero polynomial belongs to every $E_j$. Use either of the following parameter rows.

| Number of flags $a$ | Height $h$ | Width $w$ |
|---|---|---|
| $64$ | $k/2$ | $k/32$ |
| $2k$ | $1$ | $k/2$ |

**Lemma.** Consider the $k$-planes $P\subset U$ satisfying
$$
                 \dim(P\cap E_{k-h+w}(i))\ge h,\qquad i=1,\ldots,a.       \tag{1}
$$
For either row the solution set is finite of cardinality $N\ge\exp(\Omega(k^2))$. All the displayed dimensions are exact and $P\cap E_{k+w}(i)=0$ at the specified points. For each $s\notin\{1,\ldots,a\}$, every solution has
$$
         R_P(s)=P\cap E_{k-1}(s)\text{ a line},\qquad
         P\cap E_k(s)=0.
$$
Add the test
$$
           p^{(k-1)}(s)-\theta H(p)=0\qquad (p\in R_P(s)),             \tag{2}
$$
where $H\in U^*$. For general $s,H$ it is solvable at exactly $N$ distinct values of $\theta$. At $\theta=0$ it is impossible for **every** permitted $s$ and **every** $H$.

### Transversality and vanishing orders

Condition (1) is the rectangular Schubert condition $(w^h)$ for the osculating flag at $i$ in the polynomial model of the Grassmannian. Indeed its last essential rank condition is the one displayed, and the smaller ranks follow by nesting and codimension. The codimensions sum to $ahw=k^2$. The theorem of [Mukhin, Tarasov and Varchenko, Corollary 6.3](https://arxiv.org/pdf/0711.4079) on transversality at distinct real points shows that the points in the indicated Schubert cells are counted without multiplicity.

To check that no boundary cells contribute, use the Wronskian of a basis of $P$. This is a nonzero polynomial of degree at most $k^2$. Indeed a basis of distinct degrees gives a nonzero Vandermonde leading factor, and the maximal sum of the degrees less $k(k-1)/2$ is $k^2$. At any finite $u$ take a basis adapted to vanishing order with orders $e_1<\cdots<e_k$. The same Vandermonde argument gives Wronskian order $\sum_j(e_j-j+1)$. At the points of (1), the largest $h$ orders start at least at $k-h+w$, hence this sum is at least $hw$. The full degree budget is used. Thus those $h$ orders are precisely $k-h+w,\ldots,k-1+w$ and the others $0,\ldots,k-h-1$. At every other point the orders are $0,\ldots,k-1$. This proves the stated rank conclusions and shows that the intersection consists of the indicated cells alone. By the Schubert intersection rule its cardinality is
$$
               N=\int_{\operatorname{Gr}(k,2k)}\sigma_{(w^h)}^{a}.
$$

### Exponential count with 64 conditions

Use Schur polynomials in $k$ variables and ordinary Grassmannian Schubert calculus, as in Fulton, *Young Tableaux*. For $\lambda=((k/32)^{k/2})$ write
$$
                    s_\lambda^{32}=\sum_\mu c_\mu s_\mu .
$$
Every partition occurring is in the $k$ by $k$ square, by the highest-weight bound on its first part. Complementing $\lambda$ with a half-turn in the $k$ by $k/32$ rectangle gives $\lambda$ itself. Thus $c_\mu=c_{\mu^c}$ for complement in the square, by duality $s_\lambda(x)=(x_1\cdots x_k)^{k/32}s_\lambda(x^{-1})$. Schubert duality gives $N=\sum_\mu c_\mu^2$.

We compare representation dimensions using Weyl's formula with natural logs. For each $\mu$ in the square, grouping the positive roots by index difference $j$ gives
$$
 \begin{aligned}
 \log s_\mu(1^k)&=\sum_{j=1}^{k-1}\sum_{i=1}^{k-j}
     \log\left(1+\frac{\mu_i-\mu_{i+j}}{j}\right)\\
    &\le\sum_{j=1}^{k-1}(k-j)\log(1+k/(k-j))\\
    &\le k^2\int_0^1 x\log(1+1/x)\,dx=k^2/2.
 \end{aligned}
$$
Indeed $\sum_{i=1}^{k-j}(\mu_i-\mu_{i+j})\le jk$ by telescoping, and the last integrand is increasing.

For $\lambda$ only pairs with first index in the upper half and second in the lower half contribute. Split both halves into equal quarters of the full index range. On the four resulting rectangles the mean positive index differences are $k/4,k/2,k/2,3k/4$ in some order. By convexity of $x\mapsto\log(1+(k/32)/x)$,
$$
   32\log s_\lambda(1^k)
       \ge 2 k^2\big(\log(1+4/32)+2\log(1+2/32)+\log(1+4/96)\big)
       >0.55 k^2 .
$$
The strict inequality follows already from $\log(1+x)\ge x-x^2/2$. There are at most $\binom{2k}{k}$ shapes. Evaluation at $1^k$ therefore forces some $c_\mu\ge \exp(0.05k^2)/\binom{2k}k$, proving the claimed asymptotic.

### Exponential count with line conditions

For the second row Pieri's rule counts chains of $2k$ horizontal strips of size $k/2$ reaching the square. Equivalently $N$ is the weight multiplicity of $(k/2,\ldots,k/2)$ in the representation of $\mathrm{GL}_{2k}$ of highest weight $(k^k)$, by the semistandard tableau rule. This balanced weight maximizes the multiplicity. Indeed when two entries differ by at least two, transferring one unit from the larger to the smaller cannot decrease multiplicity, by restricting to the corresponding $\mathfrak{sl}_2$ and holding the remaining entries and the pair sum fixed. The lowering operator is injective on positive weights by the finite-dimensional $\mathfrak{sl}_2$ decomposition. Repetition reaches the balanced weight. Weyl's dimension formula gives dimension at least $(3/2)^{k^2}$ from the $k^2$ cross pairs. At most $(k^2+1)^{2k}$ weights are possible, which proves the assertion.

### Separation and specialization

The lines $R_P(s)$ depend rationally on $s$ and span $P$ as $s$ varies. Indeed locally choose an analytic generator $p_s(z)$ by solving the full rank jet conditions, normalizing its derivative of order $k-1$ at $s$ to one. It is divisible by $(z-s)^{k-1}$ with a residual factor nonzero at $s$. Its derivatives with respect to $s$ of orders $0,\ldots,k-1$ thus have distinct orders of vanishing in $z$ at that $s$. These $k$ independent vectors lie in the span of the lines as asserted.

Consequently no two distinct $P$ give identical line curves. For general $s$ all the lines are pairwise distinct, and general $H$ takes different nonzero values on their normalized generators. Their reciprocals are exactly the parameters in (2). At $\theta=0$ the test contradicts the order statement at every permitted $s$.

In particular, suppose a polynomial map of $s,H,\theta$ to an ambient space is affine in $\theta$, and for general $s,H$ maps those $N$ parameters into a closed set $Y$. Every polynomial of degree below $N$ vanishing on $Y$ then vanishes identically after substitution, first for general $s,H$ by the root count and then for all parameters by polynomial identity. This permits an explicit special choice, for example $s=0$, $H=0$, $\theta=0$, even though the separated values of the test were obtained using general parameters.

## 4. Specialization of the incidence test

In this section $s$ denotes a jet parameter distinct from the marker variable of Section 1. Use the first row of Section 3. Put $k$ a positive multiple of 32, $h=k/2$, $w=k/32$, $U=\mathbb C[z]_{<2k}$ and $E_j(u)=\{p\in U: \operatorname{ord}_u p\ge j\}$. These polynomial spaces describe linear-algebra data only. The matrix variables in the determinant construction are separate.

Use the following subspaces on the first color side of the trilinear construction in Sections 1 and 2.

* A $k$-plane $P$ in $U$.
* For $1\le i\le64$, an $h$-plane $P_i$ in $U_i=E_{k-h+w}(i)$, required to be contained in $P$.
* A line $R$ in another copy of $U$, required to be contained in $P$, with every polynomial $p\in R$ satisfying
$$
        p^{(j)}(s)=0 \quad(0\le j<k-1),\qquad
        p^{(k-1)}(s)-\theta H(p)=0.
$$
Here $s,\theta\in\mathbb C$ and $H\in U^*$ are external parameters.

Implement each inclusion in $P$ by the bilinear evaluation test with the annihilator of $P$. Use the paired labels for every prescribed dimension. On the second color side the fixed subspaces in the primal labels are as follows.

1. Use $E_k(0)$ at $P$.
2. Use $E_{k+w}(i)$ at $P_i$.
3. Use the kernel of $p\mapsto p^{(k-1)}(0)$ at $R$.

On the dual labels take the corresponding annihilators of these fixed spaces. The Schubert lemma gives complementarity for the first two choices at every solution of the 64 conditions. Indeed the second fixed space has dimension $k-w$, exactly the codimension of $P_i$ in $U_i$, and its intersection with $P$ is zero. For the third choice we have complementarity at $s=0$ for every solution of the 64 conditions with $R=P\cap E_{k-1}(0)$. Since there are finitely many such $P$, the same holds for general $s$ and $R=P\cap E_{k-1}(s)$.

The construction therefore gives, for general $s,H$, exact determinants at the $N\ge \exp(\Omega(k^2))$ parameters of the Schubert lemma, by sufficiency in Section 1. At $s=\theta=0,H=0$ the first-color conditions alone are impossible. The border implication of Section 1 rules out membership there. Since the trilinear coefficients are polynomial in $s,H,\theta$ and affine in $\theta$, the same holds for the constructed polynomial and its homogenization. The specialization argument of the Schubert lemma proves vanishing of all equations of degree below $N$ at this explicit outside point.

Only $O(k)$ label dimensions are used. There are 66 variable subspaces of dimension and ambient dimension at most $2k$, with dual labels. There are $O(k)$ linear and bilinear tests, each using a bounded number of fresh labels, including all tests for the fixed second-color subspaces. Order all labels and index their markers by successive positive integers. The choice of $k$ and allocation of the remaining capacity are made in Section 5.

For the explicit specialization use monomial bases in $U$, shifted monomial bases $(z-i)^j$ with $k-h+w\le j<2k$ in $U_i$, and dual bases throughout. All indicated subspaces fixed on the second color are coordinate subspaces. The tests use coordinate selections, inclusions with binomial expansions, derivatives up to order $k-1$, and the integer markers and their reciprocals. All entries have polynomial bit length and the construction uses only polynomially many such operations. Clearing denominators by a common scalar independent of the parameters preserves the argument, since both loci are cones and exact determinants permit row scaling. Homogenization to degree $d$ changes no coefficient. This proves the theorem.

## 5. Adding essential variables

Return to the notation of Section 1. Write $g$ for the polynomial there with the $h$ extra pairs omitted, and put $d_0=1+3\sum_i m_i$, so that $h=d-d_0$. The integer $h$ in this section counts extra pairs, independently of the height in the Schubert calculation. Choose exactly $n-2d-2$ distinct off-diagonal positions of an $h$ by $h$ matrix $M$, put a separate new variable in each, and set the remaining entries to zero. We justify the capacity below. Set $G=I_h+M$ and use the polynomial
$$
              F=\det(G)g-u^{\mathsf T}\operatorname{adj}(G)v.
$$
Homogenize to degree $d$ with a new variable $w$. The degree bound follows from $\deg g\le4\le d_0$. Before adding the matrix entries the number of variables including $w$ is $2(d-1)+4=2d+2$.

For each favorable parameter value in Section 4, the construction of Section 1 for the core gives
$$
 g=\det\begin{pmatrix}D+C&\beta\\ \alpha^{\mathsf T}&z\end{pmatrix},
 \qquad \det(D+C)=1.
$$
The Schur complement now gives
$$
 F=\det\begin{pmatrix}
 D+C&0&\beta\\
 0&G&v\\
 \alpha^{\mathsf T}&u^{\mathsf T}&z
 \end{pmatrix}.
$$
Thus the homogenization belongs to $X_{d,n}$ at every such parameter. Its coefficients are polynomial in the parameters and still affine in $\theta$. By Section 3 every equation of degree below $N$ vanishes at the specialization of Section 4. That point is exterior since setting $M=0$ and $w=1$ would otherwise give a limit of size-$d$ affine determinants for the impossible incidence problem, including all $h$ extra pairs.

### Independence of the partial derivatives

Let a constant directional derivative of the homogenization vanish. The coefficient of $w^{d-1}$ forces the $z$ component to vanish. The coefficient of $zw^{d-2}$ then forces the $w$ component to vanish, since $\operatorname{tr}M=0$ and the only term involving $z$ of affine degree at most two is $z$ itself. Dehomogenize. The linear part of the derivative now comes from the nondegenerate pairing of all $x,y$ and $u,v$ variables. Hence all their direction components vanish.

Only the two markers $t,s$ of Section 1 and the matrix directions remain. In the derivative, the coefficient of $u_i v_j$ for a selected position $(i,j)$ reads its direction component, since
$$
          \operatorname{adj}(I+M)=I-M+O(M^2).
$$
Here the remainder has degree at least two in the matrix variables. Finally the coefficients involving one $x$ and one $y$ in a single label read the two independent matrices $A,\lambda_i B$ from Section 1. The trilinear tests contain no $y$. Both marker components vanish, proving concision.

### Capacity and size

Fix $\rho<1$. Choose $0<\delta<1$ so small that $(1-\delta)^2>\rho$. Section 4 uses $d_0\le Ck$ for an absolute constant $C$. Choose $k$ a multiple of 32 of order $\delta d/C$ rounded down so $d_0\le\delta d$. Thus $h(h-1)\ge\rho d^2$ for large $d$, and $N\ge2^{c_\rho d^2}$. The formula for $F$ has a polynomial-size circuit by division-free determinant computation. The entries of $G$ are constants or separate indeterminates. Its minors have integral coefficients of polynomial bit length by the permutation formula. Clearing the denominators from Section 4 costs polynomially many bits, since the specialized core has only polynomially many coefficients. Nonzero scalar multiplication preserves all conclusions by the cone property.

For $\rho<1/2$ choose a fixed integer $b$ and then $\delta>0$ with
$$
       (1-1/b)(1-\delta)^2/2>\rho.
$$
Partition the $h$ indices into $b$ consecutive groups with sizes differing by at most one. Use only positions whose row group precedes their column group. There are $(1-1/b)h^2/2+O_b(1)$ such positions, enough for every requested $n$. Now $M^b=0$, $\det G=1$, and the adjugate is the sum of $(-M)^j$ for $0\le j<b$. The monomials in the additional term are indexed by paths of bounded length through the groups. Their complete list has polynomial size for fixed $\rho$. Homogenization preserves that bound. This proves both assertions.


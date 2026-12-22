# Determinant separators with free linear operations

All spaces are complex. Let $X_{d,n}$ denote the closure of the degree-$d$ homogeneous determinants of $d$ by $d$ matrices of linear forms on $n$ variables. Put $X_d=X_{d,d^2}$. The latter is the orbit closure of the determinant since invertible substitutions are dense. A separator at $F$ is a polynomial in monomial coefficients that vanishes on $X_d$ and is nonzero at $F$.

**Theorem (proposed proof).** Fix $0<\rho<1/2$. For all sufficiently large $d$ and every $2d+2\le n\le \rho d^2$ there is an integral degree-$d$ form $F$ with polynomial total sparse bit length and exactly $n$ essential variables, extended by unused variables to $d^2$, such that $F\notin X_d$ and **every** separator $H$ at $F$ satisfies simultaneously
$$
 \deg H\ge \exp(\Omega_\rho(d^2)),\qquad
 \dim\operatorname{span}\{\partial_i H\}_i\ge \Omega_\rho(d^{5/2}).
$$
Consequently even with arbitrary affine-linear operations free, every such separator requires $\Omega_\rho(d^{5/2})$ binary nonscalar multiplications in the border model. There is no restriction on degree. The argument gives a polynomial lower bound on products. This argument leaves an exponential bound on products unresolved.

Here essential variables are counted by the dimension of the span of first derivatives over the constants. In characteristic zero this equals the least number of linear readings through which a polynomial factors. Indeed, all directions annihilating the derivative are translation symmetries, so the polynomial descends to the quotient by those directions. A division-free circuit with $s$ products and free affine operations uses at most $2s+1$ readings of the original inputs. Each operand is one affine reading plus a linear combination of preceding products, and the output has the same description. The derivative dimension bound passes to coefficientwise limits by minors, even if the readings vary. Degree alone would give only a quadratic scale for the guaranteed number of products by repeated squaring.

The principal ingredient is a projection theorem for trilinear forms. A second construction forces large degree by counting Schubert intersections. A single binary choice incorporates both tests at the same exterior point. We include the details of the determinant encoding and the degree construction. We use Zariski closure throughout. For images of polynomial parametrizations over the complex numbers it agrees with coefficientwise closure by constructibility.

## A projection theorem for trilinear forms

Take three spaces $E_i$ of dimension $4r$. Let $Y$ be the closure of the trilinear forms $T$ admitting splittings
$$
 E_i=V_i\oplus W_i,\qquad \dim V_i=3r,\qquad\dim W_i=r,
$$
with zero restrictions to $V_1\times V_2\times V_3$ and to $W_1\times W_2\times W_3$. Write these two products as the pure blocks. The remaining six blocks are arbitrary. The family is parametrized by invertible changes of basis and arbitrary mixed entries, so restricting the splittings to any nonempty open set leaves the same closure.

**Projection theorem.** Every surjective linear measurement of the tensor space into $\mathbb C^q$ with $q\le r^2\lfloor\sqrt r\rfloor$ has dense image on $Y$ for $r\ge 2$. In the other direction some $O(r^{5/2})$ readings have nondense image on $Y$ as $r$ grows.

### Lower bound

Here density means Zariski density. Identify the space of readings with $E_1\otimes E_2\otimes E_3$. For a $q$-plane of readings, it suffices to find a point of the above parametrization at which the measured differential is onto. This implies density by the submersion theorem. For fixed parameters the condition is open in the reading plane by minors. Existence of such parameters is invariant under the three general linear groups. Thus it suffices to establish the condition for a plane in the orbit closure of the given one.

We can take this plane spanned by a down-set of $q$ coordinate triples, meaning that lowering any index preserves membership. First act by diagonal powers of a parameter with distinct weights on all coordinate triples, using three digits in base $4r$ with indices starting at zero for the weights. Row reduction in increasing order of weights and rescaling each pivot row gives a coordinate plane in the limit at zero. Now whenever replacing an index $b$ by a smaller $a$ would leave the set, act in that factor by $e_b\mapsto e_b+t e_a$ and pass to infinity. When both triples are present their span stays fixed. Otherwise the higher one moves to the lower one. Each such step strictly decreases the sum of indices, proving termination.

Index each basis from $1$ to $4r$. For $1\le i\le r$ pair $e_i$ with $e_{r+i}$ and put
$$
 v_i=e_i+e_{r+i},\qquad w_i=e_i-e_{r+i}.
$$
Use the $v_i$ and the unpaired basis vectors for $V$, and the $w_i$ for $W$, independently in each space. The annihilator of the variations in mixed entries is
$$
 (V_1\otimes V_2\otimes V_3)\oplus(W_1\otimes W_2\otimes W_3).
$$
Compute its intersection with the down-set plane blockwise, grouping paired coordinates and leaving unpaired coordinates as singletons. No triple of indices all greater than $r$ belongs to the down-set, since it would force at least $(r+1)^3$ readings. Thus a block involving an unpaired vector contributes nothing. Its only possible generator is a pure $V$ product containing the forbidden all-high coordinate.

In a fully paired block $(i,j,k)$ the missing all-high coordinate forces equal coefficients on the two pure products. Their sum has exactly the four entries with an even number of high indices. In particular a nonzero contribution requires all three high-high-low patterns. By the down-set property this forces
$$
 i,j,k\le h=\lfloor q/r^2\rfloor.
$$
For instance $(i,r+j,r+k)$ alone requires at least $i(r+1)^2$ entries.

Now choose an injection $a:[h]^2\to[r]$, possible since $h^2\le r$. At our parameter point take the only nonzero entries in the split bases to be
$$
 T(w_{a(j,k)},v_j,v_k)=1\qquad (j,k\le h).
$$
Move $V_1$ by the graph of an arbitrary map $L:V_1\to W_1$, keeping $W_1$ fixed and transporting the form by the inverse basis change. Its differential on $(v_i,v_j,v_k)$ is $-L_{a(j,k),i}$ for $i,j,k\le h$, and on the pure $W$ block it is zero. The indicated entries of $L$ are independent. Therefore no nonzero combination of the surviving reading vectors annihilates this differential. Together with the mixed entries this gives the required surjectivity.

### Matching order for the auxiliary family

Fix $h$-planes $B_i\subset E_i$ with $h=\lceil4\sqrt r\rceil\le r$ for large $r$. Read all coordinates with at least one factor in $B_i$, using adapted bases. This takes $q=(4r)^3-(4r-h)^3$ readings. For a general splitting write $b=v_i(b)+w_i(b)$ on $B_i$. The reading vectors
$$
 v_1(b_1)\otimes v_2(b_2)\otimes v_3(b_3)
 +w_1(b_1)\otimes w_2(b_2)\otimes w_3(b_3)
$$
belong to the measured space since they cancel modulo the $B_i$ in all three factors. For bases of the $B_i$ these are $h^3$ independent constraints on the measured values. Indeed projection to the pure $V$ block gives independence because the maps $v_i$ are generically injective. The three maps $v_i$ determine the $w_i$ and involve at most $12rh$ parameters. Thus the measured image has dimension at most $q-h^3+12rh<q$, by the fibre dimension bound on the open locus of independent constraints and density of the general splittings. This sharpness result concerns the auxiliary family alone.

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
Here the zero polynomial belongs to every $E_j$. Use the following parameters.

| Number of flags $a$ | Height $h$ | Width $w$ |
|---|---|---|
| $64$ | $k/2$ | $k/32$ |

**Lemma.** Consider the $k$-planes $P\subset U$ satisfying
$$
                 \dim(P\cap E_{k-h+w}(i))\ge h,\qquad i=1,\ldots,a.       \tag{1}
$$
The solution set is finite of cardinality $N\ge\exp(\Omega(k^2))$. All the displayed dimensions are exact and $P\cap E_{k+w}(i)=0$ at the specified points. For each $s\notin\{1,\ldots,a\}$, every solution has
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

### Separation and specialization

The lines $R_P(s)$ depend rationally on $s$ and span $P$ as $s$ varies. Indeed locally choose an analytic generator $p_s(z)$ by solving the full rank jet conditions, normalizing its derivative of order $k-1$ at $s$ to one. It is divisible by $(z-s)^{k-1}$ with a residual factor nonzero at $s$. Its derivatives with respect to $s$ of orders $0,\ldots,k-1$ thus have distinct orders of vanishing in $z$ at that $s$. These $k$ independent vectors lie in the span of the lines as asserted.

Consequently no two distinct $P$ give identical line curves. For general $s$ all the lines are pairwise distinct, and general $H$ takes different nonzero values on their normalized generators. Their reciprocals are exactly the parameters in (2). At $\theta=0$ the test contradicts the order statement at every permitted $s$.

In particular, suppose a polynomial map of $s,H,\theta$ to an ambient space is affine in $\theta$, and for general $s,H$ maps those $N$ parameters into a closed set $Y$. Every polynomial of degree below $N$ vanishing on $Y$ then vanishes identically after substitution, first for general $s,H$ by the root count and then for all parameters by polynomial identity. This permits an explicit special choice, for example $s=0$, $H=0$, $\theta=0$, even though the separated values of the test were obtained using general parameters.

## 4. Specialization of the incidence test

In this section $s$ denotes a jet parameter distinct from the marker variable of Section 1. Use the parameters of Section 3. Put $k$ a positive multiple of 32, $h=k/2$, $w=k/32$, $U=\mathbb C[z]_{<2k}$ and $E_j(u)=\{p\in U: \operatorname{ord}_u p\ge j\}$. These polynomial spaces describe linear-algebra data only. The matrix variables in the determinant construction are separate.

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

## 5. Combining the two tests

Take $r=k$ and use three additional labels $E_i$ of dimension $4r$ with the single trilinear form $T$ on their triple. In this section their short names $E_i$ are unrelated to the polynomial flags. Add one dual label $E_i^*$ for each. Force its $V$ space into a fixed coordinate $r$-plane $A_i$ by linear tests. In particular its $W$ space has dimension at least $3r$. Require the evaluation pairing between $E_i$ and its dual to vanish on their $W$ spaces using a singleton of color $W$. This bounds $\dim W_i\le r$ and hence $\dim V_i\ge 3r$, even for noncomplementary limits.

Introduce a singleton switch $S$ free to take either color, and a singleton $S'$ forced opposite to it. Make the following two changes.

* In the final test $p^{(k-1)}(s)-\theta H(p)=0$ on the line of Section 4, use $S$ and a fixed singleton of color $V$ as the two multipliers. This test operates only when $S$ has color $V$.
* In the evaluation test for $E_1$ use $S$ itself as the multiplier, so that the test operates on the color of $S$. Equivalently one may use two fresh copies of $S$ for the two changes, each forced opposite to $S'$.

Here the label $S$ is a variable of the trilinear incidence construction. Its color is chosen by a splitting, never by changing coefficients of the polynomial. Denote the enlarged determinant test polynomial of Section 1 by $\Phi(T,s,H,\theta)$, with the two marker variables distinct from these external parameters.

Specialize to $s=\theta=0$, $H=0$ and to the integral diagonal form
$$
 T_*(x,y,z)=\sum_{\nu=1}^{4r}x_\nu y_\nu z_\nu .
$$
Neither choice of color is possible in the border implication. Color $V$ violates the line test. Color $W$ forces all three $V_i$ to have dimension at least $3r$. Some $x\in V_1$ has at least $3r$ nonzero coordinates, by taking a general vector on its coordinate support. The resulting diagonal pairing on the other two factors has rank at least $3r$. Vanishing on $V_2\times V_3$ would force rank at most the sum of their codimensions, at most $2r$. Thus the specialization is exterior.

Conversely two whole families of exact representations are available.

1. **The degree test.** For general $s,H$ at all $N$ favorable values of $\theta$, take $S$ of color $V$. Put $E_1$ wholly in $W$ and $E_2,E_3$ wholly in $V$. Put all dual labels wholly in $W$. The first evaluation test now uses $V$ and the other two use $W$, so all three are vacuous, and the two pure blocks vanish for every $T$. The construction of Section 4 gives the rest.
2. **The projection test.** Keep the specialized external parameters $s=\theta=0$, $H=0$, and take $S$ of color $W$. The last line test is disabled, so choose any one of the Schubert solutions and its line at zero. For $T$ from the family in the projection theorem use its $3r,r$ splittings. On each dual label take $V=A_i$ and $W=W_i^\perp$ (annihilator). These spaces are complementary on a nonempty open set of the splittings, which suffices for density. All evaluation tests hold.

The label dimension cost is $O(k)$ including the linear tests, each of which uses constantly many new singleton labels. For each $d$ at least the required size, fill the remaining capacity with the extra pairs of Section 1 and homogenize to degree $d$. Extend by unused variables. Restricting a putative representation back by setting unused variables to zero and the homogenizing variable to one preserves border membership, so the exterior conclusion holds in the full space.

Let $J$ be any separator of this specialized point. The first family with $T=T_*$ forces $\deg J\ge N$ by the root count and specialization of Section 3. On the second family the parameter map in $T$ is affine-linear. The restricted $J$ is nonzero at $T_*$ and vanishes on $Y$. If $J$ had at most $r^2\lfloor\sqrt r\rfloor$ essential linear readings, its restriction would factor through at most that many independent readings of $T$, by discarding constant and dependent parts. Density from the projection theorem would make this restriction identically zero, a contradiction. This establishes the two bounds for the same separator.

## 6. Adding essential variables

Return to the notation of Section 1. Write $g$ for the enlarged polynomial of Section 5 with the $h$ extra pairs omitted, and put $d_0=1+3\sum_i m_i$, so that $h=d-d_0$. The integer $h$ in this section counts extra pairs, independently of the height in the Schubert calculation. Choose exactly $n-2d-2$ distinct off-diagonal positions of an $h$ by $h$ matrix $M$, put a separate new variable in each, and set the remaining entries to zero. We justify the capacity below. Set $G=I_h+M$ and use the polynomial
$$
              F=\det(G)g-u^{\mathsf T}\operatorname{adj}(G)v.
$$
Homogenize to degree $d$ with a new variable $w$. The degree bound follows from $\deg g\le4\le d_0$. Before adding the matrix entries the number of variables including $w$ is $2(d-1)+4=2d+2$.

For either family of representations in Section 5, the construction of Section 1 for the core gives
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
Thus the homogenization belongs to $X_{d,n}$ at every such parameter. Its coefficients are still affine in the trilinear data with the other parameters fixed, and affine in $\theta$ with those data fixed. Thus both arguments of Section 5 apply unchanged. Setting $M=0$ and $w=1$ recovers the impossible specialization with all extra pairs, proving nonmembership.

### Independence of the partial derivatives

Let a constant directional derivative of the homogenization vanish. The coefficient of $w^{d-1}$ forces the $z$ component to vanish. The coefficient of $zw^{d-2}$ then forces the $w$ component to vanish, since $\operatorname{tr}M=0$ and the only term involving $z$ of affine degree at most two is $z$ itself. Dehomogenize. The linear part of the derivative now comes from the nondegenerate pairing of all $x,y$ and $u,v$ variables. Hence all their direction components vanish.

Only the two markers $t,s$ of Section 1 and the matrix directions remain. In the derivative, the coefficient of $u_i v_j$ for a selected position $(i,j)$ reads its direction component, since
$$
          \operatorname{adj}(I+M)=I-M+O(M^2).
$$
Here the remainder has degree at least two in the matrix variables. Finally the coefficients involving one $x$ and one $y$ in a single label read the two independent matrices $A,\lambda_i B$ from Section 1. The trilinear tests contain no $y$. Both marker components vanish, proving concision.

### Capacity and size

The enlarged construction uses $d_0\le Ck$ for an absolute constant $C$. For any sufficiently small constant $\delta>0$ choose $k=r$ to be the largest multiple of 32 at most $\delta d/C$, so $h\ge(1-\delta)d$. The degree bound is $\exp(\Omega_\rho(d^2))$ and the reading bound is $\Omega_\rho(d^{5/2})$.

For $\rho<1/2$ choose a fixed integer $b$ and then $\delta>0$ with
$$
       (1-1/b)(1-\delta)^2/2>\rho.
$$
Partition the $h$ indices into $b$ consecutive groups with sizes differing by at most one. Use only positions whose row group precedes their column group. There are $(1-1/b)h^2/2+O_b(1)$ such positions, enough for every requested $n$. Now $M^b=0$, $\det G=1$, and the adjugate is the sum of $(-M)^j$ for $0\le j<b$. The monomials in the additional term are indexed by paths of bounded length through the groups. Their complete list has polynomial size for fixed $\rho$. Homogenization preserves that bound. For the incidence flags use shifted monomial bases $(z-i)^j$ in $U_i$ and monomial bases in $U$ with the corresponding dual bases. All fixed subspaces used to impose dimensions are coordinate spaces in these bases. Binomial expansions, derivative evaluations of order at most $k-1$, and the integer markers and their reciprocals have polynomial bit length. The diagonal data use only zeros and ones. The specialized core has degree at most four in $O(d)$ variables. Thus a common integer clearing its denominators has polynomial bit length. Scaling the entire family by this same integer preserves exact realizations by row scaling and preserves nonmembership by conicity. Homogenization and extension by unused variables preserve the sparse length bound. This proves the theorem.

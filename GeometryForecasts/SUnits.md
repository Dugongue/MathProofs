# Points with a small part outside a varying set of primes

This extends [Rational points near lines on random plane curves](Plane.md), using the notation, expansions, elimination bound and quantitative Subspace Theorem stated there. This is a research argument for independent review.

For a finite set $S$ of primes write

$$
 t_S(z)=|z|\prod_{p\in S}|z|_p \quad(z\ne0),\qquad t_S(0)=0.
$$

Thus $t_S(z)$ is what remains on removing the entire prime powers at the places of $S$.

**Large-height theorem.** For fixed $d\ge4$ and $0<\delta<1/(10d+1)$, there is a $K=K(d,\delta)$ such that, uniformly in any one set $S$ with $\prod_{p\in S}p\le H$,

$$
 \Pr(\exists P: \ F(P)=0,\ B\ge H^K,\ t_S(z)\le B^\delta)
 \ll_{d,\delta,\epsilon} H^{-1+\epsilon}
$$

for every fixed $\epsilon>0$. The set can grow with $H$. The proof needs no upper bound on the powers of these primes in $z$.

For example, by a union bound the set of primes can be chosen after the point if the product is at most $H^{1/4}$, with a loss of at most $H^{1/4}$ in the probability bound. Section 5 treats all heights with smaller exponents.

## 1. Charts and local constants

Write $r=|S|$. Since $(r+1)!\le H$, we have $r=O(\log H/\log\log H)$, in particular $C^r=H^{o(1)}$ for each fixed $C$. All uses of $o(1)$ below are uniform for these sets as $H$ grows.

Arrange first that $|x|\ge |y|$ by a possible swap. We can replace $y$ by $y+ux$ with $2\le u\le H^{o(1)}$ so that the new $y$ is a unit at every $p\in S$ dividing $z$. In fact at most one class modulo each such prime is forbidden by primitivity. In an interval of length $L$ inclusion-exclusion gives at least $L\prod_{p\in S}(1-1/p)-2^r\ge L/(r+1)-2^r$ choices. Take $L=2^{r+1}(r+1)$. The resulting point height only increases and the new $|y|$ dominates $|x|$. The transformed coefficients are integral of height $\le H^{1+o(1)}$ by an injective substitution. Thus we can count in the enlarged box for each of $H^{o(1)}$ possible charts. A fixed enlargement of the threshold exponent $K$ accommodates the change of coefficient height.

Use $H,B$ for the heights in the resulting chart. Exclude exceptional forms as in Section 1 of the companion argument at cost $O_d(H^{-1})$. In particular $z\ne0$, and choose $z>0$. Fix the four leading pieces as there. Use $X=x/z,Y=y/z$ and

$$
 q_\infty=B/z,\qquad q_p=p^{v_p(z)}\quad(p\in S),\qquad
 q_\infty\prod_{p\in S}q_p=B/t_S(z)\ge B^{1-\delta}.
$$

We give details of uniformity because taking a separate factor $H^C$ at each finite place would be too expensive.

For $v\in S\cup\{\infty\}$ choose local bounds $A_v\ge2$, with $\prod_v A_v\le H^{C_d}$, for all the following quantities. Include local norms of coefficients of the four leading pieces, roots of the binary leading polynomial, inverse leading coefficient, inverse differences of distinct roots, and the expressions $\beta,\gamma,\eta,1/\gamma,1/A'(\alpha)$ of the companion argument over all roots. Such bounds follow by taking twice the product of the maxima of one and each local norm, including conjugates. For an algebraic number of degree $m$, the product over all places of these factors over its $m$ conjugates is its absolute multiplicative height to the power $m$, by the definition of height. The list has bounded size and bounded degrees with heights $H^{O_d(1)}$. The remaining coefficients are integral at finite places and bounded by $H$ at infinity, where we include $H$ in $A_\infty$.

Call a place active when $q_v>A_v^C$ for a sufficiently large fixed $C=C_d$. At every active place $|Y|_v=q_v$ and

$$
 X=\alpha_vY+\beta_v+\gamma_v/Y+\eta_v/Y^2+E_v,\qquad
 |E_v|_v\le A_v^{C_0}q_v^{-3}.
$$

Here $C_0$ depends only on $d$. This is exactly the factorization and divided-difference argument in Sections 1 and 7 of the companion proof, using the local bounds just specified. In particular the coefficients of each expansion are determined by the four leading pieces and one of at most $d$ roots. All subsequent fixed powers needed to absorb local constants depend only on $d$. Choose $C$ larger than these powers. We may split by the active places and chosen roots at a cost of $H^{o(1)}$ choices per family.

## 2. Discretizing the local information

Choose $\delta<\delta_*<1/(10d+1)$. For an active place put $q'_v=q_v/A_v^C$ and put $q'_v=1$ otherwise. Then $\prod_v q'_v\ge B^{1-\delta} H^{-O_d(1)}$. For $K$ sufficiently large we can round the weights $\log q'_v/\log B$ down to nonnegative multiples $b_v$ of $1/M$, where $M=\lceil 3(r+1)/(\delta_*-\delta)\rceil$, so that

$$
 1-\delta_*\le\sum_v b_v\le1.
$$

The upper bound holds since the original product is at most $B$. The possible rounded lists number at most $\binom{M+r+1}{r+1}=H^{o(1)}$ by counting weak compositions. Work within one list.

On $V=(y^2,yz,z^2,xz,x^2,xy)$ use the six forms of Section 2 of the companion argument at each active place with its corresponding root. At inactive places take the coordinate forms. With $a=(2,1,0,-1,-2,-1)$ their values have bounds

$$
 (B^2)^{c_{iv}},\qquad c_{iv}=\mathbf1_{v=\infty}-(2-a_i)b_v/2.
$$

Indeed $|z|_\infty=B/q_\infty$ and $|z|_p=1/q_p$. The first active form has the exact required bound. The remaining forms absorb the local constants by replacing $q_v$ with $q'_v$. Each determinant has norm one. The maximum at each place is $\mathbf1_{v=\infty}$ and the sum is

$$
 6-\tfrac{13}2\sum_v b_v\le 6-\tfrac{13}2(1-\delta_*)<-1/4.
$$

Apply [Evertse, Theorem B](https://arxiv.org/pdf/1008.2268#page=6) with saving $1/4$, six variables over $\mathbb Q$, and local constants one. The coefficient heights are bounded by $H^{O_d(1)}$, degrees by $d$, the number of forms by $6(r+1)$ and the vector height is $B^2$. The large-height threshold holds for $K$ large. The bound in that theorem grows at most as $O_d(\log(3+r)\log\log(10+r))$ here, in particular $H^{o(1)}$. Each resulting rational subspace gives a conic as before.

## 3. Five-point determinants

For a geometrically irreducible conic of primitive height $M_Q$ take five distinct points in one rounded list and one interval $L\le B\le L^{1+\lambda}$ with $L\ge H^K$. Use the improved six forms of Section 4 of the companion proof at each active place. The tuple of powers becomes $(2,1,0,-1,-2,-2)$, and the sum of the five smallest losses $2-a_i$ for this improved tuple is ten. Local inverse changes of basis have norms $\le A_v^{O_d(1)}$. Thus every original maximal minor of the five evaluation rows has norm at most

$$
 A_v^{O_d(1)} L^{10(1+\lambda)\mathbf1_{v=\infty}-10b_v}.
$$

Indeed each row contributes a factor at most $L^{2(1+\lambda)}$ at infinity and one at finite places before the column losses. The bound follows by expansion and inversion, and also holds with coordinate forms at inactive places. Since the minors give an integral multiple of the primitive coefficient vector by Bézout, $M_Q$ is at most the product over these places of the local maxima of the minors. At finite places these maxima divide out the common prime powers, as in Section 7 of the companion proof. Hence

$$
 M_Q\le H^{O_d(1)} L^{10(\lambda+\delta_*)}.
$$

Take $\lambda>0$ with $10d(\lambda+\delta_*)<1$. The bound $L\le B\ll_d H^2 M_Q^d$ is impossible for large $K$. As before, the fifth smallest height $B_0$, if present, gives $M_Q\ll B_0^{10}$ and confines the later points to $B\le B_0^{12d}$. Thus boundedly many points occur per conic in the list.

## 4. Lines and simultaneous local clustering

For a rational line write its primitive direction as $(h,j)$ in the $(X,Y)$ chart and set $D=\max(|h|,|j|)$. A line containing two distinct rational points is rational. A component at infinity is irrelevant.

At an active finite place, if $Y$ is fixed then $q_p$ is fixed. Otherwise the line and the expansion force the maximum of the norms of the three terms

$$
 (h/j-\alpha_p)Y^2,\qquad (b-\beta_p)Y,\qquad -\gamma_p
$$

to occur at least twice, where $X=(h/j)Y+b$. Thus there are at most three possible $q_p$. At an active real place there are boundedly many possible dyadic shells for $q_\infty$ by Section 3 of the companion proof. Split by all these choices, including real signs when active, at cost $H^{o(1)}$. In one such class let

$$
 Q=\prod_{p\ \mathrm{active}}q_p,\qquad z_i=Q t_i,\qquad
 1\le t_i\le H^{O_d(1)} B_i^\delta.
$$

Here and below a product indexed by $p$ is over finite places only. Inactive prime parts together are at most $H^{O_d(1)}$. Put $R=1$ for an inactive real place and otherwise take $R$ to be the lower end of its dyadic shell. With $W=QR$ we have

$$
 W\le B_i,\qquad B_i\le H^{O_d(1)} W t_i,\qquad
 t_i\le H^{O_d(1)} W^\theta,\qquad \theta=\delta/(1-\delta).
$$

At each active place the points can be partitioned into boundedly many classes such that a pair in one class satisfies

$$
 \max(|X_1-X_2|_v,|Y_1-Y_2|_v)\le A_v^{O_d(1)}.                         \tag{3}
$$

For fixed $Y$ this is immediate from the expansion. At infinity use the two short intervals obtained by the second- or first-derivative argument of Section 3 of the companion proof. That interval conclusion uses only the expansion, before any spacing bound. At a finite place the relation $|Y_1-Y_2|_p\le A_p^{C_1}$ is an equivalence relation for a sufficiently large fixed $C_1$. There are at most two classes. Indeed three representatives would give three units $s_i=q_pY_i$ with pairwise distances greater than $A_p^{C_1}/q_p$. Interpolate the quadratic with values $\eta_p q_p/s_i$ up to errors of norm $\le A_p^{C_0}/q_p^2$ as in Section 7 of the companion proof. The interpolant of $1/s$ has integral local coefficients, and the constant term of the error has norm $\le A_p^{C_0-2C_1}$. Thus $|\gamma_p|_p\le\max(A_p/q_p,A_p^{C_0-2C_1})<1/A_p$, impossible. The expansion bounds the difference of the $X$ coordinates as well. At an inactive real place (3) holds without further splitting since $|X|,|Y|\le A_\infty^C$.

Use the common refinement of all the classes, again at cost $H^{o(1)}$. Suppose two distinct points lie in one class. Write

$$
 (x_1t_2-x_2t_1,\ y_1t_2-y_2t_1)=m(h,j),\qquad m\in\mathbb Z\setminus\{0\}.
$$

Their difference in affine coordinates is $m(h,j)/(Qt_1t_2)$. At each active finite place $|t_i|_p=1$ and the primitive direction has local norm one. Hence (3) gives $|m|_p q_p\le A_p^{O_d(1)}$. The product formula gives $|m|\ge Q H^{-O_d(1)}$. Using (3) at infinity yields

$$
 D\le H^{O_d(1)}t_1t_2.                                                   \tag{4}
$$

Subtracting the two expansions at each active finite place gives

$$
 |h-j\alpha_p|_p |m|_p q_p\le A_p^{O_d(1)}/q_p.
$$

Since $F_d(h,j)$ is the value of the binary leading polynomial, factoring at the chosen root and bounding the other factors at this place gives

$$
 \prod_{p\ \mathrm{active}}|F_d(h,j)|_p\le H^{O_d(1)} |m|/Q^2.
$$

If infinity is active, subtract the real expansions as well. This gives $|h-j\alpha_\infty||m|\le H^{O_d(1)} Q t_1t_2/R$ and thus

$$
 |F_d(h,j)|\, |m|\le H^{O_d(1)} D^{d-1}Q t_1t_2/R.
$$

If infinity is inactive, the same inequality with $R=1$ follows from $|F_d(h,j)|\ll_d H D^d$ and (3). Irreducibility ensures that the integer $F_d(h,j)$ is nonzero. Multiplying the bounds and using (4) gives

$$
 1\le |F_d(h,j)|\prod_{p\ \mathrm{active}}|F_d(h,j)|_p
 \le H^{O_d(1)}D^{d-1}t_1t_2/W
 \le H^{O_d(1)}W^{2d\theta-1}.
$$

This is impossible for $K$ large, since $2d\theta<1$ and $W\ge B_i^{1-\delta} H^{-O_d(1)}$. Thus each refined class contains at most one point. This reasoning also covers $j=0$.

The total number of points per retained family is therefore $H^{o(1)}$. By projective elimination each such point determines at most one retained equation in the family. The $O_d(H^{4d-2})$ families save at least one full power of $H$ before subpolynomial losses. This proves the large-height theorem.

## 5. The all-height theorem

**Theorem.** There are constants $\sigma,\tau,c>0$ depending only on $d$ such that the probability of the following event is $O_d(H^{-c})$. There exist a primitive zero $P$ of $F$, a nonzero integral vector $a$ and a finite set of primes $S$ with

$$
 \|a\|_\infty\le H^\tau,\qquad \prod_{p\in S}p\le H^\tau,\qquad
 t_S(a\cdot P)\le B^\sigma.
$$

For vectors satisfying the same size bound, this includes any point for which a nonzero value $a\cdot P$ has radical at most $H^\tau$. Here the radical of a nonzero integer is the product of its distinct prime factors. We do not require either the primes or the line to be fixed in advance.

We first prove a power saving uniform for a **fixed** set with $\prod_{p\in S}p\le H^{1/4}$ and the coordinate $z$. Apply the large-height theorem with $\delta=1/(20d+2)$, and fix its threshold $K$, increasing it as necessary. It remains to handle $B\le H^K$. Use the same charts as in Section 1, paying a factor $H^{o(1)}$ and slightly increasing the fixed polynomial cutoff if necessary. Throughout the rest of this counting argument $K$ denotes the resulting fixed cutoff and $H$ is the current coefficient height. Set

$$
 \nu=1/1000,\qquad \rho=\min(\delta,\nu/K).
$$

Suppose $t_S(z)\le B^\rho$. We exclude $z=0$ as before. There are only $H^{\nu+o(1)}$ positive $z$ to consider. Indeed there are at most $H^\nu$ choices for $t_S(z)$ and $H^{o(1)}$ integers supported on $S$ up to $H^K$. For the latter, count exponent vectors of sum at most $\lfloor K\log_2 H\rfloor$ by the binomial coefficient $\binom{\lfloor K\log_2 H\rfloor+r}{r}$ and use $r=O(\log H/\log\log H)$.

### 5.1. Controlling the loss at singular residues

Write $A(T)=F_d(T,1)$, $G(T)=F_{d-1}(T,1)$ as before and let $\Delta$ be the integral resultant of $A,A'$ in degrees $d,d-1$. We can discard the cases $\Delta=0$ or

$$
 \prod_{p\in S}p^{v_p(\Delta)}>H^\nu
$$

at probability cost $O_d(H^{-1})+H^{-\nu/(2d-1)+o(1)}$. For the latter event some divisor $m$ of $\Delta$ supported on $S$ satisfies $H^\nu<m\le H^{\nu+1/4}$, by adjoining prime factors successively. There are $H^{o(1)}$ choices by the preceding exponent count. Write the coefficient vector of $A$ as $b+t(T^d+1)$ with $t$ its leading coefficient, so $b$ has degree at most $d-1$ and coefficients of height $\le2H$. For each $b$ the resultant as a polynomial in $t$ has degree $D_0=2d-1$ with fixed nonzero leading coefficient $c_d$ by homogeneity and separability of $T^d+1$. For $p^k\parallel m$, factoring over the local algebraic closure shows any $t$ satisfying the divisibility lies within distance $p^{-(k-v_p(c_d))/D_0}$ of one of $D_0$ roots. Each such ball meeting the integers occupies at most a fraction $p^{-(k-v_p(c_d))/D_0}$ of the residues modulo $p^k$ by the ultrametric inequality. Thus by the Chinese remainder theorem the fraction modulo $m$ is at most $D_0^r |c_d|^{1/D_0}m^{-1/D_0}$. Since $m\le H$, counting $|t|\le H$ and summing over $b,m$ proves the cost.

For $p^k\parallel z$ with $p\in S$ write $v=v_p(\Delta)$. If $k>2v$, then $T=x/y$ is integral at $p$, $A(T)\equiv0\bmod p^k$, and $v_p(A'(T))\le v$ by the integral resultant identity. Hensel's lemma gives a root $\alpha_p$ with $v_p(T-\alpha_p)\ge k-v$ and $v_p(A'(\alpha_p))\le v$. Taylor expansion of $F(T,1,z/y)=0$ at $\alpha_p$ gives

$$
 x\equiv\alpha_p y\pmod {p^{k-v}},\qquad
 x\equiv\alpha_p y-\frac{G(\alpha_p)}{A'(\alpha_p)}z\pmod {p^{2k-3v}}.
$$

Indeed the quadratic error and the error after evaluating the linear-in-$z/y$ term at $\alpha_p$ have valuation at least $2k-2v$ before division by the derivative. The second intercept $-G(\alpha_p)z/A'(\alpha_p)$ is locally integral. We drop the prime entirely if $k\le2v$. For fixed $z$ there are at most $d^r=H^{o(1)}$ lists of roots. For a list the two congruences give ordinary linear congruences for $x$ in terms of $y$, respectively homogeneous and affine, of moduli

$$
 M_1\ge zH^{-3\nu},\qquad M_2\ge z^2 H^{-6\nu}.
$$

Indeed removing $t_S(z)$ loses at most $H^\nu$ before squaring. At the primes of $S$ we lose at most $p^{2v},p^{4v}$ respectively, including dropped primes.

### 5.2. Controlling the real strip

For $a(T)=A(T)/H$ discard the case where $|a|\le H^{-2\nu}$ and $|a'|\le H^{-\nu}$ simultaneously somewhere in $[-2,2]$. This costs $O_d(H^{-2\nu})$. On a grid of mesh $H^{-\nu}$ with $O(H^\nu)$ points, a witness gives $|a|\ll_d H^{-2\nu}, |a'|\ll_d H^{-\nu}$ at a grid point by the uniform second derivative bound. Fixing the coefficients except the linear and constant terms and counting them in that order gives the estimate.

In a dyadic shell $L\le B<2L$ with $z$ fixed we now have the following two strip estimates.

* For fixed leading part, at most $O_d(1)$ intervals of length $\ll_d H^{3\nu}z$ for $x$ at each given $y$.
* For fixed top two parts, at most $O_d(1)$ affine strips $|x-\alpha y-\beta z|\ll_d H^{6\nu}z^2/L$.

When $L/z\le H^{3\nu}$ both bounds follow from the whole box with zero slope and intercept. Otherwise $|y|=B$ and $|T|=|x/y|\le1$. We have $|a(T)|\ll_d z/L$, so $|a'(T)|\ge H^{-\nu}$. On a neighborhood of radius $c_d H^{-\nu}$ the derivative keeps its sign and at least half its magnitude by the second derivative bound. The intermediate value theorem gives a real root $\alpha$ at distance $\ll_d H^\nu z/L$ from $T$. We have $|a'(\alpha)|\ge H^{-\nu}$. Taylor expansion of $a(T)+(z/y)G(T)/H=O_d((z/L)^2)$ gives the second strip with $\beta=-G(\alpha)/A'(\alpha)$ and error $\ll_d H^{3\nu} z^2/L$ after multiplying by $y$.

Combining the first strip with $M_1$, for each fixed $z$ the union of candidate pairs $(x,y)$ over all retained equations in this shell has size

$$
 \ll_d \min(L^2,H^{d+1+6\nu+o(1)}L).                                      \tag{5}
$$

Indeed there are $O_d(H^{d+1})$ leading parts and $O(L)$ values of $y$. The congruences for the first estimate depend only on that leading part and $z$.

### 5.3. Moderate-height count

Here we give details adapting the incidence lattice of *Integral zeros of random plane curves have probability of order 1/H*, polynomial-range argument, to a fixed nonunit $z$. Use dyadic shells with $L\le C_d H^{2d-2}$. Exclude singular forms as in Section 1 once, before all counts.

At a point $P$ the lattice of degree-$d$ integral forms vanishing at $P$ has rank $N-1$ and covolume $\asymp_d L^d$, being the kernel of pairing with the primitive degree-$d$ monomial vector. Let $s$ be the dimension spanned by lattice points of height $\le H$. Write $D$ for the product of the first $s$ successive minima in coefficient sup norm. The count of forms there is $\ll_d H^s/D$. In fact the lattice in that span has covolume comparable to $D$ by Minkowski's second theorem, and covering radius $O_d(H)$ by rounding in the independent minimizing vectors. Translate a fundamental Voronoi region at each counted point to get the bound by volume. We need only points admitting a smooth form within the box.

At $s=1$ the primitive equation is fixed up to sign. By (5) the number of possible primitive equations over all moderate shells is $\ll_d H^{3d-1+6\nu+o(1)}$ for fixed $z$. Allowing at most $2H$ signed multiples and dividing by the box size still gives $\ll_d H^{-3+6\nu+o(1)}$, since $N-3d\ge3$.

For $s\ge2$ there is no common component by the smooth member and independence. Let $k$ be the dimension on restricting the span to a generic line, $2\le k\le d+1$, and put $n=2d+2-k$. We use

$$
 L\ll_d H^n,\qquad L\ll_d D H^{n-k},\qquad
 s\le1+k(k-1)/2\quad\text{if }k\le d.                                     \tag{6}
$$

Here is a proof to specify the projective version. A generic line misses the finite base locus, so the restricted binary system is base-point-free. Multiplying a nonzero binary space by both variables increases dimension by at least one, with equality only for a fixed factor times a full binary space. To see this, dehomogenize to a space $U$ of polynomials in $t$. The highest degree increases in $U+tU$. In case of growth one the space $U'=\{g\in U:tg\in U\}$ has dimension $\dim U-1$. For $\dim U>1$, $U'+tU'=U$ by the growth bound, so induction from dimension one proves the assertion. Consequently a base-point-free space grows by at least two until full.

On the generic line $\ell=X+uY-vZ=0$, over $\mathbb Q(u,v)$, filter the original span by divisibility by $\ell^i$, and let $U_i$ be the restrictions after dividing that part by $\ell^i$. The dimensions sum to $s$ and $\dim U_0=k$. Differentiating $\ell^i G$ in $u,v$ preserves the extended span and gives $YU_i+ZU_i\subset U_{i-1}$ after division and restriction for $i\ge1$. When $k\le d$, $\dim U_1=k-1$ would force $U_0$ to have a nonconstant common factor, so $\dim U_1\le k-2$. Subsequent positive dimensions drop by at least one, giving the last inequality of (6).

Multiply the restricted system by monomials of degree $d+1-k$. The resulting space is full of dimension $n$ by binary growth. Choose $n$ independent rows starting with $k$ distinct restrictions of minimizing forms multiplied by $Z^{d+1-k}$. Their determinant is a nonzero polynomial in $u,v$ with height $\ll_d H^n$ and also $\ll_d D H^{n-k}$ by expansion. At $v=(x+uy)/z$ the rows have a common zero $[y:z]$, so the determinant is divisible by $zv-x-uy$. The factor height bound of Section 1 of the companion proof gives (6).

For $k\le d$, counting $O(L^2)$ pairs at fixed $z$ and applying (6) gives a probability bound

$$
 \ll_d H^{-N+s+n-k}L\ll_d H^{-N+s+2n-k}.
$$

For $d\ge5$ this is $O_d(H^{-1})$ by substituting $s\le1+k(k-1)/2$ and checking the convex quadratic exponent at $k=2,d$. For $d=4$, $k=3,4$, replace one factor $L$ in the first bound by $H^{5+6\nu+o(1)}$ using (5). The resulting exponent is at most $-1+6\nu+o(1)$. For $d=4,k=2$ we have $s=2$ and $D\gg_d L^{1/4}$ by the two-form elimination bound on the independent minimizing forms, which have no common factor. The bound is $\ll_d H^{-13} L^{7/4}\ll_d H^{-5/2}$.

When $k=d+1$ put $m=N-1-s$. Here $L\ll_d H^{d+1}$ and $D\gg_d L$, which gives $O_d(H^{-1})$ when $m\ge d+1$. Let $M$ be the first minimum of the rank-two integral lattice of linear forms through $P$. Its covolume is comparable to $L$, so $M\ll\sqrt L$ and the second minimum is $\ll L/M$. Products of two independent such linear forms with all degree-$(d-1)$ monomials span the point ideal in degree $d$, by changing coordinates. Completing the minimizing list by $m$ such products and comparing covolumes gives

$$
 D\gg_d L^{d-m} M^m.
$$

For $m\le d-2$ we get a probability bound $\ll_d H^{-m-1}L^{2-d+m}\ll_d H^{-1}$.

For $m=d-1,d$ group $M$ dyadically. At fixed $z$ there are $\ll_d H^{o(1)} L M^2$ pairs in such a class. Indeed a primitive shortest line $a x+b y+c z=0$ has $g=\gcd(a,b)\mid z$, since $\gcd(g,c)=1$. The pair $(a,b)$ is nonzero since $z\ne0$. Write $l=\max(|a|,|b|)/g$. For each $g\mid z$ and $1\le l\ll M/g$ there are $O(l)$ choices for the reduced pair, $O(M)$ choices for $c$ and $O(1+L/l)$ solutions by the step vector. Summing gives the bound, using the elementary divisor estimate for $z\le H^K$. The probability contribution is therefore

$$
 \ll_d H^{-m-1+o(1)} L^{1-d+m} M^{2-m}.
$$

At $m=d-1$ this is $\ll_d H^{-d+o(1)}$. At $m=d$ use $L\ll_d H M^d$ from two-form elimination on the line and a smooth form and $L\ll_d H^{d+1}$. The bound becomes $\ll_d H^{2-d+o(1)}$. The dyadic sums cost only logarithms. This finishes the moderate range at cost $\ll_d H^{-1+6\nu+o(1)}$ for fixed $z$.

### 5.4. The rest of the polynomial range

For $L>C_dH^{2d-2}$ at most one smooth form with given top two parts can vanish at any one point. Otherwise the nonzero difference divided by $Z^2$ would be a degree-$(d-2)$ form of height $\le2H$ through that point, contradicting projective elimination for $C_d$ large. Discard forms whose restrictions to either coordinate axis $X=0$ or $Y=0$ have rational projective roots at cost $O_d(H^{-1})$ by the binary factor count. All exclusions are made once.

For fixed $z$, top two pieces, real strip and local root list, split the range of $y$ into $O_d(H^{13\nu})$ intervals of length at most $L H^{-13\nu}$. The determinant of the rows $(x,y,1)$ for any three candidates in a piece is divisible by $M_2$ by the common affine congruence. Its ordinary size is $\ll_d H^{-7\nu} z^2$ by subtracting the common real affine function and using the short interval. This is smaller than $M_2$ for large $H$. Thus each piece is collinear before choosing the remaining coefficients.

A singleton costs one equation. On a line through two points, after a possible coordinate swap write $q y=p x+b$ with nonzero $q$, $|p|,|q|\ll L$, $|b|\ll L^2$ from coordinate differences. Then $x$ is nonzero and divides the nonzero integer $q^d F(0,b/q,z)$ by the axis exclusions and the integral polynomial obtained by substitution. This integer has polynomial size in $H$, hence $H^{o(1)}$ signed divisors, and is determined by the remaining $d-1$ coefficients of $F(0,Y,Z)$ once the two leading parts are fixed. Each first coordinate determines the point, hence at most one smooth equation. Thus for fixed $z$ the cost, including all local lists and dyadic shells, is

$$
 \ll_d H^{2d+1+13\nu+d-1-N+o(1)}\le H^{-3+13\nu+o(1)}.
$$

Summing over $H^{\nu+o(1)}$ choices of $z$, adding all earlier exclusions, chart changes and the large-height theorem, we have proved a uniform bound $O_d(H^{-c_0})$ for the fixed-set, one-coordinate event with exponent $\rho$, where we may take $c_0=\nu/(4d)$.

### 5.5. Choosing the primes and line after the equation

Take $\tau=c_0/(4(dN+4))$, $\sigma=\rho/2$. First count $B\le H^{1/6}$ by the elementary $O_d(H^{-1/2})$ point union bound. For each $a$ use the same matrix as in Section 5 of the companion argument. The transformed primitive point has height $B'\ge B^{1/2}$ for $B>H^{1/6}$ and $H$ large. Its last coordinate divides $a\cdot P$ when the latter is nonzero, so its part outside $S$ is at most $(B')^\rho$. If $a\cdot P=0$ the last coordinate is zero as well. The coefficient height after injective substitution is at most $T=\lceil C_d H^{1+d\tau}\rceil$. There are $O(H^{3\tau})$ vectors and at most $H^\tau$ sets, by encoding each set by its squarefree product. Applying the uniform estimate at height $T$ costs

$$
 \ll_d H^{4\tau} T^{N-c_0}H^{-N}
 \ll_d H^{-c_0+(dN+4)\tau}.
$$

Taking $c=c_0/2$ proves the theorem.

## 6. Scope of this extension

The method allows the ordinary absolute value and many prime powers to contribute jointly to the local approximations. The required inequality is on the remaining part of one linear form. There is no general reason for a rational point to give such a form with small coefficients and a prime set of small product. In fact, for fixed $H$ and increasing $B$, there are only $O_{H,\epsilon}(B^{\sigma+\epsilon})$ allowed values for each fixed nonzero form on points of height at most $B$, by counting its outside part and powers of finitely many primes. Each value fixes at most $O(B^2)$ triples. Thus the argument still misses most possible primitive triples by height, and it does not settle the unrestricted Poonen–Voloch conjecture.

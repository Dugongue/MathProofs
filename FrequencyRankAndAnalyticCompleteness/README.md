# Analytic completeness for finite sums of linear exponentials

**Theorem.** Let $\ell_1,\ldots,\ell_N$ be distinct nonzero complex linear forms of two variables. Suppose they span a two-dimensional space over $\mathbb C$ and a space of dimension at least three over $\mathbb Q$. For any integer $c$ set

$$
F=c+\sum_{j=1}^N e^{\ell_j}.
$$

Solvability of finite polynomial systems with coefficients in $\mathbb Z[F]$ over $\mathcal O(\mathbb C^2)$ is $\Sigma^1_1$-hard under computable many-one reductions. One fixed template with one varying integer suffices. If $F$ has computable Taylor coefficients the problem is $\Sigma^1_1$-complete. The result also holds in additional variables on which $F$ does not depend.

For example, take

$$
F=6+2\cos x+2\cos y+2\cos(\sqrt2(x+y)).
$$

It has rational Taylor coefficients, every mixed derivative at zero is integral and its range on the real plane lies in $[0,12]$. The integrality follows since only even total orders contribute. Both the three-frequency example with a single common one-point and cases with an infinite common period group are covered by the theorem.

The statement is for each fixed list. No uniform test for rational relations among computable frequencies is used. We adapt the interpolation method of [*Polynomial equations at the top of the analytical hierarchy*, §4](https://hexagonmath.org/pdf/2612.00734v1). The principal difficulty for an infinite common period group is to force progress along a sequence whose indexing has an unknown integral slope and offset.

## 1. Recovering a triple

Use unknown units $U_j$ with sum $F-c$. By [Borel's independence theorem](https://doi.org/10.4153/CJM-1976-094-9), pairwise nonproportional entire units are linearly independent over the complex constants. Restriction to a generic line suffices, since for every nonconstant ratio the differential is nonzero on a dense open set. Choose a common point and a direction avoiding all the kernels. Thus each known term requires at least one matching proportional summand. There are exactly $N$ summands, so the $U_j$ are a permutation of the prescribed exponentials.

Choose a fixed integral $3\times N$ matrix whose three rows produce Laurent monomials in the $U_j$ with exponent forms $M_1,M_2,M_3$ of complex rank two and rational rank three **for every permutation**. Indeed, for each permutation there is a nonzero polynomial in the matrix entries expressing a complex $2\times2$ minor and another expressing a rational $3\times3$ minor in coordinates in a fixed rational basis of the span. The product of these finitely many polynomials is nonzero, so there is an integral choice off its zero set. Laurent monomials are available by adjoining inverses.

Each resulting plane

$$
\Pi=\{(M_1(z),M_2(z),M_3(z))/(2\pi i): z\in\mathbb C^2\}
$$

intersects $\mathbb Z^3$ in either zero or the multiples of one primitive vector. Two independent integral points would give an integral normal, contradicting rational independence. We will make a further fixed unimodular integral row change of the triple, which acts on all these planes and their integral points by the same matrix. Write $p,q,r$ for the transformed units. We arrange that no transformed plane contains $(0,0,1)$. Then its first two coordinates give an isomorphism with $\mathbb C^2$ and we may write

$$
p=e^{2\pi i x},\qquad q=e^{2\pi i y}.
$$

The coordinates here serve only in the proof. None are named in the equations.

## 2. Common tools

All ideal memberships mean polynomial equations with new multipliers. Modulo $q-1$ the ring is the product of the entire-function rings on the horizontal lines $y=n$ for $n\in\mathbb Z$. Arbitrary families extend from this closed analytic subset by the extension theorem on Stein space, and the kernel follows by simple-zero division. The vertical lines $x=m$ and diagonals $x+y=k$ work the same way with $p-1$ and $pq-1$. See [§4 of the interpolation reference](https://hexagonmath.org/pdf/2612.00734v1#page=33).

Taking the quotient by $p-1$ on each horizontal line gives all functions on the grid by entire interpolation and simple-zero division. Thus, with

$$
I=(p-1,q-1),\qquad J=I+(r-1),
$$

membership in $I$ means vanishing everywhere on the grid and membership in $J$ means vanishing where also $r=1$. Such points are called marks. Adding any finite list of generators to $I$ likewise tests vanishing on the corresponding subset by pointwise division.

Arbitrary sequences of complex constants on each family of lines are existentially available. On a line a unit $b$ for which $b-1$ is a unit is constant by Picard, and any constant is a sum of two constants omitting zero and one. Impose the equations in the corresponding quotient.

Suppose on each horizontal line an available ideal $L$ tests vanishing at a single integer $x_0$ which may vary with the line. For a constant $s$ on that line impose

$$
U\text{ a unit},\qquad U-1\in L,\qquad p-1=(U-1)W,\qquad W-s\in L.
$$

This defines exactly the nonzero integers. Indeed, $U$ is nonconstant with simple one-points contained in $\mathbb Z$. Write $U=e^g$ with $g(x)=\sum_{j\ge0}a_jx^j$ entire. Fourier coefficients and the mean-value property give for $j\ge1$

$$
|a_j|R^j/2\le\operatorname{mean}_{|x|=R}|\operatorname{Re}g|
=2T(R,U)-\operatorname{Re}g(0),
$$

where $T$ is the Nevanlinna characteristic. A nonzero coefficient of order at least two would imply at least quadratic growth of $T$, whereas the integrated counting function of the one-points is $O(R+\log R)$. Hence one would have deficiency one along with the two omitted values zero and infinity, violating [Nevanlinna's defect relation](https://people.math.harvard.edu/~siu/math213a/second_main_theorem_of_nevanlinna.pdf#page=2).

Consequently $U=e^{\lambda(x-x_0)}$ and $x_0+2\pi i/\lambda$ is integral. Derivatives at $x_0$ give $s=W(x_0)=2\pi i/\lambda$. Conversely, any nonzero integer $s$ works by taking $\lambda=2\pi i/s$ and dividing. Use a disjunction with zero by an idempotent selector on each line, and then Lagrange's four squares theorem, to obtain arbitrary integer and natural sequences. All witnesses extend independently. The vertical test is identical.

Use the standard $\Sigma^1_1$-complete index set of ill-founded primitive recursive trees on the naturals, with the empty node included. The relation that $v$ is an immediate child of $u$ in tree $e$ is uniformly computable. By Davis–Putnam–Robinson–Matiyasevich a fixed polynomial $P(e,u,v,\mathbf w)$ expresses it by existential natural witnesses. See [the interpolation reference, Theorem 4.10](https://hexagonmath.org/pdf/2612.00734v1).

## 3. At least one plane has no nonzero integral point

Choose the row change so that the first and second coordinates of every primitive period vector in the finite list are both nonzero. For example take first row $(1,t,t^2)$ off finitely many exceptional integers, then add a suitable multiple of this row to the second standard row, keeping the third standard row. This also guarantees the required projection property for every plane.

Impose

$$
p-1=ab,\qquad q-1=hd,\qquad a,h\in J,\qquad r-1\in(a,h).
$$

On any vertical line containing a mark, $a$ vanishes identically. Indeed the product vanishes there, and $a,b$ cannot vanish together even at one point by simplicity. Likewise $h$ vanishes on every horizontal line through a mark. A nonzero period vector $(v_1,v_2,v_3)$ would force a mark at $(v_1,0)$ by the final membership, contrary to the marks being precisely the multiples of $(v_1,v_2)$.

We are left with a unique mark at the origin. The same argument shows that $a,h$ are the two coordinate functions times units. Conversely $a=x,h=y$ work since $r-1$ vanishes at the origin and thus belongs to $(x,y)$. On each horizontal line $(a)$ supplies the integer test, and on each vertical line $(h)$ does so.

Choose vertical, horizontal and diagonal constant sequences $A_m,B_n,D_k$ represented by unknowns $A,B,D$ and impose

$$
A,B\in J,\quad A+B-D\in I,\quad r-1\in I+(A,B).
$$

Then $A_m+B_n=D_{m+n}$ and $A_0=B_0=0$, so $A_j=B_j=D_j=\delta j$ by additivity. The last condition forces $\delta\ne0$. With horizontal natural sequences $X,\mathbf W$ and a vertical natural sequence $Y$, impose

$$
X-Y\in I+(A-B),\qquad B P(e,X,Y,\mathbf W)\in I+(A-2B).
$$

This gives $Y_n=X_n$ and requires $X_{2n}$ to be a child of $X_n$ for every nonzero $n$. Reading the powers of two gives an infinite branch after prepending ancestors. Conversely take $\delta=1$ and put the node at depth $v_2(|n|)$ from a branch at $n\ne0$, with arbitrary value at zero and suitable witnesses. This proves the reduction in the first case.

## 4. Every plane has a nonzero period

Fix a primitive vector $v$ from one plane. Take an integer row $\alpha$ satisfying $\alpha v=1$ and nonzero on every listed primitive vector $v'$. This is possible by avoiding finitely many proper affine hyperplanes in a rank-two affine lattice. In the annihilator of $v$ choose a basis $\beta,\gamma$ with $\beta v'\ne0$ for every $v'$ nonparallel to $v$. Start with any basis and add an appropriate multiple of its second row to its first. Use the unimodular change with rows $\alpha,\beta-\alpha,\gamma$. Thus the first coordinate of every period generator is nonzero, as required for projection, and the chosen one becomes $(1,-1,0)$.

Use horizontal, vertical and diagonal constant sequences $H_n,V_m,D_k$. Adjoin a square root $S$ and impose

$$
H-V-D\in I,\quad D\in J,\quad S^2=pq,\quad 1\in I+(S+1,D).
$$

The origin is marked, so $D_0=0$. Therefore $V_{-n}=H_n$ and $H_n-H_{-m}=D_{m+n}$. It follows that $D$ is additive on the indices and

$$
H_n=\delta n+\eta,\qquad V_m=\eta-\delta m,\qquad D_k=\delta k.
$$

At the origin the final membership forces $S=1$, so on the entire grid $S(m,n)=(-1)^{m+n}$ by connectedness and uniqueness up to global sign. Thus $D_1\ne0$. In particular $\delta\ne0$. At a mark arising from $v'$ the diagonal index is $\beta v'$, which must be zero. By choice of $\beta$ the primitive vector must be $\pm v$. Hence the marks are precisely

$$
\{(-n,n):n\in\mathbb Z\}.
$$

Conversely for the chosen permutation all these requirements hold for any nonzero slope and any offset, using $S=e^{\pi i(x+y)}$.

In the horizontal quotient $L=(p-1,r-1)$ now tests vanishing at $x=-n$ on the $n$th line. Impose the integer test on $H$ so that $\delta,\eta$ are integers. The image of $H$ is an unknown arithmetic progression. To obtain an infinite forward trajectory inside it, use

$$
f(t)=\begin{cases}t+t!&t>0,\\t&t\le0.\end{cases}
$$

Require a horizontal integer sequence $B_n=f(H_n)$. Encode $H=H^+-H^-$ and $B=B^+-B^-$ on the horizontal lines with natural sequences and apply Davis–Putnam–Robinson–Matiyasevich to the computable graph relation on these four naturals, with horizontal natural witnesses. Choose horizontal natural sequences $X,\mathbf W$, a vertical constant sequence $Y$, and impose

$$
X-Y\in J,\qquad Q(e,H^+,H^-,X,Y,\mathbf W)\in I+(V-B),
$$

where the fixed polynomial $Q$ expresses by existential natural witnesses the computable relation that **if** $H^+>H^-$ **then** $Y$ is a child of $X$ in tree $e$. Indeed $Y_m=X_{-m}$ is automatically natural by the first condition. For each $n$ there is at most one $m$ with $V_m=B_n$, so horizontal witnesses suffice. Thus if $H_n>0$ and $H_j=f(H_n)$, then $X_j$ must be a child of $X_n$.

Start with any label $H_n\ge|\delta|$. Its factorial is divisible by $|\delta|$, so the new label $f(H_n)$ lies in the same progression and is strictly larger. Iterating gives an infinite chain and hence an infinite branch.

Conversely set $H_n=n$. The graph $n\mapsto n+n!$ on positive integers is a disjoint union of rooted rays, since the map is strictly increasing and every predecessor is smaller. Label each ray by the same infinite branch, put arbitrary natural values at nonpositive indices, set $Y_m=X_{-m}$ and choose witnesses on each horizontal line. This proves hardness.

## 5. Upper bound and scope

For computable $F$, existentially quantify arrays of fast Cauchy names of the Taylor coefficients of the unknowns. Entire convergence is arithmetical in the arrays by boundedness of finite partial sums of the absolute majorant on each integral polydisc. Equality and coefficient identities using finite convolution are also arithmetical. Restriction to the active two-dimensional plane and pullback prove the assertion for extra variables.

The theorem leaves open the case of two independent linear exponentials alone. A finite sum of rational rank two and complex rank two can be expressed as a Laurent polynomial in two independent linear exponentials by clearing denominators. This observation does not settle that case.

# Excluding weak profiles at the first reciprocal shell

This informal result combines [the shell analysis](StationarySpectrum.md) with [the four-direction exclusion](DirectionalStrain.md) and a matrix constraint on the detuning of the frequencies. We retain the exact universal constants throughout.

Let a periodic intensity $f=u^3$ satisfy [Periodic intensity](PeriodicIntensity.md) with mean one and $v-\alpha u$ constant. Put $C=C_{\rm LO}$, $U=-e_{\rm UEG}$, $\alpha=4C/3$, $d=1-\langle u\rangle$ and $k_*^2=12\pi/\alpha$. Write $\lambda$ for the length of the shortest nonzero reciprocal lattice vector measured in **radians** per length divided by $k_*$. This uses the whole lattice, even vectors with zero Fourier coefficient.

**Theorem.** There is an absolute $\delta>0$ such that
$$
d<\delta,\qquad \lambda\ge1-\delta
\quad\Longrightarrow\quad u=1,\qquad C=U .
$$
This holds for arbitrary period shapes and requires no periodicity of the point configurations. We obtain no numerical value of $\delta$. In particular the conclusion uses no assumed rate relating the two small parameters.

## What a contrary sequence would imply

Suppose nonconstant profiles have $d\to0$ and $\liminf\lambda\ge1$. Write $w=u-1$, $\epsilon=\sqrt d$ and $s=|k|^2/k_*^2$ for reciprocal wave vectors $k$. The reduction to a finite shell in [the shell analysis](StationarySpectrum.md) up to and including its equation (3) applies. Indeed the only frequency bound required up to that equation is uniform separation and the fact that the limiting lattice has no vector shorter than one in the rescaled coordinates. We do **not** use the subsequent estimate on negative detunings. We have
$$
w=\epsilon Y+\epsilon^2 Z,\qquad
(s-1)w_k=(w^2+w^3/3)_k,
$$
with $Y$ on the shell converging to length one and $Z$ off it. The coefficient sums in absolute value are uniformly bounded. In particular $w=O(\epsilon)$ uniformly. On the common lattice indexing the leading polynomial $y$ satisfies
$$
\langle y^2\rangle=1,\qquad
\sum_p |y_p|^2 p p^\top=I/3
$$
where the limiting shell vectors $p$ are unit vectors. We can also use $\|w\|_{C^2}=O(\epsilon)$ and $\|Z\|_{C^2}=O(1)$. For the first apply interior elliptic estimates to $-\Delta w=k_*^2(w+w^2+w^3/3)$, first obtaining $C^{1,\gamma}$ control from bounded right side, then $C^{2,\gamma}$ control by Schauder estimates with $0<\gamma<1$. For the second the equation for $Z$ has right side after applying $-\Delta/k_*^2-1$ equal to $(w^2+w^3/3)/\epsilon^2$ with the finite shell projected out, uniformly bounded in $C^{0,\gamma}$.

As $\langle u^4\rangle+2\langle u\rangle=3U/C$ for every member of the sequence, passage to the limit gives $C=U$. Consequently each member satisfies
$$
2\langle w^3\rangle+\langle w^4\rangle=0 . \tag{1}
$$
We still have to exclude nonconstant profiles in this equality case. By [the four-direction exclusion](DirectionalStrain.md) at least five opposite pairs of the limiting shell are active, since terms with coefficients tending to zero give an $o(\epsilon)$ error through two derivatives. Normalizing the leading variance to one changes the amplitude only by a factor tending to one.

## Geometry of five or more active pairs

View the limiting lattice modulo twice itself as a three-dimensional vector space over the field of two elements. Different shortest pairs represent distinct nonzero classes. Otherwise a shortest vector could be halved or two nonopposite shortest vectors would have a nonzero half-difference shorter than one. Among five classes there are two disjoint pairs with equal sums, since there are ten pairs and only seven nonzero sums. Choose the corresponding four unit representatives. Every signed half-sum belongs to the lattice. Its mean squared length under independent signs is one, so some signed half-sum must vanish. Otherwise all have length exactly one, forcing all pairwise dot products to vanish by averaging against sign products.

We can therefore apply the rectangular lattice construction of [the shell analysis](StationarySpectrum.md) from the four active representatives summing to zero. Its eight half-diagonals are active and are supplemented only by axes of length one. At least one and at most two axes have length one. Isotropy gives equal weights on the four half-diagonal pairs and positive weight on each unit axis, as in that proof. Thus **every shell coefficient is active**. Moreover the matrices $pp^\top$ for one representative of each pair are linearly independent. Indeed the three off-diagonal entries of a vanishing combination force the four half-diagonal coefficients to agree. The diagonal entry along an absent axis then forces that common coefficient to vanish, leaving just independent coordinate projections.

## Controlling the detuning without assuming a rate

Let $L$ be the periodic Hartree energy per volume minus $C$ times the density power average. Write $L_j$ for its density derivatives at $f$ on mean-zero arguments. For symmetric matrices $A$ put $g_A=A:D^2 f$ and
$$
R(A,B)=-L_2(g_A,g_B).
$$
For $A\ge0$, $R(A,A)\ge0$. Indeed a common Gaussian translation of covariance $2tA$ changes the density to $f+t g_A+O(t^2)$ while preserving the point energy, as in [the mixed strain test](MatrixForces.md). The comparison is sharp initially and $L_1$ vanishes on mean-zero arguments. This holds also for singular covariance by continuity.

Differentiating the first variation at translated densities twice in a unit direction $e$, keeping the test $g_B$ fixed, gives
$$
R(ee^\top,B)=L_3(\partial_e f,\partial_e f,g_B)
=\tfrac{2\alpha}{9}\langle f^{-5/3}(\partial_e f)^2 g_B\rangle .
$$
In particular $R(ee^\top,ee^\top)=10\alpha\langle(\partial_e u)^4\rangle=O(\epsilon^4)$ by the same mixed strain test. Using $\Delta w=-k_*^2 w+O(\epsilon^2)$ gives
$$
R(ee^\top,I)=-6\alpha k_*^2\langle w(\partial_e w)^2\rangle+O(\epsilon^4).
$$
Summing over a basis yields $R(I,I)=O(\epsilon^4)$ since
$\langle w|\nabla w|^2\rangle=-\langle w^2\Delta w\rangle/2=O(\epsilon^4)$ by (1). Both $I\pm ee^\top$ are positive semidefinite. Expanding the two nonnegative diagonal values there proves
$$
R(ee^\top,I)=O(\epsilon^4)
$$
uniformly in $e$.

It follows by integration by parts that $\langle w^2\partial_e^2 w\rangle=O(\epsilon^4)$. In Fourier variables we may replace $w^2$ by $w^2+w^3/3$ at this accuracy, then use the coefficient equation. The off-shell contribution is $O(\epsilon^4)$ by the bound on $\epsilon^2 Z$ through two derivatives and $\|w^2+w^3/3\|_\infty=O(\epsilon^2)$. Thus
$$
\sum_{k\ {\rm on\ shell}}(s-1)|w_k|^2\,kk^\top=O(\epsilon^4).
$$
The rank-one matrices for separate pairs have uniformly bounded left inverse as a family of columns by the limiting independence just proved. Since each $|w_k|$ on the shell is bounded below by a positive constant times $\epsilon$, this gives $s-1=O(\epsilon^2)$ separately for **every** shell mode. In particular $(Y^2)_{\rm shell}=O(\epsilon)$ by the equation.

## Final contradiction

One unit axis is now impossible by the unique two-term representation of a half-diagonal given in [the shell analysis](StationarySpectrum.md), since $(y^2)_{\rm shell}=0$. For two unit axes, the phase calculation there applies verbatim. Its inputs are nonzero limiting coefficients, isotropy and $(Y^2)_{\rm shell}=O(\epsilon)$. It gives
$$
\langle Y^3\rangle=O(\epsilon^2),\qquad
X=\langle y^4\rangle=7/4,\qquad
H=\sum_{|p|>1}\frac{|(y^2)_p|^2}{|p|^2-1}=13/36 .
$$
On each off-shell index $Z$ converges in coefficients to $z$ with $z_p=(y^2)_p/(|p|^2-1)$. Thus $\langle Y^2 Z\rangle\to H-1$, using only finitely many indices. Divide (1) by $\epsilon^4$ and expand to obtain
$$
0=6(H-1)+X=-25/12 ,
$$
a contradiction. This proves the theorem. It leaves open profiles with substantial contrast, reciprocal lattices with shorter vectors, and the case without the force equation.

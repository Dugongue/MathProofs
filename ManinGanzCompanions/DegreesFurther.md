# Testing degrees on an abelian surface or a fifth power of an elliptic curve

*Research draft. This compresses the [earlier degree theorem](https://github.com/Dugongue/MathProofs/blob/6f47b06a3418d05e226668fbf3ce74c34825bf5e/ManinGanzFinitePrecision/MapsFurther.md) and supplies a general transfer from a subgroup test in a free group. It uses no conjectural arithmetic.*

## 1. Results

There is a fixed smooth simply connected complex projective variety $W$ of Kodaira dimension zero, a fixed very ample line bundle $A$ and a fixed embedded **abelian surface** $B=E^2$ such that
$$
 \mathcal D=\{\deg_A(gB)\mid g\in\operatorname{Aut}(W)\}
$$
is c.e.-complete. All data are defined over $\mathbb Q$. All answers agree over every characteristic-zero field. One may instead require the full geometric automorphism group to be finitely generated and take $B=E^5$, in this case with trivial normal bundle. In both versions hardness persists on a computable sequence of input integers each lying in $\mathcal D$ modulo every positive integer.

More generally, the transfer below gives **Turing equivalence** between the degree spectrum and the relevant subgroup membership problem. In the surface version there is a direct polynomial formula for the integer testing any word, without sieving. Here dimension two or five refers to the moving subvariety. The ambient dimension can be large.

## 2. Geometric inputs and the transfer problem

Use the endpoint systems of [the unpinned group paper, §3](https://github.com/Dugongue/MathProofs/blob/6f47b06a3418d05e226668fbf3ce74c34825bf5e/ManinGanzFinitePrecision/AlgebraFurther.md). Recall
$$
 \Gamma=\langle a,b\rangle,\qquad
 L=\langle x=b,y=aba^{-1},z=a^2\rangle,\qquad
 q_0\colon L\to K=\langle d,d'\rangle,\quad
 (x,y,z)\mapsto(d,d',1).
$$
Here $\Gamma,K$ are free of rank two, $L$ is the index-two subgroup of even $a$ exponent, and $\sigma$ denotes the section sending $d,d'$ to $x,y$. For a normal subgroup $N$ in the group construction the full pair of terminal inputs $\ell_-,\ell_+\in L$ ranges exactly over the pairs with
$$
 q_0(\ell_+)q_0(\ell_-)^{-1}\in N.
$$
Pinning the first endpoint value to one gives the single-input test $q_0(\ell_+)\in N$. The proof below applies whenever these are the full allowable projections and the repeated copies and fixed copies described below can be provided. For the hard example use the cited paper's $N$ and sequence $u_i$ with c.e.-complete membership and images in the image of $N$ in every finite quotient of $K$.

Use the rank-five K3 surface $S$ of the extra vertices of type $\phi$. As in [the lattice argument](https://github.com/Dugongue/MathProofs/blob/5beae12eb59103a5403d653d1a71af0588a0e282/ManinGanzPointOrbits/RefPicard.md), its coordinate classes $H_i$ have square zero and pair to two with one another. They are orthogonal to the two exceptional curves $C,D$. Additional triples with their first label identified with the same terminal input supply any desired number of copies acted on identically. Triples with first label pinned give fixed copies. The first label is faithful, so these additions do not change the solution group.

**A fibre with a rational point.** We can choose this surface so that a smooth coordinate fibre $E$ of $H_3$ has a rational point. In the seven-dimensional cubic parameter space with fixed conics used in the lattice argument, take the incidence of the triquadric with a point of the torus. This is rational, since the coefficient of $xyz$ is determined freely by the point and the other six coefficients. It dominates the cubic space, since a general triquadric has a dense torus open. Restrict to the open where the corresponding $H_3$ fibre is smooth of bidegree $(2,2)$ and misses both nodes. This is nonempty by generic smoothness of the pencil. The geometric generic rank of the pulled-back K3 family remains five, since extending algebraically closed fields does not enlarge the discrete K3 Picard group. Applying [Maulik–Poonen, Theorem 8.3](https://arxiv.org/pdf/0907.4781#page=19) on this rational base and Hilbert irreducibility as in the lattice argument gives a rational point of the open with rank five and all stabilizer conditions. The marked point makes $E$ an elliptic curve.

**Columns.** Recall [the degree paper, §3](https://github.com/Dugongue/MathProofs/blob/6f47b06a3418d05e226668fbf3ce74c34825bf5e/ManinGanzFinitePrecision/MapsFurther.md). Put
$$
 \rho(a)=\begin{pmatrix}1&2\\0&1\end{pmatrix},\quad
 \rho(b)=\begin{pmatrix}1&0\\2&1\end{pmatrix},\quad
 (s,t)^t=v(\ell)=\rho(\ell)(1,0)^t.
$$
The translated fibre class is $stH_1+(t^2-st)H_2+(s^2-st)H_3$. The column is primitive with $s$ odd and $t$ even. It determines $q_0(\ell)$, since its stabilizer up to sign in $L$ is $\langle z\rangle$. Recognition and recovery are effective. To reduce any primitive column of this parity, subtract even multiples of the smaller entry from the larger until the larger in absolute value strictly decreases, using nearest even multiples. The entries cannot tie by parity. This ends at $(\pm1,0)^t$ and gives a word of $\Gamma$. If that word has odd $a$ exponent, multiply it on the right by $a$ to obtain an $L$ representative. Schreier rewriting gives its image under $q_0$.

At an unused rational level of the product blowup model use the selected fibres $E$ and fix rational points elsewhere. The very ample embedding is obtained from an external product polarization by lifting through the blowups, so on the unused level it restricts to a fixed positive multiple of that polarization. On copies of $S$ we can prescribe the degrees on translates of $E$, up to a common factor $c>0$, to be any of
$$
 R-st,\quad 2R\pm st,\quad 8R\pm(s^2-t^2),\quad
 A_0=3R-st,\quad A_1=3R-st+t^2,\qquad R=s^2+t^2.
$$
Indeed pairing $H_1+H_2+H_3$ with the translated fibre gives $4(R-st)$, while $2H_2,2H_3$ give $4s^2,4t^2$. Pullback by the first deck involution flips the sign of $st$. Thus each specified expression times four is realized by a sum of a big nef pullback of an ample class on the nodal model, or its deck transform, and nef coordinate classes. A sufficiently large common multiple minus $C+D$ is ample by relative ampleness on the resolution and leaves the pairing unchanged apart from scale. Use $R-st$ on a fixed copy for constant normalized degree one.

## 3. A single abelian surface

Use the pinned version. Map $E^2$ into distinct fibre copies by rows $w=(m,n)$ acting by $(P,Q)\mapsto mP+nQ$ and then by the inclusion of the fixed fibre. Include the two coordinate rows, so the product map is a closed embedding. Every translate has normalized degree
$$
 \frac{\deg_A(gB)}{2c^2}=\det\Big(\sum_w D_w w^t w\Big),
$$
where $D_w$ is the normalized degree on that copy. Indeed the square of each pulled-back class vanishes, and the mixed intersection of two such classes equals the product of their degrees times the square of the row determinant. This follows by the degree of the corresponding isogeny of $E^2$ via Smith normal form, with zero intersection for dependent rows. Expanding the determinant gives the formula.

On moving copies with column $v(\ell_+)=(s,t)^t$ take rows $(1,1),(1,-1)$ with degrees $2R+st,2R-st$ respectively. Take the two coordinate rows with degrees $8R+(s^2-t^2),8R-(s^2-t^2)$ respectively. On fixed copies take two first-coordinate rows, one second-coordinate row and one sum row. Thus the matrix is
$$
 12R I+
 \begin{pmatrix}s^2-t^2&2st\\2st&t^2-s^2\end{pmatrix}
 +\begin{pmatrix}3&1\\1&2\end{pmatrix}.
$$
Its determinant is
$$
 F(s,t)=143R^2+60R+5-(s^2-t^2+4st).
$$
This determines the column up to sign. Indeed the absolute value of the last parenthesis is at most $\sqrt5 R$, giving disjoint intervals for successive positive integral radii $R$. On the circle of fixed squared radius, equality of the last parenthesis fixes both squared components in the orthonormal eigenbasis of the symmetric matrix
$$
 J=\begin{pmatrix}1&2\\2&-1\end{pmatrix}.
$$
Thus the only alternatives to the original vector up to sign are its reflections $\pm Jv/\sqrt5$. Neither is rational for a nonzero rational column.

For any $u\in K$ use the integer $2c^2 F(v(\sigma(u)))$. It is attained exactly when $u\in N$, by the stabilizer calculation. In reverse, a proposed degree gives finitely many candidate columns by the radius bound and can be tested with at most one membership query.

## 4. Five independent fibres with finite generation

Now use the unpinned group. Take the product of two fibres at the minus input and three at the plus input. This embedded $E^5$ has trivial normal bundle since each factor is a smooth pencil fibre and the remaining coordinates are points, away from all blowups. Assign normalized degrees $R-st$ to both minus copies and $A_0,A_1,A_1$ to the others. With $M=R-st$ the degree divided by $5!c^5$ is
$$
 M(v_-)^2 A_0(v_+) A_1(v_+)^2 .
$$

For any $u\in K$ choose a lift $\ell$ with $3\nmid t$ and $A_0(v(\ell))$ squarefree. Start with $\sigma(u)$. If $3\mid t$, left multiply by $bzb^{-1}$ in the kernel of $q_0$ to replace $t$ by $t+8(s-2t)$, nonzero modulo three. Left multiplication by $z^j$ then replaces $s$ by $S=s+4jt$. The polynomial $3S^2-St+3t^2$ in $j$ has nonzero discriminant and no fixed prime divisor. It is odd. At an odd prime dividing $t$ use primitivity and $3\nmid t$. At other odd primes except three set $S=0$ modulo the prime, and at three choose $S$ a unit.

For completeness, enforce unit values at primes dividing twice the leading coefficient times the discriminant. At every other prime at most two residue classes modulo its square are forbidden by simple-root lifting. Imposing all conditions through a cutoff $P$ gives by the Chinese remainder theorem a density bounded below independently of $P$, by convergence of $\prod_p(1-2/p^2)$ to a positive number. On $1\le j\le X$ a prime square divisor has $p\le C X$ for fixed $C$. Thus at most
$$
 2X\sum_{p>P}p^{-2}+2\pi(CX)
$$
candidates are lost above the cutoff, where $\pi(CX)=o(X)$ by the elementary prime density bound. Taking the cutoff large and then $X$ large proves existence, so exhaustive search terminates.

Write $a=A_0(v(\ell)), b=A_1(v(\ell))$. Test the normalized degree $ab^2$. If $u\in N$, the pair $(1,\ell)$ realizes it. Conversely a realization gives
$$
 m^2 a' (b')^2=ab^2
$$
with $m=M(v_-)$ and $a',b'$ the two plus values. Since $a$ is squarefree, parity of prime exponents gives $a'=a k^2$ and $m k b'=b$ for a positive integer $k$. Now $1\le b/a<2$ since $A_0>t^2$ on nonzero columns. Thus
$$
 2>b/a=m k^3 b'/a'\ge m k^3.
$$
This forces $m=k=1$. The identity $M=(s-t/2)^2+3t^2/4$ and even $t$ force $v_-=\pm(1,0)^t$. Equality of the two plus values determines $t^2$ by subtraction. After choosing the sign of $t$, the alternative root for $s$ would be $t/3-s$, nonintegral. Thus the plus column equals the intended column up to sign, forcing $u\in N$.

For a proposed degree, positivity and positive definiteness bound both columns effectively. Testing the finitely many candidate pairs by the subgroup oracle proves the converse Turing reduction. In particular both spectra are computably enumerable when $N$ is, by enumerating the allowed lifts.

## 5. Congruence blindness

In both constructions fix any positive modulus $m>1$ and let $u$ have image in the image of $N$ under every finite quotient of $K$. Choose $n\in N$ with the same image as $u$ under $\rho\sigma$ modulo $m$. Replacing the chosen lift $\ell$ by $\ell\sigma(u)^{-1}\sigma(n)$ preserves the entire column modulo $m$, and changes the output to $n$. Take the minus input trivial when present. The resulting degree is realized by an actual rational automorphism and agrees with the test integer modulo $m$. Applying this to the sequence of §2 proves all congruence claims. The argument asserts no converse from congruence agreement to arbitrary finite quotients.

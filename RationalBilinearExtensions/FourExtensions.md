# Four extensions of rational bilinear feasibility

These are written mathematical proofs. No computational experiments or Lean verification are claimed for these extensions.

## 1. Curves from products of linear forms

Take $k\ge4$ rational lines $\ell_i$ in the projective plane with no three concurrent, and nonzero rational $c_i$. Let $R_i(Y)$ be the coordinate forms of a linear isomorphism onto the hyperplane $\sum c_i r_i=0$. Solutions of $\ell_i(X)R_i(Y)=1$, modulo $(X,Y)\mapsto(\lambda X,Y/\lambda)$, correspond bijectively to rational points of
\[
F=\sum_i c_i\prod_{j\ne i}\ell_j=0
\]
outside the $\binom{k}{2}$ vertices. Away from the lines the right coordinates are the reciprocals. On each line the restriction of $F$ is a nonzero scalar times the product of the other lines.

Conversely, every degree-$(k-1)$ curve through the vertices and containing no arrangement line has this form. Its restriction to each line determines $c_i$ from the $k-1$ distinct zeros. The difference from the displayed expression is divisible by all $k$ lines and has smaller degree. A general rational choice is smooth by Bertini away from the base points. At a vertex its linear part is a combination of the two transverse local line equations with nonzero coefficients. A smooth member has genus $(k-2)(k-3)/2$. Five rows thus realize smooth plane quartics of genus three with ten rational points removed. For $k\ge5$, Faltings's theorem gives finitely many solution classes for each smooth member.

There is a separate hyperelliptic family for every genus $g\ge2$. Set $m=g+1$. In two variables choose $m$ distinct rational projective linear factors with product $P$, another distinct factor $u$, and a squarefree binary form $A$ of degree $m-1$ without rational projective zeros, for instance $x^{m-1}-2y^{m-1}$. Evaluation at the roots of $P$ shows that the forms $P/\ell_i$ are a basis of the forms of degree $m-1$. Write $A/P=\sum c_i/\ell_i$, with each coefficient nonzero. Adjoin the two forms $z,z-u$ with reciprocal coefficients $w,-w$. Their unit equations give $Az(z-u)=wuP$. With $f=uA$ and $Y=A(2z-u)$, this becomes
\[
Y^2=f(f+4wP).
\]
Since $f/P$ is separable and $f,P$ are coprime, outside finitely many rational $w$ its two displayed factors are squarefree and relatively prime. Riemann–Hurwitz gives genus $m-1$. On rational directions $A$ never vanishes, so $z=(f+Y)/(2A)$ recovers the original coordinate. For $w\ne0$, the forbidden directions are precisely the $m$ roots of $P$ with two rational points each, and the root of $u$ with one. Thus $g+3$ rows realize this genus-$g$ curve minus precisely $2g+3$ rational points.

## 2. Pairwise equations plus ternary interactions

A finite system of rational equations $a x_i x_j+b x_i+c x_j+d=0$ still admits deterministic polynomial-bit-time decision and rational witness reconstruction after adding one equation multiaffine in three variables.

For each pairwise row the projective transfer matrix is $\left(\begin{smallmatrix}-b&-d\\a&c\end{smallmatrix}\right)$. On invertible edges a spanning tree transports one projective seed to every vertex of its component. Additional edges impose fixed-line conditions of degree at most two on that seed. Exclude affine poles at all vertices. A component thus has a finite domain of at most two rational points or a cofinite domain. A singular mixed row factors into a disjunction of two named values, since $(ax_i+c)(ax_j+b)=a(ax_ix_j+bx_i+cx_j+d)$ when $ad=bc$. Unary and constant rows are immediate. After pulling values back to seeds, one Boolean literal per named value, each original positive clause, negative clauses excluding incompatible choices, and negative unit clauses for inadmissible values give a 2-SAT test. Reject empty domains first. Any component without a selected value can take an admissible default since every original clause already has a selected literal.

At most three components meet the added row. For each, enumerate every admissible named value and every value of a finite domain separately, together with the remaining cofinite cell when applicable. Test compatibility of these cell choices with the pairwise clauses by 2-SAT. Within a surviving choice, substitute the Möbius transports and clear denominators. The resulting polynomial has total degree at most three: each original argument contributed at most one linear factor to the cleared expression. With at most one active seed, rational polynomial roots suffice. Otherwise some active seed $t$ occurs to degree one, giving $A(z)t+B(z)=0$. If $B+qA$ vanishes identically for a forbidden $t=q$, the condition reduces to $A=0$ with $t$ free in its cell. If no such identity holds, choose other seeds avoiding the zeros of $A\prod_q(B+qA)$ and all their own exclusions; then take $t=-B/A$. A nonzero polynomial cannot vanish on a Cartesian grid having more entries in each direction than its degree. This also constructs rational witnesses. The numbers of seed variables and of component choices per tuple are bounded and polynomial, respectively. Tree products have bit lengths bounded by the sum of the edge bit lengths plus their path lengths. The fixed-dimensional grid bounds, polynomial arithmetic, degree-at-most-three rational factorization and 2-SAT therefore give polynomial bit time.

Two ternary rows already express the congruent-number problem. For a positive integer $n$, take $Xus=1$ and $(1+2nX)u=(1+nX)s$. Put $x=n+1/X,\ y=xs$. The rows give $us=x-n$ and $u(x+n)=xs$. Both $x=0$ and $x=-n$ are impossible, so $y\ne0$ and $y^2=x^3-n^2x$. Conversely such a point gives $X=1/(x-n),\ s=y/x,\ u=(x-n)/s$. The triangle has legs $|(x^2-n^2)/y|,|2nx/y|$ and hypotenuse $|(x^2+n^2)/y|$. Conversely, a positive rational right triangle with legs $a,b$, hypotenuse $c$, and $ab/2=n$ gives $x=n(a+c)/b,\ y=2nx/b$.

Even two ternary quadratics plus pairwise guards express positive rank for $E:y^2=x^3+Ax+B$ with rational torsion exactly cyclic of order six. Choose a generator $(r,h)$, so $h\ne0$, and put $k=(3r^2+A)/(2h)$. Impose
\[
(x-r)u=(s+k)(x-r)+2h,\qquad (s-k)u=x+2r-k^2 .
\]
The first forces $x\ne r$. Eliminating $u$ yields $(x-r)s^2+2hs-x^2-rx-r^2-A=0$, precisely the curve equation under $y=h+s(x-r)$ after division by $x-r$. Conversely recover $s=(y-h)/(x-r)$ and $u=s+k+2h/(x-r)$. Pairwise guards $(x-\alpha)v_\alpha=1$ exclude the remaining finite torsion abscissas. Feasibility is equivalent to the existence of a nontorsion point.

## 3. A local–global principle for rank-one tensor completion

For a finite partial tensor of any order over $\mathbb Q$, completion with rank at most one is equivalent to such completion over $\mathbb R$ and all $\mathbb Q_p$. A prescribed nonzero entry forces all incident factor coordinates nonzero. Reject a prescribed zero if all its incident coordinates are forced nonzero. Otherwise set every unforced coordinate to zero. The remaining nonzero conditions are monomial equations on a split torus. Smith normal form of the integer exponent matrix uses invertible monomial changes of variables and equations, leaving multiplicative consistency identities and separate conditions $t_j^{m_j}=q_j$. Local solvability makes every prime valuation of $q_j$ divisible by $m_j$, and the real place supplies the positive sign for even $m_j$. Signed prime factorization now gives rational roots.

For multiple permutation-supported slices with all observed entries nonzero, relabel slice zero to the diagonal. Write $a_s(i)$ for the observation in column $\pi_s(i)$ and $b_s(i)=a_s(i)/a_0(i)$. The rank-one equations become $b_s(i)=t_s y_{\pi_s(i)}/y_i$. Form the directed colored permutation graph, write $H$ for its integral circulations, let $L$ count their signed traversals by color, omitting slice zero, and set $G=\mathbb Z^{k-1}/L(H)$ for $k$ slices. Monochrome permutation cycles imply finiteness. Path counts modulo $L(H)$ label every vertex in each orbit. A color permutation translates labels by its generator, so every label occurs equally often and $|G|$ divides each orbit size. For $h\in H$, write $B(h)=\prod b_e^{h_e}$. Consistency on $\ker L$ makes $Lh\mapsto B(h)$ a character on $L(H)$. Rank one holds precisely when it extends to the full color lattice: extension supplies the $t_s$, after which path products recover the $y_i$. In a Smith basis the product of the required root degrees is $|G|$.

Suppose rank one exists over the algebraic closure. The classes of the $t_s$ in $\overline{\mathbb Q}^{\times}/\mathbb Q^{\times}$ generate a quotient of $G$. Normalize a base column to one on each orbit. If the quotient is cyclic of order $m$, write $y_i=r_i h^{e_i}$ and $t_s=c_s h^{f_s}$, with rational nonzero prefactors and exponents in $[0,m-1]$. On each observed triple $j=\pi_s(i)$ the exponent $N=f_s+e_j-e_i$ is divisible by $m$, hence is zero or $m$. Choose rational $u,v$ with $u+v=1$ and $u+v2^m=h^m$. The observation is then
\[
c_s\,a_0(i) r_j/r_i\,(u+v2^{f_s-e_i+e_j}).
\]
This is a sum of two separable tensors, including on the reference slice where $t_0=1$. The trivial quotient already gives rational rank one. Thus cyclic $G$ gives minimum rank one or two on nonempty support, distinguished by the power tests. For a quotient with $d$ cyclic generators, separate the exponent coordinates and expand to get at most $2^d$ terms. A single cycle of length $n\ge2$ with ratio product 2 requires $t^n=2$. Eisenstein gives rank-one extension degree $n$ although the rational minimum is two.

## 4. Tridiagonal Hermitian pencils with a prescribed scalar Schur complement

For every $p\in\mathbb Q[x_1,\ldots,x_n]$ there is an affine tridiagonal Hermitian pencil over $\mathbb Q(i)$ in the same real parameters with last scalar Schur complement $-p$. Its leading principal block is invertible everywhere on $\mathbb R^n$, its diagonal entries are constant, and every off-diagonal connection is nonzero.

The pair of leading determinants evolves from $(0,1)$ by $C(q,d)=\left(\begin{smallmatrix}0&1\\-q&d\end{smallmatrix}\right)$, with diagonal entry $d$ and connecting squared norm $q$. At the first step the choice of $q$ is immaterial. Set $S=C(1,0)$ so $S^{-1}=S^3$. The products $S^{-1}C(q,0)$ and $C(q,0)S^{-1}$ are respectively $\operatorname{diag}(q,1)$ and $\operatorname{diag}(1,q)$. Also $S^{-1}C(1,-c)=E(c)$, the upper unitriangular matrix with upper entry $c$. For every monomial $M$ in available squared norms one can therefore implement
\[
\operatorname{diag}(M,1)E(c)\operatorname{diag}(1,M)=M E(cM).
\]
Concatenation adds the shear entries. The norms of $x_j+i$ and $x_j+1+i$ generate the variable $x_j$ since their difference in the latter-minus-former order is $2x_j+1$. Expand $p$ in those norms. The full transfer is $H E(p)$ for a product $H$ of everywhere positive norms. Appending $S^{-1}$ gives consecutive determinants $(-H,Hp)$. Their ratio is exactly $-p$. Congruence by Schur complementation gives corank one at every zero, and constant inertia of the leading block identifies the same ordered eigenvalue at every zero. A sign change requires $p$ to change sign.

On the positive orthant the entries can be real symmetric affine using $x_j,x_j+1$. On all real parameter space they can be real symmetric with positive quadratic connections: the squared norm of $x^2+1$ is $f(x)=(x^2+1)^2$, and $f(x+3)-3f(x+2)+3f(x+1)-f(x)=24x+36$. Expansion in these norms again gives the same Schur complement. The construction gives no polynomial bound on matrix order for succinctly represented input.

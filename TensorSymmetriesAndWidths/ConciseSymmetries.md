# Extra symmetries of concise tensors over finite fields

*Research note with informal proofs*

Fix $d\ge3$ and a prime power $q$. Sample $T$ uniformly from $(\mathbb F_q^n)^{\otimes d}$ conditional on concision, meaning that all mode flattenings have rank $n$. For the independent action of $G=\mathrm{GL}_n(q)^d$ on labeled modes put $S=|G_T|/(q-1)^{d-1}$, removing the scalar kernel. Write $H=n^{d-1}, R=n^{d-2}, P_j=(q^j-1)/(q-1)$.

**Theorem 1.** For fixed $\epsilon>0$ and $0\le b\le(1/(d-5/4)-\epsilon)R$,

$$
 0\le \mathbb E S^b-1\le q^{-\Omega(H)}.
$$

For three modes the coefficient can approach $4/7$. Projection alone gives $1/(d-1)$. Without conditioning, the zero tensor already contributes $q^{-n^d}(|G|/(q-1)^{d-1})^b$, which grows exponentially in $n^d$ if $b/R$ stays above $1/d$ by a fixed margin.

**Theorem 2.** Set

$$
 C_0=(q-1)(P_n P_{n-1})^2,\qquad C_1=\mathbf1_{q>2}(P_n q^{n-1})^2,\qquad
 F=\binom d2 (1-q^{-R})q^{-2(n-1)R}.
$$

Then

$$
 \Pr(S>1)=F(C_0+C_1)+O(q^{-3H+O(R)}).
$$

For each fixed real $b>0$,

$$
 \mathbb E S^b=1+F\left(C_0(q^b-1)+C_1((q-1)^b-1)\right)+O(q^{-3H+O_b(R)}).
$$

The contributions come from additive and multiplicative groups on pairs of modes. For related fixed-space counting see [Su and Xia, Lemma 3.3](https://arxiv.org/pdf/2610.11092#page=11). [Bläser, Li, Qiao and Rogovskyy](https://arxiv.org/abs/2503.07299) treat bilinear maps with a shared change of basis in two modes.

## 1. Two matrix counts

For $g$ put $c(g)=\dim C_{M_n}(g)$ and $z(g)=1-c(g)/n^2$. Over a splitting field let $u_{\lambda,j}$ count Jordan blocks of size at least $j$ at $\lambda$. The intertwiner dimension between two matrices is the dot product of their counts since two blocks contribute the smaller size at equal eigenvalue and zero otherwise. Hence $c=\sum u_{\lambda,j}^2$ and $z\ge r/n$ for $r=n-\max_\lambda u_{\lambda,1}$.

There are at most $q^{zn^2+O(n)}$ matrices with a given $z$. Rational canonical forms number at most $2^n q^n$ by listing degrees and monic polynomials. The centralizer has at least $q^{c-n}$ units. Reduce its determinant polynomial modulo $x^q=x$ in each coordinate. It is nonzero at the identity. A nonzero reduced polynomial of degree at most $e$ in $c$ variables has at least $q^{c-e}$ nonzero evaluations by induction on its leading coefficient in the last variable, since last degree $j$ leaves $q-j\ge q^{1-j}$ choices. This bounds the class size.

Inside a fixed upper unitriangular group the count improves to $q^{zn^2/2+O(n\log n)}$. For a unipotent matrix set $D=g-I$, $u_j=u_{1,j}$. A stable first line is in $\ker D\cap\mathrm{im}\,D^{j-1}$ but outside $\mathrm{im}\,D^j$ for a unique $j$, giving at most $q^{u_j}$ choices. Quotienting by the line shortens one block of length $j$ by one since precisely the ranks of powers with exponents $0,\ldots,j-1$ decrease by one. The centralizer dimension falls by $2u_j-1$. Induction bounds the number of stable complete flags by $n!q^{(c+n)/2}$ after summing over $j$. Multiply the previous matrix count by this bound and divide by the number of full flags, at least $q^{n(n-1)/2}$. Conjugacy of flags proves the assertion.

## 2. Commuting pair kernels

For $J=G_T$ let $h=\log_q |J|/n^2$, $a_i=\log_q|\pi_i J|/n^2$ for the coordinate projections, $A=\sum a_i$, $e_i=A-a_i-h$, $E=\sum e_i$. Forgetting any component is injective on $J$ since a map confined to one mode fixes all its contractions. Thus $e_i\ge0$. Put

$$
 L=\max_{g\in J,\ i\ne j}(z(g_i)+z(g_j))/2 .
$$

A uniform element of $J$ projects uniformly onto every image. By the first count in §1 some element has $z(g_i)\ge a_i-O(\log n/n)$ simultaneously in all modes, since the sum of the bad fractions is less than one. Averaging over pairs gives $A\le dL+O(\log n/n)$.

Let $K_{ij}$ be the subgroup supported on $i,j$. Its projection to $i$ is faithful with normalized log size at least $a_i-e_j$ by bounding the image on all other modes. For distinct $i,j,k$ the groups $K_{ij},K_{ik}$ commute since their commutators are supported on $i$ alone. Thus their projections to $i$ have abelian intersection of normalized log size at least $a_i-e_j-e_k$ by the subgroup product formula.

Lift this intersection back into $K_{ij}$. Its two projections are faithful and abelian. Taking its Sylow subgroup in the field characteristic costs a factor at most $q^n$. Indeed an abelian matrix group acts on each irreducible composition factor through multiplication in a field of the corresponding degree, since the commutative image algebra acts irreducibly. The kernel on all factors is unitriangular in an adapted basis. Both projections of the Sylow subgroup are separately unitriangularizable since a group of prime-power order in defining characteristic fixes a nonzero vector by orbit counting and then preserves a full flag by induction.

Apply the second count of §1 to a uniform element of this subgroup. Both projected defects $z$ can simultaneously be at least $2(a_i-e_j-e_k)-O(\log n/n)$. Averaging this bound for $L$ over ordered distinct triples gives $L\ge 2(A-2E)/d-O(\log n/n)$. Therefore

$$
 dh=(d-1)A-E\le(d-3/2)A+dL/4+O(\log n/n)
 \le d(d-5/4)L+O(\log n/n).
$$

## 3. The moment bound

Under uniform entries nonconcision has probability at most $dP_n q^{-H}$ by testing contracting covector lines. Conditioning costs a factor $1+O(q^{-H+O(n)})$.

A tuple attaining $L$ has fixed space of codimension at least $n^d L$. Triangularize all factors except the maximizing pair over the algebraic closure. Each diagonal block has nullity at most $\sqrt{c(g_i)c(g_j)}$ by the intertwiner formula against a scalar multiple of the inverse transpose and Cauchy–Schwarz. Solve successively and use the arithmetic mean. Scalar extension preserves rank.

For $L\ge\delta$ with any fixed $\delta>0$, union over at most $q^{dn^2}$ tuples and use §2 at the attained $L$. The weighted contribution in Theorem 1 is $q^{-\Omega(n^d)}$.

Otherwise let $t$ be the maximum sum of eigenspace defects $r_i$ over stabilizing tuples. Then $t\le2d\delta n$. For small $\delta$ dominant eigenvalues are rational by uniqueness and Frobenius. An attaining tuple costs at least $tH-O_d(t^2 R)$ independent equations. If the eigenvalues have product different from one use the product of the dominant eigenspaces. Otherwise the image of $\bigotimes g_i-I$ contains each product with $\mathrm{im}(g_i-\lambda_i I)$ in one slot and dominant eigenspaces elsewhere. These are coordinate spaces in bases adapted to the two subspaces in each mode. Add dimensions and subtract pair intersections.

The tuple count is at most $(t+1)^d q^{d+2nt}$ by factoring scalar differences through their ranks. Dropping a largest defect for each tuple and using injectivity gives $\log_q S\le 2nt(d-1)/d+O_d(\log(t+2))$. Since $2(d-1)/(d(d-5/4))<1$, take $\delta$ small enough that the quadratic loss leaves a fixed margin and sum over $t>0$. This proves Theorem 1. For fixed $b$ the contribution of $t\ge3$ is $O(q^{-3H+O_b(R)})$ by isolating $t=3$ and choosing $\delta$ small enough for the tail starting at four.

## 4. The leading exception

A nonscalar in a single mode is impossible by concision, even with scalars in the others. Thus $t=2$ requires defects one in two modes. Tuples whose dominant eigenvalues have product different from one contribute $q^{-\Omega(n^d)}$ for fixed moments. Normalize the others by the scalar kernel so all dominant eigenvalues are one.

Fix an unordered pair with a fixed order for writing its slices $M$. Write the first action as $I+u\phi$ and the inverse transpose of the second as $I+v\psi$, with nonzero columns $u,v$ and rows $\phi,\psi$. On each slice the condition is

$$
 u\phi M=Mv\psi,\quad\text{equivalently}\quad
 \phi M=c_M\psi,\qquad Mv=c_M u .
$$

Some $c_M$ is nonzero by concision, hence $\phi u=\psi v$. If the common value is nonzero, divide both perturbations by it to get rank-one projections. Their image lines and complementary hyperplanes give $(P_n q^{n-1})^2$ choices. A nonidentity invertible tuple exists precisely for $q>2$. Including identity the common parameter avoids only $-1$, giving group size $q-1$ modulo scalars.

For common value zero the perturbations are square-zero. Each image line lies in its kernel hyperplane, giving $P_nP_{n-1}$ flags per mode and $q-1$ ratios of perturbations up to common scaling. The common parameter gives a group of size $q$ including identity.

Each choice costs $2n-2$ equations per slice. Row and column evaluations together have image dimension $2n-1$ since their common entry must agree. Admissible pairs form a line in this image. The coefficients across slices are free. Excluding the all-zero coefficient vector gives the factor $1-q^{-R}$.

For given contracting lines $\langle\phi\rangle,\langle v\rangle$ and nonzero coefficient array, the two contractions determine the opposite vectors up to common scaling by comparing a slice with nonzero coefficient. Thus distinct choices occurring together require at least three contracting directions independent within each mode. Choose three such directions. Each fixes a slice up to at most $R$ parameters once the flags are specified. Two slices in different modes overlap in $R$ entries in adapted bases. Thus joint probability is at most $q^{-3H+O(R)}$. The same estimate holds for an additional vanishing contraction witnessing nonconcision since neither specified contraction vanishes. Summing flags and lines costs $q^{O(n)}$. On $t=2$ the stabilizer is itself $q^{O(n)}$, absorbed in the error for fixed moments. The tail and conditioning correction in §3 fit the same error. This proves Theorem 2.

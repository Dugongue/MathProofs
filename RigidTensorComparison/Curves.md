# Matched rational normal curves

**Theorem.** Let $a,b\ge2$ and $N=a+b$. Suppose that over the algebraic closure the third flattening identifies the dual of the third space with
$$
S=\langle u_a(t_i)\otimes u_b(t_i):1\le i\le N\rangle,\qquad
u_j(t)=(1,t,\ldots,t^j)^{\mathsf T},
$$
in some bases, with distinct parameters. Then prescribed-determinant comparison against an arbitrary target reduces to one ordinary TI pair over the ground field in polynomially many field operations and equality tests. Neither the parameters nor the bases need be given. A point at infinity is allowed by changing projective coordinates over the closure, which induces invertible basis changes on the homogeneous monomials.

Indeed [the quadratic minor test](Configurations.md) recovers the paired lines, since both lists are full spark and $N=(a+1)+(b+1)-2$. Let $C,D$ be the row spaces of their coordinate arrays. Form the linear space
$$
J=\left(\operatorname{span}\{uv:u\in C^\perp,\ v\in D^\perp\}\right)^\perp
$$
using pointwise multiplication and the sum pairing on labels. Under rescaling the two lists, $J$ changes by coordinatewise scaling by the product of the two scaling tuples. Thus its projective columns are intrinsic. This gives a test more generally whenever $J$ has bounded dimension at least two and its columns give distinct points containing a frame. Apply the frame enumeration of [Configurations](Configurations.md) directly to those columns, requiring scalar line-preserving endomorphisms on both original sites as there.

For the displayed presentation write $P_j$ for evaluation of polynomials of degree at most $j$ and $\omega_i=1/\prod_{u\ne i}(t_i-t_u)$. Lagrange interpolation gives $P_j^\perp=\omega P_{N-2-j}$ for $0\le j\le N-2$, since the weighted sum extracts the coefficient of degree $N-1$. Thus the product space in the formula for $J$ is $\omega^2 P_{N-4}$, as products of monomials of degrees at most $b-2,a-2$ span all the indicated monomials. Hence $J=\omega^{-1}P_2$. Its columns are distinct points on a conic with every three independent. There are at least four, giving a frame, and each original list also contains a frame. This proves the theorem in every characteristic. In particular both original relation dimensions can tend to infinity without a restriction on the ratio of $a$ to $b$.

## Absolutely rigid examples over every fixed finite field

For every prime power $q$ there are tensors over $\mathbb F_q$ with all dimensions and all gaps from the largest dimension tending to infinity, with only scalar geometric stabilizers of product one, to which [the configuration theorem](Configurations.md) applies. The rank-one labels need not have even one rational point.

Take sufficiently large $e$ divisible by three and write
$$
N=8e,\qquad a=N/3-1,\qquad b=N-a.
$$
We will select $N$ distinct parameters $t_i$ in eight Frobenius orbits of length $e$, with no nonidentity fractional linear permutation of the set over the algebraic closure. Use the slice space
$$
S=\langle u_a(t_i)\otimes u_b(t_i):1\le i\le N\rangle .
$$
This space is rational since it is Frobenius stable, for example by uniqueness of reduced row echelon form. Take any rational basis as slices.

The two lists have full spark and $N=(a+1)+(b+1)-2$, so the quadratic minor test in [Configurations](Configurations.md) applies. Cubic products of the first coordinates give precisely the evaluation space of polynomials of degree at most $3a=N-3$. Its orthogonal complement has basis rows
$$
(\omega_i)_i,\qquad (\omega_i t_i)_i,\qquad
\omega_i=\left(\prod_{j\ne i}(t_i-t_j)\right)^{-1}.
$$
Indeed summing $\omega_i f(t_i)$ extracts the coefficient of degree $N-1$ in a polynomial of degree at most $N-1$ by interpolation. Thus the Gale points are exactly the original parameters in projective dimension one. Every automorphism permutes them by a projectivity, hence fixes each. Both lists contain frames, forcing scalar actions, and the slice basis forces the third action as well.

## Choosing the parameters

Use independent uniform $x_1,\ldots,x_8$ in $\mathbb F_{q^e}$ for an existence argument. Index the points by $(j,r)$ with $0\le r<e$, representing $x_j^{q^r}$. We require distinct points and the following separation. For two ordered quadruples, each using four different orbit labels $j$, if their underlying sets of point indices differ, their cross ratios must differ.

For any one forbidden equality each variable occurs at most twice, once on each side. Independently rotate the exponents of each variable modulo $e$ by a Frobenius substitution so that its one or two exponents lie between zero and $\lfloor e/2\rfloor$. This preserves the uniform distribution. The two rational cross ratios are distinct as functions of indeterminates. If an orbit label occurs only on one side, that side depends nontrivially on the corresponding variable. Otherwise some label occurs with different exponents, and as a rational map in that variable each side has degree exactly the corresponding power of $q$, since a cross ratio is fractional linear in each single argument with the others distinct. This argument works for inseparable powers as well.

Clearing denominators gives a nonzero polynomial of total degree at most $4q^{\lfloor e/2\rfloor}$. The same bound holds for pair collisions by the same rotation. The polynomial zero bound and the union bound give a bad fraction at most
$$
4(N^8+N^2)q^{\lfloor e/2\rfloor-e},
$$
which tends to zero for fixed $q$. Hence the required choices exist.

If a fractional linear map moved an index $i$ to $i'\ne i$, complete $i$ to a quadruple avoiding $i'$ and having distinct orbit labels both before and after the permutation. At each choice at most $3e$ indices are excluded by source labels and $3e$ by preimages of used target labels, plus the one forbidden index. The two quadruples have different sets since the image contains $i'$. Equality of cross ratios is impossible. A fractional linear map fixing three distinct points is the identity. This proves the selection claim.

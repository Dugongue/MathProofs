# Sharp degree scale for finite obstructions over real laws

Take $n$ binary sites and rational tests of arity at most $r\ge1$ as in [FieldTransfer.md](FieldTransfer.md). Use inclusive comparisons. A finite obstruction consists of finitely many allowed input probabilities at each site on which no supported choice of labels succeeds.

**Theorem.** If no rules on real laws exist, a finite obstruction exists with all probabilities in one real number field of degree at most $(2r)^n$. If the strict comparisons admit rules, this obstruction needs at most three laws at each site. At fixed arity three the exponential degree scale is sharp, even for planar linear triple systems with three uses per site and the single predicate of [Operation.md](Operation.md). In the examples every obstruction, even if transcendental laws are allowed, must include a particular probability of degree $2^{\Omega(n)}$.

For arity at most two the individual probabilities can instead be taken of degree at most two by the weak-inequality argument of [BinarySites.md](BinarySites.md). The common-field estimate and the individual-degree estimate concern different quantities.

## Simultaneous sampling in one number field

Suppose finitely many polynomial inequalities $G_j(x)\ge0$ over $\mathbb Q$, of degree at most $r$, are feasible in $[0,1]^n$. We prove that a solution exists whose coordinates jointly generate a field of degree at most $(2r)^n$. Put

$$
P(x)=\sum_j\min(0,G_j(x))^2,\qquad
P_t(x)=P(x)+t\sum_i x_i^{2r+1}.
$$

For $t>0$ take a minimizer of $P_t$ on the cube. Along a sequence decreasing to zero take a convergent subsequence on which the relative open face of the cube containing the minimizer and the set of negative $G_j$ are both fixed. Call the limit $\xi$. Comparing with any feasible point gives $P\le nt$ at the minimizers, so $\xi$ is feasible.

Substitute the fixed endpoint coordinates and write $m$ for the number of remaining variables. At the selected minimizers the derivative in each of these variables vanishes. The negative-part square is continuously differentiable, including at zero. Thus for one fixed polynomial $Q$ of degree at most $2r$, namely the sum of squares of the negative-index polynomials after substitution, these equations are

$$
(2r+1)t x_i^{2r}+\partial_iQ(x)=0
\qquad(1\le i\le m).
$$

Over the field $\mathbb Q(t)$ the quotient by these equations is spanned by the monomials whose individual exponents are less than $2r$. Indeed each substitution for $x_i^{2r}$ strictly lowers total degree. Its dimension is at most $D=(2r)^m$. For every rational linear form $L$ in the original coordinates, after substituting the endpoints, the $D+1$ elements $1,L,\ldots,L^D$ are linearly dependent there. Clearing denominators gives a nonzero polynomial $H(t,Y)$ of degree at most $D$ in $Y$, with $H(t,L(x))$ vanishing at the selected minimizers apart from finitely many parameter values. Divide out any common power of $t$. Taking the limit gives

$$
H(0,L(\xi))=0,\qquad H(0,Y)\ne0 .
$$

Thus every rational linear combination of the coordinates is algebraic of degree at most $D$. In particular their field is finite. A rational linear combination generates it, since one can choose coefficients separating all distinct embeddings into $\mathbb C$, avoiding finitely many proper linear subspaces. Its degree is then the number of embeddings, proving the joint bound. If $m=0$ the solution is rational directly.

## Application and matching family

The weak center conditions of [FieldTransfer.md](FieldTransfer.md) have just $n$ variables and degree at most $r$. If infeasible, a rational grid already obstructs the strict comparisons by that argument. Otherwise sample a weak vector as above. Failure on real laws is witnessed on these centers and the endpoints alone by the dense-domain test in that paper. This proves the upper assertions.

For $m\ge1$ put $\beta=2^{-1/2^m}$. Use the normalized arithmetic of [AlgebraicFields.md](AlgebraicFields.md) on the physical threshold $\widehat y=y/2$. Impose

$$
y_0=y,\qquad y_{i+1}=y_i^2\ (0\le i<m),\qquad y_m=1/2.
$$

For a prescribed bit $j$, pin the encoded last half with that bit. Each squaring uses two occurrences of the same signal and therefore transmits its bit unchanged by the product relation. Separate the occurrences by the signal cycles of that construction. All centers are forced, starting with $y=\beta$ by nonnegativity. Over real laws the bit of the initial site must be $j$, and that assignment extends by using the same bit at every square.

Take two independent chains with initial sites $b_0,b_1$ at $\beta/2$ and respective prescribed bits zero and one. With private half pins $H_0,H_1$ carrying the indicated labels, impose

$$
W(b_0,H_0)=z=W(b_1,H_1),\qquad W(a,b)=\frac1{2(1-ab)} .
$$

The equations are consistent. But the required label at $z$ would simultaneously be zero and one. Thus the real inclusive system is infeasible, while strict comparisons work. The two chains and their final attachment have total size linear in $m$. Each squaring is the product piece with the two input arms connected to one signal cycle, which fits in a planar strip. The cycle separation and private constants give the incidence bounds of [AlgebraicFields.md](AlgebraicFields.md).

Now omit just the number $\beta/2$ from the entire real input interval at every site. The two chains separately admit their restricted real rules. The two final triples impose no tie condition since their first sites have absent centers, and any supported tie choice at $z$ works by the dense-domain argument of [Fields.md](Fields.md). Hence every obstruction must include $\beta/2$. Its degree is $2^m$, since the reciprocal of $\beta$ satisfies $X^{2^m}-2$, irreducible by Eisenstein at two. This proves sharpness.

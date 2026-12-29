# Every projective scheme inside a single three-puncture system

**Theorem.** Let $S$ be a projective scheme of finite presentation over $\mathbb Z$. There are square matrices $A,B$ of the same size $b$ and an integer $h$ such that

* $A,B$ have entries zero and one, with $A^3=B^2=0$ over $\mathbb Z$,
* $A$ has at most one one in each row and column, and $B$ has at most three,
* the scheme of rank-$h$ subbundles of the trivial rank-$b$ bundle invariant under both $A$ and $B$ is isomorphic to $S$ over $\mathbb Z$.

There is no choice of dimension vector, open condition within the Grassmannian, extra affine factor or passage to a reduced scheme in this statement. A subbundle is locally a direct summand.

Use the single connection
$$
 \nabla=d-A\,\frac{dt}{t}-B\,\frac{dt}{t-1}
$$
on the trivial bundle over the line with $0,1$ deleted. It extends logarithmically across $0,1,\infty$. Over any base the scheme of **constant** rank-$h$ subbundles preserved by $\nabla$ is $S$ after base change. Here constant means pulled back from the base inside the specified trivial bundle. In every characteristic $p$ one gets the same scheme by asking only for stability under the $p$-curvature. In fact two specialized endomorphisms of the logarithmic $p$-curvature suffice, at $0$ and $1$.

The proof uses the idea of realizing projective varieties by quiver Grassmannians. See [Reineke](https://arxiv.org/abs/1204.5730), [Hille](https://arxiv.org/abs/1505.06008) and the [wild acyclic quiver result](https://arxiv.org/abs/1703.08782). We give the construction over $\mathbb Z$ with a single ordinary dimension and the stated residue restrictions.

## 1. A family of sparse endomorphisms

Write $S\subseteq\mathbb P(V)$ with $V=\mathbb Z^n$ and use lines as the projective convention. Choose homogeneous defining equations. We may take them all of a common positive degree $d$ by multiplying each by all monomials of the needed complementary degree. This gives equality of the ideal sheaves on the coordinate charts.

Put $T=V^{\otimes d}$. Each equation is a linear form on $T$ evaluated at $x^{\otimes d}$, by ordering the factors in each monomial. We shall use an enlarged free space $W=T\oplus\mathbb Z^a$ and tests on $W$ each summing at most three **distinct** coordinates. The common kernel projects isomorphically to the simultaneous kernel of the original linear forms on $T$, compatibly with arbitrary base change.

Indeed implement linear combinations with new coordinates. To negate $x$ set $x+y=0$, and to add distinct $x,y$ set $x+y+z=0$ then negate $z$. Make copies by double negation when a coordinate has to be repeated. Require each final value to vanish. These conditions are triangular in the auxiliary variables before imposing final vanishing, proving the assertion over every ring. In particular on the common kernel the extra coordinates are fixed linear functions of the original coordinates.

Consider a line $L\subset V$ and a line $N\subset W$ over a test ring. Impose the tests on $N$. Also require that each contraction $W\to V$ obtained by projecting onto $T$ and applying standard dual coordinate vectors in all except one position carries $N$ into $L$. These are partial permutation matrices.

The projection of $N$ to $T$ is a line subbundle. Indeed locally a generator of $N$ is unimodular and the extra coordinates are linear combinations of its $T$ coordinates. Moreover its projection lies in $L^{\otimes d}$. The contractions impose membership in the tensor submodule with $L$ in the retained position, and intersecting these submodules gives $L^{\otimes d}$ by choosing a local complement to $L$. The inclusion of the projected line into this line is equality, again by unimodularity. Thus $N$ is uniquely specified by $L$, and exists exactly when $L$ lies on $S$.

To impose this with just one rank, take $c=n+1$ and use the space
$$
 E= V\ \oplus\ W^{\oplus c}\ \oplus\ \mathbb Z^{c+2}.
$$
Use the projector onto $V$, every block matrix unit among the $W$ copies, and every matrix unit on the last block. Extend each map by zero outside its indicated blocks. Add the contractions from the first $W$ copy to $V$, and the individual tests from that copy to the first coordinate in the last block.

An invariant rank-$(c+1)$ subbundle splits into the three sorts of blocks by the projectors. Matrix units force equal subbundles in all copies of a sort. All component submodules are subbundles since the ambient quotient also splits. The last block contributes zero, since any positive contribution would have rank $c+2$. In the first two groups the local ranks satisfy
$$
 \operatorname{rank}L+c\operatorname{rank}N=c+1,\qquad
 0\le\operatorname{rank}L<c,
$$
forcing one in each. The other maps impose precisely the previous conditions. This gives $S$ as the invariant subbundle scheme for a finite tuple $D_1,\ldots,D_s$ of zero-one endomorphisms of $E$ with at most three ones in each row and column.

## 2. Two nilpotent matrices with bounded exponents

Use block matrix units $e_{ij}$, with the size understood at each stage. Put $a=2s+2$. On $E^{\oplus a}$ set
$$
 J=\sum_{i=1}^{a-1}e_{i,i+1}\otimes I,\qquad
 K=e_{a1}\otimes I+\sum_{i=1}^s e_{s+1+i,1+i}\otimes D_i .
$$
Then $J^a=K^2=0$. The indicated nonzero blocks in $K$ occupy distinct rows and distinct columns of blocks, and no block row index of $K$ occurs among its block column indices.

The algebra generated by $J,K$ contains all $e_{ij}\otimes I$. In fact $J^{a-1}K=e_{11}\otimes I$, so left multiplication by $K$ gives $e_{a1}\otimes I$. Multiplication on both sides by powers of $J$ gives the rest. Thus invariant subbundles for $J,K$ are precisely $a$ copies of the same subbundle invariant under the $D_i$. This is an equality of descriptions over every test ring.

To remove the large exponent, on three copies of this last space set
$$
 A=(e_{12}+e_{23})\otimes I,\qquad
 B=e_{31}\otimes(I+J)+e_{22}\otimes K.
$$
Now $A^3=B^2=0$, and the required zero-one and sparsity properties hold. Write $G=I+J$. We have
$$
 T=A^2B=e_{11}\otimes G,\qquad I-(I-T)^a=e_{11}\otimes I.
$$
The second equality follows from $J^a=0$ on the first copy. The corner inverse $e_{11}\otimes G^{-1}$ is in the generated algebra by the finite geometric series in $T-e_{11}\otimes I$ in this corner. Multiplying on the left by $B$ gives $e_{31}\otimes I$. As before powers of $A$ give all matrix units. Thus an invariant subbundle consists of three copies of a subbundle stable under $G,K$, equivalently under $J,K$.

Taking $h=3a(c+1)$ proves the first assertion. Each construction and inverse commutes with base change, since the splittings are given by idempotents and the prescribed lines are recovered by projections. This proves the isomorphism of schemes, including their infinitesimal structure.

## 3. The differential system

For the three-puncture setting compare [reduction to the three-punctured line](../PCurvatureConjectureReducesToTheThreePuncturedLineOverQ/Proof.md), the anonymous project *gln* on [stable subspaces](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/PCurvature/ZeroEstimate/Exponents/StableSubspace.lean) and its [curvature convention via higher derivatives](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/PCurvature/Statement/Curvature.lean). We use the connection convention $\psi(D)=\nabla_D^p-\nabla_{D^{[p]}}$.

For any test ring $R$ a constant subbundle is stable under the connection exactly when the component into its quotient of $A(t-1)+Bt$ vanishes. Since localization at $t(t-1)$ is injective on polynomials even with module coefficients, this is equivalent to invariance under both residues. Such stability implies stability under all $p$-curvatures in characteristic $p$.

Conversely work over any $\mathbb F_p$-algebra. Near zero take $D=t\,d/dt$, so $D^{[p]}=D$. The operator
$$
 \nabla_D=D-A-\frac{t}{t-1}B
$$
preserves the lattice regular at zero and its submodule divisible by $t$. On the fibre it induces $-A$. Consequently the logarithmic $p$-curvature there is $(-A)^p+A$. Stability of the constant subbundle under $\psi(D)$ on the open line implies stability at this fibre. Indeed the component into the quotient is regular on the chart with $t-1$ invertible and vanishes upon inverting $t$, which is a nonzerodivisor there also on the extended quotient module. The same argument at one with $(t-1)d/dt$ gives $(-B)^p+B$.

For $p\ge3$ these are $A,B$ themselves. For $p=2$ the second is still $B$, and from $C=A+A^2$ one recovers $A=C-C^2$. Thus invariance under the two fibre values recovers both matrices in every characteristic. This proves the remaining assertions.

In particular for every finite field the number of constant $h$-planes invariant under the $p$-curvature of this one system is exactly the number of rational points of $S$ over that field. The statement concerns constant subbundles in a fixed trivialization and does not classify all differential submodules over a rational function field. There is no nilpotence assertion for the residue at infinity. These proofs are informal.

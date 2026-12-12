# Recovering a rigid cube through three large subspaces

**Results.** Over each fixed finite field, a test on the entries of a three-tensor gives a polynomial-time Turing reduction of simultaneous determinant recovery to ordinary tensor isomorphism on every accepted input. A second test gives a deterministic polynomial-time algorithm with witnesses and no oracle. It includes infinite families of balanced cubes with scalar pair adjoint algebras and scheme-theoretically only the trivial scalar symmetries, even when $q-1$ divides the side. At the rank thresholds used here the recovered loci are positive-dimensional projective spaces.

These are written proofs of sufficient cases of [Chen, Grochow, Qiao, Tang and Zhang, Question 1.9](https://arxiv.org/html/2306.03135v2#S1.SS5). They do not give a test accepting arbitrary rigid tensors.

## 1. Recovering subspaces without a presentation

Write $k=\mathbb F_q$ and $T:X\times Y\times Z\to k$, using comparisons $T'(fx,gy,hz)=T(x,y,z)$. Let $N$ be the input length. Fix a constant $C$ and try codimensions $s_X,s_Y,s_Z$ between one and $C\log_2(N+2)$, bounded also by the respective dimensions. Seek subspaces $X_0,Y_0,Z_0$ of those codimensions satisfying

1. $T(X_0,Y_0,Z_0)=0$.
2. For every nonzero $\bar x\in X/X_0$ the induced bilinear form $T(\bar x,-,-)$ on $Y_0\times Z_0$ has rank greater than $s_Y+s_Z$. Require the two cyclic conditions as well.

These conditions characterize the three subspaces uniquely for fixed codimensions. Indeed at $x\in X_0$ the contraction has a zero block on $Y_0\times Z_0$, hence rank at most $s_Y+s_Z$. Outside $X_0$ its restriction already has larger rank. Thus $X_0$ is exactly the low-rank set, and similarly in the other modes.

Here is a deterministic recovery and validation algorithm. Given membership by the rank threshold, scan the standard basis of $X$, keeping lifts of an independent set in the prospective quotient. For a new basis vector try subtracting all combinations of earlier lifts. If a difference belongs to the set, record it as a candidate kernel vector. Otherwise append the new lift. Reject this triple of codimensions if the number of lifts exceeds $s_X$ or ends below $s_X$. For a true subspace this is quotient elimination, and the recorded vectors span the subspace. Do this in all three modes. Check dimensions, the vanishing condition and the rank inequalities by enumerating the vectors of each quotient separately. No linearity assumption on the initial low-rank set is needed for soundness. The cost is polynomial since $q$ is fixed.

Choose any accepted triple at the source. A target admitting a comparison must pass the same test for that triple. Choose splittings and denote the complements by $X_1,Y_1,Z_1$. Every comparison is block upper triangular in the order $0,1$. Include the known determinants of both basis changes in every answer.

## 2. The three restricted pencils

The terms of $T$ with precisely one argument in a complement are three ordered lists of bilinear forms, once quotient bases are chosen. For example $A_i$ on $Y_0\times Z_0$ is indexed by a basis of $X/X_0$. These lists are independent of the splittings. Fix three quotient comparisons for now and use their images as the target quotient bases. Write $u,v,w$ for the unknown maps of $X_0,Y_0,Z_0$.

Make a diagram on the six spaces $X_0,Y_0,Z_0$ and their duals, initially treating the duals as independent. A matrix $A_i$ gives arrows $Z_0\to Y_0^*$ and $Y_0\to Z_0^*$ by itself and its transpose. Include the arrows for the two other lists. Every genuine comparison induces a diagram isomorphism, because for the first arrow the equation is $v^{-t}A_i=A'_i w$. Let $R$ be the source diagram endomorphism algebra, computed by linear equations. It does not depend on the chosen quotient bases. The use of independent duals only enlarges the cover.

One computes an isomorphism $P$ of the two diagrams, or decides none exists, by simultaneous intertwining of the vertex projections and the arrow operators on the direct sum. This is the module problem of [Ivanyos and Qiao, Theorem 10](https://arxiv.org/pdf/1708.03495#page=11). Equivalently use the idempotent algorithm of [Three adjoint algebras, Section 5](Operators.md). The full set of diagram isomorphisms is $PR^\times$.

**Theorem 1.** Set $I=\operatorname{rad}R$ and write $R/I=\prod M_{d_i}(L_i)$. On the $I$-power layers of each of the three primal vertex spaces decompose into simple modules. For each factor on each layer let $a$ denote its multiplicity. Suppose in each case either
$$
 d_i\le C\log_2(N+2)\quad\text{or}\quad q-1\mid a.
$$
Then the exact simultaneous determinant set on every source accepted by Section 1 and this test is computable in deterministic polynomial time with ordinary TI queries over $k$.

**Proof.** Pin the three quotient maps by marking the images of basis vectors successively. Each next vector has only polynomially many possible images. Use a single source stabilizer chain, one representative task per feasible image at each level, one source-to-target task and the last source subgroup. Greedily complete each task by decision queries. For a representative task only one attainable tuple of determinants is needed. The last subgroup's image and the representatives generate the full source image, which a base tuple translates to the target answer. This is the coset argument and the constant-size diagram encoding of [Operators, Section 3](Operators.md). It avoids enumeration of whole general linear groups on logarithmically many coordinates.

At each completed task compute $P$ and identify the target primal spaces by it. The remaining true maps there come from $R^\times$. The indicated filtrations, parts and copies of a simple module can be exposed by subspace inclusions and projections, using the $P$ images on the target. They are respected by every true comparison. Compute the decomposition by [Ivanyos and Qiao, Theorem 18](https://arxiv.org/pdf/1708.03495#page=18) and matrix units. On $a$ copies of a simple module the comparison in these coordinates is $a$ copies of the same $L_i$-linear map $B$ of dimension $d_i$. Its determinant contribution is $N_{L_i/k}(\det_{L_i}B)^a$. This is one if $q-1\mid a$. Otherwise expose a single copy and its exterior powers over $L_i$ by the wedge maps from degree one, fixing degree zero. Total dimension over $L_i$ is $2^{d_i}$, polynomial by hypothesis. Read the last multiplier by binary powering to exponent $a(|L_i|-1)/(q-1)$ and restriction to a $k$-line. Multiply the contributions per mode by bilinear maps on lines, including the known factors from $P$ and the quotients. Each of the constantly many tuples is tested on the original comparison with all pins in place. This proves the claim. $\square$

## 3. Completing all off-diagonal maps without a TI oracle

**Theorem 2.** If instead
$$
 s_X^2+s_Y^2+s_Z^2+\dim_kR\le C\log_2(N+2),
$$
there is a deterministic polynomial-time algorithm producing the full determinant set and a witness for each tuple, without TI queries.

**Proof.** Enumerate the three quotient matrices and then the members of $PR^\times$, skipping infeasible diagrams. This costs polynomial time by the displayed bound. Retain the candidates respecting actual duality and the one-complement terms. For each candidate the entire diagonal comparison is now fixed. Pull the target back by that comparison. Only shears remain, acting by adding maps $X_1\to X_0$, $Y_1\to Y_0$, $Z_1\to Z_0$ to the identities. Write $S_b$ for the simultaneous shear with these three maps denoted by $b$.

Let $F$ be the pulled-back target. The comparison equation is $F\circ S_b=T$. Terms with two complement inputs give affine linear equations in $b$, since the three-zero-space term vanishes. Solve them. If consistent take a solution $b_0$ and set $F_0=F\circ S_{b_0}$. Let $U$ be the homogeneous solution space. For $c\in U$ the difference
$$
 D(c)=F_0\circ S_c-F_0
$$
is supported on three complement inputs and thus factors through the three quotients. Every shear fixes every such form. Consequently
$$
 D(c+c')=D(c)\circ S_{c'}+D(c')=D(c)+D(c').
$$
In particular the remaining apparently quadratic system is linear over the prime field, including in characteristic two. Evaluate $D$ on a prime-field basis of $U$ and solve $D(c)=T-F_0$. This is necessary and sufficient. The shear $S_{b_0+c}$ followed by the diagonal comparison gives the witness, with no determinant correction from the shear. $\square$

## 4. An explicit rigid family in every characteristic

Write $p=\operatorname{char} k$. Choose unequal integers $a,b>9$, both prime to $p$, with $n=a+b$ even. There are infinitely many choices with $q-1\mid n+4$. For example take $a=12p+1$, $b=a+2pj$ and solve $pj\equiv -a-2\pmod{(q-1)/\gcd(2,q-1)}$, increasing $j$ along its progression.

Let $P_0,P_1$ project onto two consecutive segments of lengths $a,b$ in a cyclic basis of $k^n$, and $S$ be the cyclic forward shift. Put
$$
 P(t)=t_0P_0+t_1P_1+t_2S+t_3(S^2+S^3),\qquad e=(1,1,0,0).
$$
Thus $P(e)=1$. Two facts hold over the algebraic closure.

* Among nonzero members of the pencil the only lines of rank below $n-3$ are $P_0,P_1$, and their ranks differ. Indeed any combination having nonzero coefficient on $S^2+S^3$ has a recurrence of order three with invertible last coefficient, so its kernel has dimension at most three. The same argument with order one applies to a nonzero shift coefficient alone. The remaining matrices are diagonal.
* The commutant of $S,P_0$ is scalar. A matrix commuting with $S$ is circulant. A nonzero coefficient of a cyclic offset in such a matrix commuting with $P_0$ would make that offset preserve the segment. The segment has a unique transition from outside to inside, so only offset zero works.

We show that every left-right stabilizer of this matrix space acts by scalar matrices on both sides. Write it as $M\mapsto U M V$. The rank fact forces $U P_i V=c_iP_i$ for $i=0,1$. Hence the two matrices are block diagonal and $V_i=c_iU_i^{-1}$. On either segment let $J$ denote its forward nilpotent shift. There is no wrap in the diagonal blocks of the first three powers of $S$ because both segments are longer than three. Thus the images of $S$ and $S^2+S^3$ on a segment are similar up to $c_i$ to $J$ and $J^2+J^3$. In their expansions in the pencil, the diagonal coefficients vanish by taking traces, since neither segment length is divisible by $p$.

Writing $U_i J U_i^{-1}=uJ+v(J^2+J^3)$, we have $u\ne0$ by the rank of $J$. With $F(t)=ut+v(t^2+t^3)$, the polynomial $F^2+F^3$ must belong to the span of $t,t^2+t^3$ modulo $t^{\dim J}$. Its degree is at most nine. The coefficient of $t^9$ forces $v=0$, and the coefficients of $t^2,t^3$ then force $u=1$. Since the global coefficient of $S$ in its image equals $c_i$ on both segments, $c_0=c_1=c$. Thus $V=cU^{-1}$, and $U$ commutes with $S,P_0$. This proves the assertion.

The same assertion holds for first-order stabilizers at the identity over the dual numbers. For the variation of $P_i$, the block on the opposite segment is zero by differentiating $UP_iV$. Linear independence of $1,J,J^2+J^3$ there forces the variation to be a multiple of $P_i$. The block and trace arguments persist. Here $u\equiv1$ and $v\equiv0$ modulo the infinitesimal ideal, so use the coefficients of $t^4,t^5$ in $F^2+F^3$, which are $5v$ and $3v$ respectively. They force $v=0$ in every characteristic. Again $u=1$.

Now take each mode equal to $k^n\oplus k^4$ and write $x=(x_0,x_1)$, and similarly for $y,z$. Set $L=1$ for odd characteristic. In characteristic two take the direct sum of $n/2$ copies of $\left(\begin{smallmatrix}1&1\\0&1\end{smallmatrix}\right)$. In either case $L$ and $L+L^t$ are invertible. Choose any nonzero linear functional $\ell$ on $k^n$ and a nonzero functional $\alpha$ on $k^4$ with $\alpha(e)=0$. Define
$$
 T(x,y,z)=
 y_0^t P(x_1)z_0+x_0^t P(y_1)z_0+
 x_0^t L P(z_1)y_0+
 \alpha(x_1)\alpha(y_1)\ell(z_0).
$$

The rank test of Section 1 holds with all codimensions four, even over the algebraic closure, since the nonzero pencil ranks exceed eight. The tensor is concise by the test and the invertible slices at $e$. In the diagram of Section 2 the pair of vertices joined by any one ordered pencil has just scalar endomorphisms. Indeed $P(e)=1$ identifies the two operators and the commutant calculation applies, after removing $L$ where necessary. The same holds for transpose arrows. The resulting six-vertex graph is connected, so $R=k$. Thus Theorem 2 applies directly from the raw entries for sufficiently large $n$.

## 5. Checking rigidity and the adjoints

All geometric automorphisms preserve the three recovered subspaces. So do first-order automorphisms at the identity. In fact on a triple of zero-space inputs the differential equation for the block from $X_0$ to $X_1$, with $x_0$ fixed, expresses its pencil value as a sum of two forms factoring on one side through $Y_1$ and on the other through $Z_1$, respectively. This sum has rank at most eight. The strict rank gap forces the block to vanish. The other two blocks vanish in the same way.

The three pencil stabilizer calculations show that the maps on $X_0,Y_0,Z_0$ are scalars $x,y,z$. Their quotient maps are respectively $(yz)^{-1},(xz)^{-1},(xy)^{-1}$ times identity, since $P$ is injective. Write a potential automorphism as this diagonal comparison after a shear with components $u,v,w$ from the complements to the zero spaces. Pulling back by the diagonal leaves the three pencil terms unchanged and multiplies the last term by $(xyz)^{-1}$.

Evaluate the two-complement equations on the pair $(e,e)$ in turn. The last term then vanishes and we obtain
$$
 u(e)+v(e)=0,\qquad w(e)+L^t u(e)=0,\qquad w(e)+L v(e)=0 .
$$
The choice of $L$ forces all three vectors to vanish. Varying one input while retaining $e$ in the other slot forces $u,v,w$ to vanish identically, using the invertible slices. The last nonzero term now forces $xyz=1$. These arguments also work over dual numbers. Thus the only geometric automorphisms are the two-dimensional scalar torus, with the same tangent space. The stabilizer is smooth at the identity by equality of its dimension and tangent dimension, hence everywhere by translation. This proves the group-scheme assertion.

Finally any pair adjoint element $(A,B)$ with $T(Ax,y,z)=T(x,By,z)$ gives an infinitesimal automorphism $(1+\epsilon A,1-\epsilon B,1)$. The tangent assertion forces both entries to be scalar. All three pair adjoint algebras are therefore $k$, so a test based only on the simple multiplicities of those three full adjoint algebras would see the original large dimensions. Here the subspace restrictions expose a different algebra.

When $q-1\mid n+4$, the trivial scalar symmetries do not vary any determinant. Independent changes of basis in the three modes realize every prescribed tuple as the unique tuple of a comparison to its changed target. The decision and witness conclusions therefore include instances on which each determinant matters.

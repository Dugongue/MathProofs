# Determinants from transported forms and fixed subspaces

Work over $F=\mathbb F_3$. The sign to test is a specified element of $F^\times$ on a based role $U$ of an ordinary comparison. The other constraints on the comparison are arbitrary named tensor data. All auxiliary actions must either be forced by these data or be required as part of the problem. In all cases retain ordinary comparison as a guard. The constructions below are deterministic polynomial-time many-one reductions under their stated conditions except where a randomized or nonuniform variant is explicitly indicated.

## 1. Extracting matched forms by linear equations

Suppose $\dim U$ is even. Let $V$ be any transported space of odd polynomial dimension, possibly the one-dimensional trivial space. Name $W=U\otimes V$ using its bilinear product. The map $G=g\otimes h$ on $W$ satisfies
$$
                    \det G=(\det g)^{\dim V}(\det h)^{\dim U}=\det g .
$$
For instance a transported symmetric bilinear map from $V\times V$ into a hidden space of alternating forms on $U$ already gives an alternating form on $W$ by evaluation. One need not choose any vector in that hidden space.

Here is a deterministic way of finding pairs of matched forms. Use the comparison equations including inverse matrix variables, with $G$ and its inverse explicitly named. Apply [bounded-degree linearization](../DeterminantTransportCharts/Moments.md). Fix a constant degree at least the maximum equation degree, write one variable per monomial through that degree, set the constant to one and impose all monomial multiples of each equation through that degree. Every actual comparison gives a solution. Inconsistency therefore permits rejection.

For an affine base point and a basis of homogeneous directions of this linear system impose
$$
                         A'G=G^{-t}A
$$
on unknown alternating matrices $A,A'$ on the two spaces. Use the transpose of the **inverse variable** on the right, so these tests are linear in the unknown forms. They guarantee $G^t A'G=A$ for all actual comparisons, including when the linear relaxation is inexact. Further linear restrictions on the forms are permitted.

Take a basis $(A_i,A'_i)$ of this space of pairs. Suppose symmetric matrices $S_i$ of odd common size $d$ give an invertible
$$
              Z=\sum_i S_i\otimes A_i .
$$
Use the [odd symmetric substitution criterion](../TernaryTensorOrientationTests/Blowups.md) on the ordered source tuple or use any supplied polynomial-size witness. Form $Z'$ with the identical coefficients. Every comparison satisfies
$$
                \operatorname{Pf} Z=(\det g)\operatorname{Pf} Z' .
$$
Indeed the congruence is by $I_d\otimes G$. Reject if the target Pfaffian vanishes. Otherwise the ratio gives the desired sign test. This works even if the extracted individual forms are singular. Failure to extract suitable forms gives no verdict on isomorphism.

## 2. A source flag with no target flag

In the [filtered Pfaffian test](../TensorDeterminantsFromTraceIterations/FilteredForms.md) suppose the transported space $Q$ of alternating forms is presented as an arbitrary transported subquotient of a polynomial label module. For a comparison the induced map on $Q$ is $g_*A=g^{-t}Ag^{-1}$. Assume a source hierarchy as in [Section 4 of the pair proof](Pairs.md) and use an adapted source basis $Q_i$ induced by its flag. Equivalently one can use any polynomial-size permitted linear system for maps on $Q$ containing a genuine solution on comparable pairs and having that relative unitriangularity in the chosen basis.

The forced columns in that proof are forms $\widehat Q_i$ differing from $g_*Q_i$ by combinations of $g_*Q_j$ for $j<i$, over a polynomial-degree extension. No target flag or lists of possible quotient images are needed. We spell out the remaining condition and test.

Choose nonnegative polynomially bounded coordinate weights $l_a$ on $U$ and strictly increasing nonnegative polynomially bounded weights $w_i$ on the forms. Require $Q_i(a,b)\ne0$ only when $l_a+l_b\le w_i$. Write $Q_i^0$ for its equality part. Require symmetric $S_i$ of common odd polynomial size $d$ such that
$$
               c=\operatorname{Pf}\left(\sum_i S_i\otimes Q_i^0\right)\ne0 .
$$
Put $L=d\sum_a l_a$. In the Pfaffian of $\sum_i t^{w_i}S_i\otimes Q_i$ every perfect matching has exponent at least $L$, with equality precisely on the leading entries. Adding earlier forms to later forms leaves the coefficient $c$ unchanged. Pulling the corrected forms back by $g$ therefore shows
$$
        (\det g)[t^L]\operatorname{Pf}\left(\sum_i t^{w_i}S_i\otimes\widehat Q_i\right)=c .
$$
The linear Pfaffian implementation in the filtered test applies verbatim to these forced scalar multipliers. In particular, it uses no selection of a common permutation from the pair tables. This removes the separate image hypothesis on this family even if the earlier spans have unbounded dimension.

## 3. Transported flags with unknown diagonal signs

Keep the weights, $S_i$ and nonvanishing condition of Section 2. This time suppose both flags in the form spaces are available and transported. There need be no label action or hypothesis on the automorphism group. Use arbitrary target representatives $Q'_i$ of its successive basis lines. Thus
$$
            g_*Q_i=\lambda_i Q'_i+\sum_{j<i} a_{ij}Q'_j,\qquad
            \lambda_i\in F^\times .
$$
These unknown line scalars are available in ordinary comparison by naming the flags with inclusions and quotient projections. No target coordinate weights are imposed.

On the $d$ copies of the source coordinates take the graph of nonzero entries of $\sum_i S_i\otimes Q_i^0$. Color each edge by its contributing index $i$, unique by strict increase of $w_i$. Over $\mathbb F_2$ write $D$ for the vertex-edge incidence matrix and $C$ for the color-edge incidence matrix. Compute one solution $Dx=\mathbf1$ and set
$$
                   b=Cx,\qquad E=C(\ker D).
$$
A solution exists because a nonzero Pfaffian entails a perfect matching. Every contributing matching has its vector of color parities in $b+E$.

**Theorem.** If $\dim E=O(\log N)$ for input length $N$, the desired sign reduces to a single ordinary comparison. The number of signs $\lambda_i$ that must be tracked as variables can be unbounded.

For a binary vector $v$ put $\lambda^v=\prod_i\lambda_i^{v_i}$. Branch on the values of $\lambda^v$ just for basis vectors $v$ of $E$, imposing them by tensor products of the quotient lines and pins in the resulting lines. Solve these binary equations to choose any representative $\lambda_0$ in the branch. In this branch replace $S_i$ in the target polynomial by $\lambda_{0,i}S_i$. Pullback of the target forms has diagonal coefficients $\lambda_i^{-1}$ and lower terms. As in Section 2 the lower terms do not affect the coefficient. Every contributing matching of parity $v\in b+E$ acquires precisely the factor $(\lambda/\lambda_0)^{-v}=(\lambda/\lambda_0)^{-b}$. Thus for any actual comparison in this branch
$$
 (\det g)[t^L]\operatorname{Pf}\left(\sum_i t^{w_i}\lambda_{0,i} S_i\otimes Q'_i\right)
                  =(\lambda/\lambda_0)^{-b}c .
$$
The coefficient on the left is available by polynomial interpolation over a sufficiently large extension. A zero coefficient discards only that branch. Otherwise impose the displayed equality by a single additional product of quotient lines for the desired determinant. Take [ordinary disjunction](../TernaryTensorOrientationTests/Labels.md) over all branches. Rescaling the target separately in each branch ensures a nonzero coefficient whenever that branch has a comparison. In particular for $E=0$ a single product of signs suffices. This case holds exactly when the indicator of each edge color is a sum of vertex indicators on the graph, by row-kernel duality. For example it holds for a graph consisting of disjoint pairs, even with arbitrarily many colors.

### Removing the incidence dimension bound with randomness or advice

There is a randomized polynomial-time reduction to a single ordinary comparison with no bound on $\dim E$. It has two-sided error at most $1/8$, and no error at all on ordinarily incomparable pairs. There is also a polynomial-size **nonuniform** many-one reduction with zero error. Both assertions still require transported flags, source weights and a successful leading substitution.

Consider the formal multivariate polynomials
$$
 P(u)=\operatorname{Pf}\left(\sum_i u_i S_i\otimes Q_i^0\right),\qquad
 P'(u)=[t^L]\operatorname{Pf}\left(\sum_i t^{w_i}u_i S_i\otimes Q'_i\right).
$$
There are $k$ variables, the degree is $a=d\dim U/2$, and $P(\mathbf1)=c\ne0$. The same proof with formal coefficients gives
$$
                  (\det g)P'(u)=P(\lambda^{-1}u)
$$
for **every** actual comparison, with componentwise multiplication. In particular both polynomials have exactly the same monomial support on comparable inputs.

Choose independent integer weights $h_i$ uniformly from $1$ through a power of two between $8ka$ and $16ka$, treating degree zero directly. With probability at least $7/8$ the support of $P$ has a unique monomial of minimum weight. This is the isolation argument for bounded multiplicities of [Klivans and Spielman](https://doi.org/10.1145/380752.380801). Indeed fix all weights except $h_i$. Among exponents having a prescribed $i$-th coordinate keep the least other cost. The lower envelope of the resulting at most $a+1$ lines of distinct slopes changes slope at most $a$ times. A tie between two minimizing exponent vectors differing at $i$ is possible only at such a breakpoint. Take the union bound over $i$. This proof counts exponents after collecting equal terms and cancelling coefficients in the field.

Substitute $u_i=z^{h_i}$ and find the least nonzero coefficient $p$ of the resulting univariate $P$, at degree $j$. Take $p'$ at degree $j$ in the corresponding target substitution. For each $i$, negate just that substitution in the source and read the coefficient at the same degree. On isolation it is $(-1)^{v_i}p$, where $v$ is the exponent vector of the isolated monomial. Thus one obtains its parity vector with $k+1$ univariate source calculations. These calculations and the bivariate target interpolation have polynomial degrees. If any required coefficient is zero, reject. Otherwise impose just
$$
                    (\det g)p'=\lambda^{-v}p
$$
using the requested sign on the left and the recovered parities on the right. On isolation this condition is necessary and sufficient for that sign for each ordinary comparison. No sign vector is guessed. On failure of isolation the output is allowed to be wrong.

For nonuniformity take $O(N)$ independent trials on inputs of bit length $N$. The probability that at least half the trials fail for any fixed valid input is at most $2^s(1/8)^{s/2}$ for $s$ trials. A union bound over all inputs at that length fixes polynomially many advice bits making the majority correct on every promised input. Uniformly sized random tapes can cover variable parameter sizes by taking the required prefixes. To implement majority inside a **single** comparison use the enabled coordinate vectors of the trial instances and test their span for dimension at least the majority threshold by the rank condenser in [the pair proof](Pairs.md). This is a size bound, without a deterministic uniform procedure for finding the advice.

### A deterministic replacement via sparse parity support

Use the same $P$ and $P'$, but restrict them to sign arguments. Write $(-1)^x$ componentwise for $x\in\mathbb F_2^k$. Assume the number of nonzero coefficients in
$$
               P((-1)^x)=\sum_{b\in\mathbb F_2^k} p_b(-1)^{b^t x}
$$
is bounded by a known polynomial $s$. These are coefficients over $\mathbb F_3$. Each is the sum of formal coefficients with that exponent parity. They are well-defined by character orthogonality since two is invertible. This condition follows from the incidence condition of Section 3 by the bound $2^{\dim E}$, but places no bound on the dimension of the affine span of the support. The support need not be given.

There is a uniform deterministic reduction to **one** ordinary comparison under this sparsity promise. Here is a direct way to recover a single nonzero character without knowing the hidden signs. Identify $\mathbb F_{2^m}$ with an $m$-bit vector space for $2^m$ the smallest power of two exceeding $ks^2$, using a positive degree and the trivial case separately. Try every hash
$$
       H_\beta b=\sum_{i=1}^k b_i\beta^{i-1},\qquad \beta\in\mathbb F_{2^m}.
$$
Some hash is injective on the support because each unequal pair forbids at most $k-1$ choices by the root bound. The auxiliary binary field has polynomial cardinality and can be constructed by exhaustive polynomial search.

For each hash evaluate the source function on $x=H_\beta^t y$ for all binary $m$-vectors $y$. Its character coefficient at $z$ is exactly $\sum_{H_\beta b=z}p_b$, by substitution and orthogonality. These sums are computed by multiplying by $(-1)^{z^t y}$, summing and dividing by $2^m$ in the ternary field. Choose a hash maximizing the number of nonzero sums. It must be injective on the support, since a collision can only decrease that number from the attainable maximum.

Take any nonzero bucket. By repeating the evaluations on $H_\beta^t y+e_i$, the same bucket reads $(-1)^{b_i}p_b$, hence recovers all bits of its unique exponent parity. On comparable inputs the exact identity for $P'$ shows that its support is identical and its bucket at this index equals $p'_b=(\det g)^{-1}\lambda^{-b}p_b$. Reject if the target coefficient is zero or if a required nonzero bucket or sign cannot be read. The one equation $(\det g)p'_b=\lambda^{-b}p_b$ therefore implements the requested sign by quotient lines. The algorithm never expands the full polynomial or any set of possible quotient images.

For an example separating the numerical hypotheses on a given substitution, take two sets of $m$ coordinates each, where $3\mid m$. Use the bipartite edges $(i,i)$ and $(1,i),(i,1)$ for $i>1$, with the diagonal including $(1,1)$. Give each edge its own elementary alternating form, oriented from the first part to the second, and use $d=1$ and all $S_i=1$. Choose weights $l_j=Bj+j^2$ on the $2m$ coordinates with $B>8m^2$ of polynomial size. Sums on distinct unordered pairs are distinct since they determine the sum and sum of squares of the indices. Order the forms by these sums and take each sum as the corresponding weight, with the flag given by this order. The only perfect matchings correspond to the identity and the $m-1$ transpositions through index one. Up to an overall sign the Pfaffian at one is $1-(m-1)\ne0$ in $F$. There are just $m$ nonzero parity coefficients but their affine span has dimension $m-1$, as each transposition uses a private edge. In particular the incidence dimension need not be logarithmic for the sparse test to work.

## 4. Displacement of a hidden map

This independent test does not assume the role has even dimension. Fix a known isomorphism $R:U\to U'$. For any actual projected comparison $g$ put $H=R^{-1}g$, $D=H-I$, $K=\ker D$ and $L=\ker D^t$. Suppose on comparable inputs the following hold.

* $K,L$ are independent of the comparison, and the codimension $r$ of each is known and $O(\log N)$.
* $D^2(H+I)^s=0$ for some positive integer $s$.

For example a unique projected map with known displacement rank one always satisfies the spectral hypothesis, by the rank-one determinant formula and the fact that $H$ is invertible over $F$. There is no need to be supplied with the map.

On the generalized $+1$ space $D^2$ vanishes, and on the generalized $-1$ space $D$ is invertible. Consequently
$$
 \det H=(-1)^{\operatorname{rank}D^2},\qquad
 \operatorname{rank}D^2=2r-n+\operatorname{rank}(L^t K),
$$
where $n=\dim U$ and the last notation uses arbitrary basis matrices. Indeed $\operatorname{im}D=L^\perp$, so the loss in rank on a second application of $D$ is $\dim(K\cap L^\perp)=n-r-\operatorname{rank}(L^t K)$.

It remains to access those kernels. A point $x$ belongs to $K$ exactly when the ordinary pin $gx=Rx$ succeeds, and a dual point $y$ belongs to $L$ exactly when $g^{-t}y=R^{-t}y$ is attainable. Independence of the kernels justifies using different comparisons. A polynomial set of probes whose intersection with each codimension $r$ space spans that space is obtained as follows. Take an extension $k/F$ of cardinality greater than $n3^{r+1}$ and at most three times that bound for $n>0$, and use all
$$
              (\operatorname{Tr}_{k/F}(a b^j))_{j=0}^{n-1},\qquad a,b\in k.
$$
For any at most $r+1$ independent linear functionals, choose $b$ outside the roots of all their nonzero linear combinations interpreted as polynomials. The degree bound guarantees this is possible. Their evaluations are independent over $F$, so varying $a$ gives every answer tuple by trace duality. Thus no hyperplane of the given space contains all probes belonging to it. The zero space needs no probes. At rank one all vectors of support at most two suffice by elimination at a pivot.

Use the enabled probes to describe each kernel by permitted spans. Project each to $n-r$ coordinates by the [nested rank condenser](../TernaryTensorOrientationTests/Flags.md) over a polynomial-degree extension. On scalar input $\alpha$ require a vector in the span projecting to $\alpha e_i$. It is forced. The resulting basis columns give scalar multipliers, so entries of $L^t K$ are available by composition and addition. Use the two-sided rank tests of [Section 3](Pairs.md), with indeterminates of sufficiently high degree over the current extension, to determine rank parity and multiply the resulting sign by $\det R$. Equivalently take a larger extension of the original field with degree a sufficiently large multiple of the current degree, using the same powers-of-two construction. Exact rank tests and a disjunction over ranks finish the reduction. This method lists probes, never the unknown images of the probes.

For a unique projected $H$ with rank at most one the exact rank need not be known to test $\det g=\det R$. Take the disjunction of the full-span test for $K$ and the rank-one procedure. In rank zero the first disjunct already accepts. In rank one the second accepts exactly when the pairing of the two hyperplanes is singular. This last assertion follows directly from the rank formula, including the case of dimension one with the empty determinant equal to one.

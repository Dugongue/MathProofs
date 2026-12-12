# Near-full adaptive query complexity for a hidden low-rank direction

**Research draft.** Fix $k=\mathbb F_q$, $m\sim n$, $d\sim\sqrt n$. Write $X=k^m$, $Y=Z=k^n$ and $N=mn^2$. A pencil $P$ assigns a matrix $P(x):Y\to Z$ linearly to each label $x\in X$. The null law is uniform. Under the alternative choose a uniform projective label $[x]$ and condition the pencil on $\dim\ker P(x)\ge d$, on $\dim\ker P(x)=d$, or on killing a uniformly chosen $d$-space at that label. The label and any chosen kernel space are hidden. Advantage is the absolute difference of acceptance probabilities.

## 1. Result

Allow arbitrary adaptive scalar linear queries over $k$ and arbitrary computation. Once any random coins are fixed, a leaf of the query tree is an affine subspace of pencils. Its direction consists of all pencils annihilated by the queries on that path.

**Theorem.** Fix $0<\delta<1$. There is a constant $c_\delta>0$ with the following property. Suppose on every nonempty leaf the direction **contains** a subspace
$$
            \bigoplus_i \mathcal H_i,\qquad
            \sum_i \dim\mathcal H_i\ge\delta N,
            \qquad \mathcal H_i\subseteq\operatorname{Hom}(X,\operatorname{Hom}(Y,Z_i)),
            \tag{1}
$$
where the $Z_i\subseteq Z$ are in direct sum and have dimension at most $c_\delta\sqrt n$. The spaces and decomposition may depend on the entire transcript. Then for each planting law the advantage is $q^{-\Omega_{\delta,q}(n)}$.

In particular, for advantage $q^{-o(n)}$ one needs at least $(1-o(1))N$ adaptive queries in either of the following models.

* Each query reads any one entry.
* Each query is an arbitrary linear functional on entries from a single block of rows. All labels and all columns may be combined freely. Blocks have size $o(\sqrt n)$, and the row basis and partition need only be common along each completed path.

Indeed in the latter model the direction splits across the blocks and has dimension at least $N$ minus the depth. The statement holds also with columns in place of rows by transposition for the first two laws. The third law is invariant under transposition since its single-matrix density depends only on rank.

The result strengthens [the general adaptive linear query bound](../FixedFormsWidthsAndMeasurements/HiddenDirection.md) in these models. For $m=d^2+1$ the order of the entry bound is attained by reading everything and testing for a slice of nullity at least $d$, which has constant distinguishing advantage by [the Poisson law, §2](../TensorOrbitsAndMinRank/SmallField.md). We do not bound the computational cost of that test. Unrestricted scalar linear strategies can leave affine spaces whose directions satisfy no decomposition of the indicated size. We leave their sharp query complexity open.

## 2. A simultaneous property of random pencils

For a subspace $U\subseteq Z^*$ put
$$
                R_U(x)=\{uP(x):u\in U\}\subseteq Y^*.
$$
For $\mathcal F\subseteq\operatorname{Hom}(X,Y^*)$ write $\mathcal F(x)=\{f(x):f\in\mathcal F\}$.

**Lemma.** Fix $0<\alpha,\beta\le1/4$. Except with probability $q^{-\Omega(n^2)}$ on the null pencil, the following holds for every $U$ of dimension at most $(1-\alpha)n$ and every linear $\mathcal F$ of dimension at least $\beta mn$. For all but a fraction $q^{-\Omega(n)}$ of labels,
$$
           \dim((\mathcal F(x)+R_U(x))/R_U(x))\ \ge\ \eta n
           \tag{2}
$$
for some $\eta>0$ depending only on $\alpha,\beta$. The exceptional labels may depend on the spaces.

There are too many choices of $\mathcal F$ for a direct union bound. We detect failure by restricting to many small, independent collections of labels on which the possible values of $f$ are constrained by linearity.

### One affine cube

Fix an integer $t\ge 64/\min(\alpha,\beta)$ and put $Q=2^t$. For independent $x_0,\ldots,x_t$ in $X$, consider the $Q$ labels
$$
             x_z=x_0+\sum_{i=1}^t z_i x_i,\qquad z\in\{0,1\}^t .
$$
Let $K$ be the dimension of the space of linear maps $f$ from their $(t+1)$-dimensional span into $Y^*$ with $f(x_z)\in R_U(x_z)$ for every $z$. Given fixed $U$ of dimension $l\le (1-\alpha)n$, for each fixed positive integer $a$ we claim
$$
                  \mathbb E_P q^{aK}\le q^{an+O_{a,t}(1)} .
                  \tag{3}
$$

Take a basis of $U$. In these coordinates the row arrays at $x_0,\ldots,x_t$ are independent uniform $l$ by $n$ matrices $M_0,\ldots,M_t$. Put $M(z)=M_0+\sum_i z_i M_i$. To describe $a$ maps counted by $q^{aK}$, choose coefficient matrices $C(z)$ of size $a$ by $l$ so that their row evaluations together are $C(z)M(z)$. These evaluations describe such maps precisely when each column of the product is an affine function of $z$. Each valid tuple of maps has at least one choice of coefficients. The evaluations determine the maps since the cube spans.

Let $\mathcal V$ be the span of the $l$ columns of $C(\cdot)$ as functions $\{0,1\}^t\to k^a$, with $s=\dim\mathcal V$. For fixed $s$ there are at most $q^{ls+O_{a,t}(1)}$ choices by first specifying this subspace of the fixed space of dimension $aQ$. Write $\mathcal R$ for the space of all affine functions with values in $k^a$. Each of the $n$ columns of $C(z)M(z)$ is independently uniform in
$$
                  \mathcal B=\mathcal V+\sum_{i=1}^t z_i\mathcal V ,
$$
since the entries of the constant and linear coefficient matrices $M_i$ are independent uniform. The cost per column is therefore $\dim((\mathcal B+\mathcal R)/\mathcal R)$ equations.

We show that this dimension is at least $s-a-s/(t-1)$. The squarefree monomials in the variables $z_i$ times the coordinate vectors of $k^a$ form a basis, by evaluating at the Boolean points in order of support size. Order these monomials first by total degree and then lexicographically by support indicators and component. Use leading (largest) monomials of an echelon basis of $\mathcal V$. When a leading monomial lacks $z_i$, multiplying the basis element by $z_i$ yields the corresponding larger leading monomial, since $z_i^2=z_i$ lowers degree on terms already containing that variable and the remaining order is preserved.

All leading monomials of degree at least two already count modulo $\mathcal R$. At most $a$ are constants. For each leading monomial of degree one in component $j$ at variable $i$, use the chain of squarefree monomials in component $j$ with cyclically consecutive variable sets starting at $i$, of sizes $1,2,\ldots,t-1$. These chains are disjoint since every nonempty proper cyclic interval determines its start. Unless the chain is entirely among the leading monomials, its first absent element is a leading monomial of $\mathcal B$ by the multiplication rule, and has degree at least two. This replaces the lost degree-one term by a fresh term. At most $s/(t-1)$ chains can be full. Distinct leading monomials of degree at least two certify independence modulo $\mathcal R$. This proves the dimension bound.

Summing the expected number of coefficient choices over $0\le s\le aQ$ now costs at most
$$
           \sum_s q^{ls+O_{a,t}(1)-n(s-a-s/(t-1))}
                      \le q^{an+O_{a,t}(1)}
$$
by the choice of $t$. This proves (3).

### Many independent cubes

Put
$$
         H=\left\lfloor\frac{(1-\beta/4)m}{t+1}\right\rfloor,
         \qquad \eta=\frac{\beta(t+1)}{16Q}.
$$
Call a collection of $H$ cubes independent if all their defining $(t+1)H$ vectors together are independent. For such a fixed collection and fixed $U$ the variables $K_j$ of (3) are independent under the null law by linearity and uniformity of $P$. Choose $a=\lceil 64/\beta\rceil$. Markov's inequality gives
$$
     \Pr\left[\sum_{j=1}^H K_j\ge \beta mn/2\right]
        \le q^{-a\beta mn/2+anH+O_{a,t}(H)}
        \le q^{-a\beta mn/3}
$$
for large $n$. There are at most $q^{m^2}$ collections and $q^{n^2}$ choices of $U$ by using generating lists. Since $m\sim n$, with probability $1-q^{-\Omega(n^2)}$ no such event occurs.

Every subset of $X$ of density at least $q^{-\kappa n}$ for $\kappa=\beta/(32Q)$ contains an independent collection as above, for all sufficiently large $n$. Indeed for a random tuple $x_0,\ldots,x_t$ of independent **samples** (without any rank condition), the probability that all cube vertices belong to a set of density $\xi$ is at least $\xi^{2^t}$. Starting with dimension zero, the induction step averages the preceding bound for the intersection of the set with a uniform translate. That intersection has expected density $\xi^2$, so Jensen's inequality gives the claim. After fewer than $H$ cubes have been selected, the probability that a random next defining tuple fails linear independence modulo their span is at most
$$
                         (t+1)q^{-\beta m/4+t},
$$
by sequential exposure. This is smaller than $q^{-\kappa n Q}$. Greedy selection gives the collection.

Suppose (2) fails on all these vertices for some $\mathcal F$. On each cube the dimension of the restrictions of $\mathcal F$ to its span is at most $K_j+Q\eta n$. Indeed evaluate at the vertices modulo $R_U(x_z)$. The kernel has dimension at most $K_j$, and each output coordinate space in this direct sum has image of dimension less than $\eta n$. The complementary domain outside the cube spans contributes at most $n(m-H(t+1))$. Thus on the simultaneous event just proved,
$$
       \dim\mathcal F
         \le n(m-H(t+1))+\sum_j K_j+HQ\eta n
         < \beta mn
$$
for large $n$, a contradiction. The bound on the exceptional proportion for uniform vectors also applies up to a constant factor to uniform projective labels since failure is invariant under rescaling. This proves the lemma. $\square$

## 3. Refining the leaves

Set $\alpha=\beta=\delta/4$, and use the resulting $\eta$ from §2. Take $c_\delta=\eta/16$. Fix the random coins. Refine each leaf by partitioning it into cosets of the direct sum in (1). Further refine each block by the following rule.

If some nonzero $u\in Z_i^*$ has
$$
             \dim\{uH:H\in\mathcal H_i\}<\beta mn ,
$$
restrict the direction $\mathcal H_i$ to the kernel of this linear map and partition into cosets of the smaller direction. Replace $Z_i$ by $\ker u$. Repeat, dropping zero blocks. The number of steps is at most $n$, and the total dimension lost is at most $\beta mn^2$. These refinements are for analysis only, and each can be chosen using just the direction. Write $\mathcal H_i,Z_i$ for the resulting spaces and $b_i=\dim Z_i$, $b=\sum b_i$. We have $b\ge(\delta-\beta)n$ since the retained dimension is at most $mnb$.

Let $U$ be the annihilator in $Z^*$ of the direct sum of the remaining $Z_i$. Thus $\dim U=n-b\le(1-\alpha)n$. On any refined leaf $R_U(x)$ is fixed, regardless of the chosen representative $P$ in the leaf. Call a refined leaf regular if it contains a pencil satisfying the simultaneous lemma. The total null probability of irregular leaves is at most $q^{-\Omega(n^2)}$.

On a regular leaf apply (2) to each $\mathcal F=\{uH:H\in\mathcal H_i\}$ for every nonzero $u\in Z_i^*$. These are all large enough by construction, and there are at most $nq^{c_\delta\sqrt n}$ of them. Except for a fraction $q^{-\Omega(n)}$ of labels all these bounds hold simultaneously. Fix such a label $[x]$ and write
$$
                     D=R_U(x)^\perp\subseteq Y,\qquad h=\dim D\ge b .
$$
The restriction of $\{uH(x):H\in\mathcal H_i\}$ to $D$ has dimension at least $\eta n$ for all the indicated $i,u$.

## 4. Conditional kernel counts

For any $1\le e\le 2\sqrt n$, a uniform $e$-space $J\subset D$ has the following property except with probability $q^{-\Omega(n)}$:
$$
      \mathcal H_i\longrightarrow\operatorname{Hom}(J,Z_i),
      \qquad H\longmapsto H(x)|_J
              \quad\text{is onto for every }i .
              \tag{4}
$$
Indeed take independent uniform vectors $v_1,\ldots,v_e$ in $D$ before conditioning on linear independence, which costs at most a constant factor. A failure gives covectors $u_j\in Z_i^*$, not all zero, such that
$$
                     \sum_{j=1}^e u_j H(x)v_j=0
                        \qquad\text{for every } H\in\mathcal H_i .
$$
For a fixed tuple, condition on all vectors except one with nonzero coefficient. The restriction estimate gives at least $\eta n$ independent equations on that vector. There are at most $q^{e b_i}\le q^{\eta n/8}$ choices per block. The union bound proves (4).

Under the null law conditional on this leaf, the pencil is uniform over the affine coset. For $J$ in (4), the value on $J$ at $x$ lies in the sum of the surviving blocks by the definition of $D$. It is uniform there as a linear map because the directions in separate blocks vary independently and (4) holds. In particular $P(x)$ kills $J$ with probability $q^{-be}$.

Write $G(h,e)$ for the number of $e$-spaces in a space of dimension $h$. For the law planting a uniform $e$-space at this fixed label, the ratio of the probability of this refined leaf to its null probability is at least
$$
           (1-q^{-\Omega(n)})\,
                    \frac{G(h,e)}{G(n,e)}q^{(n-b)e}
                      \ \ge\ 1-q^{-\Omega(n)} .
$$
Indeed for a fixed $J$ the unconditional probability of killing $J$ is $q^{-ne}$. Count just the good $J$ lying in $D$. The Gaussian ratio times the displayed power is
$$
                   q^{(h-b)e}
                      \prod_{j=0}^{e-1}\frac{1-q^{j-h}}{1-q^{j-n}},
$$
and $h\ge b\ge(\delta-\beta)n$. Averaging over the good labels preserves this lower bound with an exponentially small loss. The total variation of the refined leaf laws is the sum of their probability deficits relative to null over leaves with a deficit. The lower bound controls this sum on regular leaves and the null mass of irregular leaves is negligible. Thus the total variation is $q^{-\Omega(n)}$, uniformly in the indicated $e$.

## 5. Other planting laws

For clarity let $L_e$ denote the density of planting a uniform kernel $e$-space and $A_e$ the density of planting exact nullity $e$, both mixing over the uniform hidden label. The [subspace inversion in §4 of the single-matrix estimate](../FixedFormsWidthsAndMeasurements/HiddenDirection.md) applies labelwise and then by linearity to the mixtures. It gives
$$
                   A_e=\sum_{i=0}^{n-e}c_{e,i}L_{e+i},
            \qquad \sum_i c_{e,i}=1,\qquad
            |c_{e,i}|\le C_q q^{-ei-i(i+1)/2}.
$$
In fact, if $p_e$ denotes the probability of nullity $e$ for a uniform square matrix, the coefficients equal
$$
                (-1)^i q^{\binom i2}G(e+i,e)G(n,e+i)
                              q^{-n(e+i)}/p_e .
$$
This counts extensions of each $e$-space inside the kernel by subspace inclusion-exclusion. For $d\le e\le 3\sqrt n/2$, the sum of absolute coefficients with $e+i>2\sqrt n$ is $q^{-\Omega(n)}$ and the remaining absolute sum is bounded. Applying §4 therefore gives total variation $q^{-\Omega(n)}$ on the refined leaves for each of these exact-nullity laws. Finally, under conditioning on nullity at least $d$, the weights at exact nullity $d+j$ are at most $C_q q^{-2dj-j^2}$ by the Gaussian count $p_e=\Theta_q(q^{-e^2})$. The mass beyond $3\sqrt n/2$ is again $q^{-\Omega(n)}$. This proves the bound for all three laws. Coarsening the refined leaves and averaging over random coins can only decrease the resulting bound. $\square$

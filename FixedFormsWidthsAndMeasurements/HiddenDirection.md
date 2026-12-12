# Adaptive linear queries for detecting a hidden low-rank matrix direction

**Research draft.** Work over a fixed finite field $k=\mathbb F_q$. A pencil is a linear map $P:k^m\to M_n(k)$. Each query specifies **any** linear functional of its $mn^2$ entries over $k$ and receives one field element. The functional can depend on all preceding answers and private randomness. Computation between queries is unrestricted. Query bounds are worst-case depths. Advantage is the absolute difference between the probabilities of accepting under two distributions.

Under the null law the pencil is uniform. Under the alternative choose a hidden uniform projective label $[x]$ in $k^m$. At that label use any of the following laws for an integer $2\le d<n$.

* Condition the pencil on $\dim\ker P(x)\ge d$.
* Condition on $\dim\ker P(x)=d$.
* Choose a uniform $d$-dimensional subspace $U\subset k^n$ and condition on $P(x)U=0$.

Only the pencil is queried. All conditions are independent of the chosen representative of the label.

## 1. Results

Write $K_r=r(r+1)/2$. Let $\Delta(B)$ be the maximum advantage with at most $B$ queries, for any one of the three alternatives.

**Theorem 1.** For every $1\le r\le n-d$,
$$
          \Delta(B)\le
             C_q q^{-(n-d-r)}
             + \frac{q^{\min(m,\lfloor B/(K_r+1)\rfloor)}-1}{q^m-1}.
             \tag{1}
$$
Here $C_q$ depends only on the field. For $t\ge0$, advantage at least $q^{-t}$ therefore requires
$$
            B\ \ge\ \tfrac12(m-t-O_q(1))(n-d-t-O_q(1))^2
            \tag{2}
$$
whenever the two factors before squaring are positive. Indeed choose $r=\lfloor n-d-t\rfloor-C$ with $C$ large enough that the first term in (1) is at most $q^{-t}/2$. The second term must then be at least $q^{-t}/2$ as well.

In particular consider the parameters $d\sim\sqrt n$, $m=d^2+1$ from [the reduction of average tensor search to a hidden slice test](../TensorOrbitsAndMinRank/SmallField.md). Any test with advantage $q^{-o(n)}$ must use at least
$$
                              (1/2-o(1))mn^2
$$
adaptive scalar linear queries. For any constant $0<\alpha<1/2$, at depth at most $\alpha mn^2$ the gap is bounded above by $q^{-(1-(2\alpha)^{1/3}-o(1))n}$. This follows directly by taking $r\sim(2\alpha)^{1/3}n$ in (1). The earlier [linear sketch bounds](../CubicAlternatingAndRectangular/MinRankFrontier.md) give stronger estimates when all measurements must be fixed in advance.

The main intermediate result has a matching upper and lower bound. Let $\Delta_{\rm mat}(B)$ be the advantage for just one matrix, equivalently $m=1$.

**Theorem 2.** For each of the three laws and every $1\le r\le n-d$,
$$
               \Delta_{\rm mat}(K_r)
                    =\Theta_q\big(q^{-(n-d-r)}\big).
                    \tag{3}
$$
The constants are independent of $n,d,r$. Adaptive elimination on an $r$ by $r$ corner achieves the lower bound.

For context, [Sherstov and Storozhenko, Theorem 1.15 and §1.6](https://arxiv.org/pdf/2410.20094#page=11) study bilinear query bounds for matrix rank via communication complexity. Their paper also develops polynomial methods for Fourier coefficients of rank distributions. We use an interpolation argument directly on the laws obtained by planting kernel spaces, tracking the triangular query budget and the dependence of the gap on the rank deficit. A separate argument transfers a one-matrix bound to a pencil with a hidden label. Neither theorem implies a superpolynomial time lower bound for algorithms reading the whole input.

## 2. Fourier coefficients of a matrix decision tree

Fix a nontrivial additive character $\psi$ of $k$. We use characters $\psi(\langle H,M\rangle)$ on $M_n(k)$ with the coordinate pairing, and normalized coefficients with respect to the uniform matrix. For a function $f$ let $\|\widehat f\|_1$ denote the sum of absolute values of those coefficients.

A test of depth at most $B$ has acceptance function $f:M_n(k)\to[0,1]$ satisfying
$$
                               \|\widehat f\|_1\le q^B .
                               \tag{4}
$$
For fixed private coins each nonempty leaf is an affine subspace of matrices. Its indicator has Fourier coefficients of constant magnitude equal to its density on the annihilator of its direction, and zero elsewhere. Their absolute sum is one. There are at most $q^B$ leaves. The triangle inequality and averaging over coins prove (4). This accommodates arbitrary adaptive linear queries.

For $0\le i\le n$ write $L_i$ for the density, relative to uniform, of a random matrix killing a uniform $i$-space. In particular $L_0=1$. At any matrix frequency $H$ of rank $j$, the Fourier coefficient is
$$
              \widehat L_i(H)
                 = \prod_{b=0}^{j-1}
                       \frac{q^i-q^b}{q^n-q^b}.
                 \tag{5}
$$
Indeed the coefficient conditional on the $i$-space is one if it contains the row span of $H$ and zero otherwise. Count the probability by the number of ordered independent $j$-tuples. Three properties of (5) matter. It is a polynomial of degree $j$ in $q^i$, it vanishes when $j>i$, and its magnitude is at most $q^{-j(n-i)}$ when $j\le i$.

## 3. Interpolation at a triangular query budget

Fix $1\le r<n$ and put $h=n-r$. For an integer $1\le e\le h$ we show
$$
                 |\mathbb E_{\rm unif} f(L_e-1)|
                       \le C_q q^{-(h-e)}
                 \quad\text{if } \|\widehat f\|_1\le q^{K_r}
                 \text{ and }0\le f\le1 .
                 \tag{6}
$$
Interpolate polynomials of degree at most $r$ at the $r+1$ nodes
$$
                            1,\ q^{h+1},\ldots,q^n .
$$
Write $\omega_0,\omega_1,\ldots,\omega_r$ for their Lagrange weights for evaluation at $q^e$, in the displayed order. For $1\le s\le r$ we have
$$
  |\omega_s|
   =\frac{q^e-1}{q^{h+s}-1}
       \prod_{1\le b\le r,\ b\ne s}
            \left|\frac{q^e-q^{h+b}}{q^{h+s}-q^{h+b}}\right|
   \le C_q q^{-(h-e)-s(s+1)/2}.
   \tag{7}
$$
For $b<s$ each ratio contributes at most $q^{b-s}/(1-q^{b-s})$. For $b>s$ it costs at most $1/(1-q^{s-b})$. The products of correction factors are bounded by $\prod_{i\ge1}(1-q^{-i})^{-2}$. The first ratio contributes at most $q^{e-h-s}$. Also $\sum_{s=0}^r\omega_s=1$.

Define the signed error
$$
                       D=L_e-\omega_0-\sum_{s=1}^r\omega_s L_{h+s}.
$$
By (5) all its coefficients of ranks $j\le r$ vanish. For $j\ge r+1$ the term from $L_e$ is at most $q^{-j(n-e)}$, hence at most $q^{-K_r-(h-e)}$ since $n-e=r+h-e$. The term from the sum is bounded by
$$
           C_q q^{-(h-e)}
              \sum_{s=1}^r q^{-s(s+1)/2-j(r-s)}
                 \le C'_q q^{-(h-e)-K_r}.
$$
Indeed for $v=r-s$, the exponent cost $s(s+1)/2+j(r-s)$ equals $K_r+(j-r)v+v(v-1)/2$, at least $K_r+v(v+1)/2$. Thus the entire error has Fourier supremum norm $O_q(q^{-(h-e)-K_r})$. By (4) or the stated norm hypothesis this costs only $O_q(q^{-(h-e)})$ in correlation with $f$. Replacing the interpolated mixture by the constant density one costs at most $\sum_{s>0}|\omega_s|$ in correlation because $0\le f\le1$. This proves (6). No step requires $e<r$.

## 4. Exact nullity and the upper bound in Theorem 2

Let $A_e$ denote the density conditional on nullity exactly $e$ and $p_e$ its probability under uniform sampling. Write $G(a,b)$ for the number of $b$-spaces in $k^a$. We have $G(a,b)\le4q^{b(a-b)}$ and $p_e=\Theta_q(q^{-e^2})$ by choosing the kernel and an injection of the quotient.

Using subspace inclusion-exclusion gives
$$
           A_e=\sum_{i=0}^{n-e}c_i L_{e+i},
           \qquad
           c_i=\frac{(-1)^i q^{\binom i2}G(e+i,e)G(n,e+i)
                             q^{-n(e+i)}}{p_e}.
           \tag{8}
$$
For completeness the indicator of exact nullity $e$ counts $e$-spaces in the kernel and sums over their extensions by $i$ dimensions inside the kernel with weight $(-1)^i q^{\binom i2}$. For each initial $e$-space this sum is zero unless it equals the kernel, by the identity
$$
       \sum_i (-1)^i q^{\binom i2}G(v,i)z^i
                           =\prod_{b=0}^{v-1}(1-q^b z)
$$
at $z=1$, proved by induction from the Gaussian recursion. The number of $(e+i)$-spaces killed by a given matrix is $G(n,e+i)q^{-n(e+i)}L_{e+i}$ at that matrix. This proves (8).

Here $\sum_i c_i=1$ by taking expectations, and $|c_i|\le C_q q^{-ei-i(i+1)/2}$. For $1\le e\le h$ apply (6) to $L_{e+i}$ when $e+i\le h$ and use the trivial bound one on the expectation difference otherwise. Both bounds are at most $C_q q^{-(h-e)+i}$. Since $\sum_i|c_i|q^i=O_q(1)$, (6) holds with $A_e$ in place of $L_e$. For conditioning on nullity at least $d$ take the mixture over $e=d+i$ with weights $p_{d+i}/\sum_{j\ge d}p_j\le C_q q^{-2di-i^2}$. The same summation gives the bound $O_q(q^{-(h-d)})$ for that law as well. Together with (4), this proves the upper bound in Theorem 2.

## 5. A matching one-matrix test

Test whether the leading $r$ by $r$ corner is nonsingular. Process its rows in order. As long as previous rows are independent, retain a basis of their common kernel in $k^r$. At step $i$ query the current row on the $r-i+1$ basis vectors of this kernel. If all values vanish the current row is dependent, and the test terminates. Otherwise update the kernel basis by taking the nullspace of this one row of values within the old kernel. Induction proves correctness and the number of scalar linear queries is at most $K_r$.

The null acceptance probability is $\gamma_r=\prod_{i=1}^r(1-q^{-i})$, bounded below by a positive absolute constant. Put $z_j=q^{j-n}$ for $0\le j<r$. Under $L_e$ with $e\le n-r$, the acceptance probability is
$$
                     \gamma_r\prod_{j=0}^{r-1}\frac{1-q^e z_j}{1-z_j}.
                     \tag{9}
$$
The product is the chance that the hidden kernel space is disjoint from the first $r$ coordinate directions. This follows by sampling a uniform independent $r$-tuple and projecting successively modulo a fixed $e$-space. On disjointness the restricted matrix images are independent uniform vectors, since the quotient map is uniform. Under $A_e$ they are instead conditioned to be linearly independent, so the acceptance probability is
$$
                     \gamma_r\prod_{j=0}^{r-1}\frac{1-q^e z_j}{(1-z_j)^2}.
                     \tag{10}
$$
Indeed independence in the first $r$ output coordinates already implies independence in the whole space. For $e>n-r$ the acceptance probability in either case is zero.

Both probabilities are nonincreasing in $e$. At $e=d\ge2$ each ratio in (10) is at most one, and the deficit from one at $j=r-1$ is
$$
            \frac{(q^d-2)z_{r-1}+z_{r-1}^2}{(1-z_{r-1})^2}
                  \ \ge\ \tfrac12 q^{-(n-d-r+1)} .
$$
The ratio in (9) is even smaller. This yields the desired lower bound for $L_d$, $A_d$ and all mixtures of $A_e$ supported on $e\ge d$. Theorem 2 follows. $\square$

## 6. Simulating the pencil at one fixed label

We now prove Theorem 1. Fix the algorithm's private coins first. For each label fix a representative $x$ and let
$$
          S_x=\{x\otimes H:H\in M_n(k)\}
$$
be the subspace of pencil functionals depending linearly only on $M=P(x)$. At any transcript let $W$ be the span of all pencil queries asked so far. Define the integer
$$
                            k_x(W)=\dim(W\cap S_x).
$$
The queries forming $W$ may depend arbitrarily on the transcript. Conditional on $M$, both the null law and the law planted at this label are uniform on the fiber $P(x)=M$. Consequently the transcript can be simulated from $M$ alone with exactly $k_x(W)$ scalar linear queries to $M$ up to this point.

To justify the simulation, take the next requested functional $\ell$.

* If $\ell\in W$, compute the answer from previous responses.
* If $\ell\notin W+S_x$, sample a fresh uniform field element. This is the conditional law on every consistent fiber, because there is a translation preserving all existing answers and $P(x)$ that changes this answer by any desired amount.
* Otherwise express $\ell=w+x\otimes H$ with $w\in W$. Obtain the contribution from $w$ by linearity and ask for $\langle H,M\rangle$. This case applies only when $\ell\notin W$. It increases $\dim(W\cap S_x)$ by one, because $\ell-w$ belongs to $S_x$ and is outside $W$.

The first two cases leave the dimension unchanged. The simulator thus produces exactly the appropriate adaptive law, without any prior knowledge of which distribution $M$ follows.

Stop this simulator immediately before asking for its $(K_r+1)$-st matrix measurement, recording a special stop symbol on such paths. By the upper bound of Theorem 2 the total variation distance of the two truncated transcript laws is at most $C_q q^{-(n-d-r)}$. Indeed every event of the truncated transcript gives an allowed test on a single matrix. The full transcript distance is at most this bound plus the **null** probability of early stopping. To see this, use that total variation is one minus the sum of the pointwise minima of the two probabilities. The overlap on all completed transcripts remains in the full laws, and the overlap lost on the special stop symbol is at most its null probability.

Now average over labels. Under the null law the distribution of the actual full transcript does not depend on $x$. Thus we may first fix that transcript with final span $W$ and then count the labels at which the simulator would stop. For every such label $k_x(W)\ge K_r+1$. Any independent list $x_1,\ldots,x_s$ of these labels gives a direct sum of $W\cap S_{x_i}$ inside $W$, by linear independence of the first factors. Hence the span of the stopping labels has dimension at most
$$
                    \min\left(m,\left\lfloor B/(K_r+1)\right\rfloor\right).
$$
Counting projective labels gives exactly the upper bound on the stopping fraction in (1). Averaging over null transcripts and then using convexity of total variation for mixtures over the planted labels proves (1). Averaging over private coins preserves this bound. This finishes Theorem 1. $\square$

## 7. Interpretation

For one matrix the triangular depth in Theorem 2 is sharp up to bounded changes of $r$ at a specified distinguishing exponent. For a hidden label the argument controls how many labels could have received that many effective matrix queries, even though the algorithm can change its entire measurement strategy in response to its observations. It leaves a gap between the half-input bound and the full input size at the critical MinRank parameters. Whether adaptive scalar queries can attain that half-input bound for hidden labels is open here.

# Tensor bundles realize arbitrary rational cancellation systems

## Leading order and the cost of a bundle

To a finite probability list associate
$$
 K_p(s)=\log\sum_{p_j>0}p_j^{1-s}
$$
near zero. For a task $p\to q$ put $D=K_p-K_q$. Tensor product adds these functions. Successive changes of target telescope as functions, which need not mean that independently implemented protocols achieve the joint optimum. If $D$ vanishes identically then interpolation of the finite information measures gives equality of positive multisets. Otherwise $D(s)=A s^d+O(s^{d+1})$, with exactly the $d,A$ of [the homogeneous law](Homogeneous.md), by expanding the logarithm about constant term one.

For a signed integer inventory $n$, use $|n_i|$ copies of each task, reversing pairs for negative counts. Write $D_n=\sum n_iD_i$. Thus a bundle has order at least $j$ exactly when the first $j-1$ derivatives vanish. If order is finite, cost of contact $r$ satisfies
$$
 E_N\sim\kappa J_{d,r}|[s^d]D_n|^r(\log N)^{-dr}.
$$
For a direct communication-free joint conversion one must match the full products. This permits cancellations invisible when optimizing the individual factors separately.

## Universality of cancellation equations

**Theorem.** For every rational matrix $M$ with $h$ ordered rows and $k$ columns there are $k$ tasks with dyadic probability entries such that, for every integer inventory $n$, the first unequal information order is the first nonzero coordinate of $Mn$ (numbered from one). If $Mn=0$, the spectra agree exactly. For a nonzero output, the leading coefficient of the defect series is an explicit nonzero multiple of that first coordinate.

In particular any descending finite flag of rational subspaces can be realized at designated row boundaries. Choose successive rational equations cutting out each subspace inside its predecessor. A drop by several dimensions uses several rows.

**Proof.** For row $j$ form two probability lists $P_j,Q_j$. For $0\le l\le j$, place $2^l\binom jl$ copies of $2^{1-j-l}$ in the first list for even $l$, the second for odd $l$. The even and odd binomial sums normalize both lists. Their difference before taking the logarithm is
$$
 \sum P_{j,i}^{1-s}-\sum Q_{j,i}^{1-s}
      =2^{(1-j)(1-s)}(1-2^s)^j .
$$
Thus the defect after taking logarithms is $D_j(s)=2^{1-j}(-\log 2)^j s^j+O(s^{j+1})$. This uses the arithmetic of finite differences and gives explicit witnesses at every order.

Clear denominators in each row by a positive integer $b_j$. For column $i$ tensor together the signed powers $b_j M_{ji}$ of the row tasks. A zero column is the identity task on one atom. The resulting bundle has defect
$$
                  \sum_{j=1}^h b_j (Mn)_j D_j(s).
$$
This proves all cases. The construction can use large expanded lists. The theorem concerns exact representation, without a polynomial bound on their expanded sizes. $\square$

For a finite menu of these tasks, nonnegative integer inventories with prescribed lower and upper multiplicities and a desired order become linear integer constraints. If only a nonzero nonnegative combination of a specified subset is required, normalize the coefficients to sum to one and use rational linear feasibility. Rational witnesses scale to integer inventories. Infeasible supports are downward closed. Minimal feasible supports for order at least $j$ have size at most $j$ by Carathéodory in the first $j-1$ rows. Conversely positive dependence of those columns is exactly the support test when zero coefficients are permitted.

## Choosing a bundle is NP-complete at every fixed order

Fix $j\ge1$ and use the row task above. For rational $0<\lambda\le1/2$ define the forward task
$$
       (1-\lambda)\oplus\lambda P_j
             \quad\longrightarrow\quad
       (1-\lambda)\oplus\lambda Q_j .
$$
It has bounded alphabet size for each fixed $j$. A mandatory task is the reverse at parameter $\tau\le1/2$. A menu lists optional forward tasks with $0<\lambda_i<\tau$. The question is whether a subset, each used at most once, raises the joint order above $j$.

**Theorem.** This decision problem is NP-complete for each fixed $j$, using lists of tasks as input and binary rationals given as numerator and denominator. Every bundle has order $j$ or $j+1$. For a fixed contact $r$ the two alternatives have optimal losses of orders $(\log N)^{-jr}$ and $(\log N)^{-(j+1)r}$, respectively. With $m$ identical mandatory tasks in separate bins, assigning every optional task once to a bin so all improve is strongly NP-complete, even with a common polynomially bounded denominator and fixed $j$.

**Proof.** Write the difference of the two unlogged power sums of the original row as $A s^j+B s^{j+1}+O(s^{j+2})$, and $\bar H$ for the mean of the two entropies. The defect of the forward task is
$$
 \lambda A s^j+\lambda\big[B+A g(\lambda)\big]s^{j+1}
                 +O(s^{j+2}),\qquad
 g(\lambda)=(1-\lambda)\log((1-\lambda)/\lambda)-\lambda\bar H .
$$
Indeed the difference of the new sums is the old difference times $\lambda^{1-s}$. The divided difference of the logarithm at two arguments $1+u,1+v$ is $1-(u+v)/2+O(u^2+v^2)$, giving the stated expression including $j=1$. The function $g$ decreases strictly on $(0,1/2]$ by differentiation.

The coefficient of order $j$ cancels precisely when $\sum_{i\in S}\lambda_i=\tau$. Then the next coefficient is
$$
          A\sum_{i\in S}\lambda_i(g(\lambda_i)-g(\tau))\ne0.
$$
Thus checking subsets takes only rational addition. Reduce positive SUBSET SUM at target $T$ using $\tau=1/2$ and $\lambda_i=a_i/(2T)$. Items above target can be discarded and equality with a single item can be sent to a fixed yes instance. For the simultaneous version reduce 3-PARTITION with target $T$ and $T/4<a_i<T/2$ in the same way. The required bin sums force exactly three items per bin. Use the strongly NP-complete restriction with polynomially bounded $T$. Both reductions preserve polynomial encoding length for each fixed $j$. See [Karp on reducibility](https://doi.org/10.1007/978-1-4684-2001-2_9) and [Garey and Johnson on strong NP-completeness](https://doi.org/10.1145/322077.322090). $\square$

These are decisions about a leading asymptotic exponent for a specified finite menu. Neither a uniform finite-$N$ separation nor a complexity bound for finding optimal unitaries is needed. In the simultaneous case one common auxiliary sequence can serve every bin at its optimal exponent, by the shared construction in [Joint price](JointPrice.md). Each bin is tested separately.

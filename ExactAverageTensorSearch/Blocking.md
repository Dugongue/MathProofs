# Singular subspaces and simultaneous shifts over every finite field

**Subspace lemma.** Fix $0<\epsilon<1$. Let $M : \mathbb F_q^d\to M_n(\mathbb F_q)$ be uniform with $d\le(1-\epsilon)n$. For $k=\lceil C_\epsilon\log_2(n+1)\rceil$ and sufficiently large constant $C_\epsilon$, the probability that there is a $k$-space all of whose labels give singular matrices is at most
$$
                           q^{-\Omega_\epsilon(n\log n)} .
$$
The constants are uniform in the field size. Singularity is required only at rational points of the space. The lemma gives an alternative to constructing records at singular slices if one only requires a guarantee on a class of first inputs, without testing membership in that class. See [the rectangular comparison](Rectangular.md).

## 1. Simultaneous shifts

Let $D_i$, $1\le i\le L$, be fixed matrices with pairwise differences of rank at least $n-t$, where $t=o(n)$. Assume $L\ge q^{12\log_2(n+1)}$. For a uniform independent matrix $A$ we claim
$$
              \Pr[\text{all } A+D_i\text{ singular}]\le q^{-n+o(n)} .
              \tag{1}
$$
The exponent loss depends only on $n,t$, uniformly in $q,L$. In particular the assertion includes $q=2$, where the expected number of nonzero kernel vectors of a random square matrix is close to one. We split off a slowly growing number of rows and use different witnesses on the two sides.

Take $s=\lceil\sqrt{\log_2(n+1)}\rceil$, $p=n-s$, and expose the first $p$ rows of $A$. Denote these rows by $R$ and the corresponding rows of $D_i$ by $E_i$. The ranks of differences of the $E_i$ are at least $n-t-s$. Write $K_i=\ker(R+E_i)$ for the right kernels.

## 2. Few shifts have a left kernel

Consider any fixed ordered set of $b=\lceil n/s\rceil$ distinct indices. We first bound the probability that all the corresponding $R+E_i$ have a nontrivial left kernel. Choose prospective left kernel vectors $v_i\in\mathbb F_q^p$ nonzero. For a fixed linearly independent prefix of length $a$, the equations $v_i^tR=-v_i^tE_i$ have probability $q^{-na}$. Thus independent full choices have total probability at most $q^{pb-nb}\le q^{-n}$.

At a first dependence the next vector equals $\sum_{i=1}^a c_i v_i$ for some nonzero tuple of coefficients. A necessary condition on the prefix is
$$
                     \sum_{i=1}^a c_i v_i^t(E_{a+1}-E_i)=0.
$$
For fixed coefficients the number of such tuples of preceding vectors is at most $q^{pa-(n-t-s)}$, even allowing zero and dependent vectors, by fixing all but one vector with nonzero coefficient. For the independent prefixes counted this way, multiply by the exact probability $q^{-na}$. Summing over coefficient tuples and $a<b$ costs at most
$$
                  \sum_{a=1}^{b-1} q^{-(s-1)a-n+t+s}=q^{-n+o(n)}.
$$
In the displayed formulas the selected indices have been relabeled in order.

If more than half of all shifts are row deficient, a uniform ordered sample of $b$ distinct indices has probability at least $3^{-b}$ to consist entirely of those shifts for large $n$. Averaging the preceding estimate over such samples proves that more than half are deficient with probability at most $q^{-n+o(n)}$.

## 3. Small collections of right kernels

Let $h=2\lceil n/\log_2(n+1)\rceil$. For any fixed collection of at most $h$ distinct indices, the chance that their $K_i$ fail to form a direct sum is at most $q^{-n+o(n)}$. To prove this choose a relation supported on as few indices as possible, relabeling the participating indices in increasing order. It takes the form
$$
          v_{a+1}=-\sum_{i=1}^a v_i,\qquad 0\ne v_i\in K_i .
$$
The first $a$ vectors are independent, since a dependence would give a shorter relation by rescaling. Necessarily
$$
                 \sum_{i=1}^a(E_{a+1}-E_i)v_i=0 .
$$
There are at most $q^{na-(n-t-s)}$ choices of the prefix by the rank bound, and for each independent prefix the right kernel equations have probability $q^{-pa}$. Summing over supports gives at most $2^h q^{sh-n+t+s}=q^{-n+o(n)}$. This is a bound per collection. We will average it over tuples, without requiring the conclusion simultaneously for all collections.

## 4. The remaining rows

Let $J$ be the indices with full row rank after the exposure, so $\dim K_i=s$ for $i\in J$. For $i\in J$ let $X_i$ be the indicator that the full shifted matrix is invertible, minus
$$
                       \gamma_s=\prod_{a=1}^s(1-q^{-a})>1/4 .
$$
For the remaining indices take $X_i=0$. The product bound follows, for example, by retaining the first two factors at $q=2$ and bounding the remaining product below by one minus the sum of the omitted powers. Conditional on the exposure, the last $s$ rows restricted to each such $K_i$ form a uniform square matrix with an additive shift. On a collection whose kernels are in direct sum these restrictions are independent, by surjectivity of restriction of a linear functional to the direct sum. Thus any moment product with an index occurring just once has conditional expectation zero when its distinct kernels form a direct sum. The fixed shifts do not affect this conclusion.

In the expansion of the even moment of $\sum_i X_i$, the tuples with every appearing index repeated number at most $h^h L^{h/2}$ by partitioning the positions. Each other tuple contributes in absolute value at most $q^{-n+o(n)}$ after averaging over the exposed rows, by §3 and $|X_i|\le1$. Hence
$$
            \mathbb E(\sum_i X_i)^h
               \le h^h L^{h/2}+L^h q^{-n+o(n)} .
$$
If all shifts are singular and $|J|\ge L/2$, the absolute sum is at least $L/8$. Markov's inequality gives an upper bound
$$
             (8h)^h L^{-h/2}+8^h q^{-n+o(n)}
                         \le q^{-n+o(n)}
$$
by the assumed size of $L$. Section 2 handles the other case, proving (1).

## 5. Excluding a singular subspace

Put $l=\lceil12\log_2(n+1)\rceil$. We may assume $d\ge k>l$. With $t=\lceil 2\sqrt{nk}\rceil$ the probability that any nonzero label gives nullity above $t$ is at most $4q^{d-t^2}$. Indeed for a fixed label sum over at most $4q^{t(n-t)}$ kernel subspaces, each costing $nt$ equations.

For any specified $k$-space take a fixed basis and expose its first $l$ matrices. Their $q^l$ combinations have pairwise differences of rank at least $n-t$, unless the global exception above occurs. For each remaining basis matrix, all its translates by those combinations must be singular if the $k$-space is wholly singular. Condition only on the first $l$ matrices with good differences. The other basis matrices are independent uniform, so (1) gives probability at most
$$
                         q^{(-n+o(n))(k-l)} .
$$
There are at most $4q^{k(d-k)}$ possible subspaces. Choose $C_\epsilon$ large enough that $l/k\le\epsilon/2$ for large $n$. Since $d\le(1-\epsilon)n$, the union bound together with the global exception proves the lemma. $\square$

The exponent of (1) is sharp to its leading term for some sets of shifts. For example, identify the row and column spaces with $\mathbb F_{q^n}$, and take the multiplication maps by different elements precomposed with one common projection of rank $n-1$. All differences have rank $n-1$. If $A$ kills the common kernel line, an event of probability $q^{-n}$, then every shift is singular.

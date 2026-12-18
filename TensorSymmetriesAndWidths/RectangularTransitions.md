# Two stabilizer transitions for rectangular tensors

*Research note with informal proofs*

Fix $q$, $d\ge3$ and $C\ge1$. Let $n=\min n_i\to\infty$ and $m=\max n_i\le Cn$. Write $N=\prod n_i$, $D=\sum n_i^2$, $B=N/D$, $w_i=n_i^2/D$, $w_*=m^2/D$ and $P_a=\prod_{j=1}^a(1-q^{-j})$ with $P_0=1$. A tensor in $\bigotimes_i\mathbb F_q^{n_i}$ is sampled uniformly. For the independent action of $G=\prod_i\mathrm{GL}_{n_i}(q)$ put $S=|G_T|/(q-1)^{d-1}$.

**Theorem.** Set
$$
 p_0=q^{-N},\quad s_0=|G|/(q-1)^{d-1},\qquad
 p_1=q^{-N}\prod_i(q^{n_i}-1)/(q-1)^{d-1},\quad
 s_1=q^{D-\sum n_i}\prod_i P_{n_i-1}.
$$
Uniformly for real $b\ge0$,
$$
 \mathbb E S^b=(1+p_0s_0^b)(1+O(q^{-\Omega(N/n)})),\qquad
 \mathbb E[S^b\mid T\ne0]=(1+p_1s_1^b/(1-p_0))(1+O(q^{-\Omega(N/n)})).
$$
The coefficients are the masses and normalized stabilizers of zero and nonzero rank one, respectively, with the second mass conditioned as shown. Rank one is a single orbit with $(q-1)^{d-1}$ product presentations per tensor. Thus the two centers are $N/\log_q s_0$ and $\log_q((1-p_0)/p_1)/\log_q s_1$. The second equals $B(1+\sum n_i/D+O(n^{-2}))$. In either law, adding $u/\log_q s_i$ to the corresponding center gives limiting moment $1+q^u$ for fixed $u$.

More precisely for $1\le b\le B$, with $\beta=b/B$, $\lambda=(1-\beta w_*)/m$, the excess after removing zero is

$$
 \mathbb E S^b-1-p_0(s_0^b-1)
 =\sum_i\frac{q^{n_i}-1}{q-1}q^{-N/n_i}
 \left((q^{n_i}(1-q^{-1}))^b-1\right)
 +O(q^{-N\lambda-\Omega(N/n)}).
$$

All constants may depend on the fixed parameters. In particular the proof allows one side to have more than half of the sum of squared dimensions. Simply averaging centralizer defects without allowing for their unequal weights would lose control in this regime.

## 1. Support and counting

For nonzero tensors let the mode images obtained by contracting all other modes have dimensions $a_i$. The tensor lies in their product and is concise there, meaning all its mode images are full. Its normalized stabilizer $S'$ on these spaces satisfies

$$
 S=S' q^{\sum n_i(n_i-a_i)}\prod_i P_{n_i-a_i}.
$$

Indeed each invertible restriction has $q^{a_i(n_i-a_i)}|\mathrm{GL}_{n_i-a_i}(q)|$ extensions. A concise stabilizing tuple is determined by any $d-1$ components, since a transformation in just one mode must fix every contraction.

For a component of size $a_i$ write $c_i$ for its centralizer dimension and $z_i=1-c_i/a_i^2$. If $r_i$ is the codimension of its largest geometric eigenspace, then $z_i\ge r_i/a_i$. Indeed $c_i$ is the sum of squares of the counts of Jordan blocks of each eigenvalue of length at least $j$, summed over eigenvalues and $j$, since intertwiners between two blocks have dimension the smaller length at equal eigenvalue and zero otherwise. The counts sum to $a_i$ and are bounded by $a_i-r_i$. Similarly the nullity of the tensor product of two components minus any nonzero scalar is at most $\sqrt{c_i c_j}$ by applying Cauchy–Schwarz to the block counts against a rescaled inverse transpose. Triangularize all other components and solve successively. The fixed-space codimension as a fraction of the support product dimension is therefore at least $(z_i+z_j)/2$ for every pair.

For a given $z_i$ the number of matrices is at most $q^{a_i^2 z_i+O(n)}$. Rational canonical forms number at most $2^{a_i}q^{a_i}$ by listing degrees and monic polynomials. The centralizer has at least $q^{c_i-a_i}$ invertible elements because its determinant restricted to coordinates is nonzero at identity. After reduction by $x^q=x$, a nonzero polynomial of total degree at most $e$ in $c$ variables has at least $q^{c-e}$ nonzero evaluations by induction on the leading coefficient in the last variable, using $q-j\ge q^{1-j}$ for last degree $j$.

## 2. The unequal weights

Put $x_i=a_i/n_i$, $v=\prod x_i$, $J=\sum w_i(x_i-v)$ and $\mu=\min w_i$. Let $Z$ be the maximum pair average $(z_i+z_j)/2$ over concise stabilizers and pairs. Choosing the supports and one attaining tuple costs $q^{O(n^2)}$, so the probability at these parameters is at most $q^{-N(1-v+vZ)+O(n^2)}$.

For each stabilizing tuple put $y_i=w_i x_i^2 z_i$. Dropping the largest $z_i$ leaves a sum of the remaining $y_j$ at most $J+(1-\mu)vZ$ since $z_j\le Z$ there and $x_j^2 z_j\le x_j-v+v z_j$. Dropping the largest $y_i$ instead leaves at most $(1-1/d)(J+2vZ)$ since each $z_i\le2Z$. Take the better bound, which is at most their weighted average with weight $\mu/4$ on the second. It is at most

$$
 (1-\mu/(4d))(J+vZ).
$$

Sum the counts of the remaining components over the dropped index and polynomially many possible centralizer dimensions. By injectivity and the support formula,

$$
 \log_q S\le D\left(1-\sum w_i x_i+(1-\mu/(4d))(J+vZ)\right)+O(n).
$$

At $b=B$ the contribution is therefore at most $q^{-\mu N(J+vZ)/(4d)+O(N/n)}$. The same estimate holds up to $B(1+K/n)$ for any fixed $K$, changing the error constant since $S\le q^D$. Choose $K$ large enough to include the second center. For a sufficiently large constant $M$, all strata with $J+vZ>M/n$ together contribute at most $q^{-10N/n}$, since $\mu\ge1/(dC^2)$ and the number of strata is polynomial.

In the other strata either all $a_i$ are bounded or all $h_i=n_i-a_i$ and all defects $r_i$ are bounded. Indeed if $x_i<1/2$, for every other index $j$ one has $x_j-v\ge x_j/2$, so all ratios are $O(1/n)$ by taking $i$ smallest. Otherwise $x_j-v\ge(1-x_i)/2$ for $j\ne i$ and $v\ge2^{-d}$.

## 3. Near-full and small supports

On near-full supports a tuple with given defects costs at least

$$
 N\sum_i(h_i+r_i)/n_i-O(N/n^2)
$$

equations on the original entries for fixed supports and tuple. The missing dimensions alone cost $N-\prod a_i$. On support the dominant eigenvalues are rational by uniqueness and Frobenius. If their product differs from one use the tensor product of their eigenspaces. Otherwise the image of the action minus identity contains each product with the image of the shifted matrix in one slot and dominant eigenspaces in the others. Use bases adapted to both spaces in each factor. Adding dimensions and subtracting pair intersections gives the bound. The choices of supports and tuples cost $q^{O(n)}$ by listing annihilator bases and factoring scalar differences through bounded ranks.

If a nonscalar tuple exists, at least two components are nonscalar by concision. For each tuple drop a nonscalar component of largest ambient dimension and let $U$ be the maximum of $\sum_{\rm remaining} n_i r_i$ over tuples with this convention. Use one attaining tuple in the probability bound. Counting by the remaining components gives $\log_q S\le\sum n_i h_i+2U+O(1)$ by rank factorization. At $0\le\beta\le1$ each missing dimension costs at least $N\lambda$ in the net exponent since $1/n_i-\beta n_i/D\ge\lambda$. The omitted nonscalar costs at least $N/m$ and every remaining nonscalar at least $\mu N/m$ because $2w_i\le1-\mu$ for those indices. Hence there is a fixed additional loss of order $N/n$ beyond $N\lambda$. If only scalar symmetries exist on support then $S'=1$. Two or more missing dimensions still have the extra loss. These positive margins persist through $\beta=1+K/n$.

A single missing dimension in mode $i$ with trivial normalized support stabilizer gives $S=q^{n_i}(1-q^{-1})$. There are $(q^{n_i}-1)/(q-1)$ hyperplanes, each with probability $q^{-N/n_i}$. To justify replacing the single-deficiency probability by this sum, two distinct hyperplane conditions cost at least $2N/m-O(N/n^2)$ equations by intersecting product spaces. The multiplicity of the sum is at most $q^{O(n)}$. Any extra support symmetry in a single-deficiency event was bounded above with its full weight, which dominates the weight used in the replacement.

For bounded supports the probability is at most $q^{-N+O(n)}$ by choosing bases and all core entries and $\log_q S\le D-\sum n_i a_i+O(1)$. Up to $\beta=1$ the loss divided by $N$ is at least $1-\beta+\beta\sum n_i/D-O(n^{-2})$. This exceeds $\lambda$ by $\Omega(1/n)$, by comparing both endpoints using $\sum n_i/D\ge1/m$. This proves the precise expansion.

At the second center all bounded supports other than rank one still pay $\Omega(N/n)$ since $\sum n_i(a_i-1)\ge n$. Moreover $S\le s_1$ on all nonzero tensors for large $n$. Dropping the largest support dimension gives $\log_q S\le D-\sum n_i a_i/d$, which suffices when $\sum a_i$ exceeds a sufficiently large constant. For bounded sizes use the sharper preceding estimate or equality at rank one. Multiply the exceptional contribution at the second center by $s_1$ raised to the additional moment order to obtain the relative error beyond it. For the unconditional formula use the same argument at $B$ with $s_0$ since $p_0s_0^B=q^{-O(N/n^2)}$. This proves both transitions.

# Mixed powers and recovery from the tangent space

Let $S=k[x_1,\ldots,x_n]$ with $n\ge4$ over an algebraically closed field of characteristic zero. Put $N_a=\dim S_a$, zero for $a<0$. Fix
$$
 D=p_i d_i,\qquad p_i\ge3,\quad d_i\ge d\ge2\qquad (1\le i\le r).
$$
Set $a=\max d_i$. Assume
$$
 D\le c_d\left(\frac{(n-1)^d}{\max(n-1,r)}\right)^{1/(d-1)} \tag{1}
$$
where $c_d$ is from the [multilinear interval theorem](TensorInterval.md). If $3a=D$ impose also
$$
 rN_{a-b}\le N_a/4\qquad(b\in\{d_i\}).
$$
For fixed $D,d$ these conditions permit $r$ up to a positive constant times $n^d$ for all sufficiently large $n$, uniformly over degree lists by the binomial formula.

**Theorem.** The closure $X$ of the image of $(f_i)\mapsto \sum_i f_i^{p_i}$ for $f_i\in S_{d_i}$ has affine dimension $\sum_i N_{d_i}$. For a general point of $X$, every decomposition of this prescribed type is obtained from any one by permutations among terms of equal degrees and multiplication by the corresponding roots of unity.

More precisely, write $F=\sum_i f_i^{p_i}$ with general $f_i$. For each base degree $b$ in the list the nonzero $g\in S_b$ with
$$
 g^{D/b-1} S_b\subseteq T_F X
$$
are exactly the nonzero multiples of the $f_i$ of degree $b$.

## Recovering a power

By (1) every sublist of the $f_i$ has vanishing positive Koszul homology through degree $D$, both in $S$ and on the hyperplane $x_n=0$. These are simultaneous nonempty open conditions by surjectivity of restriction. The same holds after raising the entries to arbitrary positive powers. Indeed the substitution argument in [Substitution](Substitution.md) gives a free expansion over the formal variables representing $f_i$ through degree $D$. In this range tensoring a complex of free modules with nonnegative shifts preserves exactness, and powers of distinct formal variables are regular.

Put $I=(f_i^{p_i-1})$. There are no relations among these generators in degree $D$ because every pair of their degrees sums to more than $D$. Thus the differential of the parametrization has rank $\sum_i N_{d_i}$, proving the dimension formula, with image $I_D=T_F X$ at a general tuple. Also multiplication by $x_n$ on $S/I$ is injective through target degree $D$, since the two quotient Hilbert series before and after restriction differ by the factor $1-z$ there, by Euler characteristics. The condition on $g$ implies $g^{D/b-1}\in I$ by multiplying by $x_n^b$. Hence for a nonempty support $J$ one has
$$
 g^{D/b-1}=\sum_{i\in J}h_i f_i^{p_i-1},\qquad
 0\ne h_i\in S_{d_i-b}.
$$
If $J$ consists of one entry of degree $b$, the claim follows by factoring the difference of two equal powers up to scalar. We exclude every other case for general $(f_i)$.

Use the incidence defined by this equality over the open set just specified, with $g,h_i$ as auxiliary parameters. The derivative in the $f_i$ alone has rank at least
$$
 \sum_{i\in J}N_{d_i}
 -\sum_{i<j,\ i,j\in J} N_{2d_i+2d_j-D-b}.
$$
Indeed the variations give coefficients $(p_i-1)h_i\,\delta f_i$ of $f_i^{p_i-2}$, and multiplication by each nonzero $h_i$ is injective. The only relations in degree $D-b$ are Koszul, giving the subtracted upper bound for the kernel dimension. Every nonzero pair cost must involve an index of degree $D/3=a$, since otherwise both degrees are at most $D/4$. Charge that pair to one such index. Each charged index pays at most $(r-1)N_{a-b}$.

This rank strictly exceeds $N_b+\sum_{i\in J}N_{d_i-b}$. Indeed after paying its own parameter cost as well, each degree-$a$ index with $3a=D$ retains at least $3N_a/4$. If $a>b$ this exceeds $N_b$ because $b\le D/4=3a/4$ gives $N_b/N_a\le (b+1)(b+2)/((a+1)(a+2))<3/4$ for $a\ge3$. Each uncharged degree $v>b$ with $3v<D$ retains $N_v-N_{v-b}>N_b$ since the successive differences of $N_j$ strictly increase and $N_{v-b}\ge n$. All contributions are positive, and when all degrees on the support equal $b$ there are at least two terms, each retaining at least $3N_b/4$.

The tangent dimension bound now gives incidence dimension strictly below the dimension of tuple space. Taking the finitely many supports and base degrees proves the recovery claim.

## Decompositions

At any other preimage of $F$ the differential also lands in the same tangent space. Thus each nonzero alternate factor lies on one of the recovered lines of the prescribed degree. The $f_i^{p_i}$ are independent by the absence of degree-$D$ relations among $f_i^{p_i-1}$. Each line must therefore be used at least once. There are only $r$ slots, so each occurs exactly once with power coefficient one. This proves the theorem since the image of the good open contains a dense open of $X$.

For background on identifiability in common degree see [Waring identifiability for powers of forms via degenerations](https://arxiv.org/abs/2301.05276). The result here permits different base degrees within a single decomposition and recovers their lines from the first tangent space. It concerns a prescribed type and does not compare decompositions of unrelated types.


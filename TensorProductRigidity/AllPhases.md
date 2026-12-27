# Exact catalytic classification for all phases of the order-four Hadamard family

Let $a,b,c,d$ range over zero and one. For $|z|=1$ put
$$
H(z)_{ab,cd}=(-1)^{ac+bd}z^{ad}.
$$
Let $T_z$ have the corresponding coefficients divided by four on the four-party labels $(ab,ab,cd,cd)$ and zero elsewhere. This is a row and column ordering of the standard complex Hadamard family. See [Tadej and Życzkowski](https://arxiv.org/abs/quant-ph/0512154) for the classical matrices and rectangle invariants.

**Theorem.** Two equal-length products of the $T_z$ admit a local GL degeneration one way after adjoining a common nonzero four-party catalyst exactly when the phase multisets agree modulo independent sign and inversion. This includes roots of unity and arbitrary multiplicative relations. No independence hypothesis or torsion quotient is needed.

## Exact rectangle moments

Use the paired-block algebra in [the pencil theorem](Pencils.md) on each of the two designated pairs of a concise catalyst. Denote its nonzero projected blocks by $C_{xy}$, retaining their ambient block spaces. These are intrinsic up to permutations and local maps shared on each row and column. For a duplicated square invertible matrix $M$ with no zero entry, the paired images are full diagonal spans. The product blocks therefore have indices $(i,x),(j,y)$ and tensors $M_{ij}C_{xy}$. Indeed on each pair the algebra for a diagonal span tensored with a pair image is a product of copies of the original algebra by testing one diagonal copy at a time. Compress unused legs before forming blocks.

Fix a nonzero catalyst block $D$. Test ordered pairs of rows and columns, allowing repetitions. Use separate maps per test position even for repeated indices. Require all four blocks nonzero and invertible identifications of each pair of row spaces and each pair of column spaces with the corresponding spaces of $D$, shared across incident entries, taking each entry to a scalar multiple of $D$. Record the alternating rectangle quotient of the four scalars. For any integer $p$ sum the $p$th powers of the phases of these quotients over successful tests.

We show that each quotient is well defined and every such sum is strictly positive. Fix two rows. For each eligible column consider the set of pairs of row identifications for which one shared column identification works for both entries. Discard empty sets. After any one solution is chosen this set is a translate under the same subgroup of pairs of target row maps: the projection of triples of two row maps and one column map that each preserve the line of $D$ on their respective copies. Indeed composing with a stabilizing triple gives a solution and taking the difference of two solutions gives such a triple. Thus the sets coincide or are disjoint.

In a class of coincident sets choose common row maps. For each column $y$ choose one successful column map and let $r_y$ be the ratio of the two scalars. Changing just the column map multiplies both scalars equally since its change acts on the same $D$. Changing the common row maps multiplies every ratio by the same factor, since a single compensating target column transformation from the projected stabilizer works for every column in the class. Hence the test quotient $r_y/r_{y'}$ is intrinsic. Writing $\chi(r)=r/|r|$, the contribution of that class is
$$
\left|\sum_y\chi(r_y)^p\right|^2.
$$
It is nonnegative. For equal rows every successful column admits equal row maps by copying the first solution on both rows. For a class choose them equal using one such column. Then every ratio in it is one. The block $D$ itself supplies a successful column for an equal-row test. This proves strict positivity.

For a product with a duplicated matrix, the successful tests are exactly arbitrary choices of two matrix rows and columns together with successful catalyst tests. The quotient is multiplied by the matrix rectangle quotient. Thus the resulting moment is the catalyst moment times the ordinary matrix rectangle moment sum. The positive catalyst moment cancels. This argument is specific to rectangles and does not remove torsion for general weighted relations.

## Recovering the phase multiset

Ordinary rectangle moments averaged over independent uniform row and column choices multiply under Kronecker product. At exponent $2j$ the signs disappear and the remaining power of $z$ is $2j(a-a')(d-d')$. The average is
$$
(3+\cos(2j\arg z))/4 .
$$
All these numbers are positive. For two lists giving equivalent catalyzed products the corresponding products of averages agree. Let $D(j)$ be the difference of the two sums of $\cos(2j\arg z)$ over the lists. Put $\rho=3-\sqrt8$. Factoring $3+\cos t=|1+\rho e^{it}|^2/(2\rho)$ and expanding the logarithm yields
$$
0=\sum_{k\ge1}(-1)^{k+1}\rho^k D(kj)/k .
$$
Taking the supremum over positive integers $j$ gives $\rho\|D\|_\infty\le\|D\|_\infty\sum_{k\ge2}\rho^k/k$. The sum is strictly less than $\rho$, so all differences vanish. By Fourier uniqueness for finite atomic measures (or Vandermonde inversion using the equal lengths), the multisets of squared phases symmetrized by inversion agree. This recovers exactly the stated classes, including the fixed points of inversion.

Conversely replacing $b$ by $b+a$ modulo two implements $z\mapsto-z$. Replacing $a$ by $1-a$ implements inversion up to column scaling. Matched label permutations and scales on one leg of each pair implement these changes.

To exclude strict degeneration, in the infinitesimal stabilizer the off-label blocks of both pairs vanish. Each pair action preserves the paired image infinitesimally and acting on one diagonal copy gives disjoint mismatch positions. The remaining equations at each matrix entry divide by its nonzero weight to give $A_i+B_j=0$, with $A_i,B_j$ the pair actions on the common catalyst. Thus stabilizer dimensions coincide at fixed matrix size. Unused leg dimensions contribute equally as in the pencil proof. Proper boundaries have smaller orbit dimension, proving the assertion.

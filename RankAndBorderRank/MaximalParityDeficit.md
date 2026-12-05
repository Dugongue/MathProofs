# Maximal parity deficit and row-sensitive repair

Let $P_n^{\otimes k}$ be the external permanent power with its $nk$ row factors kept separate. Work over an algebraically closed field. Put $D=k(n-1)$, and assume $D\ge2$. Index the non-anchor labels by $h=1,\ldots,D$, distinguishing labels from different copies. Label grading means that the non-anchor coordinate in any row with label $h$ has weight $e_h$. Let $E=(\mathbb Z/2)^D$ be the group of label parities, and let $\beta=(1,\ldots,1)$ in either the weight lattice or the parity group.

For a homogeneous coordinate algebra $A=R/I$ in the anchor chart, define the parity deficit in degree $D$ to be the minimum of $\dim U$ over $U\le E$ for which $I_D$ is homogeneous for the quotient grading by $E/U$. It is always at most $D-1$: all degree-$D$ monomials have the same total parity, so they already have the same image modulo the even-weight subspace of $E$.

## An apolar scheme of maximal deficit

**Theorem.** There is a punctual, standard-graded Gorenstein apolar scheme of length $2^D+D-1$ for $P_n^{\otimes k}$ whose degree-$D$ parity deficit is exactly $D-1$. The scheme remains of maximal deficit under any change of unit anchor covectors that retains the non-anchor covectors. No proper subscheme is apolar. If $n\ge3$, its top evaluator has a nonzero coefficient in every degree-$D$ label weight.

**Proof.** Let

$$
B=K[z_1,\ldots,z_D]/(z_1^2,\ldots,z_D^2),\qquad y=z_1\cdots z_D .
$$

Take the fiber product of $B$ and $K[w]/(w^{D+1})$ over their common residue field and impose $w^D=y$. Call the resulting algebra $A$. The positive-degree parts of the two factors multiply to zero. The relation identifies two socle lines and removes exactly one dimension. The basis consisting of the Boolean monomials, together with $w,\ldots,w^{D-1}$, has size $2^D+D-1$. Taking the coefficient of the shared socle $y$ gives a nondegenerate multiplication pairing: the pairing on the Boolean part is its standard top-coefficient pairing, and the additional chain powers pair by an invertible antidiagonal matrix. In particular $A$ is standard graded and Gorenstein.

In each copy reserve its last row. For $n\ge3$ call all labels active. For $n=2$ call the first $k-1=D-1$ labels active, one per copy. In all slots use anchor coordinate $1$, and for label $h$ use the coordinate $z_h$, except that on its reserved row use $z_h+w$ if $h$ is active. These coordinates generate $A$. Take the top-coefficient functional $\lambda$. A genuine row word cannot use $w$ more than once per copy with active labels. This gives at most $k<D$ factors if $n\ge3$, and at most $D-1$ if $n=2$. A product involving any $z_h$ and any $w$ vanishes. The Boolean part therefore gives the entire evaluation on genuine row words, which is exactly $P_n^{\otimes k}$.

For every weight $v$ of degree $D$ supported on active labels, take a degree-$D$ monomial using only the reserved coordinates with those multiplicities. Its chain part is $w^D=y$. Its Boolean part vanishes unless $v=\beta$. For $\beta$ itself there is an unreserved genuine permutation word evaluating to $y$, irrespective of the coefficient of the reserved monomial. Thus each parity of a feasible active weight, and also $\beta$, has some monomial with value $y$. If two such monomials had distinct images in $E/U$, their difference in $I_D$ would imply both lay individually in $I_D$, a contradiction. Consequently $U$ contains the span of all such parity differences.

With every label active, the feasible parities are exactly the vectors whose total equals $D\bmod2$. Indeed, realize a parity by its zero-one entries and add the even slack to one coordinate. The differences span the entire even-weight subspace. With $n=2$, the feasible active parities form an affine subspace of dimension $D-2$ with final coordinate zero, and adjoining $\beta$ raises its affine dimension to $D-1$. This proves maximal deficit.

All evaluating functionals must give $y$ the value one, since it is a genuine permutation word value. The maximal ideal has $(D+1)$-st power zero. Changing a unit anchor covector normalized to take value one at $e_1$ divides row coordinates by a unit congruent to one modulo the maximal ideal. Thus every degree-$D$ product is unchanged. Finally every nonzero ideal of the local Gorenstein algebra meets $Ky$, so any proper scheme quotient loses the required visible coefficient. $\square$

For $n\ge3$, the conclusion remains linear in $k$ after any simultaneous invertible change of non-anchor basis within each copy that is compatible with keeping the target in the permanent weight. The chain coefficients after such changes form a nonzero vector in every block, hence at least $k$ labels have a nonzero chain coefficient. On every weight supported on that set of labels, subtract the unreserved monomial from the reserved monomial with the same multiplicities. Their Boolean terms cancel, and the surviving chain product is a nonzero multiple of $y$. The resulting parities already give an affine space of dimension at least $k-1$. Admissible changes here include arbitrary simultaneous non-anchor basis changes in characteristic two, where the permanent tensor is alternating.

## An exponential lower bound for all label-only tag algebras

Consider the all-active construction with $n\ge3$. Let $T$ be any finite commutative tag algebra, with tag $b_h\in T$ for every label and a scalar functional $\tau:T\to K$. A label-only repair multiplies the degree-$D$ weight-$v$ moment of the same evaluator by $\tau(\prod_h b_h^{v_h})$. To preserve the permanent evaluations and make the new functional supported on the permanent weight, it must have

$$
\tau\left(\prod_h b_h^{v_h}\right)=
\begin{cases}
1&v=\beta,\\
0&v\ne\beta
\end{cases}
\qquad\text{for every }v\in\mathbb N^D\text{ of total degree }D,
$$

since every such weight occurs. Form the matrix with rows and columns indexed by $r=\lfloor D/2\rfloor$-subsets $S,U\subseteq[D]$, and pair $\prod_{h\in S} b_h$ against $\prod_{h\notin U} b_h$ via $\tau$. This matrix is the identity: the paired degree is $D$, and its weight is $\beta$ precisely when $S=U$. Thus

$$
\dim_K T\ \ge\ \binom{D}{\lfloor D/2\rfloor}.
$$

The lower bound applies to multiplicative tags taken from any finite commutative algebra, with one tag per label. In particular, for binary linear tags the all-active example requires at least $D-1$ bits, since the parity deviations fill the even-weight subspace.

## A small repair outside that class

For the same construction with $n\ge3$, attach the single tag $t$ to every **non-anchor coordinate of a reserved row** and tag all other coordinates by $1$. Use $T=K[t]/(t^D)$ and $\tau(t^i)=1$ for $0\le i<D$. The tag preserves actual row words since their reserved degree is at most $k<D$. For $n=2$, tag just the reserved rows of the $D-1$ active copies. A nonzero chain contribution in degree $D$ always uses $D$ tagged factors, and the tag kills it. All other nonzero moments come from the Boolean algebra and have weight $\beta$. The output is therefore invariant.

For $n\ge3$ its label coefficient tensor is the all-ones product tensor minus the product tensor supported at the all-reserved assignment. Both factors in this difference are independent on every nonempty proper label subset. The associative pairing in degree $S$ against its complementary label degree has rank two whenever $S$ is nonempty and proper. At the two ends it has rank one. Since the functional has just weight $\beta$, multidegrees with a repeated label pair with zero. Hence the exact length of this tagged evaluator's radical quotient is $2^{D+1}-2$. If the reserved coordinates are changed directly from $z_h+w$ to $z_h$, the invariant Boolean scheme has length $2^D$ and still evaluates every genuine row word as before.

## A general row-sensitive criterion

For a degree-$D$ evaluator, let $G$ be its visible permanent monomials, and $B_{\mathrm{off}}$ be all degree-$D$ monomials of a nonpermanent label weight that it evaluates nonzero. Suppose a finite commutative monoid $H$ can tag individual row-coordinate variables so that the multiplicative tag images of $G$ and $B_{\mathrm{off}}$ are disjoint. Use the monoid algebra $K[H]$ and a scalar functional on it equal to one on the first tag set and zero on the second. The resulting evaluator preserves the tensor and is supported at the permanent weight. Its invariant radical quotient has length at most $|H|\dim A$, because its evaluation factors through $A\otimes K[H]$. Thus row-sensitive separation by a subexponential monoid is sufficient whether or not any parity grading is available.

For example, count the non-anchor factors in each of $s$ prescribed pools of rows, using the tag group $(\mathbb Z/(D+1))^s$. At degree $D$ these counts do not wrap. If every supported nonpermanent moment has a pool count outside the corresponding set of genuine permutation counts, the tag sets are disjoint. This gives overhead at most $(D+1)^s$, subexponential for $s=o(k/\log k)$ at fixed $n$.

## Exact checker

~~~python
from itertools import combinations, product
from math import comb


def compositions(total, size):
    if size == 1:
        yield (total,)
        return
    for first in range(total + 1):
        for rest in compositions(total - first, size - 1):
            yield (first, *rest)


def rank_mod(matrix, modulus):
    matrix = [[entry % modulus for entry in row] for row in matrix]
    pivots = 0
    for column in range(len(matrix[0])):
        for index in range(pivots, len(matrix)):
            if matrix[index][column]:
                break
        else:
            continue
        matrix[pivots], matrix[index] = matrix[index], matrix[pivots]
        inverse = pow(matrix[pivots][column], -1, modulus)
        for index in range(pivots + 1, len(matrix)):
            multiplier = matrix[index][column] * inverse
            matrix[index] = [
                (entry - multiplier * pivot_entry) % modulus
                for entry, pivot_entry in zip(matrix[index], matrix[pivots])
            ]
        pivots += 1
        if pivots == len(matrix):
            break
    return pivots


def check_visible(n, k, modulus):
    degree = k * (n - 1)
    all_labels = {(block, label) for block in range(k) for label in range(1, n)}
    for word in product(range(n), repeat=n * k):
        factors = [
            (block, row, word[n * block + row])
            for block in range(k)
            for row in range(n)
            if word[n * block + row]
        ]
        boolean = len(factors) == degree and {
            (block, label) for block, _, label in factors
        } == all_labels
        chain = len(factors) == degree and all(
            row == n - 1 and (n > 2 or block < k - 1)
            for block, row, _ in factors
        )
        permanent = all(
            set(word[n * block:n * (block + 1)]) == set(range(n))
            for block in range(k)
        )
        assert (boolean + chain) % modulus == permanent


def check_support(n, k, modulus):
    degree = k * (n - 1)
    active = degree if n > 2 else degree - 1
    beta = (1,) * degree
    support = {beta}
    for weight in compositions(degree, active):
        weight += (0,) * (degree - active)
        if (1 + (weight == beta)) % modulus:
            support.add(weight)
    differences = [[(count - 1) % 2 for count in weight] for weight in support]
    assert rank_mod(differences, 2) == degree - 1
    if n > 2:
        assert len(support) == comb(2 * degree - 1, degree - 1)


def check_tagged_radical(n, k, modulus):
    degree = k * (n - 1)
    labels = range(degree)
    length = 0
    for size in range(degree + 1):
        for subset in combinations(labels, size):
            cut_matrix = [
                [1 - (all(left) and all(right))
                 for right in product(range(2), repeat=degree-size)]
                for left in product(range(2), repeat=len(subset))
            ]
            length += rank_mod(cut_matrix, modulus)
    assert length == 2 ** (degree + 1) - 2


for characteristic in (2, 3, 101):
    for rows, copies in ((2, 2), (2, 4), (3, 1), (3, 2), (4, 1), (4, 2)):
        check_visible(rows, copies, characteristic)
        check_support(rows, copies, characteristic)
        if rows > 2:
            check_tagged_radical(rows, copies, characteristic)
        print(f"PASS n={rows}, k={copies}, characteristic={characteristic}")
~~~

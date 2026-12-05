# Nonlinear filters for parity repair

Let $D=k(n-1)$, let $\beta=(1,\ldots,1)$ be the permanent label weight, and let $E=(\mathbb F_2)^D$. The notation $\bar\alpha$ means reduction of a label weight modulo two. Suppose that a finite coordinate algebra $A$ has an evaluating functional concentrated in degree $D$ that represents $P_n^{\otimes k}$ with its $nk$ separate row slots. Let $\Delta$ be the set of discrepancies $\bar\alpha-\bar\beta$ of its supported nonpermanent weights. Every such discrepancy belongs to the even subspace $W\subseteq E$, since $|\alpha|=D$. No discrepancy is zero because a degree-$D$ weight with all coordinates odd has all coordinates one.

## Translation rank determines the cost of involutory tags

**Theorem.** For any function $f:W\to K$ with $f(0)=1$ and $f(\Delta)=0$, there is a torus-invariant apolar scheme of length at most

$$
\operatorname{rank}\bigl(f(u+v)\bigr)_{u,v\in W}\cdot\dim_K A.
$$

The minimum possible dimension of an auxiliary algebra using commuting involutory tags is the minimum of these translation ranks over such $f$.

**Proof.** On the group algebra $K[W]$ let $\mu([w])=f(w)$, and quotient by the radical of the pairing $(x,y)\mapsto\mu(xy)$. The quotient $B$ is a commutative algebra with functional $\mu$ and dimension equal to the displayed rank. Choose a linear retraction $L:E\to W$. Give label $i$ the tag $b_i=[L(e_i)]$ in $B$, and apply the auxiliary functional $\theta(x)=\mu([L(\bar\beta)]x)$ to products of these tags. At degree $D$,

$$
\theta\left(\prod_i b_i^{\alpha_i}\right)=f(\bar\alpha-\bar\beta).
$$

The functional on $A\otimes_K B$, with coordinate values tagged in the second factor, realizes precisely the desired permanent weight in the affine polynomial ring. Its associative radical quotient has dimension no greater than $\dim_K A\cdot\dim_K B$, and its ideal is invariant under the label torus because the functional has a single weight. The quotient is punctual since it kills all degrees above $D$.

Conversely, if $b_i^2=1$, the $b_i$ define an algebra homomorphism from $K[E]$. After translating by $[\bar\beta]$ and restricting to $K[W]$, the auxiliary functional yields a selector $f$. Its translation matrix factors through the auxiliary algebra, so its rank cannot exceed that dimension. $\square$

For instance, if a multilinear polynomial $f$ in the discrepancy bits separates zero from $\Delta$ and has degree at most $s$, the translation rank is bounded by $\sum_{j\le s}\binom Dj$. Indeed translation substitutes $x_i+v_i$ in characteristic two and $x_i+v_i-2x_iv_i$ in other characteristics. Thus every translate is a polynomial of degree at most $s$ on the binary cube. Restricting to $W$ only decreases the dimension of their span. In particular $s=o(D)$ gives subexponential overhead.

## An exact polynomial versus exponential separation

Assume that the field has characteristic two and that $D\ge4$ is even. Consider

$$
\Delta=\{v\in W:|v|\equiv2\bmod4\},
\qquad Q(v)=\sum_{i<j}v_iv_j.
$$

For a binary vector of even weight, $Q(v)=1$ exactly when its weight is two modulo four. Thus $f=1+Q$ is a selector. Its translation matrix has rank exactly $D$. To see this, the polar form of $Q$ restricted to $W$ is the dot product. Its radical in $W$ is the line spanned by the all-ones vector, so the polar form has rank $D-2$. The translates span $f$, the $D-2$ independent polar linear forms, and the constant one. Indeed, $f(x+v)+f(x)=Q(v)+B(x,v)$, where $B$ is the polar form, and adding these differences for $v,w,v+w$ gives $B(v,w)$. Some such value is one, because the polar form is nonzero. The function $f$ is independent of the affine linear forms because it has nonzero polar form.

Any binary linear tag separating zero from $\Delta$ needs at least $D/2-1$ bits. For its kernel $H$, every vector of $H\cap W$ has weight divisible by four. For $u,v$ in that intersection, their supports meet in an even number of positions because $|u+v|=|u|+|v|-2|\operatorname{supp}u\cap\operatorname{supp}v|$. Thus $H\cap W$ is self-orthogonal in $E$, and its dimension is at most $D/2$. A map with $b$ bits has $\dim(H\cap W)\ge D-b-1$, which gives the claim. A group-algebra repair of this linear kind has dimension at least $2^{D/2-1}$.

For the scheme in the next section, the nonlinear cost $D$ is optimal even if arbitrary commuting auxiliary elements are allowed. Let $\theta$ be any auxiliary functional assigning one to weight $\beta$ and zero to each other supported weight of degree $D$. With auxiliary coordinate tags $b_i$, the matrix

$$
\left(\theta\left(b_i\prod_{j\ne\ell} b_j\right)\right)_{i,\ell=1}^D
$$

is the identity. Its off-diagonal weights have discrepancy of Hamming weight two. Since this matrix factors through the auxiliary algebra, that algebra has dimension at least $D$.

## Realization by near-Boolean apolar schemes

The discrepancy set above occurs exactly for an actual standard-graded punctual apolar scheme of length at most $2^D+D(D-1)$. First use the pairing $\mu_Q([w])=Q(w)$ on $K[W]$, and let $G$ be its radical quotient. The translation calculation also gives $\dim G=D$, because it applies to $Q$ in place of $f$. In

$$
K[z]/(z^{D+1})\otimes_K G
$$

take the graded subalgebra generated by $u_i=z[L(e_i)]$, and use the homogeneous functional that reads the coefficient of $z^D$ and applies $g\mapsto\mu_Q([L(\bar\beta)]g)$. Its degree-$D$ monomials have values $Q(\bar\alpha-\bar\beta)$. Pass to its associative radical quotient $B_0$. This quotient is a standard-graded local algebra with a one-dimensional socle in degree $D$. Its intermediate graded pieces have dimension at most $D$, so $\dim B_0\le 2+D(D-1)$.

Take the fiber product of $B_0$ and the Boolean square-zero algebra $A_0=K[x_1,\ldots,x_D]/(x_i^2)$ over the common residue, then identify their socle generators normalized to evaluate to one. The two positive-degree factors have zero mixed products. The resulting algebra $A$ has dimension $2^D+\dim B_0-2$. Its functional reads the coefficient of the common top socle generator.

Use $x_i$ for label $i$ in all rows of its copy except the reserved last row, where the coordinate is $x_i+u_i$. These coordinates generate $A$. On a visible word the Boolean factor gives the coefficient of the permanent. The other factor is zero unless the word uses only reserved non-anchor positions and has degree $D$. If $n\ge3$, then those positions have cardinality $k<D$. If $n=2$, there are $k=D$ such positions and the only option of degree $D$ uses every label once, where $Q(0)=0$. Thus the whole evaluation represents $P_n^{\otimes k}$.

In degree $D$, the Boolean factor contributes only at $\beta$. On the reserved positions, by using powers one can realize every nonnegative $\alpha$ summing to $D$. Every $v\in W$ is a feasible discrepancy: take the zero-or-one vector with parity $\bar\beta+v$ and add $|v|$ to any one entry. Therefore the supported nonpermanent discrepancies are exactly $\Delta$. The degree-$D$ piece is one-dimensional and the permanent coefficient forces its functional. Changes of anchor covectors with value one at the anchor divide each coordinate by a unit congruent to one modulo the maximal ideal. The $(D+1)$-st power of that ideal is zero, so no degree-$D$ evaluation changes. The separation therefore holds throughout those charts.

## A characteristic-zero separation

Let $K$ have characteristic zero and $D$ be sufficiently large. Choose an odd prime $p$ with $D/16<p<D/8$ by Bertrand's postulate, and take an active set $J\subseteq[D]$ of size $M=4p$. Define

$$
\Delta_J=\{v\in W:|v_J|=2p\}.
$$

There is a punctual apolar scheme of length at most $2^D+2+(D-1)2^M$ whose supported nonpermanent discrepancies are exactly $\Delta_J$. It admits a scalar tag repair of dimension at most $M$, whereas binary linear tagging needs $\Omega(D)$ bits.

For the repair use the function

$$
f(v)=1-\frac{|v_J|}{2p}=\frac{1}{M}\sum_{i\in J}(-1)^{v_i}.
$$

Its value at zero is one and it vanishes on $\Delta_J$. The translation matrix is a sum of $M$ rank-one matrices, one for each character $v\mapsto(-1)^{v_i}$. The translation-rank theorem therefore gives the claimed repair cost.

For the linear bound, suppose that $L:E\to(\mathbb F_2)^b$ separates zero from $\Delta_J$ and restrict it to vectors supported on $J$. Partition the $(2p-1)$-subsets of $J$ by the value of $L$ on their indicators. Two distinct sets $S,T$ in the same fiber have $|S\cap T|\ne p-1$, since otherwise their symmetric difference would belong to $\Delta_J$ and to the kernel. Consequently their intersection is never $-1$ modulo $p$. Over $\mathbb F_p$, use the polynomial

$$
F_S(X)=\prod_{a\in\mathbb F_p\setminus\{-1\}}
\left(\sum_{i\in S}X_i-a\right)
$$

for each $S$ in the fiber. The evaluation matrix on the indicator vectors of the fiber is diagonal and has nonzero diagonal, because $|S|=2p-1$. The polynomials can be reduced to multilinear degree at most $p-1$ on the cube, so the fiber size is at most $\sum_{j=0}^{p-1}\binom Mj$. This gives

$$
b\ \ge\ \log_2\binom{M}{2p-1}-\log_2\sum_{j=0}^{p-1}\binom Mj
\ \ge\ (1-H_2(1/4))M-O(\log M),
$$

where $H_2$ is binary entropy. The same estimate holds if the map is defined on $W$, by using the differences from a fixed $(2p-1)$-subset when assigning the indicators to fibers. The argument specializes the Frankl–Wilson polynomial method to this shell. [Frankl–Wilson intersection theorem](https://doi.org/10.1007/BF02579457)

For the scheme, repeat the connected-sum construction above with the group algebra $G=K[(\mathbb F_2)^J]$. Write $\pi:E\to(\mathbb F_2)^J$ for coordinate projection and put $u_i=z[\pi(e_i)]$ in $K[z]/(z^{D+1})\otimes_K G$. On the generated subalgebra, read the coefficient of $z^D$ and give the group basis element $[x]$ the value $\mathbf1_{\{|x+\pi(\bar\beta)|=2p\}}$. The degree-$D$ moments are exactly the indicator of $\Delta_J$, and $\dim G=2^M$ bounds each intermediate graded piece. All $u_i$ still appear only in the reserved rows, and the indicator vanishes at zero discrepancy. The previous visible-word proof applies for $n\ge3$ and for $n=2$. Every even discrepancy occurs on a degree-$D$ monomial using only reserved coordinates. The same socle and chart argument applies, and the length differs from $2^D$ by $o(2^D)$.

## A universal obstruction for scalar tag filters

For comparison, let $n\ge3$ and attach just the chain $K[w]/(w^{D+1})$ to $A_0$, identifying $w^D$ with its top socle generator. Use $x_i+w$ in the reserved rows and $x_i$ in the other rows. This is an apolar scheme of length $2^D+D-1$, since visible words use at most $k<D$ chain factors. Every nonpermanent degree-$D$ weight is supported by a monomial in the reserved coordinates, whose chain contribution is $w^D$. At $\beta$ use a visible word, which evaluates to one.

If a scalar tag selector is required to retain $\beta$ and kill every other supported degree-$D$ weight of this scheme, index rows and columns by subsets $S,U\subseteq[D]$ of size $\lfloor D/2\rfloor$. Pair the product of tags in $S$ with the product of tags outside $U$. The resulting weight is $\beta+\mathbf1_S-\mathbf1_U$. All off-diagonal weights are supported and must be killed. The diagonal is one, giving an identity of size $\binom{D}{\lfloor D/2\rfloor}$. Even arbitrary commutative tag algebras require at least that dimension for this operation.

Both examples permit shorter direct replacements by the Boolean scheme. The lower bound concerns retaining one weight by a multiplicative scalar tag on the supplied evaluation data. It leaves unrestricted replacement open.

## Exact checker

~~~python
"""Exact checks for the quadratic and middle-weight tag constructions."""

from itertools import combinations, product
from math import prod


def quadratic(value):
    weight = value.bit_count()
    return (weight * (weight - 1) // 2) % 2


def binary_rank(rows):
    pivots = {}
    for row in rows:
        while row:
            lead = row.bit_length() - 1
            if lead not in pivots:
                pivots[lead] = row
                break
            row ^= pivots[lead]
    return len(pivots)


def check_translation(degree):
    even = [v for v in range(1 << degree) if v.bit_count() % 2 == 0]
    for value in even:
        assert quadratic(value) == int(value.bit_count() % 4 == 2)
    for constant in (0, 1):
        rows = [
            sum((constant ^ quadratic(u ^ v)) << i for i, v in enumerate(even))
            for u in even
        ]
        assert binary_rank(rows) == degree
    for i, j in product(range(degree), repeat=2):
        discrepancy = (1 << i) ^ (1 << j)
        assert 1 ^ quadratic(discrepancy) == int(i == j)


def complement_weight_discrepancy(weight):
    return sum((1 - multiplicity % 2) << i
               for i, multiplicity in enumerate(weight))


def check_middle_weight(prime):
    active = 4 * prime
    for mask in range(1 << active):
        sign_sum = sum((-1) ** ((mask >> i) & 1) for i in range(active))
        assert sign_sum == active - 2 * mask.bit_count()
        assert (sign_sum == 0) == (mask.bit_count() == 2 * prime)

    # This table is the residue-dependent polynomial evaluation.
    evaluations = [
        prod((intersection - residue) % prime for residue in range(prime - 1))
        % prime
        for intersection in range(2 * prime)
    ]
    subsets = [
        sum(1 << i for i in subset)
        for subset in combinations(range(active), 2 * prime - 1)
    ]
    for left, right in product(subsets, repeat=2):
        intersection = (left & right).bit_count()
        assert bool(evaluations[intersection]) == (
            left == right or (left ^ right).bit_count() == 2 * prime
        )


def verify_visible_words(n, k, hidden_moment, addition):
    degree = k * (n - 1)
    for word in product(range(n), repeat=n * k):
        weight = [0] * degree
        only_reserved = True
        expected = True
        for block in range(k):
            portion = word[n * block:n * (block + 1)]
            expected &= len(set(portion)) == n
            for row, label in enumerate(portion):
                if label != 0:
                    weight[block * (n - 1) + label - 1] += 1
                    only_reserved &= row == n - 1
        boolean_value = int(all(x == 1 for x in weight))
        ghost_value = (hidden_moment(complement_weight_discrepancy(weight))
                       if only_reserved and sum(weight) == degree else 0)
        assert addition(boolean_value, ghost_value) == int(expected)


def main():
    for degree in range(4, 12, 2):
        check_translation(degree)
        print(f"Degree {degree}: both quadratic translation ranks are {degree}.")
    for n, k in [(2, 4), (2, 6), (3, 2), (4, 2), (5, 1)]:
        verify_visible_words(n, k, quadratic, lambda a, b: a ^ b)
        verify_visible_words(
            n, k, lambda value: int((value & 0b1111).bit_count() == 2),
            lambda a, b: a + b,
        )
        print(f"Both ghost constructions preserve all visible words for n={n}, k={k}.")
    check_middle_weight(3)
    print("Middle weight: character filter and all modular evaluations pass for p=3.")


if __name__ == "__main__":
    main()
~~~

# A fixed cubic pencil with undecidable determinantal complexity

We give a field-preserving transfer from systems of quadrics to minima of matrix and branching program sizes. The transfer is unconditional. The number-field applications use the Diophantine theorem claimed by [Burungale and Bhargava, version 2](https://arxiv.org/abs/2612.08971v2) as an external input, without an independent verification of that preprint.

## A formula over each field

Let $q_1,\dots,q_l$ be homogeneous quadrics on an $n$-dimensional vector space $X$ over a field $K$, with $n,l\ge1$. Define
$$
           c_K=\min\{\operatorname{codim}_X V:
                  V\subseteq X\text{ linear},\ q_i|_V=0\ \forall i\},
$$
where vanishing is polynomial identity. Repeat each equation $n$ times and append zero equations if needed to make a list of length $m\ge3$, writing $q_{i(j)}$ for the resulting equations, including zero if applicable. Introduce five new independent variables per occurrence and put
$$
         F=\sum_{j=1}^m s_j(q_{i(j)}(x)+u_{j1}v_{j1}+u_{j2}v_{j2}).
$$
Using the conventions of [the determinant and branching program theorem](Determinants.md), we have
$$
      \mathrm{dc}_K(F)-1=b_K(F)=b_{3,K}(F)=3m+c_K .
$$
Also $(\mathrm{sdc}_K(F)-1)/2=3m+c_K$ in characteristic different from two. The same formula for $b_3$ holds in its closure over an algebraically closed field.

**Proof.** The singular set has codimension at least $2m$. For fixed $x$, each index with $s_j=0$ imposes also one nontrivial equation on the four private variables, and if $s_j\ne0$ all four must vanish. Thus the dimension of the fibre is at most $3m$. This argument is geometric, including when the representation is over a smaller field.

Let $L$ be a singular linear space defined over $K$, and $V$ its projection onto $X$. Call a position active if $s_j$ is not identically zero on $L$, and let $a$ count these positions. The projection onto $X$ and all $s$ coordinates has dimension at most $\dim V+a$. In its kernel each private projection has dimension zero at active positions, and at most two at the others by polarizing the split form. As in [the clause proof](Determinants.md), equality two implies that the private projection of the entire space at that position is totally isotropic, forcing $q_{i(j)}|_V=0$. With $b$ the number of inactive positions falling short of dimension two, we get
$$
                      \dim L\le\dim V+2m-a-b .
$$
If some $q_i$ fails on $V$, all its $n$ copies contribute to $a+b$. Otherwise $\dim V\le n-c_K$. Either way $L$ has codimension at least $3m+c_K$.

Conversely a minimizing $V$ gives $c_K$ linear equations, and every $q_i$ is a sum of products of these equations with linear forms by choosing adapted coordinates. Place the $s_j$ on the left, the $u_{jt}$ and the $c_K$ equations on the right. This gives a three-layer program with the asserted size. The determinant lower bounds, upper constructions and closed incidence argument in [the clause proof](Determinants.md) apply without change. When using congruence in the symmetric lower bound one may retain an arbitrary constant invertible symmetric block over $K$ and use its inverse as the perfect pairing. For the ordinary lower bound the row and column operations are over $K$, so the singular space itself is defined over $K$. This proves the formulas.

## Arithmetic consequences

Assume the stated number-field input. For every number field $K$ there exist fixed homogeneous cubics $F_0,F_1$ over $K$ and a fixed integer $B$ such that
$$
            \{t\in\mathbb N: \mathrm{dc}_K(F_0+t F_1)\le B\}
$$
is computably enumerable complete under many-one reductions. The same pencil works for symmetric determinantal complexity at $2B-1$ and for both branching program sizes at $B-1$. Over the rationals the construction can be arranged so **all the upper bounds hold over every completion for every integer input**. One may choose integral coefficients over the rationals. Even distinguishing the two sides of a fixed relative gap is then undecidable, since the next size after $B$ is at least $B+1$.

Here is the transfer in detail. Choose a fixed computably enumerable complete set of natural numbers. By the assumed theorem its members are recognized by existence of $K$-points in a fixed affine polynomial system with input $t$ entering only as $v=t$ for an extra variable $v$. Homogenize in a projective space. To exclude spurious points at infinity, apply [Poonen, Theorem 1.3](https://arxiv.org/abs/0712.1782) to the standard affine open of that projective space. It supplies a fixed projective variety whose map has precisely that open's $K$-points as its image on $K$-points. Use the graph of the map in the product of two projective spaces and impose the homogenized equations on the original factor. The resulting projective witness has a $K$-point precisely for the original inputs. In a Segre embedding, equations of unequal bidegrees can be balanced by all monomial multiples of the missing degrees, and equal bidegree equations become homogeneous equations in Segre coordinates. Include the rank-one minors for the product. This keeps dependence on $t$ affine.

For $K=\mathbb Q$ first add a disjoint alternative in its own projective block by imposing all mixed products between blocks equal to zero. On the alternative impose
$$
                 (a^2-13b^2)(a^2-17b^2)(a^2-221b^2)=0 .
$$
There is no rational point, but there is a point over every completion. Away from $2,13,17$, one of the two units or their product is a square by the two unit square classes at odd primes. At $13$ use $17\equiv4$, at $17$ use $13\equiv8^2$, at $2$ use $17\equiv1\bmod8$, and at infinity both are positive. All equations in either block are of positive degree and vanish on its zero vector.

Finally pad the degrees of all equations to one fixed even $2d$ by taking all monomial multiples. Pass to the degree-$d$ Veronese coordinates. Every equation becomes a quadric, and the Veronese image itself is cut out by quadrics equating products with the same total multi-index. Indeed monomials of equal multi-index in these coordinates are related by exchanging individual factors between groups of size $d$. This generates the kernel of the monomial substitution by grouping terms with equal image. A point of the image over $K$ recovers a $K$-point on the original space by the Veronese isomorphism onto its image. Denominators can be cleared in each equation. These are fixed quadrics with affine parameter dependence.

For this list $c_K\le n-1$ is precisely existence of a projective point. Apply the formula at $B=3m+n$. Enumeration of candidate matrices or programs and exact coefficient comparison over a fixed number field gives the upper computability bound. This argument uses no undecidability assumption over an algebraically closed field.

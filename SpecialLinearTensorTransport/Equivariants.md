# Recovering hidden labels in rigid cubes by cubic minors

Fix any finite field $k=\mathbb F_q$. This is a written reduction of determinant comparison to ordinary three-tensor isomorphism on a class of raw high-rank cubes. The class has a probability guarantee for an explicit random model. The comparison convention is $T'(fx,gy,hz)=T(x,y,z)$ on three $n$-dimensional spaces $X,Y,Z$.

## 1. The model and result

Choose independently and uniformly $2n$ covectors $u_a\in X^*$ and $2n$ covectors $v_a\in Y^*$, with replacement. Choose any basis $z_i$ of $Z^*$. Set
$$
 T(x,y,z)=\sum_{i=1}^n z_i(z)
  \big(u_{2i-1}(x)v_{2i-1}(y)+u_{2i}(x)v_{2i}(y)\big).
 \tag{1}
$$
Arbitrary basis changes on all sides are allowed. Neither the basis nor the summands are part of the input.

**Theorem.** With probability $1-q^{-\Omega_q(\sqrt n)}$ over the source, the following conclusions hold simultaneously.

1. For every target, a deterministic polynomial-time reduction with at most $1+n^2$ **nonadaptive ordinary TI queries** decides feasibility, counts comparisons and gives witnesses and counts for every attainable determinant triple. In particular it decides the all-one test in [Chen, Grochow, Qiao, Tang and Zhang, Question 1.9](https://arxiv.org/html/2306.03135v2#S1.SS5).
2. Over the algebraic closure the only automorphisms are the two-dimensional scalar torus. The only infinitesimal symmetries are the scalar ones as well. All pair adjoints are scalar.
3. The cube is concise. Its analytic rank is $\Omega_q(n)$, and its ordinary matrix-space complement on the first two modes has analytic rank $n-\log_q(2-q^{-n})$.

The procedure checks all conditions it needs. On arbitrary pairs it may decline, but never gives a wrong answer. In particular this applies to a family of **geometrically rigid** inputs where observing the infinitesimal group alone yields no useful directions. The distribution (1) is structured. No assertion is made about uniform random entries of a cube. Section 5 also gives a deterministic sufficient test beyond the model.

The main point is recovering the hidden coordinate lines by a linear equivariant calculation, without marker blocks or a supplied low-rank list. Each line is then matched in one round of queries. The second point of the theorem uses a separate rigidity estimate for unordered configurations of random planes.

## 2. A separation lemma for exterior powers

For a three-element subset $S\subseteq [2n]$ use increasing order in the wedges. We claim that with probability $1-q^{-\Omega_q(\sqrt n)}$ all vectors
$$
            \left(\bigwedge_{a\in S}u_a\right)
                  \otimes
            \left(\bigwedge_{a\in S}v_a\right)
 \tag{2}
$$
are linearly independent in $\bigwedge^3 X^*\otimes\bigwedge^3 Y^*$.

Fix one $S$ and a six-element set $H$ containing it. We will find three linear functionals on $X^*$ and three on $Y^*$ whose exterior product pairings kill every vector (2) except the one indexed by $S$. Split the indices outside $H$ into two sets $A,B$ of size $n-3$ each. Put $s=\lfloor\sqrt n\rfloor$ and take $b=\lfloor(n-3)/s\rfloor$ mutually disjoint sets $A_j$ of size $s$ in $A$, and likewise $B_j$ in $B$.

Expose only $u_A,u_H,v_B,v_H$, meaning the vectors at those indices. For every $j$ require that
$$
      u_{A\setminus A_j},u_H
       \quad\text{and}\quad
      v_{B\setminus B_j},v_H
$$
are two independent lists, each of length $n+3-s$. The probability of any failure is $O_q(b q^{3-s})$ by exposing vectors in each list successively and summing the probabilities of lying in the preceding span. Condition on good values of the exposed vectors.

For trial $j$ quotient $X^*$ by $u_{A\setminus A_j}$, leaving dimension $s+3$. The six images of $u_H$ are independent. Choose them as the first six basis vectors. Seek a map from this quotient to $k^3$ sending $u_S$ in order to the standard basis and the other three $u_H$ to zero, and killing $u_{B_j}$. The latter $s$ vectors are fresh independent uniform vectors in the quotient. The matrix of their last $s-3$ coordinates has full row rank with probability at least
$$
                 c_q=\prod_{i\ge1}(1-q^{-i})>0.
$$
Given this rank, the three rows of prescribed contributions from the first six coordinates are independent uniform vectors in $k^s$. Each must lie in a fixed subspace of dimension $s-3$ in order for the remaining coefficients of the desired map to exist. The probability of all three conditions is $q^{-9}$. Thus the map exists with probability at least $c_q q^{-9}$.

In the same trial independently interchange sides, quotienting by $v_{B\setminus B_j}$ and killing $v_{A_j}$, with the same requirements on $H$. Both maps therefore exist with probability at least $c_q^2 q^{-18}$. Conditional on the initial exposure these trial events are independent since their remaining index sets on each side are disjoint. With probability at least $1-(1-c_q^2 q^{-18})^b$ some trial succeeds.

Every index outside $H$ is killed on at least one side in a successful trial. The three in $H\setminus S$ are killed on both sides, and both determinants on $S$ are one. This gives the desired separating functional. A union bound over the $\binom{2n}{3}$ choices of $S$ proves the claim. The trials are for the proof only and are not performed by the recovery algorithm.

## 3. The cubic equivariant and recovery

View $T(-,-,z)$ as a matrix of linear forms and compute the subspace $I\subseteq S^3 Z^*$ spanned by all its three-row, three-column minors as **formal** cubics. By the minor expansion this is independent of the two matrix bases and is carried contragrediently by a label comparison. The use of formal coefficients also applies over fields of size two and three.

Write $\iota(a)=\lceil a/2\rceil$. The list of all minors of (1) is the vector-valued polynomial
$$
 \sum_{|S|=3}
 \left(\prod_{a\in S} z_{\iota(a)}\right)
 \left(\bigwedge_{a\in S} u_a\right)\otimes
 \left(\bigwedge_{a\in S} v_a\right).
$$
By (2), each monomial appearing here can be extracted by a linear functional on the vector of minors. Conversely all such monomials involve at least two different variables, and every cubic monomial of that kind occurs. Consequently $I$ is precisely the space spanned by all cubic monomials except the pure cubes.

Compute
$$
 \mathcal E=\{a\in\operatorname{End}(Z):
       [t]P(z+t a z)\in I\text{ for every }P\in I\}.
 \tag{3}
$$
This takes linear algebra. In the hidden basis it is the entire algebra of diagonal matrices. The diagonal matrices preserve the monomial space under differentiation. Conversely for $i\ne j$ the coefficient of $z_i^3$ in the derivative of $z_i^2 z_j$ is $a_{ji}$ even in characteristic two. Thus all off-diagonal entries vanish. Simultaneous eigenspaces of the computed space recover the unordered coordinate lines $k e_i\subseteq Z$, dual to the $z_i$. One can refine by eigenspaces of successive basis elements over all $q$ scalars. No extension field is necessary.

In particular any comparison to another such presentation permutes these lines. On a self comparison this is true over the algebraic closure too. Every nonzero label has matrix rank at least two, since otherwise all mixed cubics vanish there, forcing it onto one of the coordinate lines, whose matrices have rank two. Indeed (2) implies independence of the vectors on each side in every triple. Similarly the label map is injective.

## 4. Rigidity of a random unordered configuration of planes

Here is the estimate needed for the other two modes. Let $U_1,\ldots,U_n$ be independent uniform $n$-by-two matrices over $k$, viewed as ordered pairs of columns. With probability $1-q^{-\Omega_q(n)}$ their column planes have the following two properties.

* The linear endomorphisms preserving every individual plane are just scalars.
* No invertible map induces a nonidentity permutation of the planes.

Both statements then hold over the algebraic closure. We give details because the second statement concerns all permutations, not just a prescribed one.

### 4.1. Individual planes

Except with probability $O_q(nq^{-n})$ all matrices have rank two. We use the original independent uniform distribution for upper bounds. For an $n$-by-$n$ nonscalar matrix $A$ put
$$
   m=n-\max_{\lambda\in\bar k}\dim\ker(A-\lambda I).
$$
For a prescribed matrix $B\in M_2(k)$ the solutions of $AU=UB$ have dimension at most $2(n-m)$. This follows after extending scalars and putting $B$ in Jordan form. For a size-two Jordan block use $\dim\ker((A-\lambda I)^2)\le 2\dim\ker(A-\lambda I)$. Hence the probability of preserving one random column space is at most $q^{4-2m}$.

The number of possible $A$ at fixed $m$ is at most
$$
                C_q n q^{\,2nm-m^2+O_q(1)}
                \quad\text{if }m\le n/2,
$$
and the following more detailed bound works for all $m$. For an eigenvalue of field degree $d$ having largest eigenspace the number is bounded by
$$
             C_q q^{d+n^2-d(n-m)^2}.
 \tag{4}
$$
Indeed there are at most $q^d$ choices for that eigenvalue and at most $C_q q^{d(n-m)m}$ choices for its eigenspace over the degree-$d$ extension by the Gaussian binomial bound, with $C_q=\prod_{j\ge1}(1-q^{-j})^{-1}$. Its conjugate spaces must form a direct sum, so $d(n-m)\le n$. The action on that sum is specified. Each row of a rational matrix satisfying these specifications has at most $q^{n-d(n-m)}$ choices, by the independent linear conditions even over the extension. This proves (4).

In fact with high probability every sublist deleting at most $B_n=\lceil 20\log_q n\rceil$ indices has only scalar preserving endomorphisms. Fix one such sublist of length $l=n-j$, $j\le B_n$. For $m\ge n/4$, sum (4) times $q^{(4-2m)l}$ over $m,d$. The exponent is bounded by
$$
           -m^2+2mj+4n+d,
$$
so this contribution is $q^{-\Omega_q(n^2)}$.

For $m<n/4$ the eigenvalue with largest eigenspace is unique and rational. Call it $\lambda$. When $B\ne\lambda I$ the dimension of $AU=UB$ is at most $n$. For two distinct eigenvalues their eigenspace dimensions sum to at most $n$, a nonscalar Jordan block uses a generalized eigenspace of dimension at most $n$, and any other scalar uses twice a dimension at most $m$. Therefore a single plane contributes probability at most
$$
                   q^{-2m}+q^{4-n}.
 \tag{5}
$$
The first term corresponds to $AU=\lambda U$. The probability that the entire sublist is preserved with at least one occurrence of $B\ne\lambda I$ is at most
$$
             l q^{4-n}(q^{-2m}+q^{4-n})^{l-1}.
$$
Multiplying by (4) with $d=1$ gives exponent bounded by $-n+2m(j+1)-m^2+O_q(\log n)$, since $n q^{4-n+2m}=o(1)$. The positive contribution is $O_q((\log n)^2)$ after completing the square. If all $B=\lambda I$, nonscalarity requires the sampled columns not to span $k^n$. This event has probability at most $q^{n-2l}$ by a union bound over annihilating covectors and is counted only once. Finally there are $q^{O_q((\log n)^2)}$ sublists. This proves the asserted simultaneous estimate.

### 4.2. Permuting planes

For a fixed invertible $A$ and permutation $\pi$ let $k_0$ be the number of moved indices and $b_3$ the number in cycles of length at least three. Expose the matrices in each moving cycle in order. After its first matrix, every next matrix must have both columns in a prescribed space of dimension at most two. Ignore the closing condition. Thus moving cycles together cost a probability factor at most
$$
       q^{-(2n-4)(k_0/2+b_3/6)} .
$$
Indeed each cycle of length $a\ge3$ gives $a-1\ge 2a/3$ such tests. Singleton cycles are independent of these tests. Scalar $A$ cannot implement a nonidentity permutation once the planes are distinct, which fails with probability at most $n^2 q^{4-2n}$ apart from the rank exceptions.

For nonscalar $A$, combine (4), the bound $q^{4-2m}$ on each fixed index and the moving-cycle bound. For each $m,d$ and each permutation the base-$q$ exponent, up to a bounded constant, is at most
$$
       -(m-k_0)^2-k_0(n-k_0)+7n-(n-2)b_3/3 .
 \tag{6}
$$
There are at most $n^{k_0}$ permutations with $k_0$ moved indices. If $B_n\le k_0\le n-B_n$, then $k_0(n-k_0)\ge B_n(n-B_n)$ dominates $n\log_q n+7n$. The same dominance holds from the final term of (6) whenever $b_3>B_n$.

When $2\le k_0<B_n$, (6) suffices for $m\ge n/4$. For $m<n/4$, replace the fixed-index bound by (5) and use $d=1$. The exponent in (6) can now have $7n$ replaced by $2k_0+O_q(1)$, giving a total contribution $q^{-\Omega_q(n)}$ even after counting permutations.

Finally suppose $k_0>n-B_n$ and $b_3\le B_n$. On the simultaneous event of Section 4.1, $A^2$ fixes enough individual planes to be scalar. Over the algebraic closure this forces $m\le n/2$, by the two possible eigenvalues or the bound on square-zero Jordan blocks. By (4) the total number of candidate matrices is at most $q^{3n^2/4+O_q(\log n)}$. The moving-cycle probability is at most $q^{-(n-2)(n-B_n)}$, so the contribution after all permutations is $q^{-\Omega_q(n^2)}$. This proves the rigidity estimate over $k$.

Individual preservation is a linear system over $k$, so the one-dimensional endomorphism space stays one-dimensional over the algebraic closure. For a fixed permutation the space of maps taking each plane into its proposed image is also linear over $k$. If an invertible solution exists over the closure, composing with its inverse identifies that space with the individual endomorphism space. Hence the space is a line defined over $k$, and a rational generator is invertible, already ruled out for a nonidentity permutation. This proves both claims geometrically.

## 5. Algorithm and certificates

Perform (3) on each tensor. Require that the computed space be the full diagonal algebra in its recovered common eigenbasis and that all corresponding contractions have rank two. Verify concision. Recover the two lists of column and row planes from those contractions. Check by linear systems that the individual preserving endomorphisms on both sides are just scalars. One may decline if any check fails. All checks are transported by comparisons.

Ask whether the tensors are ordinarily isomorphic. In parallel ask, for every ordered pair of a source and a target label line, whether a comparison takes the first to the second. Each line can be marked by the inclusion of a one-dimensional auxiliary space whose map is free. These are ordinary TI decisions by [Chen et al., Theorem 4.1](https://arxiv.org/html/2306.03135v2#S4). A negative answer to the first question means no comparisons. Otherwise require one feasible target line per source line, declining in case of ambiguity. Positivity makes this assignment bijective.

Solve for the inverse transpose of the first mode map, taking each column plane into its assigned target plane, and likewise on the other side with row planes. These are linear systems. Since a comparison exists and the individual endomorphisms are scalar, each solution space is a line and any nonzero generator works projectively. Choose generators, compute $f,g$, and determine $h$ by the tensor equation using label injectivity. This gives a comparison since the two independent scalar choices can be absorbed in $h$. All comparisons are uniquely
$$
           (\alpha f,\ \beta g,\ (\alpha\beta)^{-1}h)
                \quad(\alpha,\beta\in k^\times).
$$
Enumerate these pairs for the desired output. The procedure is sound on every input passing its tests. There is no requirement that an input first be certified to have been sampled by (1).

Under (1) the recovery event of Sections 2–3 and the plane events of Section 4 on both sides imply all these conditions on the source, including concision since the plane lists span. For any isomorphic target they imply unique line matching. To ensure the probability claim for **every** target even if it fails a precheck, use the ordinary TI decision in all cases and reject on a negative answer. A precheck failure on a target of a passing source also immediately excludes a comparison.

## 6. Geometric stabilizers and analytic rank

The same line recovery and the geometric assertion of Section 4 show that all geometric automorphisms are scalar. For infinitesimal automorphisms, work over the dual numbers. Transport of the cubic space still follows by minor expansion, so the linear coefficient of the label map lies in (3) and is diagonal. Thus for each coordinate contraction $M_i$ the infinitesimal equation has the form
$$
                 A^t M_i + M_i B = c_i M_i.
$$
It forces preservation of its column plane by $A^t$ and of its row plane by $B^t$. Hence $A,B$ are scalar and then all $c_i$ agree. This gives exactly the two scalar infinitesimal directions. In particular moving an operator between any two modes, with opposite signs in the infinitesimal equation, forces scalar operators on both sides.

For the analytic rank, average the probability $p_T$ of $T(x,y,-)=0$ over the random construction. For each fixed nonzero $x,y$ the $n$ equations are independent dot products between two independent uniform vectors in $k^2$. Consequently
$$
 \mathbb E p_T\le 2q^{-n}+
        \big(q^{-2}+(1-q^{-2})q^{-1}\big)^n .
$$
The base in parentheses is strictly less than one. Markov's inequality gives $-\log_q p_T=\Omega_q(n)$ except with probability $q^{-\Omega_q(n)}$.

For the complementary matrix space, the analogous contraction at two independent dual vectors is zero exactly when their simple tensor belongs to the original space. By Section 3 the original space contains no nonzero rank-one matrix. The probability is therefore $2q^{-n}-q^{-2n}$, proving the exact complementary rank formula. Together these estimates give the claimed joint probability.

## 7. Scope

The exterior separation estimate here uses the equality between the number of rank-one summands and the sum of the two matrix dimensions. It is what allows complementary sets of columns to be killed in the two wedge tests. The cubic equations in (3) concern the locus of rank at most two. For a general matrix space that locus can be just the origin, and no hidden coordinate lines follow. Thus neither geometric scalar rigidity nor high analytic rank alone suffices for this proof.

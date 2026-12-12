# Recovering comparisons of hidden triangular cubes of quadratic tensor rank

Let $k=\mathbb F_q$ be fixed, of any characteristic. For $n$-dimensional $X,Y,Z$ write a cube as a pencil $T:X\to\operatorname{Hom}(Y,Z)$. Comparisons are invertible triples with
$$
                  hT(x)=T'(fx)g.
$$
We recover the whole comparison, bypassing recovery of a rank decomposition as in [Loophole](Loophole.md).

## 1. The result

There is a deterministic polynomial-time algorithm on raw cubes which either declines or enumerates every comparison, **without any oracle**. Whenever it answers, it gives witnesses and counts for every prescribed determinant triple. In particular it decides the all-one test in [Chen, Grochow, Qiao, Tang and Zhang, Question 1.9](https://arxiv.org/html/2306.03135v2#S1.SS5). The following guarantees concern the source alone. The target is arbitrary and basis changes may be chosen adversarially on all three spaces.

**Nearly full entropy.** For every sufficiently large $n$ there is a coordinate subspace of dimension
$$
                        n^3-O(n^{5/2})
$$
on which the algorithm succeeds with probability $1-q^{-\Omega(\log^2 n)}$ for uniform entries in the free positions. With the same guarantee the cube has

* tensor rank $\Omega(n^2)$ even over the algebraic closure,
* slice rank $n$ and analytic rank $n-O_q(1)$ over $k$,
* matrix rank $\Omega(\sqrt n)$ at every nonzero rational argument in every mode,
* only the scalar automorphisms over the algebraic closure, with only scalar infinitesimal stabilizers.

**Linear minimum ranks.** A second coordinate subspace has dimension $3n^3/4-O(n^2)$. Here every nonzero rational contraction in every mode has rank at least $n/2-O_q(\sqrt n)$, with the other conclusions unchanged and failure probability $q^{-\Omega(n)}$.

Both distributions have many free entries. They are supported on proper subspaces and the conclusions do not extend by a probability argument to independent uniform entries of the whole cube.

The ordinary comparison problem becomes tractable here because the action on one small space of arguments determines the action on a large constituent, which in turn determines the entire argument map. This uses a *kernel on the associated graded spaces*. In particular the ungraded matrix tuple can have scalar endomorphisms and admit no nontrivial direct sum splitting. The distinction between filtered and graded data is motivated by [OpenAI, *Adelic comparison for tensors and Hodge filtrations*, introduction](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Adelic-comparison-for-tensors-and-Hodge-filtrations-December-11-2026/paper.pdf). The proof here uses finite-dimensional linear algebra and constructive noncommutative rank. See [LargeModules](LargeModules.md) for a different test using direct summands.

## 2. The input subspaces

Use equal block sizes $m_1,\ldots,m_\ell$ in $Y$ and $Z$, with sum $n$, and write $b=m_\ell\ge n/2$. The pencil has block upper triangular shape. Every strictly upper block and the final diagonal block $D:X\to M_b(k)$ have independent uniform linear entries. For $i<\ell$ the diagonal block $A_i:X\to M_{m_i}(k)$ has independent uniform entries on $X/K_*$, pulled back to $X$, where $K_*$ is a fixed coordinate subspace of dimension $s_*$. All choices are independent.

1. In the first model put $s_*=0$. Take $r_0=8$ or $9$ so that $n-r_0$ is even, and let $a=\lfloor\sqrt{(n-r_0)/8}\rfloor$. By the four-square theorem choose integers $t_1,\ldots,t_4$ with
   $$
           \sum_{i=1}^4 t_i^2=(n-r_0-8a^2)/2 .
   $$
   This can also be done by exhaustive polynomial search. Use as the first eight block sizes the pairs $a+t_i,a-t_i$. All eight are $\Theta(\sqrt n)$ since $|t_i|=O(n^{1/4})$. Their squares sum to $n-r_0$. Use the remaining dimension for the ninth block. The lower zero blocks cost $O(n^{5/2})$ entries and there are no other restrictions.
2. In the second model use two blocks of sizes $\lfloor n/2\rfloor,\lceil n/2\rceil$ and $s_*=8$. The lower zero block costs $n\lfloor n/2\rfloor\lceil n/2\rceil$ entries. The first diagonal block loses just $8\lfloor n/2\rfloor^2$ more.

All these choices describe the probability spaces. The algorithm receives no subspaces or preferred coordinates. Write
$$
                       K=\bigcap_{i<\ell}\ker A_i .
 \tag{1}
$$
This space is typically small and always has dimension at least eight in our models. For the first model the combined map is a uniform $(n-r_0)$-by-$n$ matrix. The probability of kernel dimension at least $r_0+u$ is at most $O_q(1)q^{-u(r_0+u)}$, by counting subspaces of that dimension and the probability of vanishing on each. For the second model $K=K_*$ except with probability $q^{-\Omega(n^2)}$ by a union bound on vectors in the quotient.

## 3. Recovering a flag on arbitrary inputs

Write $\mathcal M=T(X)$ and call $L\subseteq Y$ tight when $\dim\mathcal M L=\dim L$, where $\mathcal M L$ is the span of all images. Here is a deterministic test that recovers **all** tight subspaces when it passes, in the case where they form a flag of the kind needed below.

Over a sufficiently large finite extension $E$ of polynomial cardinality use [Ivanyos, Qiao and Subrahmanyam, Theorem 1.5](https://arxiv.org/pdf/1512.03531#page=7) to find an invertible matrix
$$
                M\in\mathcal M_E\otimes M_d(E),\qquad d\le n+1 ,
$$
declining on the source if there is none. Over fixed $k$ such an extension can be made by testing all polynomials of a suitable logarithmic degree for irreducibility. Form the unital algebra
$$
             \mathcal B=\operatorname{alg}\left(M^{-1}
                        (\mathcal M_E\otimes M_d(E))\right)
             \ \subseteq\ \operatorname{End}(Y_E\otimes E^d).
 \tag{2}
$$
Compute it by linear spans of products until stable. Compute
$$
       J=\{a\in\mathcal B: \operatorname{tr}(ac)=0\ \forall c\in\mathcal B\}.
$$
Use the spaces $J^i(Y_E\otimes E^d)$ starting at $i=0$, requiring strict decreases down to zero. Read in reverse, require a flag $L_j\otimes_k E^d$ for subspaces $L_j\le Y$ over $k$. This is checked by projecting on the $d$ coordinates, checking equality of the resulting extended subspaces with a common space defined over $k$ by row reduction, and checking dimensions. Finally verify that $\mathcal B$ is the entire algebra of matrices preserving that extended flag, by inclusions and dimension. Require $\dim\mathcal M L_j=\dim L_j$.

Indeed any tight $L$ gives an invariant subspace $L_E\otimes E^d$ in (2). Invertibility and the dimension equality imply that $M$ takes it onto $(\mathcal M L)_E\otimes E^d$. The only invariant subspaces of the full algebra preserving a flag are its prefixes, as follows by applying the block matrix units. Thus the tests identify the complete tight flag. They transport under comparisons, with corresponding output spaces $\mathcal M L_j$ in $Z$.

We explain why the success of the algebra test is also independent of the returned invertible matrix and blow-up size. At the same size, an alternative $M'$ gives an invertible $M^{-1}M'$ in (2), whose inverse is in that algebra by Cayley–Hamilton. Hence the two generated algebras agree. Passing to a multiple $de$ using $M\otimes I_e$ tensors the algebra with $M_e(E)$, since the generators include $I\otimes M_e(E)$. Comparing at a common multiple proves that being the full algebra preserving the amplified flag is independent of the choice. For such an algebra the trace annihilator is precisely the strictly upper block matrices by nondegeneracy of the trace pairing on each full diagonal block, in every characteristic. Its powers recover the successive prefixes. In particular an ordinary invertible $T(x_0)$ generating the full flag algebra by normalization suffices, even if finding such an $x_0$ in prescribed coordinates were difficult.

## 4. Recovering the comparison

Use the flag of Section 3 and its output flag to compute the maps on successive quotients, denoted $A_1,\ldots,A_{\ell-1},D$ in order. Take (1) and require
$$
             8\le\dim K\le 10+\lceil\log_q n\rceil.
$$
Require $D$ injective. Choose eight independent $x_i$ in $K$. Require the solution space of
$$
              P D(x_i)=D(x_i)Q\quad (1\le i\le 8)
 \tag{3}
$$
to be the scalar pairs. Also require the solution space of
$$
                 P T(x)=T(x)Q\quad(x\in X)
 \tag{4}
$$
to be the scalar pairs. These are linear tests. On a failed source test decline. On a passing source reject a target failing the corresponding flag, dimensions or injectivity, all of which are necessary by transport. There is no need for an independent choice of eight vectors on the target.

Enumerate the possible images $x_i'$ in the target $K'$, at polynomial cost by the bound above. For each guess solve $P D(x_i)=D'(x_i')Q$. If this system has an invertible pair, composing with its inverse identifies its solution space with (3). Thus keep only lines with invertible generators. All multiples of a generator determine the same candidate $f$ by the linear equations
$$
                    D'(f x)=P D(x) Q^{-1}.
$$
Require existence, invertibility and the guessed images. Finally solve $hT(x)=T'(fx)g$ linearly in $g,h$. By (4) again only lines with invertible generators need be kept. Enumerate all their nonzero multiples and verify the comparison equations. The guesses are disjoint by the prescribed images and every actual comparison occurs. This proves the algorithmic assertion on all passing inputs.

## 5. The generated algebra in the models

First we record a convenient bound. For eight independent uniform $u$-by-$u$ matrices $B_i$, the equations $P B_i=B_iQ$ have just the scalar solutions except with probability $q^{-\Omega(u)}$. To see this, write $c$ for $u$ minus the smaller of the two largest geometric eigenspace dimensions of $P,Q$, computed separately. The space of intertwiners between the two matrices has dimension at most $u(u-c)$. Indeed on a Jordan block of size $a$ for $Q$ the image of a cyclic generator must be killed by $(P-\lambda I)^a$, of nullity at most $a$ times the largest eigenspace dimension of $P$. Sum and apply the transpose argument for the other bound.

For each $c>0$ there are at most $O_q(q^{4uc})$ pairs. If $c<u/2$, each has an eigenvalue in $k$ by uniqueness of the eigenspace of dimension greater than $u/2$ and Frobenius invariance. Count matrices differing from a scalar by rank at most $c$. If $c\ge u/2$ the trivial count suffices. A fixed pair costs probability at most $q^{-8uc}$. When $c=0$ unequal scalars force all $B_i$ to vanish. This proves the bound. Consequently eight such matrices also generate the full unital algebra with exponentially high probability. Their commutant is scalar, and the chance of a common proper nonzero invariant subspace over $k$ is at most
$$
                  \sum_{a=1}^{u-1}O_q(q^{a(u-a)-8a(u-a)}).
$$
Irreducibility and scalar commutant imply the full algebra. For a direct proof, images of one nonzero vector can be prescribed by irreducibility. Induct on an independent list. The possible last images after killing all preceding vectors form an invariant subspace. If zero, the last image is a module map of the preceding images, hence a sum of scalar multiples of them by the commutant condition and the induction hypothesis. Applying the identity contradicts independence.

On the models $D$ is injective except with probability $q^{-\Omega(n^2)}$. It is independent of $K$. Conditional on the latter having the required dimension, apply the eight-matrix estimate to **all** independent eight-tuples in $K$, at polynomial cost in the probability bound. This proves (3) uniformly even under basis changes selected after the sample.

Choose a basis of $X$ extending one of $K_*$. On the complementary basis vectors the entire upper triangular block matrices are independent uniform. With probability $1-q^{-\Omega(n)}$ some vector $x_0$ among the first half of these has invertible $T(x_0)$, since each diagonal block is independently invertible with probability bounded below by $\prod_{i\ge1}(1-q^{-i})>0$ and the block count is fixed. Conditional on this choice the remaining half still give independent uniform upper triangular block matrices after normalization by $T(x_0)^{-1}$ on the left.

We show that a fixed eight of these normalized matrices generate the entire block upper triangular algebra with failure probability $q^{-\Omega(\min_i m_i)}$.

* On the diagonal the generated algebra projects onto every full factor by the preceding estimate. The simultaneous image is the full product. Indeed, kernels of the projections are maximal two-sided ideals. Equal kernels at two positions would identify the corresponding full matrix algebras by an isomorphism transporting all eight diagonal entries. The dimensions would agree, and such an isomorphism is conjugation, as follows by taking a basis adapted to the images of the matrix units. A union bound over conjugators costs at most $q^{m_i^2}q^{-8m_i^2}$ per pair. Distinct kernels give the full product by the Chinese remainder theorem.
* On each adjacent pair of blocks of sizes $a,b'$ the resulting two-block action has no invariant complement to its first summand except with probability at most $q^{-7ab'}$. A complement would be the graph of a linear map $S:k^{b'}\to k^a$, and all eight upper right blocks would then be prescribed by $S$ and the diagonal blocks. Consequently the projected algebra contains a nonzero strictly upper block. Otherwise it would be isomorphic to the product of the diagonal algebras, and the central idempotent for the second factor would give such a complement.
* Let $N$ denote the strictly upper block ideal of the ambient algebra. Multiply lifts of these nonzero adjacent blocks on the left and right by lifts of the corresponding diagonal projectors. The products have zero diagonal and isolate the desired adjacent block modulo $N^2$. Multiplication by lifted diagonal matrices then gives all adjacent blocks modulo $N^2$. Products along paths give all of $N^i/N^{i+1}$ by elements of the generated algebra in $N^i$, since rectangular matrix units compose along each such path. This gives the full upper triangular algebra by descending through the powers.

This proves the assertion for the normalized pencil and hence for the test of Section 3. Also (4) reduces, by evaluating at $x_0$, to commutation with the normalized pencil. The full upper triangular block algebra has scalar commutant. Combining the estimates with Section 2 proves the success probabilities.

For a self-comparison, the flags and $K$ are intrinsic. To see that the stabilizer is scalar even geometrically we need a little more than (3), which pins eight vectors individually. We give the extra argument next.

## 6. Ruling out geometric and infinitesimal symmetries

We give details because counting only rational stabilizers would not suffice. We use the elementary observation that a rational map of $a$ parameters into $N$ coordinates over $\bar k$, with common denominator and numerators of degrees at most $D_0$, has at most
$$
                        \binom{a+D_0(q-1)N}{a}
 \tag{5}
$$
distinct $k$-points in its image. Use the degree $(q-1)N$ point indicators on $k^N$, compose with the map, and clear the common denominator to that power. The resulting polynomials are independent by evaluating on one parameter tuple for each rational image point. The parameter tuples may be geometric.

Condition on the early diagonal blocks in fixed model coordinates, with $r=\dim K$ within the test bounds, and choose a basis of $X$ starting with a basis of $K$. The matrices $D_i$ on this basis are independent uniform matrices of size $b$. With the previously bounded exceptions $D$ is injective, and (3) holds for its first eight matrices. A geometric automorphism preserves the flags by Section 3 over $\bar k$ and so preserves $K$. Its last two diagonal maps $P,Q$ yield
$$
                D(f x)=P D(x)Q^{-1}.
 \tag{6}
$$
For an infinitesimal symmetry use the convention $h T(x)-T(x)g=T(fx)$. It too preserves the flags. Indeed, writing $L(x)=T(x_0)^{-1}T(x)$, we have
$$
                 [g,L(x)]=L(fx)-L(fx_0)L(x).
$$
The commutator with $g$ therefore preserves the whole generated algebra. Applying it to diagonal block projectors shows $g$ is block upper triangular, and the equation at $x_0$ gives the same for $h$. This yields preservation of $K$ and
$$
                D(f x)=P D(x)-D(x)Q.
 \tag{7}
$$

Parameterize the unknown restriction $f|_K$ by $r^2$ entries over $\bar k$. In (6), clearing the right factor gives linear equations in $P,Q$ using the first eight matrices. At each genuine solution their joint solution space is a line by (3), which holds after scalar extension. Hence up to common scale the pair is given by rational functions of these parameters of polynomial degree, by maximal minors. In (7) the equations are affine linear with homogeneous kernel the scalar pairs by (3), so a representative modulo adding a scalar pair is likewise obtained. Denote the induced map on $M_b$ by $B$, thus $V\mapsto PVQ^{-1}$ or $V\mapsto PV-VQ$. In each case the ambiguity disappears in $B$.

There are at most $q^{O_q(\log^3 n)}$ rational formulas of polynomial degree needed here. Indeed in selecting nonzero minors for elimination it suffices to keep a basis of the span of the possible minor polynomials in $O(\log^2 n)$ parameters, of dimension at most $(\operatorname{poly}(n))^{O(\log^2 n)}$. At a point where some minor is nonzero at least one basis minor is nonzero. On a chart, determinants, common denominators and the inverse in (6) increase the degrees only polynomially. This counting argument is for the proof only. These charts depend just on the first $r$ matrices.

Put $H=\langle D_1,\ldots,D_{n-1}\rangle$ and $V=D_n$. Except with probability $q^{-\Omega(n^2)}$, $H_{\bar k}$ contains no nonzero matrix of rank at most two. Indeed, in any offending combination normalize one coefficient to one, and condition on all other matrices. The remaining matrix would be a sum of a linear combination of the others and a product of sizes $b$-by-two and two-by-$b$. By (5) this allows at most $q^{O_q(n\log n)}$ rational possibilities out of $q^{b^2}$, and we may sum over the normalized index.

Fix the first $n-1$ matrices satisfying this conclusion. Preservation of the span of all $D_i$ would imply, for some $\lambda\in\bar k$,
$$
                       (B-\lambda I)V\in H_{\bar k}.
 \tag{8}
$$
If $P$ is nonscalar there is a vector $u$ among coordinate vectors and pair sums with $Pu$ independent of $u$. On the $b$-space of matrices $u w^t$ the map $B-\lambda I$ is injective by (6) or (7), and all its values have rank at most two. Thus it remains injective modulo $H_{\bar k}$. If $P$ is scalar and $Q$ nonscalar, use matrices $w u^t$ with $u$ distinguished in the same way for the transpose of the right multiplier. There are only $O(n^2)$ candidate spaces, all defined over $k$.

For each candidate fix a rational complement and condition on the coordinates of $V$ in that complement. Equation (8) now determines the remaining $b$ coordinates uniquely on the injective locus. By Cramer's rule these coordinates are rational functions of the previous $r^2$ parameters and $\lambda$, again of polynomial degree with a common denominator. The same minor-span argument bounds the necessary charts by $q^{O_q(\log^3 n)}$. Applying (5) to each leaves at most $q^{O_q(\log^3 n)}$ possible rational vectors among $q^b$, for exponentially small total failure. The argument conditions only on independent data. In particular we did not condition the last matrix on success of the flag calculation.

This excludes nonscalar $P$ or $Q$ simultaneously in (6) and (7). Injectivity of $D$ makes $f$ scalar and (4) then forces $g,h$ scalar after removing the appropriate multiplier or additive scalar. This proves both stabilizer claims.

## 7. Rank and support estimates

**Tensor rank.** Let $N$ be the number of free positions in the coordinate subspace. Project a sum of $l$ rank-one tensors to those positions. This is a cubic polynomial map of $3nl$ parameters to $N$ coordinates. For $l=\lfloor c_q n^2\rfloor$ with $c_q$ sufficiently small, (5) gives
$$
                    \binom{3nl+3(q-1)N}{3nl}\le q^{N/2}.
$$
Indeed $N\ge n^3/2$ for large $n$ and $\binom uv\le(eu/v)^v$. Thus even geometric rank at most $l$ has exponentially small probability.

**Individual contractions.** Put $p_j=\sum_{i\le j}m_i$. We use the elementary estimate that a uniform $a$-by-$c$ matrix, $a\le c$, has rank at most $a-u$ with probability at most $O_q(1)q^{-u(c-a+u)}$, by counting $u$-dimensional left kernels.

* For a fixed $x\notin K_*$ the diagonal blocks are independent uniform matrices. Their ranks sum to at least $n-O(\sqrt n)$ simultaneously for all such $x$, except with exponentially small failure by taking a sufficiently large constant and summing over $q^n$ vectors. The rank of the triangular matrix dominates this sum. For nonzero $x\in K_*$ use $D(x)$ alone, giving at least $b-O(\sqrt n)$.
* For $y$ with last nonzero block $j<\ell$, the contraction restricted to any fixed complement of $K_*$ in $X$ is uniform of size $p_j$-by-$(n-s_*)$ in the prefix of $Z$. Since $p_j\le n/2$, every such $y$ gives rank at least $p_j-3$ except with exponentially small failure, by a union bound over $q^{p_j}$ choices. For last block $\ell$ the entire contraction is uniform square for fixed $y$, by the independent final block column. Thus every such $y$ gives rank at least $n-O(\sqrt n)$ with the same guarantee.
* For a nonzero $z\in Z^*$ use the final block column of $T$, giving a uniform $b$-by-$n$ matrix of coefficients for fixed $z$. Thus all these contractions have rank at least $b-O(\sqrt n)$.

These are the minimum-rank estimates in the statement.

**Analytic rank.** Its negative base-$q$ exponential is the probability of $T(x)y=0$ for uniform $x,y$. Multiply this probability by $q^n$ to obtain
$$
                       \sum_{y\in Y} q^{-\operatorname{rank}T(-)y}.
$$
The zero vector and the first $\ell-1$ groups contribute at most $1+(\ell-1)q^3$ by the individual bounds. For the last group condition on every block except the last block column. For each $y$ in this group the random variable $q^{n-\operatorname{rank}T(-)y}$ is the kernel size of a uniform square matrix. Its expectation is less than two, and its second moment is bounded in terms of $q$ by counting ordered pairs of independent or dependent vectors killed. Two such variables are conditionally independent if the last blocks of the two arguments are linearly independent. Among all ordered pairs of arguments the proportion having nonzero proportional last blocks is at most $(q-1)q^{-b}$. Thus the last group's contribution to the displayed sum has variance $O_q(q^{-b})$ and expectation at most two. Chebyshev's inequality proves the assertion.

**Slice rank.** If it were below $n$, there would be rational subspaces $P_0\le X,Q_0\le Y,S_0\le Z^*$ of dimensions $a,c,d$ with $a+c+d>2n$ and tensor restriction zero. Take the common kernels of the linear factors in a slice decomposition. Every nonzero argument of $P_0$ would give rank at most $2n-c-d<a$, and similarly on the other two spaces. By the individual bounds this forces $a\ge n-O(\sqrt n)$, since $P_0\subseteq K_*$ is impossible, and $d\ge b-O(\sqrt n)$.

If $Q_0$ reaches the last block, then $c\ge n-O(\sqrt n)$ too. For each fixed triple of spaces, take a subspace of $Q_0$ projecting injectively to that last block with dimension at least $c-(n-b)$. The random final block column gives at least $ad(c-n+b)=\Omega(n^3)$ independent zero conditions, even conditioning on the earlier columns. A union bound over $q^{O(n^2)}$ triples excludes this case.

Otherwise let $j<\ell$ be the last block reached by $Q_0$, so $p_j-3\le c\le p_j$. Project $S_0$ onto the dual of the output prefix of dimension $p_j$, obtaining a space of dimension $v\ge d-(n-p_j)$. Then $v\ge1$ and $a\ge n-v+1$ by the dimension sum. Restrict further to a subspace of $P_0$ of dimension $n-v+1$. The number of choices of this subspace, $Q_0$ and the projected dual space is at most $q^{O(nv)}$, since $Q_0$ has codimension at most three inside the prefix. Now $Q_0$ contains a subspace of dimension at least $m_j-3$ projecting injectively to block $j$. Use that block column, restricting the chosen argument space further to a complement of its intersection with $K_*$. This gives at least
$$
                    (n-v+1-s_*)(m_j-3)v
$$
independent zero conditions by uniformity of that column on the quotient of $X$. The exponent is $\Omega(n^{3/2}v)$ because $v\le p_j\le n/2$. Summing over the spaces, the blocks and $v$ excludes this last case. Thus slice rank is $n$.

The two models therefore achieve quadratic tensor rank and maximal slice rank while retaining a small space of arguments visible on the associated graded maps. General pencils need not admit a proper tight subspace at all, and the comparison algorithm gives no guarantee in that case.

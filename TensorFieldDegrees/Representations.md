# One rational function field and every second-level preorder

This result is in the ordinary bit model. The field is abstractly the same in all cases, with different explicit representations. We count the lengths of coefficients, including every certificate used in naming an element. No certificates, colors or weights are attached to the isomorphism question.

**Theorem.** There is a uniformly computable sequence of representations of the field of rational functions in countably infinitely many variables over $\mathbb F_2$. Validity of names, equality, arithmetic and guarded division take polynomial time for each representation. Let $D_a$ be ordinary isomorphism on **all** pairs of $2\times2\times2$ tensors in representation $a$, with the three independent general linear groups.

* Every $D_a$ is decidable. The indices for which $D_a$ is polynomial-time Turing reducible to graph isomorphism form a $\Sigma^0_2$-complete set.
* The polynomial-time many-one comparison preorder is universal for $\Sigma^0_2$ preorders under computable embeddings. Even polynomial-time adaptive Turing comparison with an additional GI oracle gives exactly the same preorder.
* At negative comparisons no bounded-error randomized polynomial-time reduction of this latter kind exists. At positive comparisons a single deterministic many-one reduction works. The same claims apply to testing isomorphism against the fixed multiplication tensor of the dual numbers.

This separates ordinary TI from GI in polynomial time for particular infinite-field representations, even with both problems decidable at the stated formats. It does not imply such a separation for standard finite-field inputs. In particular we make no claim of efficient translation between these representations.

## The field and its names

Use the universal preorder $U$, supports $S_a$ and least element from [the finite-cut construction](Schedules.md). Membership of $i$ in $S_a$ is polynomial time in unary $i$ for fixed $a$. We will build one decidable set $B$ with a fixed decider. Write $A_a=B\cap S_a$. Take independent variables $t_i,z_i$ for $i\ge0$ and set

$$
K_a=\mathbb F_2(t_i,z_i,\sqrt{t_j}:i\ge0,\ j\in A_a).
$$

A transcendence basis generating the field consists of all $z_i$ and exactly one of $t_i,\sqrt{t_i}$ per index, the latter when available. Thus $t_i$ is square exactly on $A_a$. This last assertion follows also by taking the order at the variable $t_i$ when it is itself a generator.

Use fractions of polynomials with nonzero denominator, allowing multiple names. Use unary variable indices and a dense rectangular coefficient array, with bounds on individual exponents. The symbol for $\sqrt{t_i}$ must carry a unary running-time allowance in which the fixed decider accepts $i$ into $B$, and we also test $i\in S_a$. The symbol $t_i$ needs no such data. Malformed inputs are no instances.

In any finite computation use the root variable where explicitly present and double the ordinary exponents there. Replacing a degree bound $e$ by $2e$ increases the array factor from $e+1$ to at most $(e+1)^2$. Combining two arrays by a product costs polynomial space and time since $1+d+e\le(1+d)(1+e)$ in each coordinate. Thus each basic operation, including cross multiplication for equality, has polynomial cost as claimed. No implicit root is needed. Given an oracle for $A_a$ one may also convert any fixed number of input coefficients into true generating variables in polynomial time, with internal symbols requiring no output certificates.

## The exact two-cube test

In fact $D_a$ and the unary set $A_a$ are polynomial-time Turing equivalent. For one direction, the multiplication table of $K_a[X]/(X^2-t_i)$ is equivalent to that of $K_a[X]/(X^2)$ exactly when $t_i$ is square. In the square case translate the generator, while in the nonsquare case the first algebra is a field and its multiplication has no nonzero zero divisors. This last property is invariant under independent changes in both arguments and the output.

For the converse, compute all three mode ranks. If any is smaller than two, the tensor is zero or the product of a vector with a matrix, and the ranks decide. Otherwise the two independent slices span a plane of matrices containing an invertible matrix. Indeed if every matrix were singular, two generating rank-one matrices would have either proportional left vectors or proportional right vectors, contradicting the mode ranks. Test the generators and their sum. By multiplication on the left normalize the plane to $\langle I,M\rangle$ for a nonscalar $M$. This is the regular representation of the quadratic algebra $K_a[M]$, since a nonscalar two-by-two matrix has a cyclic vector. Explicitly, if every line were invariant the matrix would be scalar.

Two such planes are equivalent exactly when the algebras are isomorphic. For $P S Q=S'$ with $S,S'$ the two unital matrix algebras, $PQ\in S'$ is invertible with inverse in $S'$ by Cayley–Hamilton. Right multiplication by its inverse gives $PSP^{-1}=S'$. Conversely an algebra isomorphism intertwines the regular representations.

In characteristic two a nonzero trace gives, after scaling, the algebra $X^2+X+c=0$. A zero trace gives $X^2+d=0$. The two kinds are distinguished by whether all elements have scalar square. Comparing normalized generators via $X\mapsto u+vX$, $v\ne0$, gives these tests.

* In the first case $v=1$ and $c+c'$ must be of the form $u^2+u$.
* In the second case $d=u^2+v^2d'$ for some $v\ne0$. Equivalently the spans of $(1,d)$ and $(1,d')$ over $K_a^2$ must coincide, including when both have dimension one.

Work in true generating variables using the oracle. For the first test write $c+c'=P/Q$. A solution must have the form $H/Q$ by valuations at irreducible polynomials. Variables not in the coefficients are unnecessary since the rational function field in the displayed generators is relatively algebraically closed in its purely transcendental extensions. We need

$$
H^2+HQ=PQ .
$$

In each variable the degree of $H$ is at most the maximum of the corresponding degrees of $P,Q$, since otherwise its square dominates. The dense box of possibilities for the coefficients has polynomial dimension and this is a linear system over $\mathbb F_2$. For the second test clear a common denominator across $1,d,d'$ and split exponents by parity. The squarefree monomials in the variables form a basis over the square subfield, by independence of parity classes and clearing denominators by squares. Compare column ranks using minors of order at most three on the occurring rows. All these computations use polynomial time with the chosen arrays. For absent variables the degrees are zero. The box sizes for a constant number of operations remain polynomial by the product estimate above.

## Positive comparisons

If $S_a\subseteq^* S_b$, let $E=S_a\setminus S_b$, a finite set. Map $z_i$ to $z_{2i}$. For $i\in S_a\cap S_b$ map $t_i$ identically and copy any named root, including its time allowance. For every other index map the actual generating variable of the $t_i$ position to $z_{2i+1}$. Outside $S_a$ this generator is $t_i$. On $E$ hardwire which generator it is, using its square as the image of $t_i$ if necessary.

This defines a field embedding onto a subfield generated by a subset of the target transcendence basis. The target is purely transcendental over the image. Any isomorphism over the target specializes to one over the image by avoiding all denominators and determinant zeros over the infinite image field. Thus translating both arrays preserves and reflects TI. This costs polynomial time and works in all dimensions. Invalid inputs can be sent to a fixed no pair. The dual-number target is preserved.

## A decidable diagonal set

For the rest of the proof thin every $S_a$ by the same recoding. Replace $k$ by $i_k$ where $i_0=4$ and $i_{k+1}=2^{i_k}$. Use the new sets throughout, including in the definition of the fields. Unary membership is still polynomial time by capped iteration. All almost inclusions and finiteness tests are unchanged.

Construct $B$ only on these positions, setting every other bit to zero. List requirements $(a,b,M)$ for all pairs and all probabilistic polynomial-clocked oracle machines with two oracles. Include every integer polynomial clock needed to dominate polynomial running times. The first oracle will be GI, the second the unary set $A_b$. The input is unary $i$, and the requested answer is membership in $A_a$.

At position $i=i_k$ consider the first $k+1$ requirements. Among unserved ones for which $i\in S_a\setminus S_b$ and whose clock at this input is less than $i_{k+1}$, serve the earliest. If none qualifies put $B(i)=0$. Otherwise simulate its finite coin tree exactly. GI is decidable by enumeration. All earlier bits are known, the current bit of $A_b$ is zero, and no query can reach the next possible nonzero bit. Set $B(i)$ opposite to the majority output, breaking a tie arbitrarily. This marks the requirement served permanently.

Every step is a terminating computation, defining the promised decider. It concerns unary set oracles only, so it never has to verify a field name containing a running-time allowance for itself. Every requirement with infinite difference is served because eventually its clock qualifies and only finitely many earlier requirements can take precedence, each at most once.

At an infinite difference the reduction $D_a\le_T^p D_b$ with GI assistance, even randomized with worst-case polynomial time and error at most one third, would by the two-cube test give the prohibited machine for $A_a$ from $A_b$ and GI. The same reasoning applies to the fixed target by the single multiplication table query. At the least index the support is empty and the two-cube test is in P. Therefore GI reducibility is exactly comparison with that index. The universal preorder and complete lower cone give all claims.

In particular pick an index outside that lower cone. For **unbounded** TI over its field, GI reduces by the diagonal slices and two appended edges of [the cube construction](Schedules.md), valid also in characteristic two. The reverse polynomial-time reduction already fails on two-cubes. The decidability proof above only concerns two-cubes. For a separate strict separation with decidability in all dimensions and only binary tensor inputs needed for hardness, see [Algebraic fields](Algebraic.md).

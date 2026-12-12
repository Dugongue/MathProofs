# Matching random summands over arbitrary fixed fields

Fix $k=\mathbb F_q$, a constant $B>0$, and $0\le r\le n$. Put $N=n+r$. Take
$$
              T=\sum_{i=1}^N x_i\otimes y_i\otimes z_i,
              \qquad x_i,y_i,z_i\in k^n
$$
with all vectors independent uniform. Only $T$ and $r$ are given. We allow arbitrary subsequent changes of bases. The comparison acts naturally on all three factors.

**Theorem.** With probability $1-O_{q,B}(n^{-B})$ over the source, a deterministic algorithm without an oracle finds all attainable joint determinant triples to any target, with witnesses and exact counts, in time
$$
                   q^{O_{q,B}(r)}n^{O_{q,B}(1)} .
$$
Thus the cost is polynomial for logarithmic excess over the side, including the case of zero excess. This covers all fixed fields. The summands can have nontrivial permutations and individual stabilizers. We do not require full rank on the three factor lists.

**A list reduction at linear excess.** For $n/100\le r\le n$ one can replace the exponential step by obtaining, for each tensor, just the complete list of projective first-mode arguments giving contractions of rank at most an explicit threshold $D$. With high probability this list has polynomial size. Given these lists the algorithm runs in deterministic polynomial time. It recovers the rank-one terms and the comparisons. No other search primitive is needed. Enumerating the list without its being given can cost exponential time. In particular the polynomial bound for logarithmic excess does **not** extend here to the full linear-excess interval of [Loophole](Loophole.md).

The probabilities concern the structural tests on the source. For sources on the stated event every isomorphic target passes the required tests, and false comparisons are excluded by verification. No guarantee of completeness on inputs outside the source event is asserted.

The problem is [Chen, Grochow, Qiao, Tang and Zhang, Question 1.9](https://arxiv.org/html/2306.03135v2#S1.SS5). The difficulty in extending [Anchors](Anchors.md) is arbitrary independent scalings of the columns. Our signatures use only supports of words and linear dependence of projective messages. Low-weight words in code equivalence are classical, see the [2026 survey](https://home.cit.tum.de/~wvi/survey.pdf) and [An Improved Algorithm for Code Equivalence](https://opencryptology.org/2024/1272). See also [Biasse, Micheli, Prada and Waitkevich](https://arxiv.org/abs/2609.31517) for search with a decision oracle. We prove the probability estimates needed for the signatures and tensor reconstruction here. The small-excess proof uses a three-dimensional projection in the direction of [Kothari, Moitra and Wein](https://arxiv.org/abs/2411.14344). In contrast to the formal character problem in [FormalCost](FormalCost.md) and the associated [OpenAI circuit bounds](https://github.com/openai/math/tree/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Circuit-lower-bounds-for-Hamiltonian-cycle-and-the-permanent-November-24-2026), only point comparisons will be made.

## 1. Random words at a prescribed frequency

Fix $\epsilon>0$. Let $H$ be a $d$-by-$N$ matrix of independent uniform entries, $d\le(1-\epsilon)N$. The word of a projective message $[u]\in\mathbb P(k^d)$ is $u^tH$, up to scalar. Choose an integer $A>B+10$ and write $p_0=1-1/q$. If $q^d\le N^A$ use all messages. Otherwise let $D$ be the smallest integer with
$$
              \Pr(\operatorname{Bin}(N,p_0)\le D)\ge N^A q^{-d}
              \tag{1}
$$
and use just messages of weight at most $D$. Call the messages used the list.

In the threshold case $D/N$ is bounded below by a positive constant. Indeed the number of vectors of weight at most $cN$ is less than $q^{\epsilon N/2}$ for sufficiently small $c$ by the binomial bound. Thus the ratio of the probabilities at $D$ and $D-1$ is bounded, and the expected list size is $\Theta(N^A)$. Membership indicators for distinct projective messages are pairwise independent. Chebyshev's inequality shows that the list has size $O(N^A)$ except with probability $O(N^{-A})$.

Write $\nu=\min(D/N,p_0)$ or $\nu=p_0$ when using all messages. For any fixed $l$ and tolerance $\xi>0$, with exponentially small failure the following holds simultaneously for all independent tuples of at most $l$ listed messages. The empirical joint distribution of their entries at the $N$ coordinates is within $\xi$ in every cell of the product law with independent entries of nonzero probability $\nu$ and each nonzero value equally likely.

To check this, for a fixed independent tuple the words are independent uniform before imposing the threshold. Conditioning them individually to pass preserves independence. If $D/N<p_0$, use the product law with nonzero probability $D/N$ as reference. On the allowed weights the likelihood ratio of the original law to this law is maximal at weight $D$, whose reference probability is at least $1/(N+1)$ by the binomial mode formula. Thus each conditional law is bounded above by $N+1$ times the reference law. For $D/N\ge p_0$ the same polynomial bound follows from a mode at or below $D$ (or an adjacent weight of comparable mass). Apply the elementary bounded-variable exponential tail bound to the reference law and sum over tuples. The expected number of independent listed tuples of length $j$ is $O(N^{Aj})$ since fixed independent messages pass independently. Scaling the representatives just permutes entries of the joint law.

For each ordered pair of distinct coordinates, in the threshold case at least $c_1 N^A$ messages on the list have nonzero entry at the first and zero entry at the second, with total failure $O(N^{2-A})$. Indeed by the conditional weight estimate and exchangeability a passing word has this pattern with probability bounded below. Use pairwise independence and Chebyshev again.

## 2. Matching the lists

Choose a sufficiently large constant $l$ depending on $A,B,q,\epsilon$. In the threshold case choose any ordered $l$ independent listed messages as marks. This is possible by the preceding size lower bound. When using all messages suppose first $d>l$. Partition the coordinate positions by the zero versus nonzero pattern of the $l$ marks, and for each listed message **outside their span** record, for each part, its number of nonzero entries there.

Except with probability $O(N^{-B-2})$ these signatures are pairwise distinct outside the span, simultaneously for every choice of marks. Here are details of the dependence issue. Use the preceding joint frequency estimate with sufficiently small constant tolerance. Every part has size at least $c_2 N$. We may work with fixed independent messages and multiply conditional probability bounds by the polynomial expectations of tuple counts from Section 1.

If the two extra messages are independent modulo the marks, condition on the marks and on both extras passing. Compare the latter two words to the independent product law above at cost $(N+1)^2$. In each part the probability of equal counts is bounded by the maximum binomial point mass $O(N^{-1/2})$ by Stirling's formula, uniformly for $\nu$ bounded away from zero and one. Different parts are independent under the reference law. This gives
$$
                        O(N^{2-2^{l-1}})
$$
for a fixed independent tuple conditional on passing and on good marks.

Otherwise, after rescaling, the second word is $w+v$ where $w$ is the first word and $v$ a nonzero linear combination of the marks. Ignore the test on $w+v$. In at least $2^{l-1}$ parts the word $v$ has at least $c_3N$ nonzero entries. Indeed fix a pivot coefficient of that combination. For each pattern on the other marks choose values in it, then choose a value at the pivot making the combination nonzero. The resulting full value pattern has positive constant frequency by Section 1. In each of these parts the count difference is a sum over $v_i\ne0$ of differences between the indicators of $w_i=0$ and $w_i=-v_i$. Under the reference law the chance of a zero sum is $O(N^{-1/2})$. Condition first on positions taking one of those two values. Except with exponentially small probability there are linearly many such positions and the conditional split is binomial with both probabilities bounded below. Thus the collision probability is $O(N^{1-2^{l-2}})$ including the likelihood ratio for $w$.

Sum these bounds with the factors $O(N^{A(l+2)})$ for independent listed tuples and $O(q^{l+1})$ for combinations. Taking $l$ large proves the assertion.

These tests compare codes up to a common permutation of coordinates and arbitrary nonzero coordinate scalings. Use one source tuple of marks and try every target tuple from the corresponding list. Outside the two spans match the listed messages by signatures, rejecting any mismatch. In the threshold case the matched supports uniquely determine each coordinate image by its incident messages, since removing the marked span costs only $O(q^l)$ messages from the separation bound. Thus we have a polynomial list of candidate permutations.

For the later application we also need all possible matrices $G\in\mathrm{GL}_d(k)$ carrying the columns of $H$ to the corresponding target columns up to permutation and scaling, preserving zero columns. In the threshold case solve the linear line-matching conditions for each permutation. With exponentially high probability the only endomorphisms preserving all source column lines are scalar. Indeed the first $\lfloor(1-\epsilon/2)N\rfloor$ columns span except with exponentially small probability. Take a basis among them. For every pair of basis elements some subsequent independent random column has both coefficients nonzero, again with exponentially small total failure. A diagonal map preserving these lines must be scalar. Thus when an invertible solution exists the linear solution space is a line and all choices are obtained by testing its nonzero members.

In the all-messages case, even when columns coincide, the marks and matched messages outside their span include a basis of messages. Guess their individual scalings at cost at most $q^d\le N^A$. This determines a dual map and hence $G$ by inverse transpose. If $d\le l$ enumerate the whole group directly, including the trivial case $d=0$. In every case retain distinct candidate matrices only. Full row rank may be assumed by conditioning, as its probability tends to one. The algorithms cost polynomial time once the lists are supplied, and deterministic $q^d\operatorname{poly}(N)$ by enumerating the messages. All tests transport under arbitrary changes of row basis and monomial changes of coordinates. In particular no assumption of random scalings on the input representations is made.

## 3. Large excess from one rank list

Suppose $n/100\le r\le n$. Take $H=X=[x_i]$ and $d=n$ in Sections 1–2. Here $d/N\in[1/2,100/101]$. There is a constant $a>0$ such that
$$
                        a\le D/N\le n/N-a .
                        \tag{2}
$$
Indeed for $z=n/N$, the entropy
$$
            H_q(t)=t\log_q(q-1)-t\log_q t-(1-t)\log_q(1-t)
$$
at $t=\min(z,p_0)$ strictly exceeds $1-z$. For $z\le p_0$ this follows from monotonicity and $H_q(1/2)>1/2$, and otherwise from $H_q(p_0)=1$. By continuity the gap persists uniformly a fixed distance to the left. Use Stirling's formula in (1). We have $\nu=D/N$ for large $n$.

**Identifying the list.** Write $Y=[y_i], Z=[z_i]$. With exponentially small failure, for every listed $u$, the image and transpose image of
$$
                    M(u)=Y\operatorname{diag}(X^tu)Z^t
$$
are exactly the spans of the respective columns on the word support $I(u)$. Both sublists are independent. This follows by conditioning on each word of weight $m\le D$ and testing the two independent $n$-by-$m$ matrices for full column rank, then summing with the expected list size.

No message of greater weight gives rank at most $D$, except with exponentially small probability. For weight $m>D$ put $j=\min(m-D,n-D)$. Failure of the active part of $Y$ to have rank at least $D+\lceil j/2\rceil$ costs $q^{-\Omega(j(n-D))}$ by the ordinary random matrix rank bound. Indeed the probability of rank at most $b$ for a uniform $u$-by-$v$ matrix is at most $C_q q^{-(u-b)(v-b)}$ for $b\le\min(u,v)$ by counting image subspaces. Given success the product has $n$ independent uniform columns in that image, so rank at most $D$ has the same upper bound in order of magnitude.
For $m\le n$ the expected number of messages of weight $m$ is at most $O(N^A)(qN)^{m-D}$ by consecutive binomial ratios. For $m>n$ use $q^n$ and $j=n-D$. This proves the claim by summation. Consequently the rank list in the theorem is the word list, even though the supports have not yet been given.

**Exact intersections.** Fix a sufficiently large constant $t=t(q,a)$. For each independent $t$-tuple on the list, write $I_1,\ldots,I_t$ for the supports and $I_*=\bigcap I_i$. With high probability simultaneously
$$
       \bigcap_i\langle y_j:j\in I_i\rangle
               =\langle y_j:j\in I_*\rangle,\qquad |I_*|<a N/3 .
 \tag{3}
$$
The same holds for $Z$. To prove this, condition on the good list of $X$ satisfying the joint frequency estimates of Section 1 for $t$ and a sufficiently small fixed tolerance. Thus the support patterns agree to that tolerance, up to a fixed factor, with independent Bernoulli variables of parameter $\nu$. Take $t$ large enough to ensure the size bound.

Failure of the equality requires coefficient rows $c_i$ supported on $I_i$ with equal images under $Y$ but not all equal. Subtract the first row's entries at the common positions from every row there. The new rows still have equal images and nonzero difference rank $j=\dim\langle c_i-c_1\rangle$. Let $L\le k^t$ be the column space of their array enlarged by the all-ones vector. It has dimension $j+1$ by taking differences, with $1\le j<t$.
For fixed $L$ the number of possible arrays is at most
$$
       q^{\sum_{b=1}^N\dim(L\cap k^{J_b})},
                 \quad J_b=\{i:b\in I_i\},
$$
even ignoring the subtraction normalization. Here $k^{J_b}$ is the coordinate subspace. Each fixed array of difference rank $j$ has equal images with probability $q^{-nj}$. We show the exponent in the count is below $nj$ by a linear margin.

For a Bernoulli pattern $J$ the expectation of $\dim(L\cap k^J)$ is at most $(j+1)\nu$, using $j+1$ independent coordinate functionals on $L$ and counting those in $J$. If $ja\ge2$ this is enough by (2). For the remaining bounded $j$, every coordinate functional is nonzero on $L$ and some functional occurs at least $t/q^{j+1}$ times. Choose it in the independent set. It is forced to zero on the intersection unless **all** its occurrences lie in $J$. The improved bound is
$$
                    j\nu+\nu^{t/q^{j+1}}< j n/N-a/2
$$
for $t$ sufficiently large. The empirical frequency tolerance may now be chosen small enough to retain a positive margin in both cases. Sum over the bounded number of $L$ and the polynomially many tuples. This proves (3).

Additionally $Y$ and $Z$ each have independent columns on every union $I_*\cup I(u)$ for the tuples and list above, by (2), (3) and the uniform matrix bound. This last union bound can be taken given $X$ alone using the size bounds.

**Recovering the factors.** Try each independent $t$-tuple on the rank list. Compute the intersection $F$ of its image spaces. For every listed $u$ the preceding independence gives
$$
             F\cap\operatorname{im}M(u)=
                    \langle y_j:j\in I_*\cap I(u)\rangle .
$$
The algebra of endomorphisms of $F$ preserving all these computed subspaces is exactly the diagonal algebra in the hidden basis on $I_*$. Indeed every ordered pair is separated by some support. Compute this algebra by linear equations and split into common eigenlines by refining successively for a basis of operators, trying all $q$ eigenvalues. Each $j$ occurs in some $I_*$ by the separation lower bound, since more than $q^t$ messages through it include $t$ independent ones. Thus all hidden lines are recovered. The transpose version gives all lines on the other side.

Incidence of each line with each image space recovers its precise support profile. For a column outside the support, independence on adjoining that column follows from the same union assertion using a tuple through that column. Match the two sets of lines by their profiles, unique by separation. Choose representatives and solve linearly for the first factors from $T$. The $y_i\otimes z_i$ are independent with exponentially high probability. Indeed on supports of size $m$ their nonzero linear combinations have rank at least the sum of the two column ranks minus $m$. For $m\le n/2$ it suffices here to use a uniform rank lower bound greater than $m/2$ on each list. For larger $m$ including $m=2n$ one may instead condition on $Y$ of rank at least $n/4$ there. A zero product then has probability at most $q^{-n^2/4}$ over $Z$. The rank lower bounds follow by the uniform matrix bound summed over subsets (use $N^m$ for small $m$), and there are at most $q^N$ coefficient vectors.

All constructions through the recovered lines and supports transport under every comparison. Section 2 now gives a polynomial list of possible permutations using the projective first-mode arguments and their recovered supports. For each permutation solve for the three linear maps taking each column into the assigned line. The endomorphisms for identity matching are scalar on each factor by the same basis argument of Section 2, since $r\ge n/100$. Hence an actual solution in any mode is unique up to scalar. Try all scalars, test the tensor identity and remove repeated triples of maps. This gives the list reduction. Enumerating $q^n$ first-mode arguments costs $q^{O(r)}$ here.

One can also use the recovered decomposition of [Loophole](Loophole.md) on its range. Section 2 shows that after such recovery, finding the polynomial-size low-weight word list of just **one** factor code suffices to remove the TI and graph oracles over any fixed field. This conditional statement does not by itself provide a polynomial-time way to find those words.

## 4. Small excess by a single three-dimensional projection

Now $0\le r<n/100$. Let $X,Y,Z$ denote the factor matrices, each restricted to its column span in independent bases. These spans can be read from $T$ by flattening since all three lists of pairwise products are independent by the argument in Section 3. Write $H_X,H_Y,H_Z$ for matrices whose rows are bases of their kernels in $k^N$, of dimensions $d_X,d_Y,d_Z$. With failure $O(n^{-B-2})$ all three dimensions are at most $r+O_{q,B}(\log n)$ by the matrix rank bound. Conditional on each rank its kernel is uniform. We may use independent uniform check matrices conditioned on full row rank, since basis changes do not matter. Also any two original columns on one side are independent except with exponentially small failure.

Project the first mode to $U=K^3$ over an extension $K/k$, writing $u_i$ for the projected columns. We will use a projection satisfying these two requirements.

1. All $u_i$ are nonzero on distinct lines.
2. For $H=H_Y,H_Z$ with columns $h_i$ and row count $d$, the vectors
$$
                     h_i\otimes \nu_2(u_i)
$$
span $K^d\otimes K^6$, where $\nu_2$ lists the six quadratic monomials. This implies that the $h_i\otimes u_i$ span too, by multiplying a vanishing bilinear equation by a coordinate of $u$ as a formal polynomial.

Use the exterior map on the projected tensor taking a linear map $A:Y_{\rm sp}\to U$ to
$$
               \sum_i (u_i\wedge A y_i)\otimes z_i ,
 \tag{4}
$$
where the subscript denotes the column space and we extend scalars to $K$. We claim that each term vanishes on the kernel. Otherwise the wedges form a list $D h_i$ for a linear map on the check columns of $H_Z$, by the relation with the $z_i$. But $u_i\wedge D h_i=0$ at every position forces $u\wedge D h=0$ identically by the spanning test. Thus $D=0$.

Consequently the kernel consists of all $A$ with $A y_i=c_i u_i$, where
$$
                     \sum_i c_i h_i\otimes u_i=0,
                   \qquad H=H_Y .
$$
These are precisely the consistency equations for assigning the values on the columns. The kernel has dimension $N-3d_Y$, so (4) has rank $2N$. The same argument applies with the last two modes exchanged.

For any line $K v$ of $U$ compute the space of $y$ with $A y\in K v$ for all $A$ in this kernel. Write $y=\sum_i a_i y_i$. Modulo $K v$, the assignment $e_i\mapsto a_i u_i$ annihilates the displayed relations. Hence there is a linear map $D:K^{d_Y}\otimes U\to U$ with
$$
                 a_i u_i\equiv D(h_i\otimes u_i)\pmod{K v}.
$$
In particular $\det(v,u,D(h\otimes u))$ vanishes identically as a polynomial, by requirement 2. For each $h$ the resulting operator of $u$ is scalar modulo $K v$. Indeed add multiples of $v$ to each of two complementary basis vectors. The identity first forces $D(h\otimes v)\in K v$ and then says the induced map on the two-dimensional quotient preserves every line. Its scalar $\lambda(h)$ is linear in $h$. Thus $a_i=\lambda(h_i)$ except possibly when $u_i\in K v$. The check contribution sums to zero in $y$, proving that the computed space is exactly the line of $y_i$ when $K v=K u_i$, and zero otherwise. In particular the common kernel of all $A$ is zero.

Enumerate $K v$ and do the same on the other mode, matching lines by $K v$. This uses only polynomially many lines when $|K|$ is polynomial in $n$. Recover rational representatives from both lists, solve for the first factors from the original tensor and verify. In trying projections require rank $2N$ on both exterior maps, zero common kernels, exactly $N$ nonzero evaluation spaces on matching labels, each a line, and distinct recovered lines on each side. Require independent pair products and exact reconstruction.
These checks ensure the recovered terms are intrinsic on the source event even at the first passing projection. Indeed in any transported presentation with $N$ terms and pairwise independent columns in each mode, rank $2N$ forces all projected labels nonzero and all summand images in (4) in direct sum, since each has rank at most two. Every term therefore vanishes separately on the kernel. Its true column belongs to the space computed for its projected label. Two repeated labels would violate the dimension test. This forces all its lines and their matching, then the terms by independence. In particular different successful projections cannot choose inconsistent matches.

## 5. Finding the projection deterministically

It suffices to use a bounded number of independent groups of columns of $X$. Fix twelve disjoint groups each of size $\lfloor n/25\rfloor$. With exponentially small failure their union is independent in $X$ and each group spans the check coordinates for both other factors. This follows directly by the uniform matrix bound using $d_Y,d_Z\le n/100+O(\log n)$. For the first six groups choose a basis of columns of $H_Y$ in each. Use the other six groups similarly for $H_Z$. Thus there are $m=6(d_Y+d_Z)$ chosen columns of $X$, all independent. Assign to those in each of the six groups respectively the three coordinate vectors of $k^3$ and the three pairwise sums. Their quadratic evaluations form a basis, even in characteristic two. Such assignments suffice for requirement 2.

These columns are unknown. Use the projection construction of [Uncover, Section 6](Uncover.md). If the first space has dimension $e$, take an extension $L/k$ of smallest positive degree with $|L|>e q^m$. Try the maps
$$
                x\longmapsto \sum_{j=1}^e x_j\theta^{j-1}
                           \in L,\qquad \theta\in L .
$$
One is injective on the $m$-dimensional span by counting roots over all nonzero vectors in that span. Postcompose with every $k$-linear map $L\to k^3$. Some composition $P$ realizes the desired assignments. All choices and the field construction by exhaustive irreducible polynomial search cost $q^{O(m)}\operatorname{poly}(n)$.

Use a separate field $K$ of polynomial size to separate the projected lines. Try all pairs $\alpha,\beta\in K$ with $P_0$ given in its first two coordinates by the two corresponding polynomial evaluations as above, and third coordinate zero. For independent columns their two-by-two determinant is a nonzero polynomial in $\alpha,\beta$ by independence of their coefficient vectors. The product over pairs has degree $O(n^3)$, so some choice separates them all. In $P+tP_0$, $t\in K$, each of these determinants stays a nonzero polynomial by the leading term and the required spanning minors stay nonzero polynomials by the constant term. A field of size exceeding $100(n+1)^4$ suffices by root counting, again taking smallest positive extension degree. Enumerating this family finds a passing projection. Nothing here needs an extension of exponential size when $r=O(\log n)$.

## 6. Repeated columns and exact counting

Apply Section 2 separately to the three check matrices, using $d=d_X,d_Y,d_Z$ respectively. For $d=0$ the zero-dimensional map is the only choice. Taking the union of the failure bounds is legitimate conditional on the original ranks. We use the resulting lists of matrices $G$, including when the check columns are zero or repeated projectively. Any reordering or rescaling in the recovered factors acts monomially on the check coordinates, preserving the tests. The rare-list construction by brute force costs $q^{O(r)}\operatorname{poly}(n)$.

In a comparison on the first support write
$$
             f x_i=a_i x'_{\pi i}.
$$
The monomial matrix $M e_i=a_i e_{\pi i}$ must carry $\ker X$ onto $\ker X'$, and this is sufficient for the unique induced support map. Equivalently there is a unique invertible $G_X$ on check coordinates with
$$
                  h'_{\pi i}=a_i G_X h_i
$$
when the domain dimensions agree. This is the matrix identity $H'^t=M H^t G_X^t$ in column notation. Similarly write $b_i,c_i$ on the other two modes. Equality of matched rank-one terms imposes $a_i b_i c_i=1$ by using actual factorizations of the recovered summands. Conversely these conditions suffice for a support comparison. All comparisons match terms by Section 4, and different choices of permutation and scalars give distinct support comparisons because the original factor lines are pairwise distinct.

Try each triple of candidate $G$ matrices. At every source position form the triple of transformed check columns, and on the target use the triple of check columns themselves. Partition by orbits of
$$
                    D_0=\{(a,b,c)\in(k^\times)^3:abc=1\}
$$
on these tuples, acting componentwise. Equal cell sizes are necessary and sufficient. Make one arbitrary match within each cell and pick any valid scalar triple at each position. A cell of size $m$ contributes exactly $m! |\operatorname{Stab}_{D_0}(w)|^m$ choices at a representative tuple $w$. Multiply across cells to get the number.

For determinant bookkeeping compute the subgroup of changes from one such match. On the source, permutations within cells lift by scalar triples taking the corresponding transformed tuples to one another. For each transposition choose one lift, and include the stabilizer at each position acting there alone. These monomial triples generate all source changes fixing the three $G$ choices by precomposition. Indeed they induce the identity on the check coordinates, and after undoing the permutation only the position stabilizers remain. Compute their induced support maps by linear algebra. Close the determinant triples in $(k^\times)^3$, multiplying witness maps in parallel, and translate by the chosen comparison. Every value occurs equally often by the homomorphism property, so divide the computed number by this image size. Sum across the choices of the three $G$ matrices, which do not overlap by uniqueness.

Finally extend the maps from the three column spans in fixed completed bases. In a mode of rank $e$ every support map has $q^{e(n-e)}|\mathrm{GL}_{n-e}(k)|$ extensions. For positive complement dimension the determinant ranges uniformly over $k^\times$ by changing one complement coordinate. In dimension zero use the actual determinant of the full map. This gives exact counts and witnesses in the original bases. All auxiliary enumerations can be capped at their stated bounds, discarding failures on arbitrary targets, since equivalent targets inherit the required tests. This completes the deterministic bound.

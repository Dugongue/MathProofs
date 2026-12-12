# Recovering a hidden flag when no proper nonzero tight subspace survives

Use a fixed finite field $k=\mathbb F_q$. Present an $n$-cube as $T:X\to\operatorname{Hom}(Y,Z)$, with comparisons $hT(x)=T'(fx)g$. For a matrix space $\mathcal M$ acting between two $n$-spaces we call the action strictly expanding if
$$
           \dim\mathcal M W>\dim W\quad(0<\dim W<n),\qquad
           \mathcal M k^n=k^n .
$$
Here $\mathcal M W$ denotes the span of images. The geometric version uses the algebraic closure. We consider the three matrix spaces obtained by choosing each tensor mode in turn as the labels. Transposing the matrices preserves strict expansion by taking annihilators.

## 1. Results

A hidden subspace $H\le X$ of codimension $r\ge1$ carries a triangular pencil of the kind in [Higher](Higher.md). On a complement, add $r$ unrestricted matrices. Neither the subspace, the matrices, nor any flag is supplied. Even a single extra matrix usually destroys every proper nonzero tight subspace on the originally triangular pair of modes.

**Theorem.** For the two models below there is a randomized reduction recovering all comparisons to an arbitrary target with just **one ordinary TI decision over the same field**, on the original unmarked pair. It gives witnesses and counts at every joint determinant triple, hence the special-linear test of [Chen, Grochow, Qiao, Tang and Zhang, Question 1.9](https://arxiv.org/html/2306.03135v2#S1.SS5). The work apart from the oracle is $q^{O(r)}\operatorname{poly}(n)$, polynomial for logarithmically many extra matrices.

Let $m$ be the minimum diagonal block size. For some constant $c>0$ take $1\le r\le cm$. With probability $1-q^{-\Omega(\min\{m,(r+\log n)^2\})}$ over the source entries, all the following conclusions hold.

* Each of the three matrix spaces is **geometrically strictly expanding**. In particular the tight flag calculation of [Higher](Higher.md) applied directly to the full pencil gives only the trivial flag, in every orientation.
* The cube has geometric tensor rank $\Omega(n^2)$, rational slice rank $n$, and analytic rank
  $$
                     n-\log_q\!\left(3+\sum_{j<\ell}(1-q^{-m_j})q^{-r}+q^{-\Omega(n)}\,O(1)\right),
   \tag{1}
  $$
  where $\ell$ is the number of diagonal blocks in the hidden restriction and the error can have either sign.
* For any target, with arbitrary basis changes on both sides, the reduction succeeds except with probability $q^{-\Omega(m)}$ over its coins. It never returns a wrong answer on any inputs, with an option to decline. It can instead be made always correct without declines on every input, with the stated **expected** work for each of these good sources and every target.

After ordinary isomorphism is known, no further decisions are needed. In particular on isomorphic pairs in the good event, finding all comparisons requires no oracle if one accepts a possible decline. The probability guarantee is on a structured source distribution. No conclusion about independent uniform entries of a whole cube follows from the size of its support.

The key step is to certify a flag using only a space of $r+8$ labels. Its intersection with any competing label space of codimension at most $r$ still has dimension at least eight. We require every such eight-dimensional test to force the same flag. This avoids enumerating hyperplanes in a growing ambient space. The use of a simultaneous family of tests has a parallel in [OpenAI, *Adelic comparison for tensors and Hodge filtrations*, introduction](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Adelic-comparison-for-tensors-and-Hodge-filtrations-December-11-2026/paper.pdf). The argument here is by finite vector spaces and matrix algebras.

## 2. Models

Split $Y,Z$ into corresponding blocks of sizes $m_1,\ldots,m_\ell$ with sum $n$ and $b=m_\ell\ge n/2$. Take $X=H\oplus E$ with $\dim E=r$. On $H$ use upper block triangular matrices. Write $D:H\to M_b(k)$ for the last diagonal map, and $A_i$ for the others. All allowed entries on a basis of $H$ are independent uniform, with the one additional restriction in the second model below. On $E$ use independent uniform matrices of full format. Thus the lower blocks, viewed as maps on $X$, vanish on $H$ but are free on $E$.

1. For the first model use $\ell=9$, choosing the first eight sizes as in [Higher, Section 2](Higher.md) with their squares summing to $n-r-r_0$, where $r_0=8$ or $9$ makes this even. Explicitly let $a=\lfloor\sqrt{(n-r-r_0)/8}\rfloor$ and choose four integers $t_i$ with $\sum t_i^2=(n-r-r_0-8a^2)/2$ by the four-square theorem. Take the four pairs $a\pm t_i$. The sizes are $\Theta(\sqrt n)$, with $m=\Theta(\sqrt n)$, and the number of independent entries is $n^3-O(n^{5/2})$.
2. For the second model take two blocks of sizes $\lfloor n/2\rfloor,\lceil n/2\rceil$. Set $A_1$ to zero on a fixed eight-dimensional coordinate space $K_*\le H$, leaving its complementary entries unrestricted. Here $m=\lfloor n/2\rfloor$, with at least $3n^3/4-O(n^2)$ independent entries.

In the first model put $K_*=0$. The minimum rank among nonzero rational contractions in any mode is at least $m-O_q(1)$ on input vectors whose last occupied block precedes the final block, and at least $m-O_q(\sqrt n)$ on the other arguments, with detailed bounds in Section 7. In particular the minimum in the two models is respectively $\Omega(\sqrt n)$ and $n/2-O_q(\sqrt n)$.

We use the block dimensions and $r$ as parameters. They are public functions of $n,r$ for the two models. For polynomial work one can also try all admissible logarithmic $r$ and either model. A completed comparison search only needs a successful certificate on both inputs using the same parameters.

## 3. A uniform bound for eight arrows

We need a strengthened probabilistic version of the flag test in [Higher, Sections 3 and 5](Higher.md). It works with a constant number of labels even over a fixed small field, where an invertible matrix among a fixed list does not have probability tending to one.

**Lemma.** Take eight independent uniform upper block triangular matrices with the given block sizes and a bounded number of blocks. Except with probability $q^{-\Omega(m)}$, their tight subspaces over the algebraic closure are precisely the prefixes, and the normalization test below recovers them deterministically.

For a square tuple of size $u$, first consider its diagonal model of eight independent uniform full matrices $B_i$. A subspace of dimension $j$ over $k$ mapping into another of that dimension costs probability $q^{-8j(u-j)}$ for fixed subspaces. There are at most $O_q(q^{2j(u-j)})$ pairs, giving exponential failure bounds for strict expansion on rational proper subspaces. A failure to span the output also has exponentially small probability.

We explain geometric descent in a form useful below. If a square tuple strictly expands over $k$ and
$$
                         P B_i=B_i Q\ \text{for every }i
 \tag{2}
$$
has only scalar pairs, then it strictly expands geometrically. The function $W\mapsto\dim W-\dim\mathcal B W$ for the matrix space $\mathcal B$ is supermodular, by taking sums and intersections. A positive maximum would have a unique largest maximizer, fixed by Frobenius and defined over $k$. If instead a proper nonzero geometric tight space exists, take one of smallest positive dimension. Sums and intersections of tight spaces are tight. The sum of its Frobenius translates is rational and hence the whole space. Adding translates that enlarge the sum gives a direct sum, by minimality applied to each intersection with the preceding sum. Their image spaces are likewise a direct sum by dimension equality. Projection onto a summand would give a nonscalar pair in (2) over $\bar k$, impossible by linearity.

The scalar-pair bound follows from [Higher, Section 5](Higher.md). For use also with restrictions we detail a shortcut. Conditional only in the sense of considering the event of rational strict expansion, any nonzero pair in (2) must be invertible. Indeed the kernel and the image of $Q$ map into the corresponding spaces for $P$ and their dimensions sum to $u$. A proper nonzero kernel would contradict expansion. The endpoint cases follow by spanning and expansion. For a nonscalar pair, therefore, $P$ has no eigenvalue in $k$, by subtracting a scalar pair. Its largest geometric eigenspace has dimension at most $u/2$ by Frobenius. The subspace of matrices $B$ satisfying $PB=BQ$ has codimension at least $u^2/2$. On each Jordan block of $Q$ of size $a$, the possible image of a cyclic generator lies in $\ker(P-\lambda I)^a$, of dimension at most $au/2$. Sum over the blocks. Thus a union bound over at most $q^{2u^2}$ pairs for the eight matrices suffices.

Now condition on the diagonal tuples being strictly expanding geometrically. Distinct diagonal tuples are inequivalent over $\bar k$ except with exponentially small failure. A nonzero intertwining pair between two strictly expanding square tuples must be an isomorphism, by applying expansion to its kernel and image as above, now on the two different tuples. To spell out the endpoint cases, zero domain image forces zero output image by spanning, and a surjective domain image forces a surjective output image. A nonzero solution to the linear intertwining equations over $\bar k$ supplies a nonzero solution over $k$. Thus we need only count rational invertible pairs between equal sizes, at cost at most $q^{2u^2-8u^2}$ for each pair of positions. Similarly an adjacent extension of sizes $a,b'$ splits only if its eight upper right blocks have the form
$$
                       R C_i-B_i S
$$
for common rectangular matrices $R,S$ and the two diagonal tuples $B_i,C_i$. Geometric solvability of these linear equations implies rational solvability. The probability is at most $q^{-6ab'}$.

Here and below, for a tuple spanning $\mathcal M$ use [Ivanyos, Qiao and Subrahmanyam, Theorem 1.5](https://arxiv.org/pdf/1512.03531#page=7) over a sufficiently large extension of polynomial cardinality to find an invertible $M\in\mathcal M\otimes M_d$ with $d\le n+1$. Such an element exists since no subspace shrinks. Indeed for a subspace in a filtered tuple, the associated graded image contains the images of the graded pieces under their diagonal tuples. The sum of the image dimensions is at least the original dimension. Generate the algebra
$$
                  \mathcal A=\operatorname{alg}(M^{-1}(\mathcal M\otimes M_d)).
 \tag{3}
$$
On each diagonal the normalized algebra is absolutely irreducible. Its generators contain $I\otimes M_d$, since $M(I\otimes M_d)$ is in the matrix space. Hence any invariant subspace is $W\otimes\bar k^d$, and invariance implies that $W$ maps into a space of dimension $\dim W$ under the original tuple. Strict expansion excludes a proper nonzero such $W$. Thus the diagonal algebra is full by Burnside's theorem.

Two normalized diagonal actions cannot be equivalent. Any intertwiner would commute with the simultaneous $I\otimes M_d$ action, so is $S\otimes I_d$. Moving the two diagonal normalizers to the output side gives an output intertwiner, also of tensor form. Indeed the normalized generators indexed by $B_i\otimes C$ on one block and the corresponding matrices on the other give the intertwining equation for every $C\in M_d$. Taking $C=I_d$ and then arbitrary $C$ shows the output map commutes with $I\otimes M_d$ on the span of all images, which is full. This would give equivalence of the original tuples. Likewise any invariant complement on an adjacent two-block quotient must be the graph of $S\otimes I_d$, by the matrix units. Its image by the normalizer projects bijectively to the last output block and contains all the images of the graph under the amplified arrows. The projections of those images span that block by the last diagonal spanning property. The image graph is therefore invariant under $I\otimes M_d$ and has the form of a graph of $R\otimes I_d$. This would split the original extension.

It follows that (3) is the full block upper triangular algebra. For clarity, inequivalence gives the full simultaneous diagonal product by the Chinese remainder theorem for the distinct maximal two-sided kernels. Each adjacent projection has a nonzero strictly upper kernel over its diagonal product, or the product idempotents would give a complement. Multiplying a lift of this block by lifts of the two diagonal projectors isolates it modulo the square of the ambient strictly upper ideal. The full diagonal actions generate the whole adjacent block. Products along paths then generate each successive superdiagonal modulo the next, proving the assertion. This argument over the closure implies dimension equality over the computation field.

The algorithm tests this equality as in [Higher, Section 3](Higher.md). The trace annihilator of the algebra is precisely the strictly upper ideal in this case. Its powers on the input space recover all prefixes in reverse order. Check descent to subspaces over $k$ tensored with the auxiliary $d$-space, the prescribed dimensions, equality of the generated algebra with the full flag algebra, and equality of input and output dimensions on each prefix. The only invariant subspaces of the full flag algebra are its prefixes, and every tight subspace gives an amplified invariant subspace in (3). Thus a passed test certifies the list even on arbitrary inputs. The full algebra also implies that (2) for the entire triangular tuple has only scalar solutions, by commuting with (3) after amplification. This proves the lemma.

## 4. Certifying the deleted directions

Sample a uniform subspace $S\le X$ of dimension $2r+8$. Enumerate its eight-dimensional subspaces. Use Section 3 on each corresponding tuple to propose flags
$$
          0=Y_0<Y_1<\cdots<Y_\ell=Y,\qquad
          0=Z_0<Z_1<\cdots<Z_\ell=Z
$$
with the prescribed dimensions, using the images for the output flag. For a proposed pair form by linear equations
$$
          H_F=\{x\in X:T(x)Y_i\subseteq Z_i\text{ for every }i\}.
 \tag{4}
$$
Require codimension exactly $r$. Choose an $(r+8)$-dimensional $S_0\subseteq S\cap H_F$, which exists by dimension. Require every eight-dimensional subspace of $S_0$ to pass Section 3 with exactly these flags. Stop at a certified pair. If none passes, decline. Both enumerations together take $q^{O(r)}\operatorname{poly}(n)$ time by the Gaussian binomial bound. The constant eight, independent of $r$, is essential here.

**Certificate.** On any input a certified pair is the unique rational pair of these dimensions satisfying (4) with codimension at most $r$. Indeed, any competing space $H_{F'}$ has intersection of dimension at least eight with $S_0$. On any eight-dimensional subspace of that intersection the competing prefixes map into the specified output spaces. There is no shrinkage by the invertible blow-up. Thus all these inclusions are equalities and all prefixes are tight. The test on the intersection forces the prescribed flags and then (4) forces the label space itself. This proves transport under every rational comparison, regardless of sampling choices.

For the models, the common kernel on $E$ of the strictly lower block entries is zero except with probability at most $q^{r-\sum_{i>j}m_i m_j}$. Thus the true flags have $H_F=H$. A random $S$ misses $K_*$ except with probability $O_q(q^{2r+8+\dim K_*-n})$. Conditional on $S$ with this property, every eight-dimensional subspace of $S\cap H$ gives a uniform upper triangular tuple in any fixed basis. The evaluations on $H/K_*$ are on independent vectors. There are at most $O_q(q^{16r})$ such subspaces. Section 3 and a union bound give simultaneous success except with probability $q^{-\Omega(m)}$, choosing $c$ small enough. Now $S\cap H$ has dimension at least $r+8$, so a candidate is proposed and certified.

By Markov's inequality, outside a source exception of probability $q^{-\Omega(m)}$, the conditional sampling failure probability is still $q^{-\Omega(m)}$. For every such source, and any change of bases, the sufficient event in the proof has the same probability since $S$ is uniform. Thus the conclusion holds simultaneously for all isomorphic targets, in the sense of a bound on the coins for each target.

## 5. From the flag to the full comparison

On the recovered $H_F$ take the associated diagonal quotient maps $A_i,D$ and put
$$
                     K=\bigcap_{i<\ell}\ker A_i\quad\text{inside }H_F .
$$
Require $8\le\dim K\le 10+r+\lceil\log_q n\rceil$. In the first model the stack of early maps is a uniform matrix with $n-r-r_0$ rows and $n-r$ columns, so
$$
               \Pr(\dim K\ge r_0+u)\le O_q(q^{-u(r_0+u)}).
 \tag{5}
$$
This follows by counting subspaces on which the stack vanishes. This is the only source of the $(r+\log n)^2$ term in the theorem. The second model gives $K=K_*$ with probability $1-q^{-\Omega(n^2)}$, so for that model the full source bound improves to $1-q^{-\Omega(n)}$.

Require injectivity of $T$ on $X$ and of $D$ on $H_F$. These hold except with probability $q^{-\Omega(n^2)}$ by the unrestricted last diagonal block on all labels. Also require (2) to have just scalar solutions for the eight matrices $D(x_i)$ of an independent list in $K$. Conditional on $K$, the random map $D$ is independent of it. Section 3 and a union bound over all independent eight-tuples in $K$ give the test uniformly with failure $q^{-\Omega(n)}$, decreasing $c$ if necessary. For the entire restricted pencil on $H_F$ the scalar-pair property already follows from the certificate.

Use the ordinary unmarked TI decision. If negative return the empty comparison list. For a positive answer require successful flag certification on both inputs and the stated source tests, declining on failure. The successful flags must correspond. Enumerate the at most $q^{8\dim K}$ guesses $x_i'$ for the images of the eight arguments in the target $K'$. For each solve
$$
                   P D(x_i)=D'(x_i')Q .
$$
If an invertible pair exists, composition with its inverse identifies the solution space with (2), so keep only lines with invertible generators. A generator determines a unique candidate for $f_0:H_F\to H_{F'}$ by solving
$$
                  D'(f_0 x)=P D(x)Q^{-1}
$$
linearly, independently of the common scale. Require invertibility and the guessed images. Solve $hT(x)=T'(f_0x)g$ linearly on $H_F$. Again keep only lines with invertible generators by the scalar-pair property there. Each generator determines at most one full label map $f$, by injectivity of $T'$ and the linear equations $T'(fx)=hT(x)g^{-1}$ on all $X$. Check the extension, invertibility and all comparison equations. Enumerate the nonzero common multiples of $g,h$. This covers every comparison exactly once.

The two samplings and the searches give the claimed work and decline bounds. For instance one can sample subspaces by independent vectors, rejecting dependent lists and declining after $n$ failed attempts. For an always correct version with no declines, try $n^3$ independent rounds and then use exhaustive search on all triples. On each good source and for any target, the chance of reaching exhaustive search is at most $2^{-n^3}$ for large $n$, which absorbs its $q^{O(n^2)}$ cost. A negative unmarked answer ends the computation immediately.

## 6. No tight subspace survives in any orientation

On the originally triangular pair, use the existence of one eight-dimensional subspace identified in Section 4. Over $\bar k$ there is no shrinkage on that tuple and its only proper nonzero tight subspaces are the prescribed prefixes. Each such prefix is destroyed by even the first extra matrix except with probability at most $q^{-m(n-m)}$ for that prefix. Indeed all entries from that prefix into the output quotient would have to vanish. This proves strict expansion.

The other two orientations can be handled on just eight contractions each. Contracting independent vectors of the final input block gives eight independent uniform matrices $X\to Z$, so Section 3 applies. Contracting independent coordinate covectors of the first output block gives eight matrices $X\to Y^*$. In the first model these are unrestricted and independent. In the second model they are independent uniform subject to a fixed zero rectangle of size $8$ by $m$ on $K_*\times Y_1$.

For the latter case take subspaces of $X,Y$ of dimensions $j,n-j$ respectively. Vanishing on their product imposes at least
$$
              j(n-j)-\min(j,8)\min(n-j,m)
$$
independent conditions on one matrix. Indeed the intersection of two product spaces in the tensor product is the product of the intersections, by adapted bases. For $1\le j<n$ the subtracted term is at most $0.6j(n-j)$ for large $n$. For $j\le 16$ use $m/(n-j)$, and otherwise use $8/j$. Thus the eight matrices overcome the $O_q(q^{2j(n-j)})$ choices, proving rational strict expansion except with exponentially small failure. Expansion on even a single input hyperplane already implies spanning. The scalar-pair argument of Section 3 still works. After rational strict expansion is imposed, a nonscalar pair has intertwiner codimension at least $n^2/2$ in the full space and hence at least $n^2/2-8m$ in the restricted space. The same union bound and descent prove geometric strict expansion.

## 7. Quantitative rank bounds

**Tensor rank.** There are at least $n^3/2$ independent free positions. Apply [Higher, Section 6, (5)](Higher.md) to the cubic parametrization by $3nl$ coordinates of a sum of $l$ pure tensors projected to those positions. The bound counts rational image points even with geometric parameters. For $l=\lfloor c_q n^2\rfloor$ sufficiently small, the probability of lying in the image is $q^{-\Omega(n^3)}$ as in Section 7 there.

**Minimum ranks.** Write $p_j=\sum_{i\le j}m_i$. We use that a uniform $a$-by-$b'$ matrix with $a\le b'$ has rank at most $a-u$ with probability at most $O_q(q^{-u(b'-a+u)})$, by counting $u$-dimensional left kernels. The following hold together except with exponentially small failure in $n$.

* For $x\notin H$ the matrix is uniform square, giving rank at least $n-O(\sqrt n)$ for every such $x$ by a union bound. For $x\in H\setminus K_*$ use the sum of ranks of the diagonal blocks to get the same bound, with a bounded number of blocks. For nonzero $x\in K_*$ use the final diagonal block alone to get at least $b-O(\sqrt n)$.
* For $y$ with last nonzero block $j<\ell$, the contraction on a complement of $K_*$ inside $H$ is a uniform $p_j$-by-$(n-r-\dim K_*)$ matrix in the output prefix. Thus all these arguments have rank at least $p_j-3$ by a union bound over $q^{p_j}$ vectors, since $p_j\le n/2$ and $c$ is small. If $j=\ell$ the full contraction is uniform square, giving at least $n-O(\sqrt n)$.
* For any nonzero $z\in Z^*$ the final input block gives a uniform $b$-by-$n$ matrix at fixed $z$. This gives at least $b-O(\sqrt n)$ uniformly.

For the first model $b=n-O(\sqrt n)$, so the large-block bounds there are much larger than $m$.

**Slice rank.** The proof of [Higher, Section 7](Higher.md) adapts as follows. If the slice rank is below $n$, the tensor vanishes on a product of subspaces of $X,Y,Z^*$ of dimensions $a,d,e$ with $a+d+e>2n$. Each nonzero argument of the first subspace then has rank at most $2n-d-e<a$, and likewise in the other modes. Thus $a\ge n-O(\sqrt n)$, since the first space cannot be contained in $K_*$. Also $e\ge b-O(\sqrt n)$.

If the middle space reaches the final block then $d\ge n-O(\sqrt n)$ too. For fixed subspaces, project the middle one to the last block and use a section on its image. The free last column of blocks gives at least $ae(d-n+b)=\Omega(n^3)$ independent zero conditions. A union bound over $q^{O(n^2)}$ triples suffices.

Otherwise let $j<\ell$ be the last block reached. Then $p_j-3\le d\le p_j$. Project the last subspace to the dual of the output prefix of size $p_j$, obtaining dimension $v\ge e-(n-p_j)$, so $v\ge1$ and $a\ge n-v+1$. Intersect the first space with a fixed complement of $K_*$ inside $H$ and use a subspace of dimension $n-r-\dim K_*-v+1$ there. The number of choices of this smaller space, the middle space and the projected dual space is at most $q^{O(nv)}$, since the first space now has codimension $v-1$ in that complement and the middle one has codimension at most three in its prefix. Restrict the middle space further to a section of its projection to block $j$, of dimension at least $m_j-3$. The free entries of that block column impose at least
$$
                 (n-r-\dim K_*-v+1)(m_j-3)v=\Omega(n^{3/2}v)
$$
independent conditions, since $v\le p_j\le n/2$. This excludes the remaining possibilities by a union bound.

**Analytic rank.** Multiply the probability of $T(x)y=0$ for uniform $x,y$ by $q^n$ to get
$$
                  \sum_{y\in Y} q^{-\operatorname{rank}T(-)y}.
$$
The zero vector contributes one. For fixed $y$ in group $j<\ell$ the rank is at most $p_j+r$. For the extra $r$ coordinates the probability of a zero value given any nonzero coefficient vector on them is $q^{-n}$. With those coordinates zero use the uniform prefix on the complement of $K_*$, bounding the probability on $K_*$ by one. Consequently the expected summand is at most
$$
          q^{-n}+q^{-r}\left(q^{-p_j}+q^{-(n-r-\dim K_*)}\right).
$$
Summed over each group, the expected excess above the lower bound $(1-q^{-m_j})q^{-r}$ is at most $q^{-\Omega(n)}$. Markov's inequality thus gives an exponentially small excess with exponentially high probability.

For the final group, condition on the other block columns. Each $q^{n-\operatorname{rank}T(-)y}$ is the kernel size of a uniform square matrix with mean $2-q^{-n}$ and bounded second moment by counting pairs of vectors. Two such variables are independent when the final blocks of the arguments are independent. Thus the group's contribution has mean $(1-q^{-b})(2-q^{-n})$ and variance $O_q(q^{-b})$. Chebyshev's inequality gives exponentially small deviation except with exponentially small failure. Adding all contributions gives
$$
                 3+\sum_{j<\ell}(1-q^{-m_j})q^{-r}+q^{-\Omega(n)} O(1).
$$
This proves the analytic-rank estimate with the finite group-size correction retained.

The certificate uses a codimension-$r$ restriction even though the full tuple has no proper tight subspace. Arbitrary tensors need not admit such a restriction of logarithmic codimension, which is the remaining limitation of this method.

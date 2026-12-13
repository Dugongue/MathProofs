# A conditional Poisson law for two matrices and three additional rows

**Research draft for review.** Let $A$ be a uniform cube over a fixed field $k=\mathbb F_q$, with slices $A(x)$ of size $n$. Write $J=[I_3\ 0]$. For a frame consisting of independent $x_1,x_2,x_3$ and arbitrary invertible $P,Q$, the observation is
$$
       (P A(x_1)Q^{-1},\ P A(x_2)Q^{-1},\ JP A(x_3)Q^{-1}).
$$
Under planting the frame is uniform. Under independence the observation $Y=(M,N,C)$ is uniform independent of $A$. This is the critical model of [Two matrices and three rows as a test for ordinary tensor comparison](../TensorRestrictionThresholds/ThreeRows.md). Both experiments have the same uniform marginal on $Y$.

## 1. The law

The observation has a visible group of symmetries. Apply an invertible change of the three labels sending the first two to combinations of the first two, and the last to a combination with nonzero third coefficient. Apply common invertible left and right changes $S,T$ on the matrices with $JS=R J$ for some $R\in\mathrm{GL}_3(k)$. These operations act on $Y$ using only its displayed entries. Let $H(Y)$ be the order of its stabilizer in this group, counting the actual changes, including scalar symmetries. Write
$$
   \mu_n=\prod_{i=0}^2(1-q^{i-n})\prod_{j=1}^n(1-q^{-j})^2,
   \qquad \lambda_Y=\mu_n/H(Y).
$$
The stabilizer acts freely on matching frames by composition. Let $Z$ count its orbits of matches. Thus the raw frame count is $H(Y) Z$.

**Theorem.** Conditional on $Y$, under independence $Z$ has mean $\lambda_Y$. Its total variation distance to $\operatorname{Pois}(\lambda_Y)$, averaged over $Y$, is $q^{-\Omega_q(n)}$. Under planting the corresponding conditional law is within the same order of error of $1+\operatorname{Pois}(\lambda_Y)$. In particular the optimal distinguishing advantage is
$$
                   \mathbb E_Y e^{-\lambda_Y}+O(q^{-\Omega_q(n)}).
                   \tag{1}
$$
The parameter can be computed exactly from the small observation by a deterministic algorithm of polynomial mean cost under either law. This gives a way to estimate the optimal advantage. It does not give a fast test on a pair.

Counting just the universal scalar symmetries can change the answer by a positive constant. In fact for large $n$
$$
           \Pr[H(Y)>(q-1)^2]\ge c_q>0.
$$
To see this, condition on invertible $M$ and normalize on the right to $I$, leaving two independent uniform arrays $D=N M^{-1}$ and $B=C M^{-1}$. With constant probability $D$ has rank $n-1$ and its kernel line lies in its image hyperplane. Conditional on rank, these spaces are independent uniform by the left and right actions. The rank probability is bounded below by requiring the first $n-1$ columns independent and the last in their span. With further constant probability the kernel generator $v$ satisfies $Jv=Bv=0$. If $w^T$ spans the left kernel, $I+vw^T$ is an invertible nonscalar commuting with $D$ and fixing $J,B$ on the right. Using it on both sides gives the extra symmetry. Since $H(Y)\ge(q-1)^2$ always, (1) consequently exceeds $e^{-\mu_n/(q-1)^2}$ by a positive amount for sufficiently large $n$.

The mean follows by counting frames and multiplying by $q^{-2n^2-3n}$. The conditional density of planting relative to independence is $Z/\lambda_Y$. As $\lambda_Y\le1$, the optimal test accepts if $Z>0$, so the advantage is the independent zero probability. We prove the conditional approximations below.

## 2. Typical pencils

Fix a small constant $\eta=10^{-4}$ and put $d=\lceil\sqrt{\eta n}\rceil$. We allow errors $q^{-\Omega_q(n)}$. The following properties hold simultaneously except with such probability.

1. Every nonzero linear combination of the pencil $M,N$ has nullity at most $d$. The nine rows of $JM,JN,C$ are independent.
2. The stabilizer of the ordered pencil under $(S,T)$ alone has size at most $q^{n+\eta n}$. Its subgroup with $uS=u$ has size at most $q^{\eta n}$ for each nonzero row $u$ in the span of $J$.
3. For every $0\le l\le6$, the number of full-row-rank $3$ by $n$ matrices $U$ with stacked rows $UM,UN$ of rank $l$ is at most $q^{(l-3)n+\eta n}$.
4. The pencil orbit has density at most $q^{-n+o(n)}$ among all matrix pairs.

The first follows by kernel subspace counting and a bounded number of row tests. For the third, at fixed $U$ the stack is a uniform six-row matrix. Rank factorization bounds its rank-$l$ probability by $q^{-(6-l)n+O(1)}$. Sum over $U$ and apply Markov.

For the second, use the rational type estimates of [Three rows, §2](../TensorRestrictionThresholds/ThreeRows.md). We give the details of the additional pointed bound. For fixed $S,T$ denote their arrays of Jordan column lengths by $a,b$, indexed by geometric eigenvalues and positive integers. Let $s=\max a$. The dimension of $SX=XT$ is $\langle a,b\rangle$. There are at most $q^{n-s+o(n)}$ rational types of $S$ at this $s$, and at most $q^{o(n)}$ types per characteristic polynomial. The group centralizer has order $q^{\|a\|^2-o(n)}$, and likewise for $T$. Thus the expected number of stabilizing pairs for uniform $M,N$, summed within two types, costs at most
$$
                    q^{-\|a-b\|^2+o(n)}.
$$
For a fixed type of $S$, the sum over $T$ costs $q^{o(n)}$. Indeed if the gcd of the characteristic polynomials has degree $n-i$, then $\|a-b\|^2\ge2i$ by summing absolute multiplicity differences. There are at most $q^{i+o(n)}$ choices of type for $T$. The gcd has only $q^{o(n)}$ choices since there are subexponentially many divisors of a degree $n$ polynomial over a fixed field. This last estimate follows by separating bounded-degree irreducibles from larger ones and using $b+1\le2^b$ on the latter multiplicities.

Within a similarity class the extra requirement $uS=u$ costs a factor at most $2q^{s-n}$ by averaging over nonzero rows. Hence the two expectations are bounded by $q^{n+o(n)}$ and $q^{o(n)}$ respectively. Markov proves the assertions.

For the fourth property, the pencil is regular except with probability $q^{-n+O(\log n)}$. Otherwise a polynomial kernel vector of $M+tN$, after removing powers of $t$, has a coefficient span $U$ of some dimension $i$ with $MU\subseteq NU$ by the coefficient recursion and $\dim NU\le i-1$ by the top coefficient. Counting $U$ and a containing $(i-1)$-space for both images costs at most $16q^{i(n-i)+(i-1)(n-i+1)}$ against $2i(n-i+1)$ equations.

A regular pencil has at least $q^{n-o(n)}$ stabilizing pairs. For clarity, over the algebraic closure choose $t\ne0$ with $L=M+tN$ invertible. Split the domain into the kernel and image of the $n$th power of $D=L^{-1}M$, and the codomain into their images under $L$. Both splittings are rational. Changing $t$ to $t'$ replaces $L$ by $L[D+(t'/t)(I-D)]$, with the bracket invertible and commuting with $D$, and hence preserves both splittings. In particular they are Frobenius stable, so their reduced echelon bases are rational. On the two blocks respectively $N$ and $M$ are isomorphisms, since $L^{-1}N=(I-D)/t$. On a block of size $b$ normalize that isomorphism to identity. The other matrix has at least $q^{b-o(b)}$ commuting units by the rational centralizer estimate, whose dimension is at least $b$ by the Jordan column formula. This estimate also holds for singular matrices, with the zero primary included. Multiplying the two bounds proves the claim and the orbit density estimate.

All these properties apply after any invertible recombination of the two pencil members, since the ordered stabilizer and the stacked row ranks are unchanged. The extra row independence also applies on adding first or second rows to the third observation by a common rowwise linear combination.

## 3. Three useful probability bounds

Write $\mathcal O$ for any orbit of an ordered recombination of the pencil under the two matrix groups. Throughout this section use the properties in §2.

**One fixed matrix and three rows.** Fix a full rank three-row selector $W$. For a uniform $(D,E)\in\mathcal O$ the probability of any prescribed values of $D,WE$ is at most
$$
                     q^{-n^2-3n+5\eta n}.                    \tag{2}
$$
Write $(D,E)=(P M Q^{-1},P N Q^{-1})$ using the recombined pair and independent uniform changes. Suppose $U=WP$ and the stack $UM,UN$ has rank $l$. Given $U$, the prescribed values specify the action on $Q$ of $l$ independent rows, since $WDQ=UM$ and $WEQ=UN$. Also $Q$ must send $\ker M$ to $\ker D$. For nullity $a\le d$, these conditions give at most $q^{n^2-ln-a(n-a)+la}$ choices. Indeed the kernel condition alone costs $a(n-a)$ linear equations and overlaps the row conditions in at most $la$ equations, as seen by testing the rows on a complement to $\ker M$. Then $PM=DQ$ leaves at most $q^{na}$ choices for $P$. Multiply by the §2 count of $U$, sum over $l$ and divide by $|\mathrm{GL}_n|^2\ge q^{2n^2}/16$. This proves (2) for large $n$.

**Row constraints on changes of basis.** For a fixed input matrix $D$ of nullity $a\le d$ and prescribed $M_0$ of that same nullity, the equation $P D=M_0 Q$ allows at most $q^{n^2+a^2}$ invertible pairs by the preceding kernel count with no row conditions. If also $JP E=C_0 Q$ for any fixed $E$ and the stack $JM_0,C_0$ has rank six, the count is at most
$$
                    q^{n^2-3n+3\eta n}.                     \tag{3}
$$
Enumerate the $q^{3n}$ possible $JP$, use six row conditions and the kernel condition on $Q$, then count $P$ as before.

**Mixing two orbits.** The sum of two independent uniform pairs from two such orbits, plus any fixed translation, belongs to any third such orbit with probability at most $q^{-n+o(n)}$. To see this, all nonconstant Fourier coefficients of the density of one orbit are at most $q^{-n+o(n)}$ in magnitude. In a character with coefficient matrices $R,S$ the linear test on $P$ has coefficient, up to transpose convention,
$$
                     M Q^{-1}R+N Q^{-1}S.
$$
It vanishes with probability at most $4q^{-n+d}$ by testing one column in which $R,S$ are not both zero. Proportional column vectors give the nullity bound and independent ones use two independent uniform vectors conditioned on independence. For any nonzero coefficient on $P$ the character average has size $O(q^{-n})$. Expose all columns except one with a nonzero coefficient. Averaging on the complement of their hyperplane gives zero unless this coefficient annihilates the hyperplane, which has probability $(q-1)/(q^n-1)$. This proves the Fourier estimate. In the convolution against the third orbit indicator the constant contribution is its density. Bound the remaining terms by the Fourier estimate on the first orbit and Cauchy–Schwarz on the other two. Their normalized $L^2$ norms multiply to one since the orbits have equal size. This proves the stated probability.

## 4. A new match overlapping earlier labels

Call a list direct if all its first-mode labels together are independent. Fix a direct list of $m$ frames and condition on their matching $Y$. In this section average their $P_s,Q_s$ independently uniformly. This averaging is valid in expected list counts at fixed $Y$, since a direct list of any specified frames matches with probability $q^{-m(2n^2+3n)}$. The old first labels can be kept fixed. Their first two slices in block $s$ are $P_s^{-1}(M,N)Q_s$. The third slice $D_s$ is independent uniform subject to $JP_s D_s=CQ_s$. On a complement to the old labels all slices are still free.

We bound the probability that some new matching frame outside the old stabilizer orbits breaks directness. The bound is $q^{-\Omega_q(n)}$ uniformly for $m\le\alpha n$ for a sufficiently small constant $\alpha>0$. The bounds below are conditional on any $Y$ satisfying §2, with **one averaged exception** explicitly noted. All linear combinations of old labels may be enumerated at a total cost $q^{9m+O(1)}$, including bounded changes of the two new pencil labels. Fresh directions below cost at most $q^n$ per label. Let $h$ be the rank of the two new pencil labels modulo the old span.

### Rank two

The third new label must be a combination of the two fresh labels and an old vector. There are at most $q^{2n}$ choices before the old coefficients. For every proposed new $P,Q$ the first two matches cost $2n^2$ independent equations, canceling the count of these changes. Afterwards the third condition requires the old part, transformed by $JP$ and $Q^{-1}$, to equal $C$ minus a combination of $JM,JN$.

If the old part uses $D_s$ with nonzero coefficient, its free rows cost $(3-i)n$ equations where $i$ is the intersection dimension of the row spaces of $JP$ and $JP_s$. Averaging over $P$ costs a further factor $O_q(q^{-in})$ by subspace counting. If only old full slices occur, all data in that condition other than $C$ depend only on $M,N$ and the changes of basis. This costs $3n$ equations **on averaging over $C$**. For this term drop the typicality restriction before averaging. Thus the total here, averaged over typical observations with their original weights, is at most $q^{-n+9m+O_q(1)}$.

### Rank one

Recombine the pencil so the first new label is old and the second fresh. The corresponding prescribed matrices are $M_0,N_0$. Expose all old slices. Matching the first slice allows at most $q^{n^2+d^2}$ pairs of changes by §3. The fresh slice costs $n^2$ equations. When the third label is also fresh modulo those seen, it costs $3n$ further equations against at most $q^{2n}$ choices of fresh labels altogether. Otherwise write it as an old vector plus a multiple of the second label. Its condition now has prescribed rows $C_0=C-\beta JN_0$. Apply (3) and pay just $q^n$ fresh label choices. Both bounds have exponential slack.

### Rank zero

Both new pencil labels are old. For any given pair of input slices, the number of changes giving the observed pencil is at most $q^{n+\eta n}$ by the stabilizer bound. Thus a fresh third label costs $3n$ equations against at most $q^{2n+\eta n}$ choices. It remains to consider three old labels.

First suppose some $D_s$ occurs in the new pencil. Recombine so that it occurs only in the second member, and expose everything except that slice. The first matrix and the $JP_s$ rows of the second are prescribed, and all remaining entries of the second are uniform. The number of possible second matrices that could complete this pair into the desired orbit is at most
$$
              |\mathcal O|q^{-n^2-3n+5\eta n}
$$
by (2). Divide by $q^{n^2-3n}$ and use the orbit density. The probability the pencil can match at all is exponentially small. For this case the probability of existence of a matching pencil suffices, irrespective of how many comparisons it admits.

If the two new pencil labels involve only old full slices, consider the two-by-two coefficient matrix on each old block. When one has rank one, recombine to put its contribution only in the second member. Conditional on the others, this contribution is uniform among matrices of its rank, with nullity at most $d$. Its density relative to a free matrix is at most $16q^{d^2}$ by the rank count. The number of completions of any prescribed first matrix to the orbit is at most $|\mathcal O|16q^{-n^2+d^2}$ by uniformity of the first projection on its rank class. Hence a match costs probability at most $q^{-n+2d^2+o(n)}$. When two blocks have invertible coefficients use the mixing estimate. The remaining possibility is just one invertible block.

For all these rank-zero cases a new third slice using some $D_s$ absent from the new pencil can be tested by exposing everything else. For each possible pair of changes put $i=\dim(\mathrm{row}(JP)\cap\mathrm{row}(JP_s))$. For $i\le1$ the free entries of $D_s$ cost at least $2n$ equations. For $i\ge1$ there are at most $q^{\eta n+O_q(1)}$ pairs of changes with such an intersection, since some nonzero row of $J$ after applying $P$ must equal a specified nonzero row combination of $JP_s$. Two such solutions differ by the pointed stabilizer of §2. Thus even $i=2$ costs $n$ equations against this smaller count.

The event of a match of the pencil alone in either of the preceding exponentially unlikely cases suffices to bound the **probability** of any overlapping extension there. For Poisson approximation we use that probability on direct prefixes, as detailed in §5. We do not multiply by the pencil stabilizer on those events. The same convention applies if a third label uses a $D_s$ already exposed in the pencil.

It remains to consider a pencil supported on one old full block $s$. If the third label uses any other block, its contribution is independent of the chosen pencil comparison. If a $D_l$ from another block occurs, average the row intersection with $JP_l$ as in rank two, dropping any further constraints. Otherwise a nonzero full-slice contribution from another block is uniform on its rank class, so its required three rows cost at least $3n-d^2-O_q(1)$ equations in the probability exponent. Both estimates pay for all $q^{n+\eta n}$ pencil changes. A third independent label inside block $s$ must involve $D_s$. The preceding row argument handles $i\le2$. When $i=3$, the new labels differ by a change preserving the first plane and $P P_s^{-1}$ preserves the displayed row space. Thus the two matching frames differ by an element of the full visible stabilizer and represent the same occurrence.

## 5. Counting direct occurrences

In §4 the probability of existence of an overlapping new orbit, conditional on a successful direct list and averaged over its matrix changes, is all that will be required. In particular an exponentially unlikely new pencil was tested once, without counting its potentially many solutions. The direct-list counts at given $Y$ are elementary. For $j$ ordered direct orbits their expected number equals
$$
   \lambda_Y^j\Pr[\text{the labels of }j\text{ independent frames are direct}].
$$
The probability differs from one by at most $q^{-n+3j+O(1)}$ by exposing the columns. Division by $H(Y)^j$ is exact since directness is unchanged by the stabilizer.

There is an important distinction between a probability bound and a bound weighted by the number of new occurrences. To pass from §4 to moments use the following first-failure argument. Take $K=\lfloor\alpha n/3\rfloor$. Call an outcome bad if there exists any nondirect list of at most $K$ distinct successful orbits. For each $j\le K$, the expected number of successful direct $j$-lists times the bad-event indicator is exponentially small, averaged over typical $Y$. In fact start from each such list and append a witnessing list, omitting previously seen orbits. Prior to its first failure of directness this gives a longer direct list of length $m$ between $j$ and $j+K$. Count that list, then apply the **existence** estimate of §4. Each initial list with a witness is the unique prefix of its length in at least one such extension. The direct-list mean is at most one, and the old changes average independently as in §4 because the event depends only on the orbits. The empty initial list handles the probability of the bad event itself.

For the planted conclusion the estimate at $j=1$ is also needed after division by $\lambda_Y$. This division is harmless. On each longer direct prefix its weight is bounded by $\lambda_Y^m/\lambda_Y\le1$. The same observation applies to all positive $j$ in this argument.

Set $X=Z$ on good outcomes and zero on bad ones. For $1\le j\le K$ the preceding bounds give
$$
  \mathbb E_Y\left[
     \mathbf1_{\rm typical}\,
     |\mathbb E[(X)_j\mid Y]-\lambda_Y^j|/\lambda_Y
               \right]\le q^{-\Omega_q(n)} .
$$
Here $(x)_j$ denotes the falling factorial, and the expectation inside is under independence. To recover cell probabilities at $v<\lfloor K/2\rfloor$, use the alternating sums with terms $\mathbb E[(X)_{v+i}\mid Y]/(v!\,i!)$, through consecutive orders $\lfloor K/2\rfloor-1,\lfloor K/2\rfloor$ in $i$. They bracket the cell probability by the alternating binomial identity. The factorial moment of order zero is exact. The Poisson truncation gap divided by $\lambda_Y$ is at most $1/\lfloor K/2\rfloor!$. Weighting the resulting cell errors also by $v$ loses only polynomial factors. The upper tail and its first moment divided by $\lambda_Y$ are exponentially small on average by the factorial moment at $\lfloor K/2\rfloor$, since $x\le(x)_l/(l-1)!$ for $x\ge l\ge1$. Undoing the replacement uses the bad-event bound and its $j=1$ weighted version. Exceptional $Y$ cost only their probability, as both marginal laws on $Y$ coincide. Finally size-biasing the Poisson gives one plus that Poisson. This proves (1) and the conditional laws.

## 6. Computing the parameter

Enumerate the boundedly many changes of the three labels and the boundedly many choices of $R$ in §1. For each, the defining equations for $S,T$ are linear after clearing the right inverse. If the changed observation is $(M',N',C')$ before the two matrix changes, they are
$$
   SM'=MT,\qquad SN'=NT,\qquad JS=RJ,\qquad RC'=CT.
$$
Compute the dimension $b$ of the linear space
$$
             UM=MV,\qquad UN=NV,\qquad JU=0.
$$
Discard inconsistent affine systems and any whose direction dimension exceeds $b$. Indeed given an invertible solution $S_0,T_0$, the map $(\Delta S,\Delta T)\mapsto(\Delta S S_0^{-1},\Delta T T_0^{-1})$ embeds the direction space into this displayed space. Enumerate every remaining affine solution and count those with both components invertible. This is exact on every input and uses polynomial space.

In fact $\mathbb E q^b=O_q(1)$. Group **all** endomorphisms $U,V$ by similarity types as in [Frame testing, §2](FrameTest.md), with nullities $p,r$ and centralizer unit fractions $u_U,u_V$. The two pencil equations contribute, including class counts, at most
$$
 (u_U u_V)^{-1} q^{-\|v_U-v_V\|^2}
 \le (u_U u_V)^{-1} q^{-(p-r)^2},
$$
using the first column at eigenvalue zero of their Jordan arrays. Within a type the constraint $JU=0$ costs at most $4q^{3(p-n)}$ as a probability, by uniformity of the left kernel. The fixed-nullity sums of reciprocal unit fractions in the cited estimate now give
$$
 \mathbb E q^b\le O_q(1)\sum_{p,r=0}^n
       q^{-(n-p)+(p-r)-(p-r)^2}=O_q(1).
$$
This proves polynomial mean cost, including the enumeration of singular solutions.

Consequently a prescribed additive accuracy $\epsilon$ for (1), in addition to the exponentially small approximation error, can be attained with probability at least $9/10$ by averaging $O(\epsilon^{-2})$ independent samples of $e^{-\lambda_Y}$. This estimates a statistical quantity from the small observations alone. Locating or detecting an embedding in the large input remains open.

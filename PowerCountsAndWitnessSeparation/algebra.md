# Direction tests and unions of affine witness languages

## 1. Statements

An NP verifier uses polynomially many binary witness bits. In $\mathcal A$ its accepting set on each input must be empty or an affine flat over $\mathbb F_2$. Existence of an accepted word is the language test. In $\mathcal A_0$ we additionally require a deterministic polynomial-time test for membership in the direction space of the flat, with direction space **zero** on empty instances. These are semantic conditions on all inputs. We use the notation of [Affine witness sets and ambiguity](../UniqueScoresAndIsomorphism/algebra.md). A verifier can be padded to a fixed polynomial witness length by requiring terminal zeros. For a direction test the same zero padding applies. This works also for lengths computed using the oracle.

A useful equivalent form for $\mathcal A_0$ is a deterministic polynomial-time membership test for a hidden **linear** space $H$ of binary vectors. It must either be zero or contain some vector with first bit one. The latter case means yes. Indeed if the affine witness set is $W$ and its prescribed direction space is $V$, take
$$
 H=(\{1\}\times W)\cup(\{0\}\times V).
$$
Conversely the two slices of $H$ give the two tests.

**Theorem 1.** There is one oracle $O$ with both properties below.

1. Some language in $\mathcal A^O$ is outside bounded-error randomized polynomial time with direct access to $O$ and adaptive access to any one fixed language in $\mathcal A_0^O$. In particular $\mathcal A_0^O\subsetneq\mathcal A^O$.
2. There are languages $L\in\mathcal A^O$ and $U\in\mathsf{UP}^O$ with $L\cup U\notin\mathcal A^O$. In particular $\mathcal A^O$ is not closed under binary union.

Here $\mathsf{UP}$ requires a verifier with at most one accepting witness on each input. The first assertion allows the choice of the auxiliary language to depend on the reduction. The second assertion concerns membership itself. Binary union is of course decidable with two adaptive or even nonadaptive calls to the tagged languages.

The main step is a finite-dimensional bound. Its proof uses an intersection of translates and a dimension inequality. The theorem does not establish strict containment or nonclosure for the ordinary unrelativized classes.

## 2. A bound for linear spans indexed by affine flats

Let $L$ be an affine space of dimension $h$ over $\mathbb F_2$. Give each point $x$ a label $v_x$ in a binary vector space of dimension at most $p$, allowing zero labels. For any affine subflat $F$ write
$$
 J(F)=\operatorname{span}\{v_x\mid x\in F\}.
$$
Suppose labels are nonzero on at least a fraction $\delta>0$ of the points, so $p\ge1$. Let $k$ be a positive integer and put
$$
 b=\left\lceil\log_{3/2}(p\,2^k/\delta)\right\rceil+1 .
$$

**Lemma 2.** If $h\ge k(b+1)$, there are $2^k$ pairwise disjoint parallel affine subflats of $L$ whose label spans have a nonzero common vector.

**Proof.** For $r+j\le h$ choose a uniform affine $r$-flat $F$ and a uniform $j$-dimensional linear subspace $T$ of the direction space of $L$ meeting the direction space of $F$ trivially. Let
$$
 I(F,T)=\bigcap_{u\in T} J(F+u),\qquad
 d(r,j)=\mathbb E\dim I(F,T).
$$
In particular $d(0,0)\ge\delta$ since a single nonzero vector has span dimension one. For $r+j<h$,
$$
 d(r,j+1)\ge 2d(r,j)-d(r+1,j).
$$
To see this, write $R$ for the direction space of $F$ and choose a uniform vector $a$ outside $R+T$. The left-hand intersection for $F,T+\langle a\rangle$ is $I(F,T)\cap I(F+a,T)$. Both subspaces on the right are contained in $I(F+\langle a\rangle,T)$. Apply the dimension formula for an intersection and take expectations. Each pair of the new dimensions has the required uniform distribution, since the uniform flag construction is invariant under every affine automorphism of $L$, and these automorphisms act transitively on pairs of the specified dimensions with trivial direction intersection.

Inductively choose $r_j\le jb$ with $d(r_j,j)\ge\delta 2^{-j}$. Use $r_0=0$. For $j<k$ consider the $b$ consecutive steps from $r_j$ to $r_j+b$, all within the allowed dimension bound. Some first step $r\to r+1$ satisfies
$$
 d(r+1,j)\le(3/2)d(r,j),
$$
since otherwise the upper bound $p$ would be exceeded. At that step $d(r,j)\ge d(r_j,j)$ by the choice of the first step. The dimension inequality gives $d(r,j+1)\ge\delta 2^{-j-1}$. Use $r_{j+1}=r$. This proves positive expectation at $j=k$, so some intersection is nonzero. The $2^k$ translates are disjoint by the choice of $T$. $\square$

Thus if a set of at most $q$ points could be assigned to each nonzero vector $v$, meeting every $F$ with $v\in J(F)$, the lemma would fail for $2^k>q$. This hitting requirement is imposed automatically by the first queries of a deterministic membership test, even when its later queries may be adaptive.

## 3. Testing a hidden linear space

A block of oracle positions is indexed by $\mathbb F_2^n$. Its marks are either empty or an arbitrary affine flat. Hold all other oracle positions fixed. Consider a deterministic test on candidate vectors of length $p$, allowed to query this block at most $q\ge1$ times on each vector. Its set of accepted vectors is a linear subspace $H(F)$ for every allowed block $F$, and $H(\varnothing)=\{0\}$. No consistency between spaces on different blocks is assumed.

**Proposition 3.** Let $S$ be the set of positions $x$ for which $H(\{x\})$ is nonzero. Put $h=\lfloor n/3\rfloor$, $k=\lceil\log_2(q+1)\rceil$. For $p\ge1$ and $0<\delta\le1$, if
$$
 h\ge k\left(\left\lceil\log_{3/2}(p\,2^k/\delta)\right\rceil+2\right)
$$
and $|S|/2^n>q(2^h-1)/(2^n-1)+\delta$, the stated tests cannot exist. In particular when $p,q$ are polynomial in $n$, the proportion $|S|/2^n$ is smaller than every inverse polynomial for sufficiently large $n$.

**Proof.** Choose $v_x\ne0$ accepted at the singleton $x$ for each $x\in S$. Its deterministic run there must query $x$ since it rejects on the empty block. Call all other queried positions forbidden for $x$.

Choose a uniform affine $h$-flat $L$ in the block. Conditional on containing $x$, the probability of containing any particular different point is $(2^h-1)/(2^n-1)$. Therefore the expected fraction in $L$ of points $x\in S$ with no forbidden position in $L$ is at least
$$
 |S|/2^n-q(2^h-1)/(2^n-1).
$$
Fix an $L$ for which the fraction is at least $\delta$. Label its good points by $v_x$ and all other points by zero. For every affine $F\subseteq L$ each chosen vector at a good point in $F$ is still accepted on $F$. Indeed its singleton transcript has the same answers. Consequently $J(F)\subseteq H(F)$ by linearity. Lemma 2 gives a single nonzero $v$ accepted on $2^k$ disjoint subflats. Run its test on the empty block. Each such subflat must be hit by some query of this rejecting run. Otherwise the entire run is unchanged. This requires at least $2^k>q$ queries. $\square$

If the test must work on **all** singletons and $q$ is polynomial, the same bound with $\delta=1/2$ requires $p\ge 2^{\Omega(n/\log(n+2))}$, as follows by solving the displayed inequality for $\log p$. This is a lower bound in the oracle model on the width of the vector supplied to the membership test.

### First oracle separation

Use a tagged block as above for each $n\ge1$ and define the unary language by nonemptiness, rejecting nonunary inputs and the empty string. This is an $\mathcal A^O$ language since a proposed mark is itself an affine witness.

At a fresh length $n$, fix a proposed randomized polynomial-time reduction with direct oracle access and a proposed linear representation of the auxiliary language. The reduction uses polynomially many random bits and queries of polynomial length. Include every possible auxiliary query of these lengths, including queries reached only for particular coins or particular replies. If any permitted placement on the fresh block violates the linear-space conditions on any such input, choose it to invalidate the representation. Otherwise the conditions hold simultaneously on every such query and placement.

Fix an auxiliary query. When the answer is no on empty its hidden space is zero there, so Proposition 3 bounds by a negligible fraction the singletons on which its answer can change. This bound is uniform over the queries by using common polynomial bounds on their widths and running times. If the answer is yes on empty, fix a leading-one vector accepted there. Its membership transcript survives all but polynomially many singletons. A direct query changes for at most one singleton.

Fixing random coins, consider the transcript of the reduction on the empty placement. On a uniform singleton the probability of **any** change is bounded by the sum of the change probabilities on this empty transcript, by considering the first difference. The sum is $o(1)$, uniformly in the coins. Averaging over the coins gives an acceptance probability difference of $o(1)$ between the empty placement and the uniform singleton. A solver of error at most $1/3$ on every allowed placement would give a difference of at least $1/3$. Some legal placement defeats the candidate.

## 4. Disjunctions and a strict hierarchy relative to an oracle

For a positive polynomially bounded function $s(n)$ computable in polynomial time from $1^n$, write $\mathcal A^{\lor s}$ for languages represented by a uniform list of $s(n)$ affine tests on length-$n$ inputs. A single verifier takes the input, index and candidate word. Every individual accepting fiber is empty or affine. The answer is yes if some fiber is nonempty. Unused tests can always reject. Superscripts $O$ on a parenthesized class refer to a common oracle.

**Theorem 4.** The oracle of Theorem 1 can be chosen so that for every such $s$,
$$
 (\mathcal A^{\lor s})^O\subsetneq(\mathcal A^{\lor(s+1)})^O.
$$
The extra test in the separating language may be required to be unambiguous. Consequently there is no largest polynomial list bound capturing the union of all these bounds relative to this oracle.

The statement about a largest bound concerns a single prescribed polynomial as a function of the original input length. It allows polynomial-time verifiers of arbitrary polynomial running time. We will see below that all these languages have the unique optimum property.

**Proof.** At a fresh length $n$ use $s=s(n)$ independent rows of $N=2^n$ positions. Each row may be empty or any affine flat. Add one more row, empty or a singleton. The unary language accepts if some row is nonempty. Test each row by guessing a position, giving the claimed upper bound. If a proposed shorter list violates the affine condition on any legal configuration, take that configuration. Otherwise each fiber is always empty or affine. All tests must reject all words on the empty configuration and together must accept every singleton, or we are done.

For each input row select one of the $s$ output tests which accepts on a set of at least $N/s$ of its singleton placements with every other row empty. Two input rows select the same test. One of these rows allows arbitrary affine flats. Call it the first row and call the other the second row. Denote the two sets of singleton positions by $X,Y$. From now on use only this output test. Let $p,q\ge1$ be polynomial bounds for its padded witness length and number of probes.

For each $x\in X$ choose a word $z_x$ accepted when $x$ is the only mark. Each $z_x$ rejects on the empty configuration. Take both of its transcripts, on that singleton and on empty. Some $y\in Y$ appears in the second-row probes of at most $2q|X|/|Y|$ of these pairs, by averaging. Fix this $y$ as the only mark of the second row and discard the affected $x$. Write $X'$ for the remainder, with $|X'|\ge N/(2s)$ for sufficiently large $n$. Each $z_x$ retained is accepted when $x$ is the only first-row mark and is rejected when the first row is empty, all with $y$ fixed.

Let $W_0$ be the witness flat on this new baseline with $y$ fixed and first row empty. It is nonempty by the choice of $Y$. Take an affine basis of $W_0$ consisting of a point $a$ and its translates by a basis of $V_0=W_0-a$. There are at most $p+1$ words. Forbid all at most $(p+1)q$ first-row positions probed by their accepting transcripts. This basis is used in an existence proof only. It need not be efficiently computable.

Choose an affine $h$-flat $L$ in the first row with $h=\lfloor n/3\rfloor$. It can be chosen to avoid the forbidden positions and to contain a fraction at least $1/(4s)$ of good points. Here a point $x\in X'$ is good when $L$ misses every other first-row position probed by the accepting run on $z_x$ with $x,y$ marked. Indeed a uniform $L$ has expected good fraction at least
$$
 1/(2s)-q(2^h-1)/(2^n-1)
$$
by the argument of Proposition 3. Setting this fraction to zero on flats meeting the forbidden set loses at most $(p+1)q\,2^{h-n}$ in expectation. Both errors are exponentially small.

For every affine subflat $F\subseteq L$, mark exactly $F$ in the first row, keeping $y$. The resulting accepting set $W_F$ contains the entire flat $W_0$ because all its basis words survive and $W_F$ is affine. It also contains the words $z_x$ for every good $x\in F$. In the quotient $\mathbb F_2^p/V_0$, label a good point by the class of $z_x-a$ and the other points by zero. The good labels are nonzero because $z_x\notin W_0$. The span $J(F)$ lies in $(W_F-a)/V_0$.

Use Lemma 2 with $\delta=1/(4s)$ and $k=\lceil\log_2(q+1)\rceil$. Its dimension requirement is satisfied for large $n$ because the required dimension is $O(\log^2 n)$. A nonzero common class has a representative $v$ such that $a+v$ belongs to every one of the $2^k$ corresponding witness flats. Indeed $V_0$ lies in all their direction spaces, so **every** representative works. But $a+v$ is rejected on the baseline with only $y$ marked. Its baseline transcript cannot probe all of the disjoint first-row flats. This is a contradiction on legal configurations.

For $s=1$ the unary language is a union of one $\mathcal A^O$ language and one $\mathsf{UP}^O$ language, proving the second assertion of Theorem 1. The general construction gives Theorem 4 once we combine the stages. $\square$

### Combining the stages

Give each source language its own tag. Use an unambiguous encoding of tag, length $1^n$, row number and position so that the address length is at least $n$ and polynomial in $n$ for any fixed source language. Enumerate clocked outer reductions and clocked inner representations, and separately the clocked list verifiers for each $s$. All admissible $s$ are covered by enumerating clocked unary machines with declared polynomial bounds, truncating to these bounds and replacing nonpositive outputs by one. The list lengths here are independent of $O$.

At each stage choose $n$ beyond every previously settled address length, large enough for the current bounds. Hold every other unsettled bit at zero. Fix a legal defeating block and freeze all addresses through the largest length in the block or accessible under the relevant clocks, including inner computations, potential prefix-free padding of addresses and every choice of random coins. Later stages cannot change these answers. Blocks never used are empty. This yields the single oracle and completes Theorems 1 and 4. The requirements can also be interleaved with other fresh-block oracle arguments using disjoint tags.

## 5. Placement between the earlier classes

Write $\mathcal A^{\lor{\rm poly}}$ for the union of the polynomial list bounds. Let $\mathcal M$ require that a yes instance has a unique highest-scoring accepting witness under a polynomial-time score in a polynomially bounded nonnegative integer range. On no instances there is no witness. Unconditionally,
$$
 \mathcal A_0\subseteq\mathcal A\subseteq
 \mathcal A^{\lor 2}\subseteq\mathcal A^{\lor{\rm poly}}\subseteq\mathcal M.
$$
For the last inclusion, guess an index and a canonical description of a nonempty affine subflat of its witness set. A reduced row echelon basis for its directions and a point with zeros at the pivots give a unique code. Check the point and its translates by every basis vector. Affineness guarantees containment. Give priority to a smaller index and within an index to larger dimension. For example use $(s-i)(p+1)+d$ at index $1\le i\le s$ and dimension $0\le d\le p$ in a common padded width $p$. The first successful index has exactly one maximum certificate, the entire witness flat. This proof relativizes.

All polynomial lists can be evaluated using adaptive polynomial-time access to a single $\mathcal A$ language by asking about each indexed test. Thus the [higher score separation](../UniqueScoresAndIsomorphism/structure.md#5-two-obstructions-to-improving-the-witness-descriptions) also gives a relativized strict step from the union of all polynomial list bounds to $\mathcal M$. Its stages can be interleaved with those above. Taking also the [bounded ambiguity separation](../UniqueScoresAndIsomorphism/algebra.md#5-one-oracle-separating-the-levels), we obtain for a single oracle
$$
\begin{aligned}
 \mathsf{FewP}^O
 &\subsetneq\mathcal A_0^O
 \subsetneq\mathcal A^O
 \subsetneq(\mathcal A^{\lor 2})^O
 \subsetneq(\mathcal A^{\lor 3})^O
 \subsetneq\cdots,\\
 \bigcup_{j\ge1}(\mathcal A^{\lor j})^O
 &\subsetneq(\mathcal A^{\lor{\rm poly}})^O
 \subsetneq\mathcal M^O .
\end{aligned}
$$
Here $j$ ranges over positive constants. For the first strict inclusion on the second line use Theorem 4 with $s(n)=n+1$. All constant bounds fit into that smaller bound except possibly on finitely many lengths, whose answers may be hardwired.

The source of the distinction is the extra direction test. With it, a polynomial disjunction inside $\mathcal A_0$ can use a direct sum of the linear spaces and the sum of their distinguished first bits. This sum of bits is a nonzero linear form on the ambient product and can be made the first coordinate by a fixed change of basis. Without a direction test, the quotient argument shows why merely changing the witness representation is insufficient in a relativizing proof. An unrelativized approach would need an additional feature of the explicit verifiers. No ordinary class separation or historical priority claim is intended.

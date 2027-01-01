# Every upper semicomputable real as a projective rank up to integer translation

For a nonempty finite graph $G$, its projective rank $\xi_f(G)$ is the infimum of $D/r$ for $r>0$ orthonormal columns at each vertex in a common space of dimension $D$, with orthogonality across edges. A right-c.e. real has a computable decreasing sequence of rational upper bounds converging to it. Left-c.e. means the reverse, with repetitions allowed in both cases.

**Theorem 1.** For any uniformly left-c.e. sequence $0\le x_i\le1$ and any positive integer $h$, there are computable sequences of nonempty finite graphs $G_i$ and integers $N_i$ such that

$$
\xi_f(G_i)=N_i-x_i.
\tag{1}
$$

The same equality holds under each of the following restrictions separately.

* Each vertex selects columns from a full basis formed on coordinate blocks of four by signed row and column permutations of

$$
  \frac{1}{2}\begin{pmatrix}
  \sqrt{2}&-\sqrt{2}&0&0\\
  0&0&\sqrt{2}&-\sqrt{2}\\
  1&1&1&1\\
  1&1&-1&-1
  \end{pmatrix}.
$$

* Each column has exactly three nonzero entries, two in $\{\pm1/2\}$ and one in $\{(\pm1\pm\mathrm i)/2\}$.
* Each column has exactly four nonzero entries, all in $\{\pm1/2\}$.

Simultaneously the fractional Haemers bound of $\overline{G_i}$ over every field of characteristic two is at least $N_i+h$.

Thus in each model the set of graph values plus arbitrary integers is **exactly** the set of right-c.e. reals. In one direction test fixed dimensions by real closed fields or finite enumeration and take successive minima. For the other direction translate to $[0,1]$ and apply (1) to the complement in one. In particular there is no lacunarity hypothesis on the digits.

The main difference from [The exact degree spectrum](../IndependentTraces/Degrees.md), denoted by D, is that an individual digit of a left-c.e. real need not be enumerable. We let the matrices propose an entire base-four expansion. At precision $m$ we certify the integer represented by the first $m$ digits using many small moduli and a single shared Diophantine witness. All tests at that precision are accessible in depth polynomial in $\log(m+2)$. A branching version of the copying equations pays for this depth. Only one path, the path reading successive digits, needs a sharp discount estimate.

## 1. A short description of a large integer test

We use [Fu, Qin, Xu and Yao, *MIP⁎ = RE and MIP⁎₀ = Π⁰₂ without recursive compression*, version 1](https://arxiv.org/abs/2612.47651v1), denoted by F. We use their indexed tables and unitary matrix models directly.

For $m\ge1$ write

$$
\mathcal A(i,m,Y)\ \Longleftrightarrow\
0\le Y<4^m\quad\text{and}\quad (Y=0\ \text{or}\ Y/4^m<x_i).
$$

This is an enumerable relation on triples. By the [Davis–Putnam–Robinson–Matiyasevich theorem](https://www.scholarpedia.org/article/Matiyasevich_theorem) it has a fixed existential integer presentation, with input variables $i+1,m,Y$. Use four squares for nonnegative variables and introduce intermediates so that only zero, one, equality, addition and multiplication are needed.

Choose a polynomial bound $P_m$ with more than $4m$ primes at most $P_m$. For instance take $P_m=2(10m+10)^2$. Indeed $\binom{2n}{n}\ge 4^n/(2n+1)$ and the exponent of any prime $p$ in that binomial is at most $\lfloor\log_p(2n)\rfloor$ by the factorial formula. Thus $(2n)^{\pi(2n)}\ge4^n/(2n+1)$, which gives the claim. Use **all** moduli $2\le p\le P_m$ in constructing the tests. Only the soundness proof will select primes.

For an input word of $m$ digits let $y$ be its base-four integer and $a_p=y\bmod p$. For each $p$ supply a local integer equation

$$
Y+1=p z_p+(a_p+1).
\tag{2}
$$

The local modules share the global integer $Y$. The following lemma concerns formal word equations on unitaries and predicates on signs read from words. A failed bit pattern $\beta$ on queried words $W_j$ has residual $\prod_j \frac{I+(-1)^{\beta_j}W_j}{2}$, with a factor of two in each denominator.

**Lemma 2.** There is one family of finite lists for $i,m$ with a fixed bounded number of letters per test. The list consists of unconditional tests and tests indexed by $(p,a)$, $2\le p\le P_m$, $0\le a<p$. Use the latter only at $a=a_p$.

1. When $\mathcal A(i,m,y)$ holds, the active tests admit real signed permutation unitaries satisfying all equations exactly, with every queried bit word diagonal of signs.
2. Otherwise, for every dimension $D$ and every assignment of the unitaries, some active residual has rank at least $\gamma D$ for a constant $\gamma>0$ independent of $i,m,y$.
3. Each test has an index of length $O(\log(i+m+2))$ bits from which its validity as an index, its form, the guard $(p,a)$ if present and the names of its letters can be determined in time polynomial in this length bound. Letter names have the same length bound. Neither the input digits nor $y$ are used in this indexing.

**Proof.** First consider arithmetic tables. Use the [rational scaling, products and integrality checks of F, §§4.1–4.5](https://arxiv.org/pdf/2612.47651v1#page=21) for the global integer system. Pin the two positive parameters $i+1,m$ by separate copies of the public progression test of §4.2.4, (13)–(15). Leave $Y$ unpinned. For each $(p,a)$ use a separate copy of the tests for (2) with local variables for $p,a+1,z_p$ and arithmetic intermediates. Pin the two local positive parameters by the same progression tests. Share the scale $d$ and the outer phase tables and real representative for the scaled $Y$ across all these systems. In particular no local module is allowed its own copy of the input $Y$.

Here are the precise features of F's proof needed for this use of its arithmetic tests.

* For any fixed finite system of the indicated integer equation forms, §4.5.1 decodes the scalar frequency from the third row of the character test (8), choosing its real lift by the representative bin. This depends only on that variable's own tables. Lemma 4.3 and §§4.5.2–4.5.3 give the product and integrality conclusions with common nonzero $d$, using $d+a^2=1/32$ to exclude zero. Thus the decoded integer is the scaled frequency divided by the decoded $d$. The argument for a positive prescribed parameter $q$ in §4.5.4, (19), uses the three progression comparisons for that parameter with the scaled variable and $d$. It is uniform in $q$ and uses no property of a machine beyond the required equality to $q$. Applying this argument a fixed number of times pins all four parameters in a global system with **one** local module. There is a fixed positive tolerance for the failure of each test type of such a system, using the stated public index averages. Below it the decoded integers satisfy all its equations. This follows by taking the minimum of the tolerances in those arguments for the fixed list of equation forms.
* For a simultaneous integer solution use §4.4. Choose the common scale sufficiently small for every scaled variable and every progression in this finite list, then a common outer denominator. The inner scales and periods may likewise be chosen simultaneously by finiteness, taking a common multiple of periods as there. The shared phase tables are identical. All comparisons pass pointwise. Unused local tables can be filled arbitrarily.

Use a fixed finite collection of table families, with separate indices within each family for the public parameters and copies. The internal coordinate maps, offsets and predicate types stay fixed. For soundness consider the distribution giving uniform weight to **primes** $p\le P_m$ and using the local module $(p,a_p)$, with the public sampling of §4.2.4 within that module. Keep each fixed global test type separately. If the mean failure for every type tends to zero along any sequence, then for all sufficiently late terms the global tests and the local tests for more than half the primes are simultaneously below the fixed tolerance, by averaging over primes and a finite union bound. The same global $Y$ works at all those primes by the shared frequency decoding. Consequently $Y-y$ is divisible by more than $2m$ distinct primes. Since both integers belong to $[0,4^m)$, they coincide.

Now use the indexed unitary tests of [F, Definition 8.13, (177)–(184)](https://arxiv.org/pdf/2612.47651v1#page=74). Choose the index sets including all possible modules before choosing any residues. Impose (i)–(v) unconditionally for all the indices, and (vi) for each local or global test instance with its indicated guard, taking every reference label $h$ of the finite addressing group. For completeness, the exact table construction of Corollary 5.24 and Theorem 8.14(i), including (185), (186), (190), gives the word equations and diagonal bit words. The construction uses signed permutations in the odd-function basis of Appendix A.6, (233)–(235), as explained in [Three coordinates suffice, §2](../Instant/Rank.md). This includes the unused tables since they too are functions of their prescribed coordinates.

If the maximum normalized rank of active residuals tended to zero on false inputs, so would each mean squared error required by Theorem 8.14(ii) for the prime distributions above. Indeed the residual operator norms are bounded, and the numbers of factors and forbidden patterns per predicate are bounded. Corollary 5.24 would then give arithmetic tables along a subsequence with vanishing failure for each of these averaged types, contradicting the preceding paragraph. This proves the uniform rank gap.

For the indexing assertion, the number of slots of each kind is polynomial in $i+m+2$. A tuple of indices for the module, progression position, fixed equation type and bit position suffices for all table names. Use rectangular arrays padded by unused slots, so flattening the indices needs only integer arithmetic. The public addresses in F, (161)–(164), are three-by-three matrices over residues modulo a power of two of bit length $O(\log(i+m+2))$. Checking determinant one, multiplying these matrices and writing the word labels in (173)–(184) all take polynomial time in that bit length. Global group presentations and predicate forms are fixed. Index all possible local checks by these parameters, including the bounded tuples of progression indices and reference labels. Uniformity needs neither a prime list nor the value of a single digit. $\square$

## 2. Reading digits and isolating one prefix

Use the following infinite list for the moment. All names denote unitaries. A bit sign $s$ is tested by $s^2=I$, and its true event is $(I+s)/2$. For each $t\ge1$ give three such signs for the assertions that digit $t$ is at least $1,2,3$, respectively. Require the true events to be nested in that order, and all digit signs to commute. A prescribed digit is a Boolean pattern on its three signs.

For every $m$ take fresh letters for Lemma 2. The residue at each modulus can be specified by further bit signs $R_{m,p,t,a}$ for $0\le t\le m$, $0\le a<p$. Require the event for $R_{m,p,0,0}$ to be true and impose the implications

$$
(R_{m,p,t,a}\ \text{true})\ \land\ (\text{digit }t+1=j)
\ \Longrightarrow\
R_{m,p,t+1,(4a+j)\bmod p}\ \text{true}.
$$

Require these auxiliary bit signs for the same $m$ to commute with one another and the first $m$ digits. Guard the local tests of Lemma 2 by the corresponding final residue event, placed on the right. Require the residue signs and first $m$ digit signs to commute with all its letter unitaries. For every predicate in that lemma we may also impose unconditionally that its queried words square to identity and commute within the predicate, by the diagonal completeness assertion. These extra tests do not enter its soundness proof.

All Boolean requirements mean that products of the specified sign projections for forbidden patterns vanish. Thus every condition has bounded expression size in the named letters. Assign to precision $m$ all the tests involving its own module and the digit checks through position $m$. The short index property of Lemma 2 persists.

**Lemma 3.** In a space of dimension $d$, suppose at each precision $m$ the ranks of these residuals are at most $e_m$, where $e_m$ is nondecreasing. Write $B_{t,j}$ for the true event expression of digit threshold $j$ at $t$. Then

$$
\sum_{t\ge1}4^{-t}\sum_{j=1}^3\operatorname{rank}B_{t,j}
\le x_i d + C\sum_{m\ge1}4^{-m}(m+1)^2 e_m .
\tag{3}
$$

The constant is independent of the dimension. For every finite list of tests and digit positions there are signed permutation realizations passing those tests with scalar signs for the digits of $x_i$, using the expansion ending in threes at a positive terminating number.

**Proof.** The latter expansion makes every positive truncated fraction strictly smaller than $x_i$, including when $x_i=1$. At zero use all zeros. Set the residue signs to their actual truth values and use Lemma 2, passing to common multiples of the finitely many dimensions.

For the estimate, repair each digit sign to a reflection on the kernel of its square defect and extend by identity on the orthogonal complement. This costs rank at most $e_t$ per sign at $t$. It changes the left side by at most $3\sum4^{-t}e_t$ and multiplies the residual bounds by at most an absolute constant. In what follows digit events are genuine projections.

For any digit prefix of length $m$, let $H$ be the intersection of its $3m$ prescribed sign subspaces. A unitary $U$ commuting with each of those projections to rank $O(e_m)$ has leakage from $H$ of rank $O(m e_m)$. Indeed, if $P_H$ is the projection onto $H$ and $P_j$ are the prescribed projections, the map $v\mapsto((I-P_j)v)_j$ has kernel $H$. Apply it to $UP_H$ and use the commutators. Hence the compression of $U$ to $H$ differs from a unitary there by rank $O(m e_m)$ by singular value decomposition. The opposite leakage has the same bound, by applying the argument to $U^*$. In particular a product of bounded length compresses to the product of the repaired compressions with rank error $O(m e_m)$.

Write $y$ for the prefix integer. For each modulus the correct residue event at step $t$ acts as identity on $H$ up to rank $O((t+1)e_m)$. This follows by induction from the implication tests, writing the digit factors on the right so they act exactly on $H$. Alternatively commute the factors into that order for bounded cost. At $t=m$ remove the true guard on $H$ with that error. Compressing the active tests of Lemma 2 and repairing their letter unitaries now gives

$$
\neg\mathcal A(i,m,y)\quad\Longrightarrow\quad
\dim H\le C_1(m+1)e_m.
\tag{4}
$$

No sum over moduli is needed. The rank gap in Lemma 2 bounds the maximum residual.

We give the trace accounting to explain why there is no factor $4^m$ in (3). Start with the full space and split **only** the intersection for the prefix agreeing with the chosen expansion of $x_i$. At the next digit $m$ intersect successively with each of its three projections and their complements, retaining both children. The space omitted when splitting a current intersection $J$ by $P$ has dimension $\operatorname{rank}((I-P_J)P P_J)$. Indeed the kernel of this map inside $J$ is the direct sum of $J\cap\operatorname{im}P$ and $J\cap\ker P$. By the same leakage estimate the loss is $O(m e_m)$ per split. There are at most seven splits. The nonnested patterns have dimensions $O(e_m)$ by their prohibitions. Each valid larger digit gives an intersection of dimension $O((m+1)e_m)$ by (4), since its truncated fraction is at least $x_i$ and is positive.

Compare the trace of $\sum_{t\ge1}4^{-t}\sum_j B_{t,j}$ with $x_i$ times dimension on each departing space. Earlier digits agree exactly. A smaller digit has no positive excess, because even the maximum remaining tail is $4^{-m}$. On a larger digit or any omitted space the positive excess is at most $4^{1-m}$ times its dimension, using the earlier agreements. Traces add over orthogonal decompositions without any invariance assumption. After $m$ steps the still agreeing space has excess at most $4^{-m}d$. Summing and passing to the limit proves (3). $\square$

## 3. Reaching each test in short depth

We next implement the named letters by words in a fixed finite tuple. This section concerns access to a test, independently of the discount used for reading digits.

Use a shift $T$, a doubling permutation $V_*$ with relation $V_*TV_*^{-1}=T^2$, and two reflections $D_*,X_*$. At address $j\ge0$ put

$$
w_j=(T^j D_* T^{-j} X_*)^2.
$$

Use $w_{4(t-1)+j}$ for digit $t$, threshold $j=1,2,3$. Give all other names injectively encoded positive multiples of four, using binary tuple coding with lengths, reserving two addresses per general unitary, which is read as the product of their words. The address lengths in bits are $O(\log(i+m+2))$ at precision $m$.

Any finite prescription from Lemma 3 is possible up to common amplification. Every signed permutation is a product of two signed permutation reflections. On a signed cycle use axes $e_j$ with $e_{j+k}=\epsilon e_j$ for its length $k$ and cycle sign $\epsilon$. Reversal $e_j\mapsto e_{-j}$ conjugates the cycle to its inverse. Now take an odd cyclic tensor product with more sites than the largest address, two equal summands per site, and set $D_*=\bigotimes_j\operatorname{diag}(s_j,I)$ for the prescribed reflections $s_j$, filling unused sites by identity. Let $X_*$ swap the two summands at zero. Let $T$ move site $j$ to $j-1$ and $V_*$ move site $j$ to $2j$ modulo the odd length. Squaring in $w_j$ cancels all sites except zero, where it gives $\operatorname{diag}(s_j,s_j)$. Thus all words act on the same data factor and all required diagonal bit words stay diagonal. On arbitrary inputs the address words are unitaries, which is why bit squares were tested.

**The checking program.** There are two transition choices, 0 and 1. On a path read a self-delimiting proposal for $m$ and a test index at that precision. With initial parameter $i$, check the syntax, obtain the bounded list of names and their addresses by §1 and §2, then assemble the test in a fixed number of registers. On an invalid proposal make no report. Each valid test has a path to a report state of length at most

$$
L_{i,m}=C(1+\log_2(i+m+2))^k
\tag{5}
$$

for fixed positive integers $C,k$. After the report enter an idle state. During deterministic steps ignore the transition choice. No branch of this program consults a proposed matrix value.

Here and below a program is just a finite description of polynomial transition expressions. We give the implementation details because ordinary unary simulation would not give (5). To form $T^j$ from the binary digits of $j$, start at identity and replace $U$ by $V_* U V_*^{-1}T^\epsilon$ on reading bit $\epsilon$. Form an address word by the displayed expression. The remaining operations on binary strings use two stacks and finite control. A stack is an integer with initial bottom marker 1. Push by doubling and adding a bit, read the low bit by parity, and pop by subtracting that bit and halving. Emptiness is tested by decrementing once, testing zero and restoring. The parameter $i$ can be supplied as the initial counter $2^{\lfloor\log_2(i+1)\rfloor+1}+i+1$, with a leading marker before the binary string for $i+1$. Reversing a string into a spare stack costs linear time. These operations simulate a binary tape by the two stacks on either side of the current symbol. Thus the polynomial bit time in Lemma 2 suffices.

Use the static counter relations of [Universal, §5](../RankHigh/Universal.md) as in D, §3. They have reflections $A,B$, unitaries $L,R,V$, and with $A_n=L^nAL^{-n}$ they require

$$
AB=-BA,\quad [A_1,B]=[R,L^2]=[R,B]=[V,A]=[V,B]=0,\quad
RA_1R^{-1}=A_3,\quad VLV^{-1}=L^2.
$$

A register containing $n$ has intended value $C'=L^n$. The zero event is $(I-(C' A(C')^{-1}B)^2)/2$. With residual ranks at most $\eta$ it differs from $[n=0]I$ by rank $O((n+1)^2\eta)$, by the odd increment and doubling estimates of that section. Add a reflection $J$ and $LJL^{-1}=-J$. The even event $(I+C'J(C')^{-1}J)/2$ differs from $[n\text{ even}]I$ by rank at most $n\eta$ by telescoping. In the finite models of Universal, §5 the sector indices are elements $g$ of finite subsets of the dyadic permutation group, and $L$ acts, away from the boundary, by left multiplication by the translation by one. Put $J(g)=(-1)^{\lfloor g(0)\rfloor}$. This gives the new relation off the same negligible boundary. Both test words are diagonal signs everywhere on intended powers, since sector permutations preserve the attached bit strings, $A$ is a bit flip and $B$ is a bit phase.

Use multiplication by $L^{\pm1}$ for unit changes, conjugation by $V$ for doubling and conjugation by $V^{-1}$ for halving an even number. Wrong parity is never purposely halved. For an intended value $n$ these latter changes cost $O((n+1)\eta)$ by telescoping the doubling relation. The same estimate applies to the address shift. In $\ell$ steps all intended counter and shift exponents are at most $C_i 2^{O(\ell)}$. Thus each intended step makes rank error at most $C_i C_0^\ell\eta$ for fixed $C_0$. This is sufficient even for the longest registers.

## 4. A branching system with one exact discount

The tuple $\mathbf Y$ contains all static data, unitary registers, the state partition, a flag event $W$ and three further unitaries $Z_1,Z_2,Z_3$. Include adjoints. On the initial tuple $\mathbf Y^0$ set the registers and control to their initial values, $W=I$ and $Z_j=T^jD_*T^{-j}$. Keep the static letters unchanged. Use three updates $f_b$, $b\in\{0,1,*\}$.

* On 0 and 1 run the checking program, put $W=0$, and reset the $Z_j$ to their initial values.
* On $*$ reset the checking program to its initial values, leave $W$ unchanged, and replace $Z_j$ by $T^4 Z_jT^{-4}$.

For a checking transition each branch event is its source state times the zero or parity condition if required. Update a register by summing the branch words multiplied on the right by the corresponding events. Incoming event sums update the state. This gives finite polynomial expressions exactly as in D, §3. In a report state impose the indicated zero residual on that state by multiplying on the right by the state event. Write $g$ for any of these finitely many expressions. Require three readout events

$$
E_j=\frac{I+(Z_jX_*)^2}{2}\,W,\qquad 1\le j\le3.
\tag{6}
$$

Partition identity into a root $F$ and three tails $T_b$. For each $b$ use a **separate** partition $(Q_{b,l})_{l=1}^4$ of the whole identity. Introduce unitaries $u_{b,l}$ and set $U_{b,l}=u_{b,l}T_b$. Require $U_{b,l}U_{b,l}^*=Q_{b,l}$. Impose for every tuple entry $Y$

$$
[F,Y]=[T_b,Y]=0,\qquad YF=Y^0F,\qquad
\Phi_b(Y):=\sum_{l=1}^4U_{b,l}YU_{b,l}^*=f_{b,Y}(\mathbf Y).
\tag{7}
$$

All equations include adjoints. Copying data and readouts are outside the tuple. The following is the needed linear estimate, where $D$ denotes ambient dimension.

**Lemma 4.** With every residual of rank at most $\eta$, one has

$$
\sum_{j=1}^3\operatorname{rank}E_j\le x_i D+K_i\eta
\tag{8}
$$

for constants with a computable majorant in $i$. There are signed permutation and coordinate event models with $\eta=o(D)$ and left side $x_iD+o(D)$.

**Proof.** Take tuple unitaries and events exact individually. If necessary this costs $O(\eta)$ per symbol by singular value decomposition or taking Hermitian parts and rounding outside the kernel of the projection defect. Partitions can be made exact at the same cost by successively intersecting images with earlier kernels and filling the last complement, as in D, §1.

Write $d$ for rank. The row of $U_{b,l}$ and its adjoint are inverse to rank $O(\eta)$ between four copies of $T_b$ and the whole space, by inserting the final projections in the cross terms. Thus for any $M$,

$$
d(\Phi_b(M))=4d(T_bMT_b)+O(\eta),\qquad
d(T_b)=D/4+O(\eta),\qquad d(F)=D/4+O(\eta).
$$

For a polynomial expression $p$ with $s$ nodes, replacing each tuple entry by its diagonal blocks on the root and tails costs $O(s\eta)$ by commutation and telescoping. On those diagonal blocks $\Phi_b$ respects products up to rank $O(\eta)$ per multiplication by the row identities and is unital to the same accuracy. Consequently, as in D, §3,

$$
d(p(\mathbf Y))=
d(Fp(\mathbf Y)F)
+\tfrac{1}{4}\sum_{b}d((p\circ f_b)(\mathbf Y))+O(s\eta).
\tag{9}
$$

The same calculation gives rank distance $O(s\eta)$ between $\Phi_b(p(\mathbf Y))$ and $(p\circ f_b)(\mathbf Y)$. In particular if $d(g(\mathbf Y))\le\eta$, the residual of $g$ after any specified string of $\ell$ updates has rank at most $C_i C_2^\ell\eta$. Indeed, adjoin transitions by substitution at the input of the current expression, starting with the last transition. Its size grows at most exponentially and each application of $\Phi_b$ multiplies rank by at most four. The constants can depend on the fixed program and its initialization.

On the root one may replace the starting tuple by its initial values in these expressions, at cost at most exponential in $\ell$ times $\eta$, by (7) and block diagonal replacement. Compress the static letters there, repairing the compressions to actual unitaries or reflections at cost $O(\eta)$ by their off-diagonal rank bounds. They still satisfy the static relations to rank $O(\eta)$. By the step estimates in §3, evaluating the intended computation on those static letters changes the result by at most $C_i C_3^\ell\eta$. In detail, the previous error is multiplied at each step by at most the maximum number of leaves in one update, and the added error is at most exponential in the step number times $\eta$. Apply this to the path of (5) for each proposed test. Thus on the **same** repaired static letters on the root the infinite list of §2 holds with

$$
e_m=C_i\exp\big(C_i(1+\log(i+m+2))^{k}\big)\eta
\tag{10}
$$

after increasing constants. In particular $\sum4^{-m}(m+1)^2e_m=O_i(\eta)$. The bound concerns one path at a time. No summation over all paths is used.

For the readout take the expression in (6) and substitute $n$ star transitions. After collecting adjacent powers this is

$$
p_n=\frac{I+(T^{4n}Z_j T^{-4n}X_*)^2}{2}\,W.
$$

Its length is $O(n+1)$ and both other substitutions vanish because the flag goes to zero. Its root block agrees to rank $O((n+1)\eta)$ with $B_{n+1,j}$ on the repaired root letters, by the starting equations and telescoping powers. Formula (9) gives

$$
d(p_n(\mathbf Y))=d(B_{n+1,j})+\tfrac{1}{4}d(p_{n+1}(\mathbf Y))+O((n+1)\eta).
$$

Since all ranks are at most $D$, summing gives

$$
\sum_j d(E_j)=4\sum_{t\ge1}4^{-t}\sum_j d(B_{t,j})+O(\eta).
$$

Use Lemma 3, (10) and $4d(F)=D+O(\eta)$ to prove (8).

All growth bounds have computable integer majorants. Expression lengths give the telescoping constants. For (10) the tail can be bounded by a geometric series once $C_i(1+\log(i+m+2))^k$ is below $m\log 2$ and stays below it, with an effective threshold by elementary growth. One fixed integer larger than $\gamma^{-1}$ in Lemma 2 suffices for the entire family, by the uniform gap. Existence of this integer is enough for existence of the computable sequences in the statement.

For the witnesses use the tree of transition strings of length at most $s$, with $4^{s-t}$ copies of a common space at every node of depth $t$. Choose the finite address prescription of Lemma 3 for all tests actually reached, including all names needed by them and the first $s+1$ digits. Tensor with the finite counter models of §3. Put the intended configuration at each node, with the flag true precisely on all-star paths including the empty path. The root and tails are the empty node and the nodes ending in the respective last letter. For each $b$ map each copy of the $b$-child to one of its four distinct parent copies for each $l$, matching by identity. These partial maps extend to permutations. For a fixed $b$ the ranges miss only depth $s$, which has relative size tending to zero by the ratio $3/4$. Each copying equation holds away from this boundary up to the counter error, made arbitrarily small for each finite tree. The root and report equations hold by construction. Set the readouts as in (6). The depth-zero weight tends to $1/4$, and the unique all-star node at depth $n$ has weight $4^{-n}$ times this root weight. Thus the normalized sum tends to $x_i$. $\square$

## 5. Turning the estimate into an ordinary graph

We use the masked word checks and layer construction of [Algebraically independent ranks from one three-entry pattern, §§4–7](../AllOrders/Ranks.md), as in D, §4. We specify the interface because arbitrary matrix polynomial tests need not have the required block bases.

The available operations are word equalities, Boolean tests on commuting sign masks, comparisons of words on such masks and a binary question reading a mask. They use the fourfold square construction with identity on the left vertical edge. Here are all required uses.

1. Require static word equations, using a sign forced negative for $-I$. Name the state, flag, root, tail, range and readout masks. Name the two counter test signs by their word formulas. They are diagonal in the intended models even at the sector boundary. Impose the partitions, and commutation of the masks used together. Use transported masks for range equations and invariance under a unitary for its commutation with a mask.
2. For a register the left side of a copying equation is the sum of the words $u_{b,l}Yu_{b,l}^*$ on the disjoint masks $Q_{b,l}$. This uses commutation with $T_b$. The right side uses a word on each branch mask. Compare the words on all intersections. For a state or flag compare the union of the transports of its tail intersection with the prescribed Boolean update. Initialization uses comparisons on $F$.
3. At each report state compare the sign words needed as masks with fresh sign names **on that state**. Require these names to commute with the state and with each other when used together as Boolean inputs. They can be identity elsewhere. In particular this applies to all threshold, residue and queried bit words in predicates. The intended queried words are diagonal even in unused modules. Word equations then use the state intersected with any guard. Forbidden bit patterns use Boolean prohibitions there. The desired polynomial equations follow by replacing factors starting on the right, since the named signs preserve the state. For (6) compare the square word to a fresh sign on $W$ and read the positive part there, using a separate binary question for each $j$.

All named masks and needed transports are diagonal in the witnessing models. Word registers on intermediate states are only required to be unitaries. In each fixed finite tree its successful reports give the asserted sign comparisons, and branch updates follow on all but a vanishing fraction of coordinates as the counter accuracy improves. The last level also has vanishing fraction. Thus the models meet the hypotheses of the sparse construction of D, §4. In particular a signed permutation comparison failing to rank $q$ on a coordinate mask disagrees on at most $2q$ axes there, since each row of the difference has support at most two and a row basis covers every nonzero column.

For clarity, form the graph with answer events as vertices, conflicts and distinct answers within a question as edges. Let $b_0$ be the number of question partitions and $\Delta$ the sum of their dimension deficits in a packing by orthogonal projections, with vertex ranks allowed to vary. The masked word deductions hold as algebraic identities modulo the partition and conflict equations with adjoint. Hence their evaluated residual ranks are $O_i(\Delta)$ on the repeated data matrices in the whole dimension. This follows by expressing each identity as a finite sum of multiples of the defining relations, as in D, §4. A bound can be found by enumerating finite derivations. Apply (8) to obtain a sum of readout ranks at most $x_iD+K'_i\Delta$. Over characteristic two the calibration parity square alone implies $D\le K''_i\Delta$ for idempotent packings by [the same parity argument, §5](../AllOrders/Ranks.md).

Take an integer $K\ge\max(K'_i,(h+3)K''_i)$. Make $K$ independent copies per partition occurrence and one additional copy for each of the three positive readouts, joining all copies above every edge. Write $H$ for this graph. Selecting a largest-rank copy at each vertex bounds the packing sum by $K(b_0D-\Delta)$ plus the three readout ranks. Its normalized supremum is at most $Kb_0+x_i$ over orthogonal packings and at most $Kb_0-h$ over idempotents in characteristic two.

The sparse fourfold models give equality in the orthogonal case. As in D, §4, rotate the two left axes at every data coordinate. Each question has a full basis of the specified block types there. Across a conflict the sum of squares of inner products is bounded by the product rank $o(D)$. Nonzero inner products have a uniform positive minimum magnitude by the fixed finite alphabet and support bound. Removing all participating columns costs $o(D)$ per vertex and yields an exact packing approaching the upper bound.

Finally take the layer graph with $n=|V(H)|$ anchors and $n$ layers. By the layer identity and block completion in [§7 of the block construction](../AllOrders/Ranks.md), the equal-rank infimum is $2n$ minus the normalized packing supremum, and the retained full bases give the two three-entry restrictions of Theorem 1. Realifying the Gaussian columns gives two columns per old column, each with four real entries of magnitude $1/2$. With $N_i=2n-Kb_0$ this proves all assertions of Theorem 1.

## 6. Consequences for a single graph and for index sets

**Corollary 5.** One finite graph can have a projective rank whose fractional part is Martin-Löf random. In every model of Theorem 1, for this graph the least ambient dimension of a representation with ratio below $\xi_f(G)+2^{-j}$ eventually exceeds **every** total computable function of $j$.

**Proof.** Take a universal prefix-free machine $U$ with halting probability $\Omega$ strictly between zero and one, reserving an unused initial branch. One can use self-delimiting machine indices followed by the programs of the simulated machines, discarding any new halting input comparable by prefix with a previously accepted one for the same index. This preserves every prefix-free domain. The halting probability is left-c.e. and noncomputable, since knowing it to precision better than $2^{-j}$ lets one enumerate until the missing mass is below $2^{-j}$ and decide all halts of length at most $j$.

For completeness let $K(w)$ be the shortest $U$-description length for a binary word. From the first $j$ digits of $\Omega$ enumerate until the partial mass exceeds their truncated value. A length-$j+1$ word missing from the outputs of programs of length at most $j$ can now be produced. Thus the prefix has complexity at least $j-O(1)$, by fixed simulation overhead. This bound implies Martin-Löf randomness directly. If uniformly effectively open subsets of binary sequence space of measures at most $2^{-l}$ all contained the sequence, enumerate each as a disjoint union of cylinders by subtracting the earlier finite union at each step. For every prefix $w$ defining a cylinder at level $2l$, $l\ge1$, request a description of length $|w|-l$. The total requested binary mass is at most $\sum_{l\ge1}2^{-l}=1$. These requests are effectively realized by a prefix-free machine. Maintain unused cylinders with distinct lengths, initially the whole space. Split the longest available prefix of length at most the requested length until reaching that length, keeping the siblings unused. Such a prefix always exists since a finite list of distinct larger lengths has insufficient mass. Universality now contradicts the prefix bound for arbitrarily large $l$.

Apply (1) with $x=\Omega$. The fractional part $1-\Omega$ has complementary binary digits, hence the same prefix lower bound. Suppose a total computable budget $f(j)$ sufficed infinitely often. Take the least feasible ratio through that dimension, using any fixed fallback value if none exists. This rational is computable from $j$ and is within $2^{-j}$ of the rank at every successful $j$. The first $j$ fractional digits of the rank then have a description consisting of a self-delimiting encoding of $j$ and a bounded choice among neighboring dyadic intervals, of total length $O(\log(j+2))$. This contradicts the prefix lower bound. $\square$

**Corollary 6.** In each model of Theorem 1 both rationality and algebraicity of a finite graph value are $\Sigma^0_3$-complete.

**Proof.** Equality of a decreasing rational limit with a specified real algebraic number is a $\Pi^0_2$ predicate by testing the lower bound at all stages and eventual approximation at every precision. Quantify the number existentially.

For hardness take any predicate $\exists l\,\forall j\,\exists k\,R(i,l,j,k)$ with decidable $R$. Produce an enumerable set $W_i$ cofinite exactly in the affirmative case. At stage $s$ for each $l\le s$ track the largest verified initial segment of $j<s$ with witnesses $k\le s$. Maintain a marker for each $n\le s$, moving it to a fresh unused position above the stage whenever a length for $l\le n$ increases. Enumerate abandoned positions and all numbers through the stage except current markers. A successful $l$ makes every marker with $n\ge l$ move infinitely often. Otherwise every marker stabilizes, giving infinitely many omissions.

Use (1) with the left-c.e. input

$$
x_i=1-\sum_{n\notin W_i}2^{-(n+2)!},
$$

obtained by adding the enumerable sum over $W_i$ to the fixed computable constant $1-\sum_{n\ge0}2^{-(n+2)!}$. A finite omitted set gives a rational rank. An infinite omitted set gives a Liouville number up to integer translation, since its binary expansion is not eventually periodic and the truncations at factorial positions have errors smaller than every fixed inverse power of their denominators along a tail. This proves both reductions. $\square$

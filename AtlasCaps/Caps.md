# A larger marked alphabet for ternary cap sets

**Theorem.** Let $r(n)$ be the largest cardinality of a subset of $\mathbb F_3^n$ on which $x+y+z=0$ implies $x=y=z$. Then

$$
\Lambda=\lim_n r(n)^{1/n}>2.2297226729 .
$$

This is a proposed lower bound. The exact value is open here. We add the origin to a seven-dimensional alphabet. The extra point lies on many lines. A random linear map on a support that varies from word to word makes those lines manageable. The same argument applies to general centrally symmetric alphabets. We also use a joint score for the two ends of a closed walk.

## Sources and scope

The construction uses [ZeHua Lu, *A Constructive Lower Bound for the Growth Constant of Ternary Cap Sets*](https://arxiv.org/abs/2611.30110), particularly Proposition 2.3 and Appendix B. We use the 27 atoms of the DEGKM construction as listed by Jack Linge and the two orientations and scores developed by Wu. Our binary construction follows Wu's flag method and Alex Gu's two endpoint readings. In particular the weighted inequality below is Gu's, with changed parameters. We use Alexander Stephen Donahue's ten-row flags, pivot code, step counts and interior scores. His reported lower bound is $2.2297163382$. See the following entries in *Optimization Problems*, table 4a, December 2026.

* Lin2026, J. Linge, *Cap set capacity*, December 2.
* WU2026 and subsequent versions, *Cap set growth constant*, December 12–14.
* Gu2026, A. Gu, *The growth constant of ternary cap sets exceeds 2.229710563*, December 14, Sections 2–6.
* Don2026-4a, A. S. Donahue, *Improved Ternary Cap-Set Growth Constant via 10-Row Flag Tables, S ≤ 28 Distance-4 Partition Pivot Codes, and Exact Two-Dimensional Walk Exclusion*, December 15.

All finite witnesses are included in the verification listing. Sections 2–4 supply the transfer arguments so that the numerical bound does not require a prior numerical record as a hypothesis.

## 1. Adding the origin

For an alphabet $A$ in a ternary vector space let $\kappa(A)$ be the limit of the $n$th root of the maximum size of a cap in $A^n$. Let $F(x)$ be the analogous limit of maximum total cap weight in $\mathbb F_3^n$, using product weights from $1/2,1/2,x$ at $+1,-1,0$. These limits equal the suprema by products. For every smaller positive rate $s$ the finite maxima at all lengths $n$ are bounded below by $c_s s^n$ for some $c_s>0$. This follows from convergence and adjustment at finitely many lengths.

**Projection lemma.** Suppose $E,C$ are disjoint, closed under negation and omit zero. In $E\cup C$ all proper lines are in $C$. Suppose a map $f:C\to\mathbb F_3$ is odd, has fibers of equal size $a$, and takes all three values on each proper line of $C$. Then for $0<z\le\Lambda$ and $V=|E|+az$,

$$
\kappa(E\cup C\cup\{0\})\ \ge\ V F\left(\frac{z}{3V}\right). \tag{1}
$$

First take $z<\Lambda$. Extend $f$ by zero. Read a second label $\sigma$ that is zero at the origin and assigns opposite signs to each pair of opposite nonzero letters. For each word insist that its $\sigma$ string belong to a maximum weight cap for $x=z/(3V)$. Group the resulting words by the number $k$ of $C$ positions and number $t$ of origins. For fixed $k,t$ take a common uniform random linear map

$$
L\colon \mathbb F_3^n\longrightarrow\mathbb F_3^{k+t}.
$$

Retain a word only when $L$ is injective on the coordinate subspace indexed by **its own** $C$ and origin positions and $Lf$ of the word lies in an independent common random translate of a largest cap in the target. The first test passes with probability $\prod_{j=1}^{k+t}(1-3^{-j})\ge1/2$. The second has conditional probability at least $c_z(z/3)^{k+t}$.

To see why this works, consider a zero-sum triple. Its $f$ strings sum to zero, by the hypothesis on lines and oddness on opposite pairs. Their images under $L$ must agree. At any coordinate in $E$ in the first word the other two letters are either identical to that letter or are zero and its negative. Thus **all three** $f$ strings vanish there. They are supported in the first word's tested subspace, so injectivity forces the strings themselves to agree. This rules out every proper line in $C$. All remaining proper lines are antipodal pairs through the origin, on which $\sigma$ sums to zero. The sign cap now forces equality of all three signs in every coordinate, ruling out these last lines as well.

For a fixed sign string with $t$ zeros, sum the expected count over $k$. At each nonzero sign there are $|E|/2$ choices in $E$ and $3a/2$ in $C$, the latter charged $z/3$. Thus the sum is at least

$$
(c_z/2)(V/2)^{n-t}(z/3)^t.
$$

After summing over sign strings keep only the best pair $k,t$, losing at most $(n+1)^2$. We never need the union of the caps for different pairs. Taking roots gives (1). At the endpoint use continuity, since changing a positive weight by a factor $u\ge1$ changes $F$ by at most that factor.

## 2. A weighted estimate

Put $\eta=175089423675/549755813888$ and $B=322043210/10^9$. For every integer $b\ge127$ and $x>0$ the binary construction in Section 5 gives

$$
F(x)^b\ge\frac{\Lambda}{3}\eta bx\,F\left(\frac{B}{\eta bx}\right). \tag{2}
$$

To see the transfer, a block of $b$ symbols has a random partial three-colouring. Its accepted words with one zero have total expected weight at least $\eta bx$ and receive nonzero colours with a final independent sign flip shared within the block. Accepted words with no zeros have expected weight at least $B$ and colour zero. Within any fixed coordinate sum, an accepted zero-sum triple has colours summing to zero and equal colours force identical words.

Use $m$ independent blocks. Require the string of block sums to belong to a uniform translate of a largest ordinary cap, and the colour string to belong to a maximum weight cap with parameter $y=B/(\eta bx)$. A zero sum forces first the block sums and then the colours to agree, hence equality. If the second cap has weight $F_m(y)$, the expected weight is at least $r(m)3^{-m}(\eta bx)^m F_m(y)$. Taking roots proves (2).

For $0<z\le\Lambda$, let $c=127$, $A=z\eta bx/3$ and $W=zcB/(3bx)$. A convenient test is

$$
(R^b/A)^{c^2-1}<A W^c\quad\Longrightarrow\quad F(x)>R. \tag{3}
$$

Indeed the next two applications of (2), both with length $c$, send $y$ to $bx/c$ and back. Hence $F(y)^{c^2-1}\ge W^c A$.

## 3. Two seven-dimensional alphabets

For a labelling by $0,+,-$ preserving zero sums on triples, suppose the three fibres have capacities at least $Z,V/2,V/2$. Then the whole alphabet has capacity at least $VF(Z/V)$. Indeed, choose a weighted cap of label strings. For each string separately take a product of caps on the three sets of like-labelled coordinates. A zero sum forces a common string and then equality in every factor. Use slightly smaller rates with a constant loss per fibre as in Section 1, then pass to the limit. Likewise two sets with no proper line using both have additive lower bounds, by summing over all subsets of positions assigned to the first set. In particular isolated points contribute their cardinality.

Use Lu's finite sets as listed in the program, writing a point $v$ as the integer $\sum_{j=0}^6 3^j v_j$ with digits in $\{0,1,2\}$. Denote the ordinary alphabet by $U$ and the marked one, **including the added origin**, by $M$. The function `symbols` enumerates the lines, checks the following splits and verifies $(-M-M)\cap U=\varnothing$. Each split lists the zero class first and the two sign classes next.

* $U$ has 64 isolated points and splits on the rest into caps of sizes $8,64,64$.
* $M$ splits into $E\cup C\cup\{0\}$ and two branches of size 83. Here $E,C$ have sizes 4 and 12. They satisfy Section 1 with $f(v)=v_1+v_6$ and $a=4$.
* Each branch has 24 isolated points and splits on the rest into a singleton and two sets of size 29. In each of those sets the eleven lines have a common centre. Distinct lines through it have disjoint pairs of endpoints. This gives six isolated points and a split into the centre and the two classes obtained by assigning opposite signs on each pair.

Write $R_b(x)$ for a certified lower bound from (3) at a fixed $z\le\Lambda$. We obtain, successively,

$$
D=12+44R_{249}(1/22),\qquad N=48+2D R_{635}(1/D),
$$
$$
V=4+4z,\qquad Z=V R_{197}(z/(3V)),
$$
$$
X=N R_{140}(Z/N)\le\kappa(M),\qquad
O=64+128 R_{181}(1/16)\le\kappa(U).
$$

Here $D$ sums the bounds for the two sets of size 29 in a branch, $N$ sums those for the two branches, and $Z$ uses (1).

## 4. Closed walks

For reproducibility the following specifies the full outer construction. Each step carries one of the integers

~~~text
18 29 39 46 57 75 78 85 99 109 116 120 135 139
156 170 173 177 180 198 205 209 216 226 229 233 236
~~~

Write its bits from least significant to most significant as $b_0,\ldots,b_7$. The forward edge goes from $b_0$ to $1-b_1$, the reverse edge from $b_1$ to $1-b_0$. Put $h=1-b_4$ and $m=b_2+b_3+b_5+b_6+b_7$. Classify by the forward edge, $h,m$. The last two columns are pairs of scores.

~~~text
class  edge  h  m   forward   reverse
0      00    0  0   -8   0     0  -8
1      00    1  3   -8   6     6  -8
2      01    0  3   10   2     5   2
3      10    1  2   -2   4     1   6
4      11    0  2   16   0     0  16
5      11    1  4   16  -6    -6  16
6      01    1  5   automatic acceptance
~~~

Use closed walks of 13 forward and then 14 reverse steps, with consecutive endpoints matching also across the closure. Accept any walk containing class 6. Otherwise add the scores on the middle 25 steps to a **joint** score for the first and last classes. List the 18 pairs in lexicographic order subject to the first source equalling the last target. The two score coordinates, in that order, are

~~~text
-9 -10 -16 -11 -12 -18 13 12  6 -1  5 4 19 25 24  23  29 28
-6   4   4   6  16  16  8 18 18 -6 -6 4 -4 -4  6 -16 -16 -6
~~~

Require both totals to be nonnegative.

**Synchronization.** Three accepted walks coincide if no step has exactly two ones in any one of the six columns numbered 2 through 7. The finite check `lock` tests all $27^3$ ordered triples of atoms, of which 807 are compatible. Unless identical, a compatible triple has source sum 2 or target sum 1. A source sum 2 forces disagreement on the preceding step, with target sum 2 there, hence source sum 2 again. Similarly target sum 1 propagates forwards. Thus a disagreement on the cycle forces a constant vertex sum $j\in\{1,2\}$. At such transitions the check excludes class 6 and verifies that the three contributions to score $j$ sum to at most zero on each interior step. It checks all compatible boundary triples with that same vertex sum and matching closure, for which the sum of the three joint contributions is strictly negative. This contradicts acceptance.

**Composition.** Each bit in positions $2,3,5,6,7$ specifies a seven-dimensional slot, using $M$ for 1 and $U$ for 0. Bit 4 specifies a scalar, zero for 1 and either sign for 0. Delete the first scalar and expose $\alpha=h$ of that step as output. Replace slot 5 of the last step by an input bit $\delta=b_5$. There remain 134 large slots and 26 scalars in dimension 964. Stack levels so that each input is the next inner output. Fix the innermost input and outermost output at zero.

For a zero-sum triple of the physical vectors, no retained bit column can have exactly two ones, by the alphabet exclusion and scalar rule. Work outwards from the inside. If the three inputs avoid exactly two ones, the outputs do too. Otherwise the missing bit 4 would have sum 1 and synchronization would force identical walks, a contradiction. Now proceed inwards from the equal outer outputs. The missing bit 4 is equal across the three walks, so synchronization applies, giving identical walks and equal inputs. Continue to the end. The retained scalar values then agree since each sign column contains no zeros.

For each complete sequence of walks independently take a cap across **all** its marked slots and a second across all ordinary slots, allowing all indicated scalar signs. By the preceding argument their union is a cap. It also counts without duplication, by applying the argument to three representations of the same point. Define $K_{\alpha\delta}$ by summing over accepted walks of those indices, multiplying $X$ or $O$ per retained large slot and $1+h$ per retained scalar. At slightly smaller positive rates the construction over $n$ levels has size at least a constant times $(K^n)_{00}$. Taking roots and using continuity for the positive matrix gives $\Lambda\ge\rho(K)^{1/964}$.

**Arithmetic.** The program rounds powers on the left of (3) upwards and on the right downwards on a grid of mesh $10^{-34}$, and searches for $R$ on a grid of mesh $10^{-14}$. It rounds $X,O$ down to multiples of $10^{-10}$. The middle walk sum is computed by endpoint and score pair, merging automatically accepted paths, then attaching the two boundary steps with the prescribed omissions. At each arrow below it checks positivity and $\det(t^{964}I-K)<0$ for the new target $t$. This places $t^{964}$ below the larger eigenvalue.

$$
2\ \to\ 2.229\ \to\ 2.229721\ \to\ 2.22972266\ \to\ 2.2297226729.
$$

The seed follows from the binary cube. In the last test the two scaled slot weights are $1616710456675,1927040485710$. The entries of $10^{12}K/t^{964}$ rounded down in row order are $414493380734,654492469090,363949665216,593168879818$.

## 5. Binary certificate for (2)

We give the details of the flag argument to specify exactly what the finite checks imply. Use independent uniform binary rows on $b$ columns, continued indefinitely. The columns are almost surely independent. For a set $S$ of columns write $V_S$ for its span. A pivot of $V$ is a row at which the rank seen so far increases, equivalently the leading row of some vector. Thus pivot sets respect inclusion and coordinates at the pivots determine vectors bijectively. On a row block $d$ use the image $L_d(V)$ of vectors vanishing before $d$, restricted to that block. Its dimension counts pivots in $d$.

### One zero

For a single zero in position $i$, invert all signs if the number of pluses is below four. With $S$ the resulting plus set, put $h=|S|$, $U=S\cup\{i\}$. Through the first $h-4$ pivots of $V_S$ require the same pivot pattern for $V_U$ (empty prefix allowed). When the residual dimensions are $\ell,\ell+1$, conditional on some increase, the chance that both ranks rise is $(1-2^{-\ell})/(1-2^{-\ell-1})$. The product for $\ell=h,\ldots,5$ is at least $31/32$.

Partition the next ten rows into five pairs. The five images form a profile. Digits 0 through 4 encode zero, the lines generated by $10,01,11$ respectively, and the plane. Require the two profiles to give a selected edge from the lower profile $p$ to a profile one dimension higher. The listing stores big-endian two-byte masks at indices $\sum_{j=0}^4 p_j5^j$ in `FLAGS`. Bit $3j+s$ changes block $j$, with $s=0,1,2$ for the three lines above zero and $s=0$ for a line growing to a plane. The following checks use just this table.

1. At either fixed end there are at most two choices of opposite end, always changing the same block. In particular each endpoint, knowing its role, finds the prefix, window and changing block by itself.
2. Above any profile of total dimension at most three, make a vertex for each immediate extension. Draw an arc $x\to y$ for distinct vertices when $x\to x\vee y$ is selected, using blockwise span. There is no directed triangle. Opposite arcs require both extensions to be in the same block.

The remaining dimensions 4 and 5 give 50 independent bits in a basis adapted to the inclusion. Write $r_j$ for the lower block dimensions, $r=\sum r_j$ and $f_j=\sum_{i>j}(2-r_i)$. For a selected edge in block $d$ the number of assignments is

$$
2^{\sum_j r_j f_j}\prod_{i=0}^{r-1}(16-2^i)\,2^{r+f_d}.
$$

Indeed the reduced basis with prescribed block images has free entries on later nonpivot rows. The four lower columns must then span this rank $r$ space. The last column has a prescribed nonzero quotient direction in $d$, free later nonpivots and arbitrary lower-space component. The 1379 counts sum to $370150337740800$, giving $\eta$ after dividing by $2^{50}$ and including $31/32$.

Consider an accepted zero-sum triple with identical sums of entries, each word containing one zero. If two zero positions agree all words agree. Otherwise off the three exceptional positions the words coincide. The three original plus counts differ by at most two and agree modulo three by the sums. Thus the orientation is common and each word has exactly one plus on these positions. The lower spaces are $V_i=K+\langle H_i\rangle$ for the common plus span $K$ and the three exceptional columns $H_i$ in cyclic order, with upper spaces $W_i=V_i+V_{i+1}$. Until the earliest prefix end, the truncated ranks of $V_{i+1}$ cannot exceed those of $W_i$, equal to those of $V_i$. Cyclically they coincide and the prefixes end together.

If all lower profiles coincide, let $d$ be the common change and $L$ the common image there. All preceding projections coincide by inclusion and dimension, say with space $D$. Each $V_i$ defines a map from $D$ to the pair of rows modulo $L$ by extension. Consecutive map differences have images precisely $L_d(W_i)/L$, among at most two lines. A functional nonzero on each exists over the binary field. This yields three distinct linear forms on $D$ agreeing on the projection of $K$, impossible since that projection has codimension at most one.

Otherwise each lower space gains its extra pivot over $K$ in the window. A gain in the prefix would be common to all, making all window profiles those of $K$. A gain later than the window would preclude the preceding selected change. Hence the profile of $K$ has rank at most three. Distinct consecutive profiles give an arc in check 2, since their join exhausts the available rank. Three distinct profiles are excluded. For two equal profiles the corresponding spaces project identically through their block of increase over $K$, by clearing preceding rows using $K$ and comparing the common added direction. Their mutual extension must be later. Yet the arcs both ways to the third profile force the increase of that profile in the very same block, so the repeated profile has outgoing changes in different blocks. This violates check 1.

### No zero

Give these words colour zero. With $X$ the plus set require $10\le k=|X|\le b-14$. The pivots must be the first $k-10$ rows and ten of the following 24, as encoded by one of the 833 big-endian three-byte masks in `PIVOTS` (low bit first in row order). Deleting one element gives 8330 different nine-sets, hence distinct pivot codewords at fixed size have distance at least four. One insertion or one deletion is uniquely decodable if possible.

For prescribed one-based pivot indices $p_1<\cdots<p_k$ the probability is

$$
2^{-\sum_i(p_i-i)}\prod_{j=1}^k(1-2^{-j}).
$$

Each skipped row must vanish on the remaining space, explaining the exponent. The program sums the first factors to $299346883/2^{28}$, bounds the product below by the first 40 factors times $1-2^{-40}$ by a geometric tail bound, and subtracts the binomial tail probabilities for fewer than ten pluses or fourteen minuses at length 127. These tails only shrink with length. The resulting average acceptance exceeds $B$.

### Mixed triples and the two endpoint bits

Give a one-zero word the sign $(-1)^{f(S)+g(U)}$ before the independent flip. Three no-zero words on a line are equal. A single zero among all three words forces distinct sums for the two words without zeros. With two one-zero words, the no-zero word has equal signs at their distinct zero positions $i,j$, by comparing the sums. The tail restriction guarantees that neither orientation flips. For pluses at both positions the edges share lower end $X\setminus\{i,j\}$, with upper ends obtained from $X$ by removing one of the two. For minuses they share upper end $X\cup\{i,j\}$, with lower ends obtained by adjoining one to $X$. It suffices to distinguish the two different ends in each case.

Use fixed deterministic choices, setting an unused or undefined reading to zero. At an upper end decode by adding a pivot $e$ to reach the code of size one larger. At a lower end decode by deleting a pivot $e$ to reach the code of size one smaller. In the relevant case the result is the pivot set of $V_X$. The two readings to be compared have the same changing block $d$ by the common end.

* If $e$ is in $d$, the smallest, intermediate and largest images there have dimensions $0,1,2$, so this case occurs on both sides. The two intermediate lines span the plane since earlier projections coincide and the two spaces together span the largest. For $g$ index the line among the at most two choices above the profile obtained by replacing it with zero. For $f$ index it among the choices below the profile obtained by replacing it with the plane.
* Otherwise the two intermediate spaces have the same image on $d$ as $V_X$, and everywhere else in the window their images equal those of the common endpoint. Their pivot sets coincide, since they differ from the common endpoint only in $d$. Thus they decode the same $e$ and see identical lists of possible opposite profiles.
* For $g$ in this latter case choose a vector in the intermediate image on $d$ outside all candidate lower images. Two proper subspaces cannot cover it. In each intermediate space prescribe those pivot values in $d$ and zero at other pivots. The resulting vector vanishes before $d$ and realizes the chosen image. Read its row $e$. Equal readings would give identical vectors by all pivots of $V_X$, putting the vector in the common lower space by intersection, a contradiction.
* For $f$ choose a functional on $d$ killing the intermediate image and nonzero on each candidate upper extension, possible for at most two quotient lines. In each intermediate space take the vector whose pivot values are the unit vector at $e$. Read the functional on its restriction to $d$. The two vectors differ since a common vector would belong to $V_X$ with all its pivots zero. Their sum vanishes at the common intermediate pivots. In the upper space it therefore leads at the additional pivot in $d$, where its block image escapes the intermediate image. The readings differ.

Consequently every mixed triple with equal sums has all three colours distinct. This proves the property needed in Section 2.

[Exact verification listing](Checks.md)

[Back to overview](README.md)

# Full Hausdorff dimension is undecidable for planar rational diagonal affine systems

**Theorem.** There is no algorithm deciding whether the attractor of an ordinary finite family of rational affine contractions of $[0,1]^2$ has Hausdorff dimension two. This holds with diagonal linear parts, all entries positive on the diagonal, a common horizontal ratio strictly greater than every vertical ratio, and the sum of the areas of the first-level rectangles exactly one. The horizontal projection is the full interval.

This answers the dimension-two question of [Jolivet and Kari, Section 5](https://arxiv.org/abs/1401.0705) for rational planar affine maps. We use general rational vertical contractions, outside the narrower class arising by concatenating ordinary digit words. We prove undecidability of **equality** to two. A dimension drop in this proof need not have a uniform gap.

The mechanism combines three facts. A word ambiguity can encode Post correspondence. A modular construction completes a deficient area sum to one while preserving all ambiguities. At this critical sum, in the absence of ambiguities we can pass to homogeneous vertical blocks over horizontal systems of entropy arbitrarily close to full and apply [Shmerkin's Theorem 1.11](https://arxiv.org/abs/1609.07802).

## 1. A dictionary over a control alphabet

Take an instance of the undecidable [Post correspondence problem](https://xlinux.nist.gov/dads/HTML/postsCorrespondProb.html) with nonempty pairs of words $(u_i,v_i)$ over a finite alphabet. A solution is a nonempty index string $i_1\cdots i_m$ with equal top and bottom concatenations. Encoding pairs of words to obtain undecidability of freeness has a long history, for example [Halava, Harju and Hirvensalo](https://users.utu.fi/harju/articles/HHH_ClausInst.pdf). We need a particular dictionary with a single control letter per choice.

Use new markers $\,*,\#,\dagger$, writing $L(w)$ for the word obtained by putting a star before each letter and $R(w)$ for the word obtained by putting one after each letter. The control alphabet consists of a start $S_i$ and a continuation $C_i$ for each tile, and an end $E$. Give each control two ordinary output options:
$$
\begin{array}{c|cc}
 S_i& \# L(u_i)&\# * R(v_i)\\
 C_i& L(u_i)&R(v_i)\\
 E  & \dagger & *\dagger
\end{array}
$$
An ambiguity means distinct choices along the **same** finite control word giving the same output string. A solution gives an ambiguity by using its first tile as a start and the others as continuations, then ending. Indeed $L(w)*=*R(w)$.

Conversely take the first differing choice. Only a start can give this since the first letters of the two ordinary options differ in both other rows. After the common hash mark, one side starts with a left-coded word and the other with a star followed by a right-coded word. Until a new marker the two parsings have continuation boundaries of opposite parity. The next marker must be a dagger, since a new hash would have to begin at boundaries of both parities and the word likewise cannot end without a marker. Within this segment any change between left and right coding creates either two consecutive stars or two consecutive original letters. Such a pair cannot be internal to a coded word and so requires a boundary in both parsings at the same position, impossible by parity. The initial extra star followed by the first right-coded word already alternates, and the final optional star can create a repeated pair only at a boundary. Thus deleting stars gives equality for the nonempty string of tiles beginning at that start. This proves equivalence.

## 2. Completing the critical area by rational digits

Let $m$ now denote the number of control letters, and number the ordinary output alphabet from $1$ through $A$, including markers. Let $K$ be the maximum ordinary output length. Choose an integer $B>\max(m,2,A+1)$ and integers
$$
                  p>1,\qquad q=Bp+1
$$
with $p$ sufficiently large that $q^{-1} A<(B+1)^{-K}$. In particular $p,q$ are coprime. Represent each ordinary letter $a$ by
$$
                     f_a(y)=\frac{p y+p a}{q}.
$$
Words act by composition with the first letter outermost. For a given control let $s$ be the sum over its two options $w$ of $(p/q)^{|w|}$. We have
$$
               A/q < (B+1)^{-K} < s < 1.
$$
Adjoin exactly $q^K(1-s)$ distinct options of the form
$$
                  g_d(y)=\frac{y+d}{q^K},
 \qquad 0\le d<q^K,\qquad d\bmod q\notin\{1,\ldots,A\}.
$$
The count is integral by the definition of $K$, and the number of allowed digits is $q^K(1-A/q)$. The vertical contraction ratios at every control now sum to one, and all maps send the unit interval into itself.

**Decoding lemma.** Two finite lists of ordinary letters and auxiliary digits give the same vertical affine map if and only if they are identical as lists.

Indeed a list with $l$ ordinary letters and $h$ auxiliary digits has ratio $p^l/q^D$, where $D=l+Kh$. The ratio determines $l,h$ by coprimality. Its translation is $z/q^D$ with $z$ integral. For a nonempty list inspect $p^{-l} z$ modulo $q$. If the last letter is ordinary this residue is $a$, because all preceding contributions are divisible by $q$ after clearing the denominator. Otherwise it is $d$ modulo $q$. In this case $p^{-l}z$ modulo $q^K$ gives the entire digit $d$, since preceding terms are multiples of $q^K$. Cancel the recovered last map by right composition with its inverse and continue. This proves the lemma.

At a fixed control word any equality of vertical maps gives an identical list on the two sides. An auxiliary digit cannot be the first differing choice. If the first difference is a start, the next auxiliary digit is also a marker which cannot occur at two boundaries of opposite parity. The argument in Section 1 therefore still forces a solution before reaching any auxiliary digit. Conversely every old ambiguity survives.

## 3. The planar system and dimension drop

For control $i\in\{0,\ldots,m-1\}$ and each of its vertical options $f$ use the map
$$
                  (x,y)\longmapsto((x+i)/m,f(y)).
$$
This is an effective finite construction, with vertical ratios below $1/m$. The sum of determinants is one. The projected horizontal maps partition the interval, and equality of two planar compositions forces the same control word by horizontal scaling and digit expansion at a fixed finite length. Thus the planar semigroup has an exact overlap precisely in the correspondence yes case.

If two distinct words of length $n$ give the same map, pass to the system of all words of length $n$ and discard a duplicate. The attractor is unchanged. Writing $a>b$ for the two side ratios of each retained rectangle, we now have $\sum ab<1$. Choose $1<t<2$ close enough to two that $\sum a b^{t-1}<1$. A rectangle of width $a$ and height $b$ takes at most $2a/b$ squares of side $b$ to cover. Applying this to successive products of the retained maps gives vanishing $t$-content at arbitrarily small scales by multiplicativity. Thus the dimension is strictly below two.

## 4. A base of almost full entropy

We give an elementary subshift fact for use in the reverse implication. On $r$ symbols, $r$ large, there is a compact uniquely ergodic two-sided subshift whose right-hand sequences project, under any injective assignment of those symbols to digits in base $b\ge r$, to a set of dimension at least $(\log r-2)/\log b$.

Start with the $r$ one-letter words. Given $r_j$ distinct words of length $l_j$, take as the next list every permutation of their concatenation. The lengths grow by $r_j$, the list size becomes $r_j!$. At level $j$ take the compact shift-invariant set of bi-infinite concatenations of its list with arbitrary offset. The sets are nested. In their intersection every level word actually occurs, by aligning it at the origin inside higher words and using compactness. The frequency of any fixed finite pattern in every word at level $j+1$ differs from a common number by at most the pattern length divided by $l_j$, counting occurrences crossing level-$j$ boundaries. In an arbitrarily long segment only two incomplete end blocks need also be discarded. Thus all shift-invariant probabilities on the intersection agree on all cylinders, by integrating segment frequencies and letting $j\to\infty$. Existence follows from compactness by averaging translates.

Since $\log(r_j!)\ge r_j\log r_j-r_j$ and $\sum_j1/l_j\le2$, the number of allowed words of length $l_j$ is at least $\exp((\log r-2)l_j)$. To see the dimension consequence, let $0<t<\log r-2$. Any finite prefix cover of the right-hand sequences must have total weight $\sum_w e^{-t|w|}\ge1$. Otherwise greedily parse each sequence using the cover repeatedly by shift invariance. If the maximum cover length is $L$, all length-$n$ words are prefixes of concatenations of total length in $[n,n+L]$. Their number is $O(e^{t(n+L)})$ by summing the convergent geometric series of weights of all concatenations. This contradicts the lower bound along $n=l_j$. Compactness gives the same cover bound for countable covers by cylinders. An interval of length between $b^{-k-1}$ and $b^{-k}$ meets at most three level-$k$ digit intervals, so the bound yields dimension at least $t/\log b$. Take $t$ to the claimed limit.

## 5. Full dimension without an exact overlap

Assume no correspondence solution. Fix a large block length $n$. Of the $m^n$ horizontal words, at least $r\ge m^n/(n+1)^m$ have a common vector of letter counts. Use this entire class. For each of its words the vertical options along the word have ratios with sum one. Their multiset of ratios depends only on these counts. Since the total numbers of ordinary letters and auxiliary digits are at most $Kn$ each, at most $(Kn+1)^2$ ratios occur. Choose a common ratio $\lambda$ of multiplicity $J$ with
$$
               1\ge J\lambda\ge (Kn+1)^{-2}.
$$
We have $\lambda\le m^{-n}$ and $J\ge2$ for large $n$. Keep these $J$ choices at each horizontal block.

Apply Section 4 on the $r$ blocks, identified with digits in base $m^n$. The horizontal set has dimension at least $(\log r-2)/(n\log m)$, tending to one. For each sequence $z$ in this subshift let $\Delta(z)$ be the uniform measure on the $J$ vertical translations of the block at position zero. Write $T$ for the shift. The vertical fiber over the associated horizontal coordinate contains the support of
$$
               \mu_z= \mathop{*}_{j\ge0} S_{\lambda^j}\Delta(T^j z)
$$
where $S_c$ denotes dilation by $c$.

We check the hypotheses of [Shmerkin, Definitions 1.9–10 and Theorem 1.11](https://arxiv.org/pdf/1609.07802). The base is compact and uniquely ergodic, $\Delta$ is locally constant and $\mu_z$ varies continuously by uniform geometric convergence. The partial convolution of $k$ blocks has $J^k$ distinct atoms. Otherwise two vertical compositions of equal ratio over one horizontal word would coincide, contrary to Section 2. Each translation has denominator dividing $q^{Knk}$, hence the atoms are separated by at least $q^{-Knk}$, an exponential bound in $k$ at fixed $n$. The measures are supported in the unit interval and have no atoms since every point has mass at most $J^{-k}$ by conditioning on the remaining tail.

The cited theorem with exponent two gives, for every $z$, the dyadic correlation dimension
$$
          \lim_{j\to\infty}\frac{-\log\sum_{I\in\mathcal D_j}\mu_z(I)^2}{j\log 2}
                 =\min\left(1,\frac{\log J}{-\log\lambda}\right).
$$
Here $\mathcal D_j$ consists of dyadic intervals of length $2^{-j}$. This dimension lower bounds the Hausdorff dimension of the support, since the probability of two independent samples having distance at most $2^{-j}$ is bounded by three times that dyadic sum, giving finite energy at every smaller positive exponent. The right side tends to one since $-\log\lambda\ge n\log m$ and $-\log(J\lambda)\le2\log(Kn+1)$.

By the Hausdorff slicing bound the attractor has dimension at least the sum of the two lower bounds. Explicitly, take a Frostman probability on the compact horizontal set of any smaller positive exponent $a$. If a cover by small balls of radii $r_i$ has small $\sum_i r_i^{a+c}$ for $c$ below the vertical lower bound, then the integral over that probability of the corresponding vertical cover cost at exponent $c$ is at most a constant times this sum, by the horizontal projection of each ball. A sequence of such covers of vanishing mesh and vanishing total cost contradicts the dimension of the fibers by Fatou's lemma. Letting $n$ grow proves dimension two.

Thus testing for full dimension is undecidable. This conclusion does not assert positive area in the full-dimensional case.

## 6. Every rational threshold strictly between one and two with dyadic word maps

For each fixed rational $0<\beta<1$, the same decision problem at threshold $1+\beta$ is undecidable even with both contractions negative powers of two and both translations ordinary finite digit prefixes. More precisely, positive finite Hausdorff measure in dimension $1+\beta$, with an Ahlfors regular measure of that dimension, is undecidable against dimension strictly smaller than $1+\beta$. This variant has an elementary proof independent of Section 5.

Write $\beta=u/v$ with $0<u<v$. Duplicate controls to make the number $m$ a power of two. Each duplicate has its own horizontal digit and the same ordinary options. Use a vertical alphabet of size $Q=2^{bv}$ with $b$ large, so $P=Q^\beta=2^{bu}$ and $Q>m$. Represent ordinary words as vertical base-$Q$ prefixes with distinct digits for the ordinary letters. Fix $L$ greater than the maximum ordinary length with $(v-u)L\ge v$. At each control add
$$
             P^L\left(1-\sum_{\text{ordinary options }w} P^{-|w|}\right)
$$
distinct words of length $L$ beginning with one reserved new digit. This is a nonnegative integer for large $b$, at most $Q^{L-1}$, so there is room. Each control now has vertical ratios $r_w=Q^{-|w|}$ satisfying $\sum_w r_w^\beta=1$. The rectangle covering argument of Section 3 applies at $1+\beta$, with a strict dimension drop if a solution exists.

In the absence of a solution, for any fixed infinite control sequence a finite output word has at most one reading starting at the beginning and ending at an option boundary, **even allowing the number of controls read to vary**. If readings differ, the first differing option must be a start. A new reserved digit beginning an extra option cannot be the first marker reached in the opposite-parity portion, since this would require simultaneous boundaries. Nor can that portion simply finish, since the lengths have different parity. The next marker must be a dagger. Its control index is the next end control in the common sequence, since the intervening options must all be ordinary continuations. Section 1 then gives a solution. Equal reserved-digit options at the start of a comparison can just be cancelled, since they have fixed length.

Give the horizontal controls independent uniform law, and conditionally choose vertical words independently with probabilities $r_w^\beta$. For a vertical scale $0<r<1$, stop when the total vertical length in digits first reaches $k=\lceil-\log_Q r\rceil$. The stopping words have lengths in $[k,k+L-1]$. For each length $j$ the interval of radius $r$ meets at most $2rQ^j+3$ prefixes, each with at most one stopped reading and conditional probability $Q^{-\beta j}$. Thus the conditional vertical mass is $O(r^\beta)$ uniformly. Integrating over the corresponding horizontal interval gives $O(r^{1+\beta})$ for every ball.

For the lower bound fix a coding of any point in the attractor. Keep its horizontal prefix to the first depth where the horizontal length is at most $r/2$, and its vertical choices to the first depth where the vertical length is at most $r/2$. The latter stops no later than the former because $Q>m$. The resulting rectangle lies in the ball and has probability at least
$$
                    (r/(2m))(rQ^{-L}/2)^\beta .
$$
These two estimates prove regularity and the exact dimension, completing the second reduction.

## 7. Undecidable open set conditions even with touching guaranteed

For the dyadic maps of Section 6 both the open set condition and the strong open set condition are undecidable. In fact it is undecidable whether either holds even promised that the strong separation condition fails. Recall that the open set condition asks for a nonempty bounded open $U$ whose first-level images are disjoint subsets of $U$. Its strong version additionally requires $U$ to meet the attractor. Strong separation instead asks that the first-level pieces of the attractor be pairwise disjoint. For earlier work on the strong separation decision see [Dube, Theorem 5](https://content.wolfram.com/sites/13/2018/02/07-6-2.pdf), using the term totally disconnected for a system whose coding is injective.

Add a control $Z$ before padding the control alphabet to a power of two. Give it an interior horizontal digit. Use exactly $P$ one-digit vertical options for $Z$, including $0,1,Q-1$ and avoiding all ordinary letters and the reserved first digit of extra words. This is possible for large $b$ by assigning ordinary letters away from these digits. The arguments of Section 6 persist since these additional options begin with distinctive markers and their weighted sum is one.

Both vertical endpoints occur above the horizontal point with constant $Z$ expansion. Applying the two $Z$ maps of vertical digits $0$ and $1$ respectively to the upper and lower points gives the same point, so strong separation fails.

A correspondence solution gives an exact overlap and hence precludes the open set condition. Otherwise let $V$ be the open rectangle $(0,1)\times(1/Q,2/Q)$. It meets the attractor by repeating the $Z$ option with vertical digit one. Take $U$ to be the union of the images of $V$ by all finite words including the empty word. To verify disjointness, suppose two such images for words with different first options intersect. Their horizontal intervals force comparable control strings in the prefix order. Their vertical intervals force prefix comparability of the corresponding output strings **each followed by digit one**. Different first options can therefore occur only at a start. Before the first marker the opposite parity argument applies unchanged. The first marker cannot be a reserved option digit or the appended one, since these begin at option boundaries on both sides and the parities differ. The two sides must reach a dagger, at the common next end control, giving a solution as before. This contradiction proves strong open set separation in the stated sense.

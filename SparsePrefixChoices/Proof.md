# A jump from two to three phases in prefix balancing

Consider real matrices with a nonempty finite or countably infinite set of columns. Put

$$
a=\frac{72}{113},\qquad b=\frac{49}{113}.
$$

Every column in this paper has exactly three nonzero entries, $a,a,b$. Its Euclidean norm is one. Rows are of two kinds.

* A pair row has two entries $a$. As edges on the columns, the pairs form disjoint cycles of lengths between $8$ and $32$.
* A triple row has three entries $b$. The triples partition the columns.

For unit complex phases $u_j$, the discrepancy in an enumeration of the columns is the supremum, over rows and finite prefixes, of the modulus of the corresponding partial sum $\sum_j A_{ij}u_j$. A signing takes values in $\{-1,1\}$. Call a signing admissible if its discrepancy is at most one.

Our constructions have the following common properties.

* Admissibility is independent of the enumeration. Every admissible signing has discrepancy at most $98/113$ in every order. Every other signing has discrepancy at least $144/113$ in every order.
* A single colouring by the three cube roots of unity attains discrepancy $72/113$ in **every** order. This is optimal even with unrestricted phases. The colouring is effective in the countable constructions and translation invariant in the periodic constructions.
* Using at most two arbitrary phases at threshold one retains the whole choice problem for signs. The palette itself may depend on the instance.

The distinction between choosing separately on each finite set and making one coherent choice motivates the first theorem. Other results concern exact dynamics, including the independence of entropy and computability. All the norm estimates are independent of the number of columns.

## 1. Three realization theorems

**Theorem 1 (coherent choices).** For every closed subset $P$ of Cantor space there is a matrix of the stated kind whose admissible signings, with the product topology, are homeomorphic to

$$
P\times\{-1,1\}.
$$

Simultaneous sign reversal changes just the last factor. A list of the basic cylinders excluded from $P$ uniformly gives the full finite incidence lists at rows and columns, the optimal three-phase colouring, and the maps in both directions. In particular these are computable for effectively closed $P$. Even **one fixed computable matrix**, by prescribing signs on finite sets of columns, realizes all effectively closed subsets of Cantor space up to computable homeomorphism.

**Theorem 2 (translation symmetry).** Let $G$ be any finitely generated group and $X$ any shift of finite type on $G$. There is a $G$-invariant matrix of the stated kind, with finitely many row and column types per site, whose admissible signings are conjugate to

$$
X\times\{-1,1\},
$$

where the second factor has trivial action. The conjugacy and its inverse are local. Pair rows stay inside one site, and a triple row uses at most two neighbouring sites, for a fixed symmetric generating set. The same local formulas give a bijection on configurations fixed by any subgroup. In particular they work simultaneously on all finite quotients. The optimal three-phase colouring is constant on each column type.

**Theorem 3 (joint spectrum).** For translation invariant systems of the stated kind over $\mathbb Z^2$ with finitely many types and nonempty admissible signing space, the possible pairs

$$
(\text{entropy per site of admissible signings},\ \text{Medvedev degree of finding one})
$$

are exactly all pairs of a nonnegative right-computably enumerable real and the degree of a nonempty effectively closed subset of Cantor space. Every pair is attained with the three-phase optimum already translation invariant.

Here entropy is in bits per lattice site, grouping all column types at a site together. A right-computably enumerable real is a limit of a computable decreasing sequence of rationals. Two sets of infinite sequences have the same Medvedev degree if a single effective transformation takes any element of the first to one of the second, and another does the reverse.

## 2. The elementary constraints

A pair of signs must be opposite, since $2a>1$. The three signs of a triple must be nonconstant, since $3b>1$. Conversely these two conditions suffice in every order, since the pair contributes at most $a$ and the triple at most $2b$. A failed condition is detected once the row has been exhausted, with modulus at least $\min(2a,3b)=144/113$.

For phases from a palette of size at most two, equal colours at a pair and a monochromatic triple are still impossible at threshold one. Relabel the two colours by signs to obtain an admissible signing. This works effectively even for a palette presented only by the sequence of computable approximations to the phases. At a pair the two distinct values $z,w$ obey

$$
|z-w|^2=4-|z+w|^2\ge4-a^{-2}>1.
$$

Thus equality with the first colour can be tested with fixed precision. The converse transformation simply uses the sign palette.

For three cube roots of unity, it suffices to make adjacent vertices of every pair cycle different and each triple rainbow. A sum of two distinct cube roots has modulus one and the sum of all three vanishes. Every prefix is therefore bounded by $a$. The first column in any enumeration already forces $a$ in a pair row for every unit colouring.

### Encoding relations by triples

Temporarily use formal signs and their negatives, allowing repeated occurrences. Write $N(x,y,z)$ for the requirement that the three entries be nonconstant. Equality of $x,y$ is $N(x,x,-y)$. Fix a reference sign $r$. A bit is encoded by whether a sign equals $r$.

Any forbidden pattern on a nonempty finite list of bits can be excluded by triples with **unique** auxiliary signs when the pattern is avoided. Orient the signs on the list so that a match at each place means equality with $r$. To combine two partial matches $x,y$, use a fresh sign $z$ and impose

$$
N(x,-z,-r),\qquad N(y,-z,-r),\qquad N(-x,-y,z).
$$

If either $x$ or $y$ is $-r$, the corresponding first or second triple forces $z=-r$, and all three hold. If both are $r$, the third forces $z=r$, which works. Repeating gives one sign for a full match. Force it to equal $-r$. A forbidden empty pattern is implemented by $N(r,r,r)$. Everything commutes with simultaneous negation.

### Limiting the multiplicity of signs

Give each occurrence of a formal variable its own copy, preserving the sign of the occurrence. Join consecutive copies in a list by the equality triple $N(x_i,x_i,-x_{i+1})$. Each copy now appears at most four times, once originally, at most twice for the next copy and at most once for the previous one. This does not introduce a choice. In a finite presentation one can add tautologies $N(x,x,-x)$ before making copies so that every variable occurs. The same procedure works for a countably infinite list, with effectivity addressed below.

### From formal signs to actual columns

For each of the at most four occurrences of a copy $x$, allocate two consecutive vertices labelled $x,-x$ on its cycle. For every formal triple create a physical triple on the three vertices representing its indicated signs, and another on their respective opposites. Even repeated literals use distinct vertices.

After **each** two-vertex block insert six more vertices labelled alternately $x,-x$ starting with $x$. Group positions $1,3,6$ of those six into one triple and $2,4,5$ into another. These two triples hold automatically when the cycle alternates. Close the cycle using pair edges between consecutive vertices and across the last gap. Its length is eight times the number of occurrences. The triples partition all vertices. Alternation around each cycle is equivalent to one choice of the sign $x$, so all new assignments are prescribed uniquely by the old ones.

For the optimal phase colouring use labels $0,1,2$ modulo three for the three roots. In each original triple use these three colours in argument order and in its opposite triple use the colours increased by one. This gives distinct colours within every two-vertex block. On each intervening six vertices use a permutation of the colour names in

$$
0,\ 1,\ 2,\ 0,\ 2,\ 1.
$$

Both extra triples are rainbow. The first and last colours are different, and we can prescribe any ordered pair of different colours for them. Choose the first to avoid the preceding neighbour and the last to avoid both the first and the following neighbour. A fixed ordering breaks ties. This produces the claimed optimal colouring without ever choosing admissible signs.

## 3. Closed sets and finite prescriptions

**Proof of Theorem 1.** Take one sign per bit and the reference $r$. For each basic cylinder in a listing of the complement of $P$, exclude the corresponding initial pattern by the preceding construction. The list may include pauses or repetitions. Given $r$ and a member of $P$, all auxiliary variables are uniquely determined by finitely many of its coordinates, individually for each variable. Conversely, reading the reference and original bits recovers the pair. These maps are continuous, and negating every sign reverses the reference without changing any bit.

For effectivity, introduce bit variables in sequence, including any others required by the current cylinder. At each stage add one tautology for each variable introduced so far, including auxiliaries. Thus every variable occurs infinitely often. Its copies can be indexed in order of occurrence, and the next occurrence can always be found by finite search. In the copy construction a variable then occurs either three or four times depending on whether it has a predecessor. All incidence lists are computable from the given listing. One can number vertices and rows by enumerating the labelled objects without repetition. Inverting this numbering on any specified object terminates. The same finite searches implement both directions of the homeomorphism and the phase colouring.

For the fixed example enumerate all effectively closed sets $P_e$ via programs listing their complementary cylinders. Use the single effectively closed set

$$
Q=\{1^\infty\}\ \cup\ \bigcup_{e\ge0}1^e0P_e .
$$

The complementary cylinders are obtained by prefixing the excluded cylinders of $P_e$ with $1^e0$. In the matrix for $Q$, prescribe the reference and the first $e+1$ bits to specify the tag. The admissible completions now correspond exactly and effectively to $P_e$. $\square$

Thus choosing an admissible signing, when one exists, has exactly the uniform strength of [closed choice on Cantor space](https://arxiv.org/abs/1002.2800). In one direction the construction recovers the original point from any admissible signing, up to the known coding of positions. In the other, each violated pair or triple excludes finitely specified signs, giving an effective list of excluded cylinders.

## 4. Local constraints and dynamics

**Proof of Theorem 2.** A shift of finite type consists of labels from a fixed finite alphabet on the sites of $G$ avoiding all translates of a finite list of forbidden patterns. Use a fixed binary code for the alphabet, excluding unused codes on each site. Use a reference at every site, equating it across each generator edge. Connectivity makes the reference global.

At each site, the finite list of comparisons needed for the forbidden patterns involves a finite set of relative positions. To read a bit at $gh$ from site $g$, fix a word in the generators for $h$. If $h=s_1\cdots s_m$, introduce at every site $g$ a sign for each suffix of the word, with the empty suffix denoting the actual local bit sign. Equate the sign for suffix $s_j\cdots s_m$ at $g$ with that for the shorter suffix at $gs_j$. These equations involve neighbouring sites only. Induction on suffix length uniquely determines all transported signs. Test the forbidden patterns locally using these signs.

Use the same list of occurrence roles at each site, listing also the roles played in triples based at neighbouring sites. Make the copies and cycles separately at each site, in a fixed order of roles. All local signs are recovered from finitely many input labels and the reference. Conversely reading the bits and reference within a site recovers the label and reference there. Both maps commute with translation, so they preserve the configurations fixed by any subgroup. The optimal colouring depends only on the roles. Even when sites coincide on a finite quotient, the occurrence roles remain distinct, so all physical triples still have three vertices. $\square$

**Proof of Theorem 3.** Any such nonempty signing space is a shift of finite type, since its local forbidden patterns are just the failed pair and triple conditions. It is effectively closed. Its entropy is right-computably enumerable by the [Hochman–Meyerovitch entropy theorem](https://annals.math.princeton.edu/2010/171-3/p12).

For sufficiency we use [Linda Brown Westrick, *Computability in Ordinal Ranks and Symbolic Dynamics*, Proposition 2.5.3](https://escholarship.org/content/qt51h3v9xv/qt51h3v9xv_noSplash_7c37ba7431f72b6d8a97dae4d143d7de.pdf#page=84). That result realizes the prescribed pair by a two-dimensional shift of finite type. Apply Theorem 2. The product with a constant sign multiplies every nonempty square's pattern count by two, which makes zero difference to the limiting logarithm per site. Local conjugacies preserve this limit since they need only a bounded increase of the side length in each direction. The extra sign is computably insertable and removable, and the local maps in both directions are effective. Hence the degree is unchanged. $\square$

## 5. Sharp approximation factors for computable choices

A computable presentation gives the finite incidence lists at both rows and columns. A computable ordering is a computable bijection listing the columns. In a prescribed order write $D(u)$ for discrepancy. Write $D_*(u)$ for the supremum over all orders of the discrepancy of **one** assignment. For either objective the benchmark is the infimum over arbitrary signings, with no requirement of computability. For the second objective, equivalently take the supremum over rows of the maximum modulus of a sum over a subset of that row, since each such subset can be placed first.

**Theorem 4.** On this class the sharp worst-case multiplicative factors for computable signings are

$$
2\quad\text{for }D,\qquad \frac{72}{49}\quad\text{for }D_*.
$$

A uniform rule attains both factors. There is one computable example with a computable ordering on which no computable signing improves either factor, even when allowed to choose any two unit phases instead of signs. Three computable phases attain the unrestricted optimum $a$ for both objectives on this example.

**Proof.** Independently in each triple assign two plus signs and a minus sign using column indices. Then both objectives are at most $2a$, regardless of the pairs. Every signing has $D\ge a$, and $D_*\ge 2b$ since some two signs in any triple coincide. This proves the two upper bounds.

For sharpness, enumerate the partial computable functions with integer arguments and outputs as $\varphi_e$. Use signs $x_e$ and a reference $r$. If $\varphi_e(e)$ halts with output zero, impose $x_e=r$. If it halts with output one, impose $x_e=-r$. Other outputs and divergence impose no condition. These equalities are consistent. No computable solution exists, because the bit sequence $f(e)$ indicating $x_e=r$ would be total computable and would satisfy $f(e)=1-\varphi_e(e)$ whenever the latter program returns a bit, contradicting its own index.

List the equalities by finite stages of dovetailing and add the same recurring tautologies as in Section 3. Here every formal triple is either a signed equality $N(x,x,-y)$, with $y$ allowed to be a negated variable, or a tautology of this form. After making copies and cycles, there is a computably designated pair of positions in **each** physical triple which is opposite in every solution. For an equality use the first and third arguments and do the same in its opposite triple. In the inserted six vertices use positions $1,6$ and $2,5$ respectively.

Enumerate the triples consecutively, putting the designated pair first in each. A solution now has $D=a$ since the triple prefixes have modulus at most $b$. Its order-uniform value is $D_*=2b$. Both values are optimal by the preceding lower bounds.

Any computable assignment with at most two phases and $D<2a$ has distinct colours on each pair and no monochromatic triple, since $3b>2a$. Its two colours can be obtained from the endpoints of the first pair. Find disjoint open rational discs around them by successive approximation, then test membership to identify every colour. Relabelling gives a computable signing solving the equalities, a contradiction. Since $D_*\ge D$, both lower bounds for computable choices follow. The three-phase construction in Section 2 attains $a$. $\square$

Every nonempty finite prefix has optimum $a$, witnessed by restricting a full solution. These finite optima can be attained separately by finite search. Even a factor strictly below two cannot be achieved by one computable signing of the infinite sequence.

### Context

The distinction between existence and computable choice in colourings has classical precedents. [Dwight R. Bean, *Effective coloration*](https://www.cambridge.org/core/journals/journal-of-symbolic-logic/article/abs/effective-coloration/4EF168F2B68741CB4395643D506EE6D8) related graph colourings to paths through trees. Here the constraints come from partial sums, with fixed rational weights, a sharp approximation gap and an explicit optimal phase assignment.

[Shiva Kintali's fixed-order construction](https://eccc.weizmann.ac.il/report/2026/242/) concerns growth of the scalar prefix bound. His [December 25 manuscript](https://shivakintali.github.io/papers/NEXP.pdf) emphasizes independent choices at different lengths. The question studied here concerns coherent infinite choices with bounded row and column supports. None of the proofs uses a computational separation from that manuscript.

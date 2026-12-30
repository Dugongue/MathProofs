# A counting jump at the second return

Let $A,C$ be $\ell$ by $d$ arrays over $\{0,1,2\}$ with no zero rows. Require that the row vectors occurring exactly twice in either array be precisely the $d$ coordinate vectors. Use the Laurent polynomial
$$
P=\left(\prod_a y_a^{-1}\prod_b z_b^{-1}\right)
\prod_i\left(\sum_a y_a r_{ia}^{-d}\right)
\prod_j\left(\sum_b z_b s_{jb}^{-\ell}\right)
\prod_{i,j}\left(\sum_{a,b\,\mid\, A_{ij}=C_{ab}} r_{ia}s_{jb}\right).
$$
Here $i,a$ are row indices and $j,b$ column indices. The degree bound on the sum of absolute exponents is $D=1+2(\ell+d)+4\ell d$. The coefficient mass is at most $B=\ell^\ell d^d(\ell d)^{\ell d}$. Give each displacement on the periodic grid of side $2D(D+2)+1$ the weight of its coefficient. The rooted return of length $j$ is the sum of products of weights on walks from zero to zero. For $j\le D+2$ it equals $\operatorname{CT}(P^j)$ by absence of wrapping.

**Theorem.** On explicit arrays the length-one return counts row and column matches. The length-two return is $\mathrm{\#P}$-complete under polynomial-time Turing reductions. In fact two length-two queries suffice to count independent sets of a graph. The source array can consist solely of two copies of every coordinate row and a repeated all-two row. For the target, apart from its coordinate rows, each row has one two per block of four columns and zeros elsewhere.

The coefficient count is in $\mathrm{\#P}$ on explicit inputs by expanding two copies, with choices distinguished even when monomials coincide. For a succinct promise permitting arbitrary division-free integer Laurent circuits representing these polynomials with the same bounds, unique evaluation of the second return, or of the whole return table, is equivalent to $\mathrm{PP}=\mathrm{UP}$. The lower bound uses the displayed circuit. For the upper bound use [bounded coefficient extraction and summation](../CountingAndUniqueCertificates/Counting.md) on polynomial-length displacement tuples. This claim about certificates does not require that the graph be recoverable from its circuit.

## What zero charge means

In one copy the $y,z$ conditions require bijections. The $r,s$ conditions then force every local choice to follow them. In two copies the two row labels chosen at source row $i$ give a multiset $X_i$ of size two. The two column labels at source column $j$ give $Y_j$. Every target label must occur twice overall on its side.

Each cell makes two ordered choices of a target pair with the same entry as that cell. The $r$ conditions require a target row label $a$ to be used along row $i$ exactly $d$ times its multiplicity in $X_i$. The $s$ conditions similarly require a column label $b$ along $j$ exactly $\ell$ times its multiplicity in $Y_j$. There is no pointwise synchronization of the copies. In particular a pair of independent isomorphisms would account for only some of these terms.

## Saturating the row bounds

Use $d=4g$ columns in $g\ge2$ blocks, each with labels $00,01,10,11$. Besides the $2d$ coordinate rows, put $N$ ordinary rows in each array, with $N>2$. In $A$ all ordinary entries are two. In $C$ ordinary row $a$ has twos exactly on a set $S_a$ given by a word of $g$ labels, one per block. We will ensure the following.

1. All words are distinct.
2. Each label in each block occurs in exactly $N/4$ words.
3. For any two different blocks, all sixteen ordered pairs of labels occur.

No coordinate row of $C$ can be used by an ordinary source row, since it contains no two. Hence the ordinary rows use exactly the ordinary labels, and the coordinate rows use only coordinate labels. A target ordinary row $a$ needs $2d$ uses across all source cells. It can occur in at most two source rows and in at most $2|S_a|=d/2$ source columns, because each label of $S_a$ occurs twice among the $Y_j$. Each eligible cell has only two choices to spend. The upper bound $2\cdot(d/2)\cdot2=2d$ must be tight.

Consequently each $a$ occurs in two distinct source rows. The column occurrences from $S_a$ are all in distinct source columns. Each cell in that rectangle uses $a$ twice, both times with the unique available column label in $S_a$. By properties 2 and 3, the two labels of every $Y_j$ are distinct and belong to the same block. Indeed a repetition or a pair from different blocks would occur together in some $S_a$, contradicting tightness.

In each block the $Y_j$ give a loopless degree-two multigraph on four points. It is either two doubled edges or a four-cycle. Each perfect matching on the block consists of pairs at a fixed nonzero binary difference, one of $01,10,11$. Thus the multigraph is the union of two such matchings, possibly identical.

Two ordinary rows can be partners in $X_i$ exactly when in **every** block their two labels are distinct and no edge of that block's multigraph joins the labels. This condition says each edge has exactly one endpoint in their two-element set. Necessity follows from tightness, and conversely every cell in row $i$ is then forced with the right row margins. For a given source column whose edge is $bb'$, the ordinary rows contribute exactly $N$ uses of $b$, since $N/4$ words contain it, each word is assigned to two rows, and each such cell contributes twice. They likewise contribute $N$ uses of $b'$. Thus the coordinate rows must supply precisely $2d$ of each. We will handle this remaining factor at the end.

## Forcing a Boolean choice

Let $H$ be the graph whose independent sets are desired, with $v$ vertices and $e$ edges. Make one data block per vertex and additional tag blocks. Organize the words in groups, each with equally many left and right words. Within a group every tag is constant on each side and the two sides differ by $11$ in that tag. Across different groups each pair of words agrees in some tag. Thus partners must be on opposite sides of the same group. The construction of the tags and balancing of columns are given below.

Use the following groups. At a data block without a special instruction, use $00$ on the left and $11$ on the right. A simultaneous translation of all labels in any one block of a group preserves its compatibility tests because edge types are differences.

* A group of one word per side using the default on all data blocks forces every block, tags included, to avoid the matching of difference $11$. Indeed the only possible partners differ by $11$ everywhere.
* Consequently the remaining matchings have differences $01$ and $10$. For difference $01$, partners must differ in their first bit. For difference $10$ they must differ in their second bit. A four-cycle requires both tests.
* For each vertex take a group with two words per side. In that vertex block put $00,11$ on the left and $01,10$ on the right. A four-cycle gives no partner. Either single matching type gives a unique partner to each word. Thus each vertex selects exactly one bit to test. Call the vertex selected when this is the first bit.
* For each edge $uv$ take four words on each side, indexed separately by $a,b\in\mathbb F_2$. In blocks $u,v$ use

$$
\begin{array}{c|cc}
 &u&v\\ \hline
\text{left}&(a,a)&(b,b)\\
\text{right}&(a,b)&(a,a+b).
\end{array}
$$

Here addition is over $\mathbb F_2$. On the left the two observed bits take all four values once for any choice. On the right the first bits together give only $(a,a)$. The three other observations give $(a,a+b)$, $(b,a)$ or $(b,a+b)$, each bijective. Since partners must have opposite observed bits, the first-first choice makes covering all words impossible. In every other case each word has a unique partner.

For a second instance, replace the right side of each edge group at the two special blocks by the left formula. All vertex choices now pass and partners remain unique. Both instances have the same dimensions.

## Producing tags with balanced columns

Put $s=v+e+10$, use $T=100s$ tag blocks and set $g=v+T$. For each pair of different blocks and each prescribed pair of labels, add a group of one word per side whose left word has those entries and whose right word is its translate by $11$ everywhere. Use default entries elsewhere. These groups impose no condition after exclusion of difference $11$. They guarantee property 3.

Make a bundle of four separate copies of every group, including the groups just added. In each data block translate the entire group by $01$ in copies three and four and leave the first two unchanged. Prior to translation the total multiset in each group in any data block is invariant under translation by $11$, as seen directly from the two sides. Thus each bundle has uniform frequencies at every data block. The prescribed values in the first copy of the extra groups have been preserved.

For each bundle at each tag choose the four left labels as follows. Two copies use the pair $\{00,11\}$ and the other two use $\{01,10\}$. Choose which two uniformly, then choose one label from the assigned pair independently in each copy. Right labels are their translates by $11$. This balances each tag, since the two sides have the same size. In bundles added to cover prescribed entries, condition the first copy on its specified left label at each specified tag. No bundle has more than two such tags. All bundle-tag choices are independent.

For two different groups, including copies in one bundle, require that the differences between their left labels include both $00$ and $11$ somewhere among the tags. This ensures agreement somewhere for any pair of sides. Outside at most four prescribed positions, each desired difference has probability $1/4$ for copies in different bundles or $1/6$ within a bundle. The latter follows because their assigned pairs agree with probability $1/3$. With $R\le4(1+v+e+16\binom g2)$ groups, the expected number of missing requirements is at most
$$
2\binom R2(5/6)^{T-4}<1 .
$$
For instance $R<400000s^2$, and $5/6<2^{-1/4}$ with $s\ge10$ suffices. Fix the choices one at a time without increasing this conditional expectation. Each remaining failure probability is a product over tags of rational probabilities from constant-size choices. Summing these gives a deterministic polynomial-time construction. Use the same tags in both instances.

Every two different groups are now incompatible as partners. Their words are also distinct across groups, since the two required differences ensure a differing tag as well as an agreeing one for every choice of sides. Within a group the tags separate sides and the displayed special entries distinguish words on the same side. This proves all three required properties. The ordinary target rows have at least two twos and are distinct, the source all-two row has multiplicity greater than two, and precisely the required coordinate rows have multiplicity two.

## Cancellation of the coordinate contribution

Fix the multigraph in each tag block, using either or both admissible types, and a passing choice on the data blocks. The ordinary target rows form $N/2$ disjoint forced partner pairs. Each pair must occur twice among the labeled source rows, with either order of the two labels independently. The number of choices is $N!2^N/(2!)^{N/2}$. The ordinary cell factors are forced. The number of ways to assign the block edges to the labeled source columns and order their endpoints depends only on the types of multigraphs, all of which on data blocks consist of two doubled edges.

The coordinate contribution, summed over these column assignments, is independent of the data bits. Indeed any two doubled perfect matchings on a block are related by permuting its four labels. Such relabeling also permutes the target coordinate rows with their two copies. This bijects the remaining coordinate choices, since the residual column demands are exactly $2d$ for each of the two labels. The ordinary partner choices need not be carried by that permutation. Only their number and the residual demands are used.

The common contribution is positive. For each assignment of unordered edges to source columns, the bipartite incidence graph of source columns against target column labels has degree two on both sides. Alternating around its cycles splits the incidences into two bijections. In copy $h=1,2$ send each source coordinate row at $j$ to the corresponding copy of the target coordinate row at the image of $j$ by bijection $h$. Use that bijection for the columns in the coordinate cells too. This respects all entries and gives exactly the required residual margins. The two global column labels at each site may have been ordered differently, since only their summed exponents matter.

After summing over tags the two length-two returns are therefore $K\,\#\mathrm{IS}(H)$ and $K\,2^v$ for the same positive factor $K$. Their ratio times $2^v$ counts independent sets. The [independent-set reduction](../CountingAndUniqueCertificates/Counting.md) supplies counting hardness. In fact the length-one return vanishes throughout the construction, since no ordinary target row is an all-two row.

## Other observations of the same walk

Write $J=D+2$, let $W$ be the grid matrix, let $Q$ be its dimension and put $L(t)=1+\sum_{j=1}^J L_j t^j$ for the rooted returns. A complete table through $J$ of **any one** of the following observations has unique evaluation exactly when $\mathrm{PP}=\mathrm{UP}$.

* First positive returns give $1-1/L(t)$.
* The determinant of $I-tW$ divided by its origin-deleted principal minor is $1/L(t)$ by the cofactor formula. The trace differences before and after deletion give the logarithm of this ratio, with multiplier $-1/j$ in degree $j$.
* Put $A(t)=\det(I-tW)$. Then $\log A(t)=-\sum_{j=1}^J Q L_j t^j/j$ to this order. The determinant with an origin impurity of strength zero or one through $J+1$ includes $A$ at strength zero.
* Disjoint directed cycle collections with a minus sign per cycle give $A$. Counts with $s$ independent color choices per cycle at $s=2,\ldots,J+2$ recover that sign by interpolation at $-1$.
* The primitive closed walk zeta series and the symmetric power traces both give $1/A$. The occupancy tables with cutoffs one and two include $A(-t)$ at cutoff one.

Each lower bound thus uses only information through degree two. For the converse see the [finite walk identities](../CountingAndUniqueCertificates/Measurements.md). In particular, for an extra order one sums displacements modulo the grid size, and for independently colored cycles one sums over collections on at most $J$ vertices with a unique ordering and starting point convention. The latter is a separate counting upper bound. No assumption that the rooted series alone determines the unsigned colored tables is needed.

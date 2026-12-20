# Graceful trees with prescribed component sizes

A graceful labeling of a tree of order $n$ uses each label from $0$ through $n-1$ once and each absolute edge difference from $1$ through $n-1$ once. The Ringel–Kotzig conjecture asks for such a labeling on every tree.

**Theorem.** Start with any gracefully labeled tree of order $n$ and an integer $m\ge5$. Pair the base labels $j$ and $n-1-j$, leaving a middle label alone if necessary. For each pair independently prescribe any two positive orders summing to $2m$, in either order. Use order $m$ at the middle label. There is an explicit rooted tree of each specified order to substitute at its base vertex so that connecting the roots along the original edges gives a graceful tree of order $nm$.

The shapes are constructed along with their labels. Arbitrary shapes of those orders are outside the claim. The construction is related to the [generalized delta construction discussed by Krop](https://arxiv.org/abs/1402.3994), where corresponding vertices in copies can be joined. Here the two pieces sharing a pair of label rows can even have orders $1$ and $2m-1$.

## A common attachment digit

Represent labels as $am+i$, where $a$ is a row and $0\le i<m$ a digit. At a paired set of rows denote the higher row by $L$ and the lower by $R$. We need a forest of two trees on these rows with three properties.

1. Its edges $L_iR_j$ use each signed difference $i-j$ from $1-m$ to $m-1$ except zero exactly once.
2. $L_1$ and $R_1$ belong to different components.
3. The smaller order equals a prescribed $s$ with $1\le s\le m$.

Interchanging rows reverses all differences, so either order can go to either attachment point.

This local test gives a product rule for arbitrary lists of available forests. For each pair $a$ let $c_a(i)$ count available choices satisfying the signed difference and size tests and separating the two copies of digit $i$. Then the number of choices with a marked common digit is

$$
\sum_{i=0}^{m-1}\prod_a c_a(i).
$$

Count first with the digit fixed. The factors are independent because their rows are disjoint. This contraction counts marked designs, so a design admitting two digits contributes twice. The following construction makes every factor positive at the same digit without requiring a search.

## Forests for every split

Write $ij$ for the edge $L_iR_j$ in the small tables.

* For $s=m$ take the two stars $L_iR_0$ and $L_0R_i$ for $1\le i<m$.
* For $s\le m-3$ take

$$
L_2R_1,\quad L_2R_{s+2},\quad
L_iR_0\ (2\le i<m),\quad
L_1R_i\ (2\le i\le s),\quad
L_0R_i\ (s+1\le i<m).
$$

The positive differences are $1$ and $2,\ldots,m-1$. The negative magnitudes are $s$, $1,\ldots,s-1$ and $s+1,\ldots,m-1$. The component of $L_1$ is a star of order $s$, allowing a singleton. In the other component the path $R_0,L_2,R_{s+2},L_0$ connects the two centers, with all remaining vertices leaves including $R_1$.

The remaining cases use the following seeds. The last column gives the component of $L_1$, listing its two sets of digits.

| Case | Width | Edges | Left and right sets |
| --- | --- | --- | --- |
| $s=m-1$ | 5 | 21 20 30 40 23 02 14 04 | 0,1 and 2,4 |
| $s=m-2$, $m=5$ | 5 | 21 42 30 40 23 02 14 04 | 0,1,3,4 and 0,2,4 |
| $s=m-2$, $m\ge6$ | 6 | 21 20 52 40 50 34 24 03 15 05 | 0,1 and 3,5 |

In each row subtraction gives precisely the required signed differences. Following the edges gives the displayed component and its connected complement, with one fewer edge than vertices in each. In the first and third rows the two zero digits are separated. For each new digit $i$ from the seed width through $m-1$, add $L_iR_0$ and $L_0R_i$. This attaches one leaf to each component, adds differences $\pm i$ and leaves the attachment points separated. The second row needs no extension.

## Joining and checking all differences

Use the indicated forests. In a middle row put a star centered at digit zero. Connect digit one along each base edge. Each component has exactly one attachment point and contracting the components gives the base tree, proving connectivity and absence of cycles.

The joining edges realize precisely the positive multiples of $m$ below $nm$. For rows at distance $d$, the internal differences are

$$
dm-(m-1),\ldots,dm-1,\qquad dm+1,\ldots,dm+(m-1).
$$

The successive distances are $n-1,n-3,\ldots$ down to one or two. These intervals therefore cover each remaining difference exactly once, except that for odd $n$ the initial $1,\ldots,m-1$ come from the middle star. This completes the proof.

For instance a base path labeled $0,3,1,2$ with width five allows orders $1,9,3,7$ along that path. The construction can be iterated using the resulting graceful labeling. This solves a family of substitution problems and leaves the unrestricted conjecture open.

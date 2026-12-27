# A missing vector on every balanced binary rank-three cut

The exact value of $R(5,5)$ is open here. See the [Small Ramsey Numbers survey](https://www.cs.rit.edu/~spr/ElJC/ejcram18.pdf) and [the rank-two cut result](https://aixiv.online/abs/2612.02161). We prove an obstruction at rank three by keeping the common red and common blue constraints in the same pair of dual planes.

**Theorem.** Take a red-blue complete graph on 43 vertices with no monochromatic five-clique. Suppose each vertex has at least 18 incident edges of each color. Split the vertices into $X,Y$ of sizes 21 and 22. Suppose the cross colors are given by labels in $\mathbb F_2^3$, red exactly when the two labels have dot product one. Then at least one side misses a nonzero label.

The degree assumption is displayed to separate the proof from the known numerical theorem $R(4,5)=25$, which implies it since each color neighborhood has size at most 24. The argument below only uses the stated degree condition and elementary smaller bounds. In a rank-three factorization of the binary cross matrix both label sets span, so the number of distinct nonzero row or column types on at least one side is at most six. The obstruction does not handle cuts with missing labels or arbitrary higher ranks.

## Local bounds

Suppose all seven nonzero labels occur on each side. Write $X_a,Y_b$ for the corresponding classes, allowing zero as well. A same-color pair has at most thirteen common neighbors of its color. Indeed a triangle-free graph on fourteen vertices has an independent five-set. A vertex with five neighbors suffices, and otherwise at least nine nonneighbors contain an independent four-set by $R(3,4)\le9$. For that last bound a triangle-free graph on nine vertices avoiding an independent four-set would have degrees at most three and at least three by $R(3,3)\le6$ on the nonneighbors, contradicting parity. The six-vertex bound follows by looking at three incident edges of one color.

Each zero class has size at most one. A blue pair there would have the entire other side as blue neighbors. A red pair there would have at least $2\cdot18-22=14$ common red neighbors on its own side. Every nonzero class has size at most five. Otherwise a monochromatic triangle in it has at least five common neighbors of its color across the cut if that color occurs at least five times across the cut. Those neighbors must form an opposite-color clique, impossible. If one cross color occurs at most four times then the other occurs at least seventeen times, so even an internal pair of that other color is forbidden and the class is a clique of size at most four.

In fact no nonzero class can be a red clique of size three or more, since at most $1+3\cdot5=16$ opposite vertices are blue to it. A class of size five has both colors and no monochromatic triangle, by the preceding bounds.

We use one rule repeatedly. If two distinct nonzero classes on one side have a common red pair across the cut (both endpoints red to both classes, and red to each other) and a common blue pair in the analogous sense, their combined size is at most five. Otherwise a monochromatic triangle in the union extends across the cut.

## Eliminating classes of size five

Suppose a class of size five has label $b$. On the other side let $R,B$ be its red and blue neighbors. Both have size at most thirteen, hence at least eight. Among the three nonzero classes in $B$ some class $c$ has a blue pair, since otherwise $|B|\le1+3\cdot2$. Choose $d$ perpendicular to $c$ other than zero and $b$. Both $d$ and $d+b$ occur on the side of $b$. Their red neighborhoods partition $R$ when restricted to $R$. Each part is a blue clique by the rule applied with $b$ and the corresponding label. Thus $|R|\le8$.

This excludes size five on $X$. If it occurs on $Y$, then $|B|=13$ and all three nonzero classes in $B$ have size four, since $X$ has no class of size five. Each contains a blue pair. For every $d$ other than zero and $b$, some nonzero $c$ is perpendicular to both $b,d$, so the part of $R$ red to $d$ is a blue clique. Any two vertices of $R$ belong together to some such part. Indeed the two linear equations on $d$ prescribing dot product one with their labels have solution $b$ and at least one other solution in dimension three. This makes all eight vertices of $R$ a blue clique, impossible.

## Counting lines

Now each nonzero class has size at most four. None of size at least three is a blue clique, since at most sixteen opposite vertices are red to it. Thus every class of size at least three, called large below, has both colors. Let $u,v$ count the large classes on $X,Y$. Since the zero classes have size at most one,
$$
 21\le 1+14+2u,\qquad 22\le1+14+2v.
$$
Hence $u\ge3$ and $v\ge4$.

Fix a large $X_d$. The three nonzero labels in $d^\perp$ form a line. For each pair $b,c$ on this line whose $Y$ sizes sum to at least six, the two solutions $a$ to
$$
 a\cdot b=a\cdot c=1
$$
must both be nonlarge on $X$, by the rule and the blue pair in $X_d$. The two solutions differ by $d$. Different pairs on the line give disjoint solution pairs, since the three labels sum to zero. The same conclusions hold with the sides exchanged.

If $u\ge4$, at most one pair on such a line can have sum at least six. Suppose $v\ge5$. Of all lines containing at least two large $X$ labels, at most one has a large $Y$ normal, since each such normal must be the sum of two nonlarge nonzero $Y$ labels and there are at most two of these labels. There are at most two more lines with nonlarge normal. Yet any four distinct points determine at least four lines. If three are collinear, the fourth gives three further lines, and otherwise all six pairs give different lines. Thus $u\ge4$ implies $v=4$ and by exchange $u=4$.

If $u=3$, all three large $X$ classes have size four and all four remaining nonzero classes have size two. Every large $Y$ normal must avoid all three size-four labels on its perpendicular line, since one such label would make two pairs of sum at least six, impossible for $v\ge4$. At most one normal has dot product one with all three distinct labels. Indeed if dependent they sum to zero, and otherwise they form a basis. This contradicts $v\ge4$.

It remains that $u=v=4$. The four large $Y$ classes have size four except possibly one of size three, and the three others size two except possibly one singleton. There is room for at most one unit of deficit in total since $1+4\cdot4+3\cdot2=23$. Without a singleton, the same avoidance argument applied to three size-four labels gives a contradiction. With a singleton all four large $Y$ labels have size four. Any line containing two of these must have a nonlarge $X$ normal unless its third point is the singleton. A line containing exactly one of these must also have a nonlarge normal unless it contains the singleton.

At most three lines pass through the singleton. Thus some large $X$ normal $z$ has a line entirely avoiding the four large labels. They are exactly the four labels with dot product one against $z$. For any other large $X$ normal $d$, exactly two of those four labels lie on its perpendicular line. They give a pair of sum eight, but $z$ is one of the forbidden solutions $a$ for that pair. This final contradiction proves the theorem. $\square$

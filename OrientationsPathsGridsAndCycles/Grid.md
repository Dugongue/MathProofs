# Rectangles, cliques and shared cuts in a grid

Write $g(n)$ for the least $N$ forcing a red rectangle or a blue clique of order $n$ in a red-blue edge colouring of the Cartesian product $K_N\square K_N$. All logarithms below have base two. Put $L=\log n$.

**Theorem.** For all sufficiently large $n$,

$$
\log g(n)\ge L^2-4L\log L-O(L).
$$

Moreover, the leading constant 1 is sharp for the class of colourings with balanced shared cuts defined below.

The construction refines the cut construction in [Conlon, Fox, He, Mubayi, Suk and Verstraëte, Section 3](https://arxiv.org/pdf/2210.03545), where the lower bound is stated with an unspecified positive constant. We use evaluations of polynomials to limit how often a pair of rows occurs together. In the other direction we bound the number of rows that can support an adaptively chosen sequence of cuts. The unrestricted upper bound remains open here.

## Cuts and the upper bound

For distinct rows $y,z$, let $A_{yz}$ be the columns in which their vertical edge is red. A cut of the columns is a partition into two labelled sides. Say it is **supported** on a set $U$ of rows if, for every distinct $y,z\in U$, the set $A_{yz}$ lies entirely on one side. The side can depend on the pair. Consequently, horizontal edges across this cut in rows of $U$ cannot form a red rectangle with one another.

Allow a finite collection of cuts indexed by $i$, each with its own support $U_i$. Repetitions are allowed. For every row $y$ take a probability distribution $p_y$ on the indices supported on those with $y\in U_i$. Suppose every distinct pair of columns is separated with probability at least $\delta>0$ under each $p_y$. Define

$$
D=\sum_i\max_y p_y(i).
$$

We call a sequence of such representations balanced here if $\delta\ge 1/2-o(1)$ and $D\le n^{1+o(1)}$. These conditions refer only to the vertical edges. There is no restriction on how the horizontal edges are selected.

**Claim.** Given $0<\eta<\delta<1$, put

$$
t=\left\lceil\frac{\log(8n)}{-\log(1-\delta+\eta)}\right\rceil.
$$

If the grid has $M\ge 8n$ columns and at least $2n(D/\eta)^t$ rows, then some column contains a blue clique of order $n$.

Start with all rows and one cell consisting of all columns. At any step let $P$ be the set of unordered distinct column pairs lying in a common current cell. If $P$ is empty, stop. For cut $i$ let $f_i$ be the fraction of $P$ separated by that cut. Under every surviving row distribution, the expectation of $f_i$ is at least $\delta$. Since $f_i\le 1$, the cuts with $f_i\ge\delta-\eta$ have total probability at least $\eta$ for each row. If $S$ is the current row set, then

$$
\eta|S|\le \sum_{i:f_i\ge\delta-\eta}|S\cap U_i|\max_y p_y(i).
$$

Thus one such cut retains at least $\eta|S|/D$ rows in its support. Keep those rows and split every cell by this cut. This reduces $|P|$ by a factor at most $1-\delta+\eta$.

After at most $t$ steps at least $2n$ rows survive. For two uniform independent columns, the probability of sharing a cell is at most

$$
1/M+(1-\delta+\eta)^t\le 1/(4n).
$$

By Cauchy–Schwarz there are at least $4n$ nonempty cells. Choose one representative column from each. For two surviving rows their red vertical edges occur in at most one representative column, since all columns carrying such an edge agree on every selected cut.

Write $s$ for the number of surviving rows. If no representative contains a blue clique of order $n$, Turán's theorem gives at least

$$
\frac{s}{2}\left(\frac{s}{n-1}-1\right)\ge \frac{s^2}{4n}
$$

red edges on these rows in each representative. Their disjointness gives a total of at most $\binom{s}{2}$, a contradiction.

For a square grid with a balanced representation take $\eta=1/L$ and decrease $\delta$ to $1/2$ if necessary. Then $t=(1+o(1))L$. Any such grid avoiding both outcomes has $\log N\le(1+o(1))L^2$. More generally the same argument gives $\log N=O(\log^2 n)$ for any fixed positive separation and polynomial $D$.

## A construction attaining the leading constant

Take

$$
q=2^{\lfloor L-2\log L-3\rfloor},\qquad
k=\lfloor L-2\log L-3\rfloor,\qquad d=\lceil L^5\rceil,\qquad N=q^k .
$$

Work over the field of order $q$. Index the rows by all polynomials of degree less than $k$, including zero. Choose $d$ distinct field elements $a_j$, possible for large $n$. Assign to the columns binary words of length $d$ with every two words differing in at least $(1/2-1/L)d$ positions. Such an assignment exists since independent uniform words have failure probability at most $\binom N2\exp(-2d/L^2)<1$ by Hoeffding's inequality.

For each coordinate $j$ and field element $b$, use the cut given by bit $j$ with row support

$$
U_{j,b}=\{y:y(a_j)=b\}.
$$

For each unordered pair of rows $y,z$ and each coordinate $j$ at which their evaluations agree, independently prescribe a uniform bit. Colour the vertical edge on these rows red in a column exactly when the column matches all the prescribed bits. Distinct row polynomials agree at most $k-1$ times. In each fixed column the red edge events are independent across pairs of rows, with probabilities at least $2^{1-k}$. Every cut is supported as required. For a row $y$ use the uniform distribution on the $d$ indices $(j,y(a_j))$. These distributions have separation at least $1/2-1/L$ and $D=q$.

Independently for each pair of columns choose a uniform coordinate $j$ at which they differ and a uniform field element $b$. Colour the horizontal edge between them red in exactly the rows of $U_{j,b}$. A red rectangle would require two columns separated by this cut to match the same prescribed bit, which is impossible. In any fixed row the horizontal edges are independently red with probability $1/q$.

All within-line red probabilities are at least $8L^2/n$. A union bound gives probability at most

$$
2N\binom Nn\exp\left(-\frac{8L^2}{n}\binom n2\right)<1
$$

of a blue clique of order $n$ in any line, since $\log N\le L^2$. Every clique of order at least three lies in a line. Hence $g(n)>N$ and the claimed estimate follows from $\log N=\lfloor L-2\log L-3\rfloor^2$.

The restriction in the upper bound is substantive. Avoiding red rectangles directly supplies a cut for each pair of columns supported on the rows where that pair is red, by putting one column alone on a side. This observation gives no uniform bound of the required strength on separation and $D$.

# Simultaneous determinantal schemes on a family of squarefree forms

Let $R=\mathbb Z[t_1,\ldots,t_q]$. For a form $F$ of degree $D$ let $C_j(F)$ have rows indexed by order $j$ partial derivatives and columns by monomials of degree $D-j$, with entries the corresponding coefficients. Write $I_a$ for the ideal of minors of size $a$, with the unit ideal for $a\le 0$ and zero for oversized minors.

**Theorem.** Prescribe finitely many distinct orders $k\ge 2$, at least one, and at each order an arbitrary polynomial matrix $M_k$ over $R$ of positive dimensions. For all sufficiently large $D$ there is a squarefree homogeneous family
$$
F=G+\left(\prod_{x\in X}x\right)\sum_{a=1}^q t_a z_a,
\qquad |X|=D-1,
$$
where $G$ has only unit coefficients $+1$ on its support and none of the displayed variable terms. The letters $z_a$ are distinct and outside $X$. Every field fiber is concise and absolutely irreducible. For each prescribed order there is an integer $h_k\ge 0$ such that
$$
I_{h_k+b}(C_k(F))=I_b(M_k)\qquad (b\ge 1).
$$
In fact the matrices are equivalent by invertible operations to $I_{h_k}\oplus M_k$ up to zero padding, where the first summand denotes an identity matrix. Complementary orders give the transposes. All other orders have constant identity and zero blocks only. Every assertion about matrix equivalence and ideals persists under arbitrary base change.

Thus one parameter occupies one coefficient even when it occurs with high powers in many unrelated matrices. The conclusion concerns ideals with their full scheme structure.

## Linear presentations

First enlarge each matrix by identity blocks and invertible operations until its entries are affine linear. Indeed, to remove a term $uv$ of degree at least two at position $(i,j)$, split its monomial into two positive-degree factors with the integer coefficient absorbed into one. Replace the matrix $M$ by
$$
\begin{pmatrix}
 M-uv e_i e_j^T & u e_i \\
 -v e_j^T & 1
\end{pmatrix}.
$$
Clearing the last row and column gives $M\oplus (1)$. The sum of the positive parts of monomial degrees minus one, counted term by term, decreases. Denote the resulting matrix by $L=\sum_{a=0}^q t_a L_a$ with $t_0=1$, of shape $n\times m$.

We realize $L$ by a block matrix
$$
P=\begin{pmatrix}0&U\\ V&B\end{pmatrix}
$$
where $B$ is unit upper triangular, $B,V$ are binary, and row $i$ of $U$ has $t_a$ at the distinct positions $(i,a)$ and zeros elsewhere. To specify $B,V$, prescribe the rows of $W=B^{-1}V$ in reverse order. Start with the coordinate rows of length $m$, supplied by $V$. Each further row has zero row in $V$ and is the negative sum of any subset of later rows, by placing ones in $B$ in their columns. This gives arbitrarily many copies of either sign of each coordinate row by repeated negation. Finally supply the rows $(i,a)$ as the negative sums giving $-(L_a)_{i,*}$, using distinct copies within each sum. Clearing the invertible block leaves $-UW=L$. This proves the desired stable equivalence without division by any parameter.

## A common set of letters

Let $r$ be the sum of the enlarged row counts $n$ and $K$ the largest prescribed order. Take $D>2K$ and $D\ge r+K$. Choose in $X$ one common letter, a distinct marker for every enlarged row, and $K-2$ further letters in order. Give each top row $i$ of each $P$ its own set $A_i$ of size $k$, consisting of the common letter, its marker and the first $k-2$ further letters. These sets intersect pairwise and are incomparable.

Introduce also $z_0$. Represent column $(i,a)$ in the right block by
$$
R_{i,a}=\{z_a\}\cup (X\setminus A_i).
$$
Represent every remaining column and every bottom row by its own entirely fresh disjoint set of letters, of size $D-k$ for columns and $k$ for rows. Call all the representing sets terminals. They form an antichain. In particular no address $A_i$ fits in a complement because all addresses meet.

For every bottom entry equal to one take the monomial on the union of its two terminals with coefficient one. Such a union contains precisely its two terminals, since its row is fresh and its column contains no other terminal. These supports are distinct. Also take the monomial on $X\cup\{z_a\}$ with coefficient $t_a$ for each $0\le a\le q$. The letters so far are called basic.

In a partition of a support into two nonempty parts each containing a terminal, a bottom union must split into its two terminals. For the support with $z_a$, the part $S$ without $z_a$ must contain an address $A_i$. Its opposite cannot contain any address and must therefore contain $R_{l,a}$ for some $l$. Hence $A_i\subseteq S\subseteq A_l$, forcing equality. Exactly the intended entries of $U$ are obtained simultaneously at every prescribed order.

## Removing all unwanted partitions

For **every** nonempty basic set $S$ of size less than $D$ containing no terminal, add one monomial with coefficient one on $S\cup Q_S$, using $D-|S|$ new letters private to it. No size efficiency is needed. This finishes $F$.

At an interior order only squarefree indices matter. A nonzero entry pairs disjoint subsets whose union is a support and gives its coefficient. Whenever a private set is split between the two sides, each side identifies the unique support and its unique complement. These entries form isolated unit pivots. Otherwise a side with private letters contains the entire private set and is partnered to a nonempty basic subset containing no terminal. For each such basic row or column we have a dedicated partner, by taking the private set attached to that very subset. Every extra partner is a duplicate unit column or row and clears by subtraction.

Order the basic indices containing no terminal first, then their dedicated partners, then the remaining basic indices. Up to isolated pivots and zeros the matrix has shape
$$
\begin{pmatrix}
 A&I&B'\\
 I&0&0\\
 C&0&T
\end{pmatrix}.
$$
Use the second block row to clear $A,C$, then the second block column to clear $B'$. The surviving $T$ is exactly the contribution from partitions with terminals on both sides. Since $D>2K$, this gives $P$ at the designated order and its transpose at the complement, with no overlap. At the ends a coefficient one already supplies the unique pivot. This completes the matrix assertion. Invertible operations preserve minor ideals by multilinearity in both directions. In a sum with an identity of size $h$, adjoining all its pivots realizes every $b$-minor as an $(h+b)$-minor, and expansion in those pivots gives the reverse ideal inclusion.

At order one every basic singleton has a dedicated partner. Every private singleton either splits its private set or is itself the unique partner containing all private letters for a basic set of size $D-1$, which cannot have a larger mask. Thus the first derivatives are independent over every field, proving conciseness. For irreducibility, a factorization of a multilinear form over an algebraic closure would separate the variables into disjoint sets by additivity of degrees in each variable. The factors would be homogeneous by comparing lowest and highest degrees. A private letter occurs in exactly one monomial, so the factor on the other set would be a single monomial, since products on disjoint variables cannot cancel. No letter divides the form, as the private terms attached to two distinct basic singletons have disjoint supports. This rules out a nonconstant second factor.

## Consequences

For any finite collection of closed subschemes of affine $q$-space over the integers, take for each $M_k$ one row of ideal generators, using a zero row for the zero ideal. The corresponding rank bounds $\operatorname{rank} C_k\le h_k$, imposed by minors, pull back to these very subschemes. Imposing any subcollection gives its scheme-theoretic intersection. For instance two orders can impose $(t_1^a)$ and $(t_1^b)$ on the same coefficient, with intersection of length $\min(a,b)$ over every field, although their geometric point sets agree for all positive $a,b$.

More generally a presentation with $p$ output generators gives its $i$th Fitting ideal by taking $b=p-i$ for $0\le i<p$. The whole sequence is retained at one order. No assertion equating these derivative rank conditions with a decomposition into powers is needed.
# Exact full-rank criterion for the stacked matrices in MathOverflow 227463

Let $K$ be an infinite field and let $1\le N\le T$. Fix vectors
$b_1,\ldots,b_T\in K^M$ and write them as the rows of a $T\times M$ matrix $B$.
Call a matrix $X=(x_1,\ldots,x_T)\in K^{N\times T}$ full spark if every
subset of at most $N$ columns is linearly independent. The columns of the
matrix in the question are $b_t\otimes x_t$. The question takes $K=\mathbb R$
and restricts $B$ to binary entries.

For a nonempty index set $S\subseteq\{1,\ldots,T\}$, let $W_S\subseteq K^S$
be the column space of $B$ restricted to the rows in $S$.

**Theorem.** The stacked matrix has column rank $T$ for every full-spark $X$
if and only if, for every nonempty $S$, there is a nonzero $w\in W_S$ with
at most $N$ nonzero entries. Equivalently, for every nonempty $S$ there is
a functional $\lambda:K^M\to K$ such that $\lambda(b_t)$ is nonzero for
between one and $N$ indices $t\in S$.

## Proof

Suppose the condition holds. Given a nonzero relation
$\sum_t c_t b_t\otimes x_t=0$, let $S$ be the support of its coefficients.
For every $w\in W_S$, applying the functional that defines $w$ to the
first tensor factor gives $\sum_{t\in S}c_t w_t x_t=0$. Choose a nonzero
$w$ of support at most $N$. Every $c_t$ on $S$ is nonzero, so this is a
nonzero relation among at most $N$ columns of $X$, a contradiction.

Conversely, suppose some nonempty $S$ has no such $w$ and set
$L=W_S^\perp\subseteq K^S$ under the standard nondegenerate pairing.
Write $d=\min(N,|S|)$. For every $d$-element set $J\subseteq S$, projection
$L\to K^J$ is surjective. In fact, a functional killing its image would
extend by zero to a vector of $L^\perp=W_S$ supported on $J$, so this
functional must vanish.

Choose $d$ vectors in $L$ as rows of a matrix. For each such $J$, the
determinant of their restrictions to $J$ is a polynomial on $L^d$.
Surjectivity shows that the polynomial is nonzero, since the rows can be
chosen to restrict to the coordinate basis of $K^J$. In coordinates on
$L^d$, the finite product of these determinant polynomials is nonzero
because a polynomial ring over a field is a domain. A nonzero polynomial
over an infinite field has a nonzero value, by induction on its number
of variables. Thus one choice of the $d$ rows makes every determinant
nonzero. Add $N-d$ zero rows to obtain $X_S$. Every subset of at most $N$
of its columns is independent, since every subset of at most $d$ can
be extended to $d$ columns in $S$.

Adjoin the remaining columns one at a time. At each step avoid the
spans of all subsets of at most $N-1$ of the columns already present.
These are finitely many proper subspaces of $K^N$, so their union
cannot exhaust $K^N$. For example, choose a nonzero linear form
vanishing on each span and apply the same polynomial nonvanishing
argument to their product. The resulting $X$ is full spark.

Each row of $X_S$ lies in $W_S^\perp$, so $X_S B_S=0$. Equivalently
$\sum_{t\in S} b_t\otimes x_t=0$. This is a nonzero relation, with
coefficient $1$ on the nonempty set $S$. This proves the converse.

## Comparison with the question's sufficient condition

If each column of $B$ has at most $N$ nonzero entries and no row of $B$
is zero, then for a nonempty $S$ select any nonzero entry in one of its
rows and use the corresponding restricted column for $w$.

The exact criterion also allows dense columns. Take $N\ge2$, $T=N+1$
and $M=2$. Put one row $(1,0)$ and $N$ rows $(1,1)$. The first column
has $N+1$ nonzero entries. When $S$ contains the exceptional row,
the difference of the two columns is supported only on that row.
Otherwise the second column restricted to $S$ has support size $|S|\le N$.

This is an informal proof. The open Lean submission establishes the
sufficient direction for binary masks over the reals. The converse above
uses the requirement that the stacked matrix have full rank for every
full-spark $X$.

Related Lean submission: https://github.com/lefttosolve2/open-math-agents/pull/61203

Source question: https://mathoverflow.net/questions/227463/when-does-this-matrix-have-full-rank

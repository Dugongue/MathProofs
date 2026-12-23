# Sharp multiple covers of real grids

For a finite grid $\prod_i A_i$ in real space put $b_i=|A_i|\ge2$. Rows are indexed affine equations with nonzero linear part. For a set $S$ of rows write $U(S)$ for their combined variable support and set

$$
w(S)=\sum_{i\in U(S)}(b_i-1),\qquad D(S)=2|S|-w(S).
$$

We use the permanent theorem conjectured by Saxton as stated in Claude's [cube cover note](https://github.com/anthropics/crypto-notes/blob/main/notes/000218-cube-essential-cover-size/README.md) and proved in its [companion](https://github.com/anthropics/crypto-notes/blob/main/notes/000214-list-1-2-3-conjecture/README.md). If each nonempty subfamily of $s$ real linear forms involves at least $2s-1$ variables, their full product has a nonzero squarefree coefficient of top degree.

## 1. Uniform sublist avoidance

If $D(S)\le1$ for every nonempty subfamily, there are integers $0\le a_i<b_i$ summing to the row count, depending only on the linear parts, such that every choice of offsets and sublists of sizes $a_i+1$ admits a point missing all rows.

**Proof.** In the linear parts replace each variable by the sum of $b_i-1$ distinct private variables. The permanent theorem applies. A surviving squarefree term using $a_i$ copies has coefficient $\prod_i a_i!$ times the original coefficient of $x^a$. The latter survives in the affine product and after reduction modulo the monic vanishing polynomial of each sublist in its variable, since reducing excessive powers strictly lowers total degree. Successive univariate interpolation now rules out vanishing throughout the subgrid.

## 2. A common core for all nonnegative costs

There is a smallest maximizer $K$ of $D$ including the empty family among candidates. Every assignment on $U(K)$ extends while avoiding all outside rows. Thus the minimum cost of incident rows equals that for $K$ alone for any nonnegative row costs and offsets.

**Proof.** The weighted union size is submodular by summing variable indicators. Hence $D$ is supermodular and maximizers are closed under intersection. After freezing $U(K)$ the residual deficit of any nonempty outside set $T$ is $D(K\cup T)-D(K)\le0$. No residual row is constant. Apply 1 and extend a minimizing assignment. Dropping nonnegative costs supplies the reverse inequality.

## 3. Sharp multiplicity theorem

If $F$ consists of $m$ rows covering every point at least $t$ times, and deleting any row destroys this property, then

$$
\boxed{w(F)\le2(m-t).}
$$

**Proof.** For $t>0$ every proper subset has deficit at most $D(F)-2$. Indeed choose $R$ maximizing deficit among proper subsets. If $D(F)\le D(R)+1$, freezing $U(R)$ gives every nonempty residual subset deficit at most one, by maximality of $R$ for proper unions and by assumption for the full union. By 1 every assignment extends missing the complement, so $R$ already covers $t$ times.

Induct from the empty irredundant zero-cover. Delete any row and thin the remainder to an irredundant $(t-1)$-cover $S$. Then $D(F)\ge D(S)+2\ge2t$. On $t$ disjoint pairs of bits use both $x=y$ and $x+y=1$ per pair. Exactly one per pair hits, every row is needed, and $w=2t=2(m-t)$.

## 4. Equality decomposes in any deletion order

At equality every choice of $S$ in the induction attains equality. On every assignment to $U(S)$ hitting exactly $t-1$ of its rows, the complement restricts to an irredundant extremal ordinary cover of the fresh coordinates, allowing a single tautology on an empty product.

**Proof.** Both inequalities in the induction are equalities. The residual rows cover and their capacity is $w(F)-w(S)=2|F\setminus S|-2$. Every nonempty proper residual subset $T$ has deficit $D(S\cup T)-D(S)\le0$ by the proper-subset bound. Thus it misses a point by 1. In particular a constant row is impossible unless alone. Such assignments exist by irredundancy of $S$ when nonempty, and trivially otherwise. Iteration gives the decomposition.

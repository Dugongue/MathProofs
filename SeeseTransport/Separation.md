# Testing individual inverse bits by separating two claims

All matrices are binary. Write $P$ for a square nonsingular matrix on named row and column sorts, with a supplied entry test in ordinary vertex-set MSO. Sizes need not be supplied as numbers. The action of $P$ on subsets need not be testable.

A parity certificate for a predicate is a fixed ordinary MSO test with a bit argument. Every accepted bit must be correct on the inputs under discussion. The test may abstain by accepting neither bit. Auxiliary choices are quantified inside the test. Global marks may be fixed throughout an instance. For example, allow a fixed list of formulas for individual orders with local advice. On a set check the order axioms, then take an alternating subset starting at its least element. Its last element belongs to the alternating subset exactly for odd size. Handle the empty set by bit zero. Different verified orders always give the same answer. No parity primitive is being used.

For a row subset $Z$ and a column subset $S$ the bit of interest is
$$
 h(Z,S)=1_Z^\top P1_S.
$$
For instance, certify all row parities of $P1_S$ on $Z$, each with fresh local advice, and take parity of the set of positive rows in $Z$. One can also reverse the two shores, or cancel a bounded number of rows or columns by symmetric difference before counting. The two arguments below apply to any sound test for this bit.

## Target-dependent separation

Fix a column index $i$. The correct row set $Z_i$ satisfies $1_{Z_i}^\top P=e_i^\top$. To determine the single inverse entry at $(i,j)$ use the following predicate on a candidate $Z$.

For every row subset $U$ containing $j$ there is a column subset $S$ with certificates for
$$
 h(U,S)=1,\qquad h(Z,S)=[i\in S].
 \tag{1}
$$

**Theorem 1.** If $Z_i$ passes this test, the inverse entry is given by the existence of a passing $Z$ containing $j$. It suffices to be able to certify the two displayed parities for $Z_i$ and each indicated $U$. The choice of $S$ may depend on $i,j,U$. No single family of separating vectors needs to be marked or ordered.

**Proof.** For a passing $Z$ with a wrong bit at $j$ take $U=Z\triangle Z_i$. For every $S$ the second equality implies $h(U,S)=0$, contradicting the first. The correct candidate supplies completeness. $\square$

There is an alternative test with a different completeness requirement. Accept $Z$ if no column subset $S$ certifies $h(Z,S)\ne[i\in S]$. This always accepts the correct set. It determines the bit if every $Z$ wrong at $j$ has a single certified mismatch. This version requires no certificates for the correct set. The two tests may use separate predicates.

## A dimension bound allowing missing directions

Let $\mathcal S$ be any supplied family of sets $S$ on the columns. Assume a fixed formula gives $t(S)=P1_S$ on these sets, and that $1_Z^\top t(S)$ is testable for **every** $Z$ and $S\in\mathcal S$. In particular one can require individually orderable sets $t(S)$, regardless of whether $S$ is orderable. A different choice of witnesses for each $S$ and each row check is allowed. Only the sets themselves are quantified, without names for the family.

**Theorem 2.** If $W$ is the span of the $t(S)$ and $b$ is its codimension, one can supply by fixed entry formulas a matrix $C$ for which
$$
 C|_W=P^{-1}|_W,\qquad \operatorname{rk}(C+P^{-1})\le b .
$$
The formulas are independent of $b$ and the number of sets.

**Proof.** Mark a row subset $J$ on which coordinate restriction is an isomorphism from $W$ to the full space on $J$. For each output $i$, use the unique $Z\subseteq J$ satisfying
$$
 1_Z^\top t(S)=[i\in S]\qquad(S\in\mathcal S).
$$
Existence follows by expressing the functional $e_i^\top P^{-1}$ on $W$ in the coordinate basis given by $J$. The tested vectors span $W$, proving uniqueness. Thus membership of $j$ in this $Z$ gives a fixed entry formula for $C$. The difference map vanishes on $W$, proving the bound. This also covers $W=0$. $\square$

Only one side of a collection of linear equations needs a uniform pairing test. The other side of each equation is read one coordinate at a time. There is no operation in these formulas that takes the span of an arbitrary supplied family.

## Terminal consequence

Use $P$ on rows $X\cup I$ and columns $Y\cup I$ of a minimal linkage of order $k$. Let $A$ be the internal adjacency with the same diagonal, and $N=P^{-1}[I,I]$. Multiplication of the block matrices gives $\operatorname{rk}(1+AN)\le k$. Thus the internal block $C_0$ of Theorem 2 satisfies
$$
 \operatorname{rk}(1+AC_0)\le k+b .
$$
The same calculation works for any supplied internal matrix agreeing with $N$ except on $b$ rows and columns in total. Its error is supported on their union. For $b=O(k)$ the [approximate inverse theorem](../SeeseLinks/Sparse.md) supplies terminal matchings growing without bound with $k$. Its formulas do not depend on the implied constant. For example one can use Theorem 1 on an externally marked rectangle omitting that many rows and columns and pad with zeros. No requirement is imposed on bits outside the rectangle.

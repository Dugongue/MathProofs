# The first order length forcing uniform third-order truth iteration

Let $X$ be a set of integers and $J(X)$ the set of true sentences of full third-order arithmetic with $X$ named. The language has numbers, sets of numbers and sets of sets of numbers. For every well-order $L$ on a subset of the natural numbers form

$$
R_a^L=J\left(X\oplus\bigoplus_{b<_L a}R_b^L\right),
\qquad S_L=X\oplus\bigoplus_{a\in L}R_a^L.
$$

Use fixed integer tags, with missing rows and malformed sentences returning zero. The order is not supplied to a reader of the table. Say an order is definable if its domain and comparison are given by finite third-order formulas in $X$, with integer constants allowed. Set

$$
\gamma=\sup\{|L|:L\text{ is definable}\}
$$

where bars here denote order type. Let $U$ record $J(X)$, all validity bits of pairs of defining formulas and all the tables of valid presentations, with zero rows otherwise.

**Theorem.** For each length $\alpha\le\gamma$ there is a least Turing degree among $S_L$ over **all** presentations of length $\alpha$. These degrees increase strictly. Below $\gamma$ every definable presentation attains the minimum. At $\gamma$ the minimum is the degree of $U$. At $\gamma+1$ it is that of $J(U)$. Thus $\gamma$ and $\gamma+1$ are the respective first lengths forcing these two levels for every presentation.

More strongly, the uniform join of any sequence of tables whose order types below $\gamma$ are cofinal in $\gamma$ computes $U$, without order codes, validity certificates or a modulus of cofinality. For definable orders this gives an equivalence if the defining codes are uniformly supplied. No upper bound is claimed for arbitrary presentations hiding extra information.

## What a row can see

Write $t$ for the code of a fixed true tautology. A row is present precisely when it contains $t$. Within the input predicate of a live row at $a$, its predecessor domain is therefore definable. For two predecessors $b,c$, test $b<c$ by asking row $c$ the sentence asserting that its own input has bit $t$ in column $b$. Thus every row has an internal description of the complete order below it. An outer reader can likewise recognize live rows and extract $J(X)$ from any one of them by restricting all oracle queries to the $X$ column.

Take a fixed definable order $L$ and an arbitrary target $M$. Given $u\in L$ the assertion

$$
M_{<a}\cong L_{<u}
$$

is a sentence for row $a$ of the target. Quantify the graph of an isomorphism by a set of integers and use the preceding reconstruction. This test is uniform in the *syntax* of the two defining formulas for $L$. If true there is a unique match of each $b<_L u$ with the predecessor $c$ whose own strict initial segment has type $|L_{<b}|$. The same formula for this match works inside every shorter matched row.

There is a uniform sentence translation $\tau(u,k)$ reading bit $k$ of the source row at $u$ from the matched target row. Leave logical syntax and the $X$ column unchanged. A query to a preceding column $b$ at sentence code $l$ becomes the assertion that $b<_L u$ and that there are $c,r$ such that

* $c$ is the matching predecessor just described,
* $r=\tau(b,l)$,
* the input predicate holds in column $c$ at $r$.

An invalid sentence translates to a contradiction. The apparent self-reference is just a finite syntactic construction. Use a transformation $T(d,u,k)$ that inserts for its second clause the arithmetic formula saying that program $d$ on $(d,b,l)$ has a finite terminating record with output $r$. It only writes that formula. Use the index $d$ of this transformation itself and set $\tau(u,k)=T(d,u,k)$. The fixed defining syntax can be hardwired or carried as another input throughout. Bound variables are renamed to avoid capture. This transformation terminates by recursion on the original finite syntax alone. Induction on $u$, followed by induction on the formula with arbitrary assignments, proves the translation. In particular the test does not require a truth predicate for arbitrary third-order formulas inside third-order arithmetic.

## Minimum and cofinality

Every type below $\gamma$ has a definable presentation, by taking a strict initial segment of a longer one. No definable order has type $\gamma$ since adjoining a last point preserves definability. For a definable $L$ and $|M|\ge |L|$, decide the domain question for a source label using $J(X)$ from any live target row. Search target rows for its match and apply the translation. This proves $S_L\le_T S_M$. The empty source uses only $X$. Extending a definable order by one point while retaining old labels up to a fixed computable recoding realizes $J(S_L)$ up to degree. To avoid any dependence on literal tags, first take the source labels all even, leaving the last point a fresh odd label. $J(Y)$ computes $Y$ and its ordinary jump for every $Y$, and is monotone under Turing reductions by substituting the arithmetic formula for an oracle reduction. This gives strictness below $\gamma$.

Given a uniform cofinal family, extract $J(X)$ as above. Validity is decided by it since the well-order assertion, including absence of a descending integer sequence, is a third-order sentence after inserting the defining formulas. For every valid source query search all family members and rows for a match. A correct match exists for each individual row and the translation is uniform. This proves the stronger lower bound and also works with one target of length at least $\gamma$.

For attainment, sum all valid definable orders in syntax order, using pairs of the formula index and the original label, skipping invalid codes. Call the resulting order $P$. Each finite prefix through a whole summand is definable by inserting just the valid formulas in that finite prefix. Its type is below $\gamma$. The partial sums are cofinal, so $|P|=\gamma$. Now $U$ decides which formulas to include in any such finite prefix and can ask for its exact table using the very same pair labels. Its rows agree with the corresponding rows of $P$ because no later labels are visible. Hence $S_P\equiv_T U$. The order itself has a presentation computable from $J(X)$.

Finally in any longer order take the point with initial segment of length $\gamma$. Its row computes $J(U)$ by the lower bound on that segment and monotonicity. The point label can be a fixed integer in this reduction. Conversely append a last point to $P$ reserving an unused tag during the whole finite-prefix construction. This gives exactly $J(U)$. The same reasoning gives minimum degree $J^n(U)$ at $\gamma+n$ for each finite $n$.

The caveat about presentations is genuine. Even at length $\omega$ one can swap the two labels in each successive pair according to an arbitrary binary sequence. The tautology test recovers every comparison and hence the sequence. It is the minimum over presentations that detects intrinsic strength.

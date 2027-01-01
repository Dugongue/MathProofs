# A single tensor comparison encodes any finite positive formula

All reductions here are computable, with no efficiency bound unless stated. Take $k=\mathbb F_2$. For an extension $K/k$ write $L_K$ for ordinary TI on binary three-tensors with changes of basis over $K$. The results hold also for independent special linear changes and for simultaneous general or special linear changes on symmetric forms.

For a set $A$ write $\operatorname{Pos}(A)$ for the language of true finite formulas in membership queries to $A$ using conjunctions, disjunctions and the constants true and false. Use ordinary effective syntax and reject malformed strings.

**Theorem 2.** For every $K$ one has

$$
L_K\equiv_m\operatorname{Pos}(D_k(K)).
$$

If $K$ ranges over computably presented fields of characteristic two, the many-one degrees obtained are exactly those of $\operatorname{Pos}(A)$ for computably enumerable sets $A$. Every such degree is realized already by an infinite algebraic extension with polynomial time field operations. The reductions to tensors can output only symmetric concise absolutely indecomposable cubes. The entire construction of the pairs from formulas is independent of the answers to the membership questions.

**Proof.** By [Theorem 1](Spectra.md) each comparison gives a finite disjunction of tests in $D_k(K)$. Conversely put a formula in disjunctive normal form. Each conjunction is equivalent to membership of the least common multiple in $D_k(K)$ because the compositum of the finite fields of the indicated degrees has precisely that degree. Use degree one for the empty conjunction and the empty list for false. Theorem 1 realizes this disjunction.

For a computably presented $K$, the set $D_k(K)$ is computably enumerable by searching for roots of irreducible polynomials of the specified degrees over $k$. Conversely index the odd primes as $\ell_0,\ell_1,\ldots$. Given a computably enumerable $A$ use

$$
K_A=\bigcup \mathbb F_{2^d},\qquad
d=2^j\prod_{i\in E}\ell_i,\qquad j\ge0,\quad E\subseteq A\text{ finite}.
$$

These degrees are closed under divisors and least common multiples, so the union inside the algebraic closure is a field and these are exactly its finite subfield degrees. Each membership test for $A$ becomes a prime-degree test. Conversely a degree with a repeated odd prime factor is disallowed, and otherwise membership is a conjunction of tests in $A$. Substitution gives the desired equivalence. The effective presentation with unary stage completion times and tables on nested bases is given in [Algebraic fields](../TensorFieldDegrees/Algebraic.md). Explicitly, interleave extensions by two with one extension by $\ell_i$ for each new index $i$ enumerated. Record the earliest containing stage, the element's binary coordinates there and the unary time through table construction. Simulating through that time verifies the name, and extending by zero coordinates and using the later table gives addition, multiplication and linear solves for nonzero inverses. Descent to the earliest containing stage uses the nested bases. These operations are polynomial in name lengths. Binary tensor entries use only the two initial constants.

## A simultaneous comparison theorem

**Theorem 3.** Every $\Sigma^0_3$ preorder $R$ on the natural numbers has a computable map $x\mapsto e(x)$ to indices of the above fields, writing $K_e=K_{W_e}$ for the usual enumeration of computably enumerable sets, such that

$$
x\,R\,y
\ \Longleftrightarrow\
L_{K_{e(x)}}\le_1 L_{K_{e(y)}}
\ \Longleftrightarrow\
L_{K_{e(x)}}\le_T L_{K_{e(y)}} .
$$

Here $\le_1$ denotes an injective many-one reduction and $\le_T$ unrestricted Turing reducibility. The same map works for all four actions, even choosing different actions on the two sides. In particular for each fixed action the index preorders for injective and ordinary many-one reducibility on the entire family are $\Sigma^0_3$-complete under computable componentwise reduction. The claim concerning Turing comparison is about its restriction to the image, with no $\Sigma^0_3$ upper bound asserted on the entire family.

The distinction between the two ends of the equivalence matters. For a positive comparison there is one injective transformation of instances. For a negative comparison even adaptive oracle queries with no time bound are insufficient.

### External computability inputs

We use the construction in [Ianovski, Miller, Ng and Nies, Lemma 4.14 and the proof of Theorem 4.17](https://www.cs.auckland.ac.nz/~nies/papersnew/Ianovski_et_al_complexity_equrels.pdf#page=13). To specify the precise input, a split of a computably enumerable set $B$ is a subset $S$ such that both $S$ and $B\setminus S$ are computably enumerable. The cited proof uses an incomputable set $B$ of Ambos-Spies for which any set Turing reducible to both halves of any split is computable. The case of a computable half is automatic. We need this property only for computably enumerable common lower bounds.

Take the uniformly enumerable splits given there, closing under finite Boolean operations relative to $B$ and including the constants. Denote the resulting effective list by $S_i$. Both halves are uniformly enumerable, and indices for the Boolean operations can be calculated syntactically. On this list the relation

$$
i\preceq j\quad\Longleftrightarrow\quad S_i\setminus S_j\text{ is computable}
$$

is a $\Sigma^0_3$-complete preorder. Here are details of the application of the cited result. Computable splits form an ideal in this Boolean algebra. A split contained in a computable split is decidable by first testing the larger split, then waiting for one of the two enumerations of the smaller split or its relative complement. The quotient order is the displayed relation and is $\Sigma^0_3$ by the index test for computability of an enumerable set. Lemma 4.14 takes a disjoint effectively inseparable $\Sigma^0_3$ pair to indices of splits giving the bottom and top respectively on the two sides. Thus the quotient is effectively inseparable by Fact 4.5 of that paper, and Theorem 4.6 there gives completeness. This is the split construction behind their weak truth-table result.

### Keeping the positive reductions many-one

The key is to retain queries about **intersections**. Define uniformly enumerable sets

$$
C_i=\{\langle h,n\rangle:n\in S_i\cap S_h\}.
$$

They have the Turing degree of $S_i$. Indeed take $S_h=B$ to recover $S_i$. Conversely after testing $n\in S_i$, a positive answer guarantees termination when waiting to see which half of split $h$ receives $n$.

If $S_i\le_T S_j$, then $H=S_i\setminus S_j$ is computable. It is computable from $S_i$ by the same waiting argument, hence from $S_j$, and it is computable from $B\setminus S_j$ by testing that half first and then waiting for split $i$. Apply the common lower bound property.

If $H$ is computable, a query $\langle h,n\rangle$ to $C_i$ can be replaced as follows. For $n\in H$, compute the answer outright by waiting for split $h$, since $n\in B$. Otherwise send the query $\langle h\wedge i,n\rangle$ to $C_j$, where $S_{h\wedge i}=S_h\cap S_i$. This works since outside $H$ membership in $S_i$ implies membership in $S_j$. Therefore

$$
i\preceq j
\ \Longrightarrow\
\operatorname{Pos}(C_i)\le_m\operatorname{Pos}(C_j)
\ \Longrightarrow\
S_i\le_T S_j
\ \Longrightarrow\
i\preceq j .
$$

The first arrow substitutes the resulting constants and queries into the formula. No uniform procedure to recognize good pairs of indices is required.

Apply Theorem 2 with $A=C_i$ and compose with the componentwise reduction of $R$ to $\preceq$. For a positive comparison encode the **original** input string in the final output side by the padding in [Uniform computable permutations](Spectra.md#uniform-computable-permutations). This ensures injectivity even if intermediate translations collide. The negative implication follows since $L_{K_{C_i}}$ has Turing degree that of $C_i$, using $K_{C_i}$ here for the field defined directly from the set.

Finally the comparison languages are uniformly enumerable in the field index. Existence of a program computing a total reduction, injective if required, is a $\Sigma^0_3$ condition. For a fixed program totality is $\Pi^0_2$, injectivity on convergent inputs is $\Pi^0_1$, and equality between the source and the enumerated preimage of the target is $\Pi^0_2$. This proves the claimed completeness.

These are index results for fixed fields with varying subfield degrees. They give no polynomial time equivalence over a standard fixed finite field.


On the entire family the Turing comparison preorder is exactly the Turing comparison of the enumerable sets indexing the fields, hence is $\Sigma^0_4$-complete by [Ianovski, Miller, Ng and Nies, Theorem 5.1](https://arxiv.org/pdf/1302.0580#page=16). The [ordered field construction](Zero.md) gives the simultaneous comparison theorem already for a fixed two-dimensional special-linear cube in characteristic zero.


## The same preorder in different characteristics

One can even compare the two field families **against each other**. For a given $\Sigma^0_3$ preorder take the indices $i$ of the proof above and at each such index use the enumerable set $A_i=\operatorname{Pos}(C_i)$ to construct both fields. At each vertex choose any one of the four binary comparisons over the algebraic field, the full $2\times2\times2$ special-linear problem over the ordered field, the conic problem there, or the integer family in [Varying the field at fixed dimension](Zero.md#varying-the-field-at-fixed-dimension). The same equivalences with injective and Turing reducibility hold between every pair of choices.

Indeed the binary problems realize $\operatorname{Pos}(A_i)$ and the ordered problems realize finite conjunctions of membership tests in $A_i$ with a constant bit. Both have the many-one degree of $\operatorname{Pos}(C_i)$ by substituting formulas and using singleton queries. On malformed inner formulas substitute false. Positive comparisons of the $C_i$ replace each query by a query or a constant, as above. To make the final map injective, carry the source string through to the last step and use either dimension padding for binary comparisons or multiplication by a power of four for the ordered problems. Negative comparisons follow from the same Turing degree argument. Thus the two different characteristic constructions give a common family of comparison examples even with different source and target problems.

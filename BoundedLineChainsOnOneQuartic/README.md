# Three complexity classes on one smooth quartic

**Theorem.** There is a fixed smooth Fano quartic $X/\mathbb Q$, a fixed quadratic Veronese variety $B\subset X$, and a fixed rational point $o\in B$ with the following table. The variable point $p\in B(\mathbb Q)$ is given in ordinary binary rational coordinates.

| Question about chains of rational lines on $X$ from $o$ to $p$ | Complexity |
|---|---|
| At most a fixed number of lines | In P |
| At most $k$ lines, with $k$ in unary | NP-complete |
| At most $k$ lines, with $k$ in binary | NEXP-complete |
| Any finite number of lines | Computably enumerable complete |

The two bounded hardness statements hold even for the promise that a chain of length at most $k$ exists or no finite chain exists. The hardness maps use the same fixed quartic and same fixed initial point. Every two distinct rational marks lie on a smooth rational conic, and at every completion they are joined by at most two lines. The ambient quartic satisfies weak approximation.

## 1. Computational group inputs

Take three finitely presented groups.

* $G_0$ has universal computably enumerable word equivalence as in *An exact change in rational chain connectivity at any prescribed degree*.
* $G_1$ has a polynomial Dehn bound and admits a linear-time, linear-length reduction of an NP-complete language to its word problem.
* $G_2$ has a Dehn bound $2^{\operatorname{poly}(n)}$ and admits a linear-time, linear-length reduction of an NEXP-complete language to its word problem.

The last two choices follow from [Sapir, Birget and Rips, Theorem 1.3 in the preprint](https://arxiv.org/pdf/math/9811105#page=4), [published in the Annals of Mathematics](https://doi.org/10.2307/3597195). Their theorem converts a nondeterministic machine with time function $T$ and superadditive $T^4$ into a finitely presented group with Dehn function equivalent to $T^4$ and the stated linear reduction.

Here one may use bounded nondeterministic machine acceptance with a unary parameter $1^t$, allowing $t$ steps in the first problem and $2^t$ in the second. These are complete by substituting a fixed machine and a polynomial time exponent into the bound, and universal simulation has respectively polynomial and singly exponential time. To normalize the actual accepting time function, prefix these inputs by one, and also accept every input beginning with zero by a longer deterministic clock. The latter branch can run nested full sweeps of input-length tapes for a polynomial clock, or a full sweep per increment of an $n^c$-bit counter through all its values for a singly exponential clock, with fixed sufficiently large $c$. The sweep counts can be made polynomials in $n$ with nonnegative coefficients by including the end cells in each sweep and using a separate input copy per nested loop. For the counter first lay out $n^c$ cells by such loops, then use a full round trip for each increment including the final overflow. Hence the clock time is polynomial, or a polynomial plus a polynomial times $2^{n^c}$, and can dominate the simulation at all lengths. Repeating an input-length sweep a fixed number of times if necessary makes the ratio of clock time to $n$ nondecreasing for $n\ge1$ (one may include an extra quadratic sweep to absorb constant overhead). This implies superadditivity of the time and its fourth power. Every length has an accepted clock input. The prefix-one reduction preserves the hardness. Equivalence of Dehn functions allows a fixed linear change of scale, which preserves the two growth bounds.

Use the finite presentation of the free product $G=G_0*G_1*G_2$ on disjoint alphabets. Each factor embeds, and a null word from one factor can use its own van Kampen diagram unchanged in the product presentation.

## 2. From filling area to length in a subgroup

Write $F$ for the free group on the combined generators and $\pi:F\to G$. Use the subgroup $\Gamma=\{(a,b):\pi(a)=\pi(b)\}$ and its finite symmetric generating list $H$ of diagonal generators, pairs $(r,1)$ for relators, their inverses, and the identity.

Suppose a word $w$ of length $n$ has a van Kampen diagram of area $A$ over this fixed presentation. Then $(w,1)$ has $H$-length at most

$$
 O((n+A+1)^2).
$$

Indeed remove a face across an edge separating it from the outer region of the planar diagram, deleting that edge and merging the regions. As long as a bounded face remains, such an edge exists by connectivity of the dual graph. The based outer boundary walk replaces that edge by the complementary walk around the removed face. Thus the old word is the new word multiplied on the left by the face word conjugated by the prefix leading to the edge. Each removal increases boundary length by at most the maximum relator length. After all $A$ removals the remaining tree has freely trivial boundary. The original word is therefore a product of $A$ conjugated face words with conjugators of length $O(n+A)$. Cyclic shifts of relators change the conjugators by bounded length. Each conjugate $u r^{\pm1} u^{-1}$ costs at most $2|u|+1$ generators in $\Gamma$, by conjugating $(r^{\pm1},1)$ with the diagonal pair $(u,u)$. This proves the bound.

## 3. The same marked quartic for all bounds

Apply *A smooth Fano quartic with undecidable line chains and direct conics* and *Exact line distances for projective group actions* (included in the accompanying note) to this one presentation. Use its marked Veronese $B$ and the identity mark $o$. The orbit of $[1:I:I]$ under $F\times F$ is free, by faithfulness of the matrix representation. Therefore the mark for a word $w$ can be reached from $o$ exactly when $(w,1)\in\Gamma$, and its line distance is four times the ceiling of half the shortest $H$-length of that pair.

For the upper bounds a point of the marked Veronese can be decoded in polynomial time by taking a nonzero column of its rank-one tensor. Membership in the Veronese can first be checked by direct substitution. For a given bound $k$, guess at most $2\lfloor k/4\rfloor$ generators and test the projective image of the starting point. The exact distance formula proves correctness. Multiplying by fixed integral matrices of fixed size increases coordinate bit length by at most a constant per generator. This gives nondeterministic polynomial time for unary $k$ and nondeterministic singly exponential time for binary $k$. For fixed $k$ there are constantly many words to test. Enumeration gives the computably enumerable upper bound without a length limit.

For the lower bounds apply the respective linear reductions for $G_1,G_2$ and output the mark for the resulting word. Its coordinates have polynomial bit length and are computable in polynomial time. For a positive instance the filling-area bound and Section 2 give a chain of length at most a fixed polynomial in the input length in the first case and at most $2^{p(n)}$ for a fixed polynomial $p$ in the second. Output these bounds in unary and binary respectively. The fixed polynomial majorants can be built into the reductions. Negative instances give words nontrivial even in the free product and admit no chain of any length. This proves both hardness statements with the promised gap. The embedded factor $G_0$ supplies the unrestricted hardness and universality, with the same conic and local-line conclusions as in the geometric construction.

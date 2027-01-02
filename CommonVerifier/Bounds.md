# Upper bounds that suffice for a single accepting word

A small positive bound on the number of errors can suffice even when no exact count was obtained. We give an arithmetic test that uses sums of squares of functions on finite word spaces. Its data may depend on the **proposed** winner. The test is exact rational linear algebra on matrices of polynomial size.

## 1. A general estimate

Let $Z$ be a set of words over a product of polynomially many polynomial-size alphabets. Suppose that on $Z$ a function $b$ is one and functions $a_1,\ldots,a_t$ are zero. They are allowed arbitrary rational values outside $Z$. Suppose we have polynomially many such functions as polynomial-width rational matrix products in a common variable order, as in [Pairing, §1](Pairing.md). Compute
$$
           U=\min_{\lambda\in\mathbf Q^t}
                 \sum_z\left(b(z)-\sum_i\lambda_i a_i(z)\right)^2 .
$$
Every summand from $Z$ is one, so $|Z|\le U$. To compute the minimum, take a basis of the $a_i$ by their Gram matrix, use the Gram matrix on this basis to solve the normal equations with right sides $\langle b,a_i\rangle$, and substitute. An empty basis gives $\langle b,b\rangle$. Dropping dependent functions is sound by positive definiteness of the ordinary inner product on the space of functions. All Gram entries come from multiplying two matrix products pointwise by tensoring and summing each position independently. Clearing denominators and determinant bounds give polynomial bit length as in the cited lemma.

These data can always be generated, though success at a particular threshold is a separate question. Encode the word test by a deterministic circuit and include a wire assignment, requiring input, gate and output conditions. Each true word has one extension. Start with $b=1$. Take violation indicators times arbitrary fixed matrix products as the $a_i$. For example, use all indicators on any fixed number of positions as multipliers. Constraints need not use consecutive positions. One can use any polynomial-time specified polynomial list, including functions on many positions. The proof also works for an injection from the objects to the zero set if the test ignores some conditions. An overcount then remains an upper bound.

The same argument works with a **tree** instead of an order. Place the variables at the leaves of a common rooted binary tree. At a leaf give a vector depending on the letter. Each internal node applies a listed bilinear map to its two child vectors, and the root takes a linear functional. All dimensions and input bit lengths are polynomial. To form a Gram entry, take paired leaf vectors by tensor product, sum each over its alphabet, and apply the tensor products of the node maps up the tree. This contracts the required inner product by distributivity, since the two child subtrees have disjoint variables. For bit bounds clear denominators once per node. Each expanded term uses one entry per node from each representation and there are at most exponentially many terms in a polynomial-size description. No bound on ranks in a common linear order is needed.

There is a useful extension across different representations. Cover $Z$ by a polynomial number of cases, each given by additional conditions. One can use different trees, functions and relaxations on each case. Add the resulting upper bounds. For alternative covers take the minimum over a fixed polynomial list. More generally for a rooted directed acyclic graph of cases where each set is contained in the union of the child sets, compute backwards the smaller of a node's direct bound and the sum of the child bounds. At a leaf use the direct bound alone. Reused bounds need no new computation. Each resulting number is an integer combination of the direct bounds with coefficients bounded by the number of paths, so even exponentially many paths give polynomial bit size. All containment rules must be justified on the given presentations, for instance by splitting a word according to a letter.

## 2. Turning the estimate into UP

Use the two tests of [Translation](Translation.md). A proposed word is a single marker $v=u(i,w)$ with $w$ a valid record of score $i$. Use §1 to bound
$$
                |\{z:z\in B,\ z\oplus v\notin A\}|
$$
by $U(v)$, for example with the gate conditions of the two tests. Fix the presentation rules in advance. They may depend on the whole marker. Accept just when
$$
                       U(v)<(1-2^{-r})2^{p_i}.
$$
This is one verifier. On negatives there is no valid record. Any accepted marker must be the true translation by the separation theorem. On positives it accepts exactly once if the bound at the true translation meets the threshold, and otherwise never. Thus the comparison language conjoined with this condition on the winning record is in UP. The argument needs no bound on the ranks of an exact zero-set indicator or on the quality of estimates at losing markers.

A second test can bypass the translation entirely. Suppose each valid record has an integer label $d$ dividing the true positive count $h$, the full label $h$ has exactly one valid record, and no negative instance has a record. For GI use the subgroup order and attach the least comparison in the coset. For ordinary and determinant-one tensor comparison use the earlier [full-order result](../TensorUniqueMaxima/FullOrder.md) with its stated dependencies. Apply §1 directly to the actual maps, with a word test using the graph equations or tensor equations, inverse conditions and the appropriate determinants. A verified bound
$$
                               U<2d
$$
forces $d=h$. A proper divisor is at most $h/2$. The estimate need not be integral or be constant across candidates. Using either test on the **same** record after scoring it by the integer part of $\log_2 d$ preserves unambiguity, since both tests force that record to be the unique full one. The translation threshold uses the actual score convention of its construction. In both tests successful counts of accepting words are simultaneously $2^0$ and $2^1-1$.

For the [unit coset verifier](Cosets.md) use the count of ordinary maps whose first matrix lies in none of the listed linear spaces. Membership in their union is just a list of linear checks. Every nonzero omitted count is at least the class size $F$, so an upper bound strictly below $F$ works even if some spurious words satisfy the relaxation. This use of §1 has no full-order hypothesis.

## 3. A tensor estimate with strict overcount

Here is an illustration where retaining all matrices on some spaces, even singular ones, still gives sufficient accuracy. Let the ground field have size $q\ge7$. For a trilinear form let $R_i$ in slot $i$ be its contraction kernel, of dimension $e_i$, and let $d_i$ be the quotient dimension there. Compute the kernels by linear equations. Work in split bases with each quotient first. A comparison carries each kernel onto its counterpart. For equal dimensions on both sides and a fixed comparison of the quotient forms, the lifts in slot $i$ have the block shape
$$
                \begin{pmatrix}g_i&0\\ X_i&Y_i\end{pmatrix},
     \qquad X_i\in k^{e_i\times d_i},\qquad
            Y_i\in\operatorname{GL}_{e_i}(k).
$$
Indeed kernel coordinates do not affect evaluation. Thus each ordinary quotient comparison has exactly
$$
            D=\prod_i q^{e_i d_i}|\operatorname{GL}_{e_i}(k)|
$$
lifts. Allowing arbitrary $Y_i$ gives an upper estimate with multiplier $\widehat D=\prod_i q^{e_i d_i+e_i^2}$. This uses the constant function on the unrestricted block choices, the simplest squared norm. By counting independent columns,
$$
 \frac{\widehat D}{D}
 =\prod_i\prod_{a=1}^{e_i}(1-q^{-a})^{-1}
 \le (1-1/(q-1))^{-3}\le(6/5)^3<2.
$$
Here $\prod(1-t_a)\ge1-\sum t_a$ for $0\le t_a\le1$. Thus any quotient upper bound within a factor strictly below $2(1-1/(q-1))^3$ of the positive quotient count suffices, with no restriction on the kernel dimensions. One can obtain a quotient bound by §1, including on a much smaller space of words.

For example on nonzero decomposable forms in three positive dimensions the quotient has three one-dimensional slots, with $(q-1)^2$ ordinary comparisons. The rough multiplier already suffices, with a strict overcount whenever a kernel is nonzero. If every kernel has positive dimension, the actual determinant triples are uniform over $(k^\times)^3$ for each quotient comparison, because the three invertible $Y_i$ supply independent surjective determinants. Dividing the ordinary bound by $(q-1)^3$ therefore gives the same relative accuracy for determinant one, even in arbitrary split bases. This example illustrates tolerance of upper bounds. The block formula itself also permits an exact calculation.

The general criterion asks for successful estimates at the true word. We have no universal polynomial bound on the number or complexity of functions needed for this.


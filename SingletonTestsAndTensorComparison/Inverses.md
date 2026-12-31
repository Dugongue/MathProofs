# Learning an inverse to decide whether a row is empty

We give a deterministic algorithm with two distinct sufficient conditions. One concerns empty rows only. The other concerns only the occupied row of maximum score, and allows the inverse to be entirely unspecified at solutions.

## 1. A partial inverse

Use a fixed binary tree whose leaves are the assignment bits. For a function $f$ on assignments and any nonroot node $a$, flatten its values to a matrix whose rows are assignments below $a$ and whose columns are assignments to the remaining bits. The maximum of the ranks of these matrices will be called the tree rank here. All ranks are over a specified finite field with polynomial-time arithmetic.

Let $v$ be given by a polynomial-size arithmetic tree representation on this tree. The leaves give a vector for each bit, each internal node applies a bilinear map to its child vectors, and the root outputs a scalar. For example, if there are $m$ tests on at most three bits each, take $v(x)$ to count violated tests modulo a prime greater than $m$. Such a prime of polynomial magnitude is found by trial division using Bertrand's postulate. Then $v(x)=0$ exactly on solutions. Every local failure indicator is a sum of at most eight products of one-bit functions. A sum of polynomially many such products has the stated representation on **any** tree, by propagating all products coordinatewise and summing at the root.

A completion of the partial inverse is any function $f$ with
$$
                     f(x)=1/v(x)\quad\text{when } v(x)\ne0 .
$$
At zeros there is no restriction. The bound below concerns the existence of a low-rank completion. Its entries at zeros never have to be known.

**Theorem 1.** Given a positive integer budget $W$, a deterministic procedure taking time polynomial in the data and $W$ returns one of the following.

1. A genuine zero of $v$.
2. A tree representation of an everywhere inverse, proving there is no zero.
3. A nonsingular $(W+1)$-square submatrix on one tree cut, with all entries fixed by the partial inverse. This certifies that no completion of tree rank at most $W$ exists.

This uses ideas from exact learning of [multiplicity automata](https://languagelog.ldc.upenn.edu/myl/ldc/morph/beimel.pdf) and [multiplicity tree automata](https://arxiv.org/abs/1405.0514). For the algebraic proof-complexity context of function representations see [Forbes, Shpilka, Tzameret and Wigderson](https://arxiv.org/abs/1606.05050). We prove the fixed-tree and partial-value statement directly.

## 2. Interpolation on a tree

Handle zero or one input bit directly. All requests for a value of $f$ first evaluate $v$. A zero immediately ends the algorithm with outcome 1. Otherwise the entry is prescribed.

At each nonroot node $a$ maintain row and column lists $X_a,Y_a$ such that
$$
                         M_a=f(X_a,Y_a)
$$
is square and invertible. Initialize every list with the appropriate restriction of the all-zero string and its complement of positions. The entry is nonzero unless we have already succeeded. Append only by a nonsingular one-row and one-column extension. Upon reaching size $W+1$ return outcome 3.

Define an approximate interpolation row $\lambda_a(x)$ for an assignment $x$ below $a$. At a leaf use $f(x,Y_a)M_a^{-1}$. For children $b,c$ use
$$
        \lambda_a(x)=
        (\lambda_b(x_b)\otimes\lambda_c(x_c))
                  f(X_b\times X_c,Y_a)M_a^{-1}.                      \tag{1}
$$
At the root use the child product times the column of values on $X_b\times X_c$. This defines a tree function $h$ with polynomial-size tables.

Test $v h=1$ pointwise by a deterministic tree calculation. The product uses tensor products of states, and a constant can be subtracted by a direct sum. Compute the span of attainable vectors at each node, starting from the two leaf choices and taking the bilinear images of all pairs of child basis vectors. Bilinearity and independence of the two blocks of bits give exactness. Keep a witnessing assignment for each retained basis vector by always retaining original independent images. Thus the scalar at the root either vanishes identically for $vh-1$, giving outcome 2, or supplies an assignment where $vh\ne1$. At a zero return outcome 1. Otherwise this assignment witnesses $h\ne f$.

## 3. Turning a disagreement into a rank increase

At a nonroot node $a$, consider a discrepancy
$$
                         f(x,y)\ne\lambda_a(x) f(X_a,y).             \tag{2}
$$
The same interpolation formula using the **exact** coefficients $f(x,Y_a)M_a^{-1}$ either fails too, or it succeeds. If it fails, appending $x,y$ to the lists gives a nonsingular extension by the Schur complement formula. If it succeeds, (2) implies
$$
                    f(x,Y_a)\ne\lambda_a(x)M_a .
$$
At a leaf this is impossible. At an internal node, (1) supplies a column $y'$ of $Y_a$ at which interpolation by the two children fails. At the root we already have exactly such a failure, with empty exterior assignment.

For clarity, with the exterior assignment fixed write $F(x_b,x_c)$ for the true value there. Compare the three scalars
$$
 F(x_b,x_c),\qquad \lambda_b(x_b)F(X_b,x_c),\qquad
 \lambda_b(x_b)F(X_b,X_c)\lambda_c(x_c)^t .
$$
A difference between the first two gives (2) at $b$. A difference between the last two gives (2) at $c$ for at least one fixed row in $X_b$. All values here can be obtained with polynomially many entry requests. Descending eventually increases a rank or finds a zero. There are only linearly many nodes and at most $W$ increments per node before an overflow. This proves Theorem 1.

## 4. Singleton tests and score rows

For a known solution $x_0$, replace the violation count by $v+[x=x_0]$, over a prime greater than $m+1$. The added equality indicator is a single product. The new zeros are precisely the other points, even when their affine direction and dimension are unknown. Under either of the following separate promises the singleton question is deterministic in polynomial time.

* In the singleton case the everywhere inverse has polynomial tree rank. Only outcome 2 can then occur on a singleton. Accept singleton exactly on that outcome.
* In the extra-flat case some completion has polynomial tree rank. Only outcome 1 can then occur in this case. Accept extra flat exactly on that outcome.

For either rule use a fixed polynomial budget large enough on the promised side. The choice of side matters. With no specified promise, outcome 3 alone says nothing about existence.

For a score relation generate the tree, local tests and field uniformly for each row, using the word and circuit wires as assignment bits. The true highest row, when it exists, has a unique assignment by deterministic gate evaluation. These implications follow.

* If only the top occupied row has a polynomial-rank completion, run all the procedures and keep the highest actual zero returned. This recovers the optimizer deterministically. If all rows are empty, no zero can be returned.
* If the empty rows strictly above the winner have polynomial-rank inverses, take the first descending row without outcome 2. This is the winning row. Require the same bound on every row when all are empty. The maximum score or emptiness is then deterministic. Guess and check the unique word at the recovered score for total unambiguous optimization.
* One can combine these rules. Permit a known score cut, with the upper range treated by the empty-row rule and the lower range by the occupied-row rule. If the winner lies in the lower range require the empty-row bound throughout the upper range. If it lies in the upper range no assumption on lower rows is needed. Recovering the score and then checking the unique word still works.

Polynomial lists of candidate trees or violation functions with the same zero set are allowed. For the empty-row rule use any successful outcome 2 and for the occupied-row rule any actual zero. The relevant rank bound need only hold for one candidate on each required row. Guesses of trees or representations are unnecessary.

## 5. An explicit sufficient bound on interactions

Across one cut suppose the checks involving both sides use only $b$ distinct bits on the left. Group rows of the violation matrix by those bits and the count of purely left violations. Within each group all rows agree, giving at most $(m+1)2^b$ distinct rows. Apply the scalar map sending nonzero values to inverses and zero to zero. This does not increase the number of distinct rows. The same bound works with sides interchanged and the anchor correction adds at most a factor two. Thus logarithmically many interface bits on one side of each cut suffice.

A different bound allows numerous crossing checks. Suppose their total contribution has a representation
$$
                     \sum_{j=1}^s a_j(x_{\rm left}) b_j(x_{\rm right})
$$
as integers, where each $a_j$ has at most $B$ possible values. Grouping by the tuple of values and the left count gives $(m+1)B^s$ as a rank bound for the reciprocal with zero filling. The tuple is used here only to prove the bound. The algorithm does not need its representation. For instance all pairwise products between two sets of bits sum to the product of the two Hamming weights, even though every bit may appear in crossing checks. These are examples of sufficient conditions, with no uniform bound claimed for arbitrary tensor rows.

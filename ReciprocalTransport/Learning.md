# Learning an implicit table by exact identities

Use a product of finite explicitly listed alphabets. A matrix product table has value $L M_1(x_1)\cdots M_m(x_m)R$. We use exact rationals. The idea of learning from membership and equivalence queries comes from the weighted automata literature, including [Exactly Learning Weighted Automata over a Field](https://www.cs.ox.ac.uk/people/james.worrell/MA-learning.pdf). Here a fixed length and different alphabets at different positions are allowed.

Suppose one can evaluate a target table $H$ at any word, and given a matrix product hypothesis either certify equality or produce a word of disagreement. Then one can recover $H$ in polynomial time in the explicit dimensions, maximum cut rank, value bit length and oracle costs. A prescribed rank cap can instead terminate with a proof of excess rank.

## Interpolation

Query zero first. If it fails, use the prefixes and suffixes of a counterexample to initialize singleton lists $P_i,S_i$ at every cut, with invertible $B_i=H[P_i,S_i]$. Brackets denote evaluation on all concatenations. Maintain these invertible squares and form

$$
M_i(a)=H[P_{i-1}a,S_i] B_i^{-1}.
$$

Take the hypothesis $M_1(x_1)\cdots M_m(x_m)B_m$. At a disagreement compare consecutive terms of

$$
v_i=M_1(x_1)\cdots M_i(x_i)H[P_i,x_{>i}].
$$

The endpoints are the target and the hypothesis. A change implies that some $p\in P_{i-1}$ satisfies

$$
H[p x_i,x_{>i}]-H[p x_i,S_i]B_i^{-1}H[P_i,x_{>i}]\ne0.
$$

This is exactly the Schur complement for adjoining that row and column to $B_i$. Enlarge just this cut. There are at most $(m+1)r$ enlargements for maximum cut rank $r$. Exceeding a cap exhibits an invertible minor. The boundary cuts cannot grow. Clearing all denominators in each small square and bounding minors gives polynomial bit length for the inverses. Products have polynomial bit length by clearing a common denominator at each layer and bounding numerator growth by the number and size of summands.

## Obtaining disagreement words

A matrix product is identically zero precisely when its left boundary kills the span of all suffix columns at the first cut. Work backwards from the right boundary. Multiply the retained basis columns by each possible letter matrix and keep a maximal independent sublist. Each basis column still carries an actual suffix, so a failure gives a word. Using original columns avoids iterative growth of reduced bases.

Sums and pointwise products use block sums and tensor products. Thus polynomially many sums of polynomially many bounded-degree monomials in known matrix products and candidate tables can be checked for identical vanishing in polynomial time. All tables use the same word order. If these equations specify the target tuple uniquely at each word, a failed equation gives a word at which at least one guess differs. Evaluate the true tuple there and enlarge the corresponding interpolation, initializing from zero if necessary. Summing the rank bounds over coordinates proves the joint version.

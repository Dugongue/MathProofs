# The metric space of all valid local rounding rules

Feasibility of a family of local rules can be much weaker information than the geometry of the whole family. We give a construction in which the error distance of the rules records an arbitrary compact semialgebraic space.

Use pairwise tests as in [Simultaneous rounding](Complexity.md). A site receives a probability law on its alphabet and must choose a letter of positive probability using that law alone. A test on two distinct sites forbids a specified pair of outputs when the expected cost of the independent inputs is at most $1/2$. The same theorem holds with strict input inequality. No regularity of the rules is assumed.

On each simplex use uniform probability measure, completed to include all subsets of null sets. Measure distance by the sum over sites of the probabilities of differing outputs, and identify rules at distance zero. We take this quotient **after** requiring every test on every input, including ties and boundaries.

**Theorem.** Let $X\subseteq[0,1]^d$ be a finite union of sets defined by polynomial equations and weak inequalities. For any $\epsilon>0$ there is a finite instance with two- and three-letter sites for which

* every valid rule is measurable for the completed measures,
* the quotient of all valid rule families is in bijection with $X$,
* for some constant $c>0$ the distance in the quotient satisfies
  $$
  c\|x-y\|_1\le d_{\rm rules}(x,y)\le (1+\epsilon)c\|x-y\|_1,
  $$
* on designated binary sites alone the distance is an exact multiple of $\|x-y\|_1$.

Real defining polynomials may use real costs. Rational presentations use only rational costs. This includes all compact semialgebraic sets up to translation and uniform scaling by the [closed semialgebraic set decomposition](https://websites.umich.edu/~tfylam/Math669/semialgebraic.pdf). In particular one can realize the polyhedron of any finite simplicial complex by using a union of coordinate faces. No efficiency or uniform bound on the number of sites is required.

## Binary sites and their cuts

An expression $G$ separately affine in the two site inputs represents the cost $1/2+\lambda G$, for a sufficiently small positive rational $\lambda$ keeping the table in $[0,1]$. Take its values on pure pairs to define the table. Thus a forbidden output pair must have $G>0$, or $G\ge0$ in the strict input convention.

For a scalar $x$ use two binary sites and the two equality tests of [Complexity.md](Complexity.md). Writing $p,q$ for the probabilities of one, use $p-q$ with forbidden pair $(1,0)$ and $q-p$ with pair $(0,1)$. The rules necessarily have a **common cut** $x$ in $[0,1]$, outputting zero below and one above. Indeed a one at a site forces ones strictly farther right at the other site and hence at the first by an intermediate point. By the endpoint support requirements, this proves the cut description, and distinct cuts would contradict one test between them. Ties can only change the rules on a null set.

Use the bounds, constants, addition and multiplication tests from [Complexity.md](Complexity.md), always assigning equality copies to scalars and using separate copies when necessary. The full-face centers of [the finite criterion](Endpoint.md) at binary sites are their cuts, since both colors must approach each center. Thus the arithmetic constraints hold at the cuts. Conversely, when the scalars lie in the open unit interval, addition $x+y=z$ is used with $z<1$, and multiplication $xy=z$ with $x+z<1$, the face choices in that proof give actual rules on all inputs. The multiplication table and its verification there work for every such product, since they use only $z=xy$ and these strict bounds. In particular full binary centers can always choose one.

## Why the auxiliary rules carry no further choices of positive measure

Consider the three-letter site of an addition gate and write $p_1,p_2,p_3$ for its input law. Put $u=(x,y,1-z)$. If its output is $i$, the tests against scalars approaching their cuts from the indicated color sides imply

$$
                        p_i\ge u_i,\qquad p_{i-1}\le u_{i-1}
$$

with indices cyclic modulo three. In fact the lower test for $i$ forbids $i$ against the binary label giving the smaller value of the scalar expression defining $u_i$. The upper test for $i-1$ forbids $i$ against the other indicated binary label. Take the two limits separately. Away from the three lines of equality the cyclic list $p_i-u_i$ has both signs because its sum is zero. In a three-cycle there is a unique change from negative to positive. The output is forced.

For a product gate $xy=z$, the same limiting tests give the following necessary conditions.

| Output | Conditions |
|---|---|
| 1 | $p_1\ge x,\ p_1 y\ge p_2$ |
| 2 | $p_2\ge z,\ p_2\ge p_1 y$ |
| 3 | $p_1\le x,\ p_2\le z$ |

Away from the three boundary lines these regions are pairwise disjoint. Existence for the prescribed cuts was proved by the finite criterion. Thus here too all valid rules agree outside a finite union of lines. This proves measurability and uniqueness modulo distance zero given the arithmetic solution. It also shows why allowing arbitrary functions on the simplex introduces no uncontrolled parameters in the quotient.

The disagreement probability at a binary site equals the absolute change in its cut. At an addition site, a changed output requires one of the three separating lines to sweep over the input. Each coordinate of a uniform law on the triangle has density at most two. Thus the probability is at most $2\sum_i|\Delta u_i|$. At a product site the analogous bound is

$$
                     2(|\Delta x|+|\Delta z|+|\Delta y|).
$$

For the rotating boundary integrate in $(p_1,p_2)$ coordinates. The strip between $p_2=p_1y$ and $p_2=p_1y'$ has vertical length at most $|\Delta y|$ and the triangle has density two in these coordinates.

## Arithmetic with unique intermediate values

Represent each input coordinate $s_i$ by a cut $b_i=(1+s_i)/8$ with bounds $1/8\le b_i\le1/4$. Substitute $s_i=8b_i-1$ in the defining polynomials. Write each required nonnegative expression as a difference $P-Q$ of polynomials with nonnegative coefficients, adding one to both to ensure positivity. Equations may use both signs. Take a common large positive scaling denominator so each scaled polynomial has value at most $1/8$ throughout the input box and each nonzero scaled coefficient is at most $1/8$. Compute scaled monomials by starting at their positive coefficient and multiplying successively by the appropriate cuts, then sum them. Omit zero terms. All gates meet the stated strict bounds, and all intermediate values are unique.

For two such values $a,b$ impose $a\ge b$ by the test $p-q$ with pair $(1,0)$ on their binary sites. At the cuts this forces the indicated inequality and the binary rules choosing one at ties satisfy the test. Equality uses both inequalities. To form a maximum $w$ impose

$$
 w\ge a,\qquad w\ge b,\qquad w^2+ab=wa+wb .
$$

The analogous two reversed inequalities form a minimum. Bound $w$ in a closed positive interval containing both inputs, with upper endpoint $1/8$. A common positive lower bound exists by the added constants. All these tests again have unique scalar values, since the equation says $(w-a)(w-b)=0$.

For each constituent of the union use the minimum of the differences of its scaled polynomials, then take the maximum across constituents and compare to zero. To compare differences without signed scalars use

$$
 \max(a-b,c-d)=\max(a+d,c+b)-(b+d)
$$

and the same identity with minimum. Choose the initial common denominator large enough for the finitely many further positive sums to stay below $1/8$, for example by increasing it by a factor of two per binary comparison in the expression. A vacuous condition may use a positive constant and an empty union a negative one. The cut constraints now define exactly the proposed set with a unique extension to all arithmetic coordinates. Every intermediate value is Lipschitz in the original inputs on the box, by boundedness and the elementary sum, product and maximum inequalities.

## Controlling the metric

Take one binary site per original input as the designated list. Their combined distance is exactly $\|s-s'\|_1/8$. By the preceding estimates all other sites together contribute at most $K\|s-s'\|_1$ for a finite constant $K$ fixed by the construction. Add binary equality copies so each input has $M$ designated sites. The other contribution is unchanged. Taking $M\ge1$ with $8K\le\epsilon M$ proves the claim with $c=M/8$. All tests still have two distinct sites.

Any valid family on the enlarged list restricts to one on the original list. Conversely, for each point of $X$ the constructed representatives choosing one at the scalar ties extend to every added copy. Thus the distance comparison does not assume that arbitrary changes on null sets preserve validity.

# Faithful coordinate restrictions in arbitrary characteristic

A restriction of a tuple of Laurent polynomials is **faithful** if it preserves the kernel of substitution from a polynomial ring on the tuple. In particular it preserves every polynomial relation, without an upper bound on the degree of the relation. All identities below are formal, including over finite fields.

**Theorem.** Let $P_1,\ldots,P_m$ be Laurent polynomials over a field $k$ in $n$ variables. Suppose every term involves at most $t$ variables and all exponents have absolute value at most $d$. Allow in addition $b$ specified Laurent monomials with the same exponent bound but unrestricted numbers of variables. One can deterministically retain at most $g(m,t,d,b)$ coordinates and set all the others to **one** faithfully for the joint tuple. The cost is

$$
 g_1(m,t,d,b)\operatorname{poly}(n,s)
$$

field operations and elementary operations on the sparse representation, where $s$ counts the terms of the first $m$ polynomials. Over the rationals this is a bit bound with the maximum coefficient bit length included in the polynomial. Over finite fields presented by multiplication tables one includes their presentation length. All functions of parameters here are computable and all polynomial exponents are absolute.

## 1. Which coordinates to keep free

Write $x$ for the original independent variables and $f$ for the joint tuple. For a coordinate set $B$ use the test

$$
 \operatorname{trdeg}_{k(x_{\bar B})} k(x_{\bar B},f)=|B|. \tag{1}
$$

Let $r=\operatorname{trdeg}_k k(f)$. By additivity of transcendence degree, (1) holds exactly when $x_{\bar B}$ has rank $n-r$ over $k(f)$. Thus the complement must span the algebraic matroid of the coordinates over $k(f)$. Starting from the empty set, greedily add coordinates passing (1). At the end the complement is a minimal spanning set, so $|B|=r$. Testing sets larger than $m+b$ is unnecessary. This uses no separability assumption.

For the final $B$, it suffices to retain additional coordinates so that (1) survives the restriction. Indeed the resulting tuple has transcendence degree at least $r$ and at most $r$. Its relation ideal is prime and contains the original prime. A strict inclusion of these primes in the polynomial ring on the outputs would decrease dimension.

## 2. A recursive test for (1)

Write $z=x_B$ and $y=x_{\bar B}$. Expand each sparse output as

$$
 P_i(y,z)=P_{i,0}(y)+\sum_{a\ne0}P_{i,a}(y)z^a.
$$

Subtract the constant-in-$z$ terms for the test over $k(y)$. For each dense monomial discard its nonzero scalar factor in $k(y)$, leaving just $z^a$. These operations preserve the rank being tested, even after setting any of the $y$ coordinates to one. Each coefficient retained from the sparse outputs involves at most $t-1$ variables **per term**. There are at most $m(2d+1)^{m+b}$ coefficient polynomials.

Recursively find a faithful restriction of this coefficient tuple, with no additional dense monomials. The induced map of its generated algebras is an isomorphism and extends to their fraction fields. Consequently the test over the coefficient field is unchanged. Enlarging that field to $k(y)$ also leaves the test unchanged, since the $z$ are indeterminates and linear independence of any finite list of Laurent polynomials in $z$ is preserved by scalar extension. Thus it is enough to test (1) after the recursive restriction. Retain the coordinates returned for the last accepted test together with $B$. If $B$ is empty, the original tuple has rank zero and no coordinates need be kept.

When $t=0$ only constants and monomials remain. Keep independent columns spanning the column space of the monomial exponent matrix over $\mathbb Q$. This works in every characteristic, since equality of integer exponent sums determines the relation ideal of a monomial map. A test with no nonconstant-in-$z$ sparse terms likewise needs only integer rank. For example, the coordinate bound can use $g(m,0,d,b)=b$ and

$$
 g(m,t,d,b)=m+b+g(m(2d+1)^{m+b},t-1,d,0).
$$

## 3. Keeping the polynomial exponent fixed

At a node let $s_j$ count sparse terms using coordinate $j$. Test the coordinates in order of **increasing** $s_j$. At the test of $j$, all previously accepted axes have incidence at most $s_j$. The total size of the child tuple is at most $(m+b+1)s_j$. This counts each term in a coefficient list once and discards all terms missing the tested axes. The sum of $s_j$ over the node is at most $ts$. Zero-incidence tests before any positive incidence require no recursion.

It follows that the total number of terms on the next level is bounded by a parameter function times the number on this level. Every recursive call can be required to have at least one term. The depth is at most $t$, so even a polynomial scan of the original coordinate set per call fits the claimed bound. Recomputing a selected test is unnecessary. Without the ordering, an earlier high-incidence axis could be charged once per remaining coordinate.

The final rank tests after recursion have bounded numbers of variables, outputs, terms and exponent sizes in terms of the parameters. For clarity, work over the rational function field in the retained $y$ and eliminate the $z$ and their inverses from the graph equations, adjoining $z_i z_i'-1$. In the ring on the output symbols this gives the relation ideal. Check each subset of $|B|$ outputs for zero relation ideal. This procedure has a computable parameter-only bound on arithmetic steps. For example, with a fixed elimination order one can branch symbolically on zero tests in the usual Gröbner basis algorithm. A branch of reductions at fixed basis has strictly decreasing leading monomials and each appended remainder strictly enlarges the leading ideal. Thus the finitely branching tree is finite by well-ordering and the ascending chain condition, with bounded initial monomial sets. Here zero tests can branch on which coefficients survive, always enforcing the cancellation of the reduced term. Rational function arithmetic can then be done with bounded degrees by clearing denominators. Recursive lists themselves only regroup initial terms. After setting variables to one, coefficient sums have polynomial bit length by common denominators. The bounded arithmetic in the small tests increases these lengths by a parameter factor.

## 4. Dense centers and unbounded total degree

Suppose the union of the supports lies within Hamming distance $t$ of $b$ exponent vectors, where distance counts differing coordinates. Assign each term to a center. Each output is a sum of at most $b$ products of a center monomial and a Laurent polynomial whose terms use at most $t$ coordinates. Apply the theorem to all these Laurent polynomials and all center monomials jointly. Recombining them preserves faithfulness. Centers need not be supplied. A greedy maximal subset of support points at pairwise distance greater than $2t$ has size at most $b$ and covers within $2t$. This uses exponent bound $d$ for differences of input points in $[0,d]^n$.

The result applies to any coefficient lists formed by keeping selected exponents on a bounded number of distinguished axes and projecting onto the other coordinates. Distances only decrease. It also applies after arbitrary scalar weights are assigned to individual terms. In particular it gives a direct identity test for determinants of any bounded order on such lists, without any assumption about coincidences of exponent sums. See [the factorization argument](Squares.md) for the application to both characteristic zero and small characteristic.

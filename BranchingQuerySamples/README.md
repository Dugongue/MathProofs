# Exact polynomial samples for branching rational constructions

Consider all finite trees built from a grammar. A node can combine any finite number of independent children by a rational rule, choose a fresh parameter, and require a polynomial to be nonzero. Even when one rule has infinitely many outputs, we can compute a finite set of **actual trees** capturing all polynomial identities of any prescribed degree.

**Result.** For $n$ coordinates and degree $b$, the returned trees number at most $\binom{n+b}{n}$. They work simultaneously for every polynomial of degree at most $b$, including those chosen after the computation. The number returned equals the dimension of the space of restrictions to the generated set, hence is the least possible. The [implementation](Source.md) includes a certificate verifier and a Universal Engine adapter. The proof is mathematical and the tests are executable.

The starting point is the Hilbert method for polynomial grammars described by Mikołaj Bojańczyk in [The Hilbert Method for Transducer Equivalence](https://www.mimuw.edu.pl/~bojan/upload/journalssiglogBojanczyk19a.pdf). Here two finite linear calculations meet at an exact dimension. The lower calculation keeps concrete trees and the upper calculation keeps equations. Neither requires a bound on the height of trees in advance.

## Rules and queries

Each of finitely many sorts $A$ generates a subset $S_A$ of $\mathbb Q^n$. For each rule with output sort $A$ take a tuple of children of the indicated sorts and a fresh rational $t$. Polynomials $g,h,U_1,\ldots,U_n$ in the child coordinates and $t$ specify the result $U/h$ when $gh\ne0$. This includes rules with no children. Use only finite derivations. Repeated child sorts permit independent choices. To reuse one value twice, reference the same child block twice in the formula.

Suppose sensor $i$ reads a polynomial $p_i$ required to be binary on the root sort. An answer $a$ is valid if $f_a=0$. Use

$$
b=\max\left(2\max_i\deg p_i,\ \sum_i\deg p_i+\max_a\deg f_a\right)
$$

with empty sensor maximum and zero polynomial degree taken as zero. The samples decide validity of the sensors by testing $p_i(p_i-1)$. For valid sensors every full bit word has an indicator given by the product of its chosen $p_i$ or $1-p_i$. Testing this indicator and its product with each $f_a$ preserves exactly the possible words and all their common answers. Thus any tree valid on the samples works on the entire generated set at the same worst-case price. The converse is immediate. The Engine can optimize on samples alone, with no enumeration of bit words required in the reduction.

## The two finite calculations

Write $m_d(x)$ for all monomials through total degree $d$ evaluated at $x$. Try $d=b,b+1,\ldots$. For a rule and polynomial $f$ of degree at most $d$ use the following **linear** pullback, with the same exponent $d$ for every input polynomial in the space.

$$
P_d(f)=gh\sum_\alpha f_\alpha U^\alpha h^{d-|\alpha|}.
$$

This vanishes on disabled inputs. Otherwise it equals $gh^{d+1}f(U/h)$.

### Lower calculation

At each sort retain actual trees whenever their vectors $m_d$ increase the rank. Apply every rule to all retained child tuples until no rank grows. For a tuple try integers from zero through

$$
\deg_t g+\deg_t h+d\max(\deg_t h,\max_i\deg_t U_i).
$$

This suffices to span all enabled results for that tuple. Indeed, a linear functional vanishing on the resulting vectors has pullback zero at the whole grid, including disabled choices. The pullback degree is bounded by the grid size minus one. Thus it vanishes identically in the parameter. Discarding dependent vectors is safe for this conclusion since all discarded vectors are in the final span. The finite ranks bound the number of retained trees, even in recursive grammars.

### Upper calculation

Start each sort with the full space of polynomials through degree $d$. Process rules repeatedly. For each output polynomial in the current space take its pullback. Reduce in each child block successively, leaving all other exponents fixed during the reduction. In a block of degree bound $L$ the permitted reducers are the linear span of

$$
x^\beta v,\qquad |\beta|+\deg v\le L,
$$

where $v$ ranges over a graded echelon basis of the current child space. Here $L$ can be the maximum degree in that block among the pullbacks of the monomials through degree $d$. Graded echelon form uses leading monomials in graded lexicographic order. Ordinary linear elimination supplies a fixed linear remainder map on that block. Keep only the kernel of the composite pullback and remainder map in the output space. Recompute spaces until a full pass makes no change. This terminates by dimension descent.

At stability all retained polynomials vanish on their sorts. Induct on tree height. Reducing a pullback to zero expresses it as a sum of multiples of child equations, which vanish by induction. At leaves the pullback itself must be zero. The guard and denominator justify the conclusion at every enabled node.

### Matching the ranks

Let $N=\binom{n+b}{n}$. Take the rank of the retained root samples at degree $b$ and add the dimension of the retained root equation space restricted to polynomials of degree at most $b$. Compute the latter by counting graded pivots of degree at most $b$. The sum is at most $N$ by annihilation. Equality proves that the retained points span **all** root evaluations in degree $b$. Return a basis chosen from those points. Fewer points would have smaller rank and some polynomial would then pass the smaller test but fail on a generated tree.

The verifier needs only finite derivations and stable equations with the dimension equality. It checks each derivation from its children and checks closure of every equation. It does not have to trust the iterations used to find them.

## Why equality eventually occurs

For the lower calculation choose a finite basis of actual evaluation vectors at degree $b$ for each sort. Fix finite trees giving them. Given a desired degree at a parent, its pullback has a finite degree bound separately in each child. Propagate these bounds down the chosen trees. Take $d$ at least every bound. By induction each chosen subtree's evaluation at its required degree is in the span of the corresponding retained evaluations. In detail, take a polynomial at the required parent degree that vanishes on retained parents. Its pullback at that required degree vanishes for all retained child tuples and every parameter by the grid argument. At fixed parameter substitute the chosen children one block at a time by linearity in their evaluation vectors. The pullback still vanishes, proving the assertion at the parent. This proves the full lower rank for all sufficiently large $d$.

For the upper calculation let $I_A$ be the ideal of every polynomial vanishing on $S_A$. There is a finite list in each ideal whose leading monomials divide the leading monomial of every nonzero ideal member. Indeed, repeatedly choosing an uncovered leading monomial would give an infinite sequence of exponent vectors with no earlier one componentwise below a later one. Successively extracting nondecreasing subsequences in each coordinate precludes this. Use graded order. Division by the list thus expresses every member of degree at most $L$ by multiples of total degree at most $L$. The zero ideal uses the empty list and an empty sort has the unit ideal.

Take $d$ at least the degrees of all these finite lists. At every stage the spaces contain all true identities through degree $d$. This is so initially. To see preservation, a true parent identity pulls back to a polynomial zero on the product of the child sets for every $t$. Reduce separately by the **true** lists in each block with the corresponding bound $L$. The resulting polynomial is zero. Indeed the remaining monomials within each block are linearly independent as functions on that child set, since a nonzero relation would have an uncovered leading monomial. Products of these independent families and the powers of $t$ are independent by fixing all but one block in turn. For an empty child set the unit reducer removes everything.

Thus the pullback lies in the sum of the blockwise reducer spaces already available. Each required list element can be expressed using current graded echelon rows of at most its own degree, so the allowed shifts suffice. The actual successive remainder maps kill this sum since each map acts on just one tensor factor and they commute. No true identity is discarded. At stability the upper calculation therefore gives exactly the true identities through degree $d$. Together with the lower argument this proves termination. It gives no practical bound on the largest working degree.

## Examples

* A leaf can produce $(t,t^2)$. A parent returns the sum of the two residuals $y_i-x_i^2$ from independent children, with second coordinate zero. The desired root identity has degree one. In the tests the first matching degree is two. Increasing only the number of linear samples within the child sort would never see the needed relation there.
* A network leaf has conductance $t$, resistance $1/t$ and bit zero for $t\ne0$. A parallel node adds conductances, takes the reciprocal for resistance and sets the bit to zero. A series node adds resistances, takes the reciprocal for conductance and sets the bit to one. A zero sum disables the rule. With coordinates $(x,y,z)$ the two answer equations are $xy-1+z=0$ and $xy-z=0$. Both bit values occur and $xy=1$, so the unique sensor $z$ at price seven gives optimum seven. The algorithm finds that price and checks its certificate.
* The finite regression generates 150 seeded two-sort grammars with binary Boolean operations, including empty sorts. It compares generated root sets and prices with explicit finite closure.


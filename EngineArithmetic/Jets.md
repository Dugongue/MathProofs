# Zero testing with overlapping Hasse jets

A single question can cover several points and several derivatives. The key quantity for truthful questions is the **maximum depth at each point**, summed over points. Errors change the picture. With adversarial bit flips, even for linear polynomials, adaptive plans can save an unbounded amount in the worst case.

## The question answered by the Engine

~~~json
{
  "kind": "jets",
  "degree": 4,
  "budget": 4,
  "batches": [
    {"depths": [3, 0], "cost": 2},
    {"depths": [2, 0], "cost": 1},
    {"depths": [0, 2], "cost": 3}
  ]
}
~~~

Fix distinct field elements, one per column. The answer is valid over every field admitting those sites. The hidden input is any polynomial of degree at most `degree`, including zero. Each row returns one Boolean indicating whether all requested coefficients vanish. Depth $m$ at $x$ requests the coefficients of $T^0,\ldots,T^{m-1}$ in $p(x+T)$. Depth zero makes no request. These coefficients are Hasse derivatives, which work in all characteristics.

The Engine decides whether a deterministic tree of questions can always tell zero from nonzero within the specified worst-case cost. Omit `budget` to ask whether any finite price suffices. All integers are nonnegative. A row can be used once. A second row with the same depths is a distinct observation. Optional `errors` defaults to zero and allows up to that many adversarial flips of whole replies. The noisy solver supports at most 11 rows. This inner question budget is independent of a portfolio price for solving the entire problem.

In the example the answer is false. The cheapest plan costs 5 and uses rows 0 and 2. The two rows at the first site together reach depth 3. The output field `minimum_worst_cost` is null if no successful plan exists. A successful plan gives a scan stopping on the first negative reply, or a tree with Boolean leaves where true means the polynomial is zero. Indices start at zero. In a conflict certificate, `nonzero_orders` gives the exponents of a nonzero product of linear factors at the sites, and `common_no_indices` gives a transcript possible both for that product and for zero. Verification replays the optimizer.

## Exact price with truthful answers

Let $d$ be the degree bound. For a set $J$ of rows let $u_x(J)=\max_{j\in J}m_{jx}$, with empty maximum zero. The optimal worst-case cost equals

$$
\min_{J\,\mid\,\sum_x u_x(J)>d}\ \sum_{j\in J}c_j,
$$

where the minimum over an empty family is infinite. Indeed, answering yes to every row of $J$ is equivalent to divisibility by $g_J=\prod_x(X-x)^{u_x(J)}$. Taylor expansion handles each site and distinct linear factors are coprime. If this product has degree greater than $d$, a fixed scan works. Conversely, follow the all-yes branch of any valid adaptive strategy. When $\deg g_J\le d$, the nonzero polynomial $g_J$ follows the same branch as zero, a contradiction. Repetition cannot improve a truthful plan.

The solver processes rows in order. At each step it can skip a row or take the coordinatewise maximum with its depths. Equal profiles have the same possible continuations, so retaining one cheapest witness for each suffices. A profile above the degree bound can be recorded immediately because later costs are nonnegative. There are at most $\min(2^n,\prod_x |\{0,m_{1x},\ldots,m_{nx}\}|)$ profiles for $n$ rows.

## Exact finite reduction with errors

A nonzero polynomial determines its set $J$ of truthful yes replies. Its root orders dominate $u(J)$ and hence $\sum_x u_x(J)\le d$. The product $g_J$ realizes the very same replies. Each yes is preserved by construction, and a row failing at the original orders must still fail at the smaller ones. Conversely every profile retained below or at the bound yields such a nonzero polynomial. Thus the table gives **all** possible nonzero response words, including correlations among observations.

Write a negative reply as 1, so zero gives the all-zero word. For $e$ errors a solution exists exactly when every nonzero word has weight greater than $2e$. Otherwise dividing its negative positions into two groups of size at most $e$ gives a common corrupted transcript. Conversely, Hamming balls of radius $e$ around the two classes are disjoint when the bound holds.

The distance to the nearest nonzero word on a partial transcript is the minimum full Hamming distance among its completions. Compute full distances by breadth-first search on the Boolean cube, then minimize over the two choices of each unknown coordinate. A class survives precisely when its distance is at most $e$. With at most one surviving class stop. Otherwise minimize over unasked rows the row price plus the larger of the two child prices. Induction on the number of remaining rows proves both attainability and optimality, using at most $3^n$ partial transcripts. An adversary choosing replies during execution is covered because every feasible completed path uses at most $e$ discrepancies from one fixed input.

### A sharp adaptive saving

For any $e\ge1$ take two distinct sites $x,y$ and degree bound 1. Offer $2e+1$ tests of vanishing at $x$ and $2e$ at $y$, each costing 1, plus one joint test at both sites costing $C\ge2e+1$. Allow $e$ flips.

Every fixed list needs the joint test, all $2e$ tests at $y$, and at least $2e$ tests at $x$. Compare zero with $X-x$ and $X-y$ and apply the distance criterion. That selection also suffices, so the fixed optimum is $C+4e$.

Ask all $2e$ tests at $y$. A strict negative majority certifies nonzero. A strict positive majority certifies vanishing there, and a majority of all $2e+1$ tests at $x$ finishes. A tie spends all $e$ flips, so the joint test is now truthful and decides the question. This costs at most $C+2e$. For the reverse bound compare zero and $X-x$. On the tests where they agree, answer truthfully. On the first $2e$ tests where they differ, alternate the two answers. Both possibilities survive every prefix, forcing all $2e+1$ distinguishing questions, including the joint test. Hence the adaptive optimum is exactly $C+2e$. For one flip and $C=3$ this gives 5 versus 7.

## Tensor pencils and local matrix certificates

The same oracle costs apply verbatim to testing whether $\det(XA+B)$ vanishes identically for arbitrary square matrices of size $d\ge1$, provided that questions read jets of the determinant. Expansion gives degree at most $d$. Conversely all the required nonzero witnesses $g_J$ are realized by diagonal pencils with the indicated linear factors on the diagonal, padded by ones. A zero diagonal entry realizes the zero polynomial. Thus the response classes for pencils and for polynomials coincide even in the noisy model.

There is also a sufficient certificate from individual entries. Let $M$ be a square polynomial matrix. For each site take polynomial matrices $L_x,R_x$ whose determinants are nonzero polynomials. In $L_x M R_x$, suppose entry $(i,j)$ vanishes to order at least $w_{xij}$. Let $a_x,b_x$ be the root orders at $x$ of the two transforming determinants. If for every permutation $\sigma$

$$
\sum_j w_{x,\sigma(j),j}\ \ge\ a_x+r_x+b_x,
$$

then either $\det M=0$ or $\sum_x r_x\le\deg\det M$. Every determinant term is divisible by the claimed local power. Subtract the transformation orders using multiplicativity of determinants and additivity of orders. Sum the remaining multiplicities over distinct points. This permits different local transformations at each point, even ones singular there. The loss is zero for invertible specializations. For a pencil, exceeding the matrix size forces the identity, including vanishing of both endpoint determinants. These entry bounds certify sufficient vanishing. They do not model a negative answer to a determinant query.

## Reading jets from leading coefficients

The same prices apply if the available observations inspect the **leading coefficient slots** after changing coordinates. At a site $x$, choose any nonzero $t$ and form

$$
R_{x,t}p(Z)=Z^d p(x+t/Z)=\sum_{j=0}^d t^j [T^j]p(x+T)\, Z^{d-j}.
$$

This is a polynomial identity obtained by substituting $T=t/Z$ in the Taylor expansion and clearing the denominator. In a row, test the slots of degrees $d,d-1,\ldots,d-m+1$ for vanishing, treating negative slots as zero. The starting slot is always $d$, even when the actual degree drops. The reply is exactly the depth $m$ jet test, since every $t^j$ is nonzero. The scales can vary between rows and even between sites in one row, without changing any truthful word or its possible corruptions.

For $p(X)=\det(XA+B)$, this reversal is itself a pencil determinant

$$
R_{x,t}p(Z)=\det\bigl(Z(xA+B)+tA\bigr).
$$

Thus one can substitute leading coefficients of transformed pencils in the optimal plan directly. As a small-field example, value tests at every site in the field of $q$ elements fail at degree $q$ because $X^q-X$ vanishes on the whole field. Extending any one site to depth 2 gives total depth $q+1$ and succeeds. The extra slot in the transformed pencil is the coefficient of $Z^{q-1}$.

## Source and proof status

In the [Alpöge and collaborator source distribution, part 4](https://math.mit.edu/~drew/alpoge-anon-claude/source/Arithmetic_part4of14.tar.gz), `Arithmetic/project-03/src/P/M00111.lean` uses Hasse coefficients in two complementary ways. In `w250599`, writing $\eta=e(\vartheta-\theta)$ lets one evaluate a polynomial at $\theta$ from its Taylor coefficients at $\vartheta$ after multiplying by $e^M$ for a degree bound $M$. The term of order $j$ carries the factor $(-\eta)^j e^{M-j}$. In `w442619`, coefficients of a product with transformed roots come from complementary Hasse orders of the original product. The shared observation used here is that a local expansion retains an ordered list of coefficients in arbitrary characteristic. Our arguments address what can be decided when only vanishing of initial segments is visible.

The Lean module `StepanovJets20261214.lean` proves the truthful adaptive budget equivalence as `exactJetBudget`, local determinant bounds including `det_zero_with_loss`, and the singularity implication `pencil_singular`. The finite response reduction, error model, adaptive separation, coordinate changes, exact price transfer to pencils and implementation are supported by the written proofs above. The executable comparisons in `test_jets.py` use direct Hasse coefficients over the two-element field and independent optimization on corrupted words.

# Projective images without a bound on Smith divisors

**Theorem.** In the all-mode theorem of [Lines](Lines.md), delete the small-divisor condition entirely. Retain the polynomial bound on the individual orbit lists and the fixed degree bound for the omission tests. Over arbitrary explicitly presented finite fields, the resulting domain has a $\mathsf{UP}$ recognition test and a unique transcript giving the number of actual comparisons, including zero, on the domain. There are no transcripts outside it. This holds for ordinary and special-linear comparison separately, and for their joint domain with both counts.

The earlier [large Smith factor reductions](../TensorComparisonWithLargeSmithFactors/README.md) concern different hypotheses, including reductions to graph isomorphism for geometric line systems. Here the task is to verify a table of successive pair images. The key bound is on the number of images of a line under a family of maps. The number of maps in the family can be much larger.

## 1. A projected monomial equation

Let $k=\mathbf F_q$, $N=q-1$. Take a consistent system of monomial equations with variables in $k^\times$. Use Smith operations as in [Lines, Section 3](Lines.md) to write its solution set in independent variables
$$
 x_t^{d_t}=c_t .
$$
Include a free variable as $d_t=0,\ c_t=1$. Zero rows have already been checked. Put
$$
 h_t=\gcd(d_t,N),\qquad e_t d_t\equiv h_t\pmod N .
$$
Use extended Euclidean coefficients, allowing $e_t=0$ in the free case. Each solution satisfies $x_t^{h_t}=c_t^{e_t}$.

For a monomial $Y=\prod_t x_t^{w_t}$ put
$$
 \delta=\operatorname{lcm}_t\frac{h_t}{\gcd(h_t,w_t)} .
$$
The empty least common multiple is one. The possible values of $Y$ are exactly the roots in $k^\times$ of
$$
 Y^\delta=\prod_t c_t^{e_t w_t\delta/h_t}.
$$
Indeed all exponents on the right are integers and the equation follows by substitution. Varying any independent solution multiplies its contribution by a subgroup of order $h_t/\gcd(h_t,w_t)$. In the cyclic group $k^\times$ their product has order $\delta$. Hence the image already has $\delta$ elements, and the displayed equation cannot admit any others.

When $\delta\le B$ for a polynomial bound $B$, guess the sorted list of $\delta$ distinct roots, checking nonvanishing and the equation. This forces a unique list. No roots of the separate equations of degree $d_t$ are needed. The variables before Smith reduction are monomials in the new variables, so this procedure applies to any ratio of the original variables. Recompute Smith data from the original equations together with any extra ratio constraints each time. Their exponent entries stay small, and the [integer normal form bounds of Kannan and Bachem](https://doi.org/10.1137/0208040) give polynomial bit lengths for the substitutions. Exponents in field operations may be reduced modulo $N$.

## 2. The image of a single pair

In the all-mode list the pins are the coordinate lines of the three modes, paired across the two objects. A record prescribes the orientation and the image of every pin. Its realizations form a family of group elements. For each map in a given slot the matrix is
$$
 C\operatorname{diag}(z_1,\ldots,z_n)
$$
with fixed invertible $C$ given by the normalized column lines. The joint parameters on both objects satisfy the support equations and, when required, the determinant equations of [Lines](Lines.md). Reject an infeasible record. We will also allow extra constraints sending particular pairs of lines to specified pairs. The orientation identifies the target side for each input side.

For a single line represented by $v\ne0$ and a requested image represented by $w\ne0$, put $u=C^{-1}w$. The supports of $u$ and $v$ must agree. If so, fix the first index $b$ of the support. The exact constraints are
$$
 \frac{z_a}{z_b}=\frac{u_a v_b}{u_b v_a}
 \quad\text{for every other index }a\text{ in the support}.
$$
Thus the extra constraints are again monomial equations, on each side. Conversely the tuple of these ratios uniquely determines the output line, by applying $C$ to the corresponding scaled coordinates. Distinct tuples give distinct lines because $C$ is invertible.

To list the possible images of a pair of lines under one family, process the ratios on both sides in fixed order. Starting with the empty tuple, for each retained prefix append every possible next value by Section 1, imposing the preceding values as extra equations. Every partial tuple extends to a genuine image. Consequently if the final image set has size at most $B$, each individual root list and each intermediate set of prefixes has size at most $B$. Reject whenever either bound fails. The final list is complete and uniquely certified. This procedure permits correlations between ratios. Merely taking the Cartesian product of the separate projected lists could add impossible images.

## 3. A sequence of independent families

Use the pair group $H$ of [Lines, Section 1](Lines.md), permitting exchanges. Let $P_1,\ldots,P_t$ be the pins, let $H_j$ fix the first $j$ pins as pairs, and put $\mathcal L_j=H_{j-1}P_j$. Guess the lists of size at most $B$ and perform the omission tests. For every $W\in\mathcal L_i$ guess a full record fixing the preceding pins and sending $P_i$ to $W$. Check feasibility by the Smith count, with no root lists at this stage. Thus the claimed lists are the true lists before minimization begins.

We check that each record is lexicographically least in the subsequent pin images and then in orientation. Fix the record for $(i,W)$. Maintain a product
$$
 v=f_1\cdots f_m,\qquad f_a\in\mathcal F_a,
$$
where the families are nonempty, have individually fixed orientations and are independent of one another. Even two occurrences of the same original record use separate parameters. Initially there is one family, all lifts of the fixed record.

At the start of step $j>i$, every product realizes the already selected prefix through $j-1$. Consequently, for any one product $v$, the entire set of group elements realizing that prefix is $vH_{j-1}$. In particular the set of possible next images is $v\mathcal L_j$ and is independent of the product chosen. We do not require the family of products to fill this coset.

Set $S_m=\mathcal L_j$. For $a=m,m-1,\ldots,1$ form
$$
 S_{a-1}=\bigcup_{X\in S_a}\{fX:f\in\mathcal F_a\}.
$$
Every step uses Section 2. To justify its size bound, independence gives
$$
 S_0=\bigcup_{v}v\mathcal L_j=v_0\mathcal L_j
$$
for any one allowed product $v_0$. Thus $|S_0|=|\mathcal L_j|\le B$. Each intermediate set $S_a$ injects into $S_0$ by fixing an arbitrary choice from each of $\mathcal F_1,\ldots,\mathcal F_a$ and applying their product. This argument uses existence only. It proves the bound also for each individual image list inside the unions.

Keep the transitions between consecutive sets. Choose the least $X_0$ in $S_0$ and the lexicographically first path $X_0,\ldots,X_m$ with $X_{a-1}\in\mathcal F_a X_a$. This is a finite layered graph with polynomially many vertices and edges. The path can be chosen by reachability and successive minimization. Restrict each family $\mathcal F_a$ by the single requirement
$$
 f_a X_a=X_{a-1}.
$$
These restrictions are separate, nonempty and of the form in Section 2. Finally append on the right the family from the original record for $(j,X_m)$. Its maps fix the earlier pins and take $P_j$ to $X_m$. Every new product therefore keeps the earlier prefix and sends $P_j$ to $X_0$. This proves the induction.

After the final pin all products have the same orientation, given by the product of their fixed orientations. The least possible orientation in the entire remaining coset is determined by whether $H_t$ permits exchange. Test that by the two terminal feasibility checks for exchange and fixed pins. The same rule applies when there were no subsequent pins.

## 4. Uniqueness and the comparison count

The minimization checks compare the guessed records with minima of actual cosets. Their correctness uses only feasibility of the other records. Hence simultaneous acceptance forces precisely one table, and choosing all true minima makes every check pass. All intermediate lists, transition choices and root lists are forced. Use deterministic Smith choices and canonical encodings with no unused witness bits. The number of factors and restrictions per minimization is polynomial in the list length. With the caps on sets, ratios and roots, every check uses polynomial time even on a failed proposal.

Compute $|H_t|$ by summing, over orientations, the products of the two terminal counts with all pins fixed. Orbit-stabilizer gives
$$
 |H|=|H_t|\prod_j|\mathcal L_j|.
$$
Any choice of lifts of the records together with $H_t$ generates $H$ by successive coset decomposition. Their orientations are known, so exchange is detected without constructing these lifts. If exchange is absent the comparison count is zero. Otherwise it is $\sqrt{|H|/2}$ by the pair group formula. This proves the theorem, with no choice of an actual comparison required.

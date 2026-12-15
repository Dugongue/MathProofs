# Kronecker coefficients from tableaux of directed edges

Let $\lambda,\mu,\nu$ be partitions of $n\ge1$. Put

$$
\lambda=(n-k,\alpha),\qquad
\omega_i=\min(\mu_i,\nu_i),\qquad
\delta=|\omega|-\lambda_1.
$$

Parts beyond the end are zero. We give a positive rule with polynomial-size witnesses for a family of Kronecker coefficients $g(\lambda,\mu,\nu)$. The family is $\#\mathrm P$-complete under deterministic polynomial-time Turing reductions using [Panova's Theorem 1.1 on unary margins](https://hexagonmath.org/pdf/2611.01117v1). We also give a determinant algorithm taking $\exp(O(\sqrt k))$ times a polynomial in the input length on arbitrary triples. The algorithm uses signs.

The counting result concerns a restricted family of [ProofAtlas problem 273](https://www.proofatlas.ai/data/open-problems/top500-v36-status-5.json). All three Durfee squares can grow, and the distance $\delta$ from maximal width can grow as well. Throughout, counting complexity uses unary input unless stated otherwise. These are written proofs for review.

## 1. The edge alphabet

**Theorem 1.** Suppose $\mu,\nu$ both have $r$ positive parts, $\delta\ge0$, and

$$
\omega_i\ \ge\ \max(\mu_{i+1},\nu_{i+1})+\delta
\qquad(1\le i\le r). \tag{1}
$$

Use as letters all ordered pairs $(i,j)$ from $[r]^2$ except $(1,1)$, ordered lexicographically. Count semistandard tableaux of shape $\alpha$ in this alphabet, with rows weakly increasing and columns strictly increasing. The number of occurrences of letters starting at $i$ minus the number ending at $i$ must be $\mu_i-\nu_i$ for every $i$. The count equals $g(\lambda,\mu,\nu)$.

The empty tableau is allowed. Every loop other than the omitted loop is a distinct letter of net weight zero. For example, for $\lambda=(4,2)$, $\mu=\nu=(4,2)$ the alphabet consists of $12,21,22$. The two tableaux have rows $12,21$ and $22,22$. The count is two.

### Proof

Use symmetric functions with Hall scalar product $\langle\ ,\ \rangle$ and internal product $*$, corresponding respectively to character inner product and tensor product for the symmetric group. Ordinary multiplication corresponds to induction from a Young subgroup. We use the Frobenius characteristic, skew Jacobi–Trudi and the Littlewood–Richardson rule as in Macdonald, *Symmetric Functions and Hall Polynomials*, second edition, Chapter I, §§5, 7 and 9. The use of the intersection $\omega$ is related to Dvir's recursion, discussed by [Bessenrodt and van Willigenburg](https://arxiv.org/abs/1105.3170).

For $0\le l\le k$ put

$$
W_l=\sum_{\substack{\tau\subseteq\omega\\|\tau|=n-l}}
s_{\mu/\tau}*s_{\nu/\tau}.
$$

This is the characteristic of the $S_{n-l}$-fixed part of $[\mu]\otimes[\nu]$ restricted to $S_{n-l}\times S_l$. Indeed fixing the same irreducible $[\tau]$ on the two sides yields one invariant by self-duality and Schur's lemma. Expanding the first row of the Jacobi–Trudi determinant of $\lambda$ gives
$s_\lambda=\sum_{j=0}^k(-1)^j h_{n-k+j}s_{\alpha/(1^j)}$,
with invalid skew diagrams contributing zero. Frobenius reciprocity and skew adjunction give

$$
g(\lambda,\mu,\nu)=
\left\langle s_\alpha,\sum_{j=0}^k(-1)^j e_j W_{k-j}\right\rangle. \tag{2}
$$

In particular $\delta<0$ forces zero.

For a summand of $W_l$, $|\omega|-|\tau|\le\delta$, so (1) makes each skew diagram a union of rows with disjoint columns. Their characters are the permutation characters on words with contents $(\mu_i-\tau_i)_i$ and $(\nu_i-\tau_i)_i$. A pair of words has an orbit specified by the table $M=(m_{ij})$ of aligned letter pairs. Its stabilizer is the product of symmetric groups on the cells. Hence its contribution is $\prod_{ij}h_{m_{ij}}$.

As $\tau$ varies the tables obtained are exactly the nonnegative integer arrays of total $l$ with prescribed net weights $\mu_i-\nu_i$, each once. In fact the only possible $\tau$ is

$$
\tau_i=\mu_i-\sum_j m_{ij}=\nu_i-\sum_j m_{ji}.
$$

Then $\omega_i-\tau_i$ is the smaller of the row and column totals. These differences are nonnegative with sum $l-(n-|\omega|)\le\delta$. Condition (1) gives $\tau_i\ge0$ and $\tau_i\ge\tau_{i+1}$.

Let $V_l$ be the corresponding sum with $m_{11}=0$. Removing all copies of $(1,1)$ gives $W_l=\sum_{t=0}^l h_t V_{l-t}$. The identity $(\sum_j(-1)^je_jz^j)(\sum_t h_tz^t)=1$ reduces (2) to $\langle s_\alpha,V_k\rangle$. Young's rule now gives precisely the tableaux in Theorem 1. $\square$

Equivalently this is the weight $\mu-\nu$ of the Schur functor of shape $\alpha$ applied to traceless $r$-by-$r$ matrices under diagonal conjugation. The off-diagonal matrix units give the nonzero weights and the trace condition removes one zero weight. For related invariant multiplicities in the rectangular case see [Manivel](https://arxiv.org/abs/0907.3351).

## 2. Forcing a binary table by the repeated letters

**Theorem 2.** The family in Theorem 1 contains, by a count-preserving construction, the numbers of binary matrices with arbitrary prescribed row and column sums. In this construction $k,\delta=\Theta(\sqrt n)$ and each Durfee square has side $\Omega(n^{1/4})$.

Take equal-total margins for a $p$-by-$p$ binary matrix, $p\ge1$. Rectangular instances can be made square by zero padding. Trivial violations of the size bounds may be tested first. Adjoin $p$ new rows of sum $p$ and add $p$ to every column sum. The new rows are forced. Write $q=3p$ for the total number of row and column vertices after padding, and $T$ for the new total, so $p^2\le T\le2p^2$. Write $d_i$ for the padded row sums on row vertices and the negatives of the padded column sums on column vertices. Thus $\sum_i d_i=0$.

Add a vertex $s$ and $q$ vertices $t_1,\ldots,t_q$. There are $r=2q+1$ vertices, ordered with $s$ first, so the excluded loop is $(s,s)$. Use

$$
\alpha=(q^q,1^{q(q+1)+T}),\qquad
k=|\alpha|=2q^2+q+T,\qquad S=q(q-1).
$$

Here $q^q$ inside a partition means $q$ parts equal to $q$. Prescribe net weights

$$
b_s=r-1+S,\qquad
b_{t_j}=-2q,\qquad
b_i=q-1+d_i
$$

at the distinguished source, the added targets, and the original $q$ vertices, respectively. Their sum is zero.

A tableau of shape $\alpha$ has at least $\ell(\alpha)$ distinct letters by its first column. Hence it has at most $k-\ell(\alpha)=S$ repeats, counting all occurrences after the first of each letter. Since $s$ has only $r-1$ possible outgoing letters, its net weight forces all these letters to occur, all $S$ repeats to be on them, and no incoming letters. Now take the set of all added targets together. Its required net inflow is $2q^2$. At most $q(q+1)$ distinct letters enter this set from outside, and at most $S$ repeats are available. Since $q(q+1)+S=2q^2$, all those letters occur, all repeats enter the set and no letter leaves it. Thus the repeats are entirely on edges from $s$ to the targets.

The edges crossing into the target set use $2q^2$ positions. The $q$ edges from $s$ to the original vertices use another $q$, leaving $T$ positions. The prescribed edges so far contribute net weight $q-1$ at each original vertex. The residual net weights on the original vertices are therefore $d_i$. Their sum over row vertices is $T$, so every remaining edge must go from a row vertex to a column vertex. In particular there are no internal edges among the targets, and each $t_j$ receives one edge from each original vertex and exactly $q$ copies from $s$. The remaining edges occur singly and give a binary matrix with the padded margins.

Conversely every such matrix gives the required letters. Their multiplicities in decreasing order are exactly $\alpha$. There is one semistandard tableau with these multiplicities, since permuting the alphabet weights preserves the Kostka number by symmetry and $K_{\alpha,\alpha}=1$. This proves the count identity at the level of the edge rule.

To realize it by actual partitions, let $b_i^+=\max(b_i,0)$ and $b_i^-=\max(-b_i,0)$. All original $q$ vertices have $b_i\ge0$ since their negative $d_i$ have magnitude at most $2p\le q-1$. Thus $\sum_i b_i^+=2q^2$. Set $\Delta=k-2q^2=q+T$ and define

$$
\omega_i=(r-i+1)\Delta+\sum_{j>i}|b_j|,\qquad
\mu_i=\omega_i+b_i^+,\qquad \nu_i=\omega_i+b_i^-.
$$

For $i<r$, $\omega_i-\omega_{i+1}=\Delta+|b_{i+1}|$, and $\omega_r=\Delta$. Both lists are partitions of the same $n=|\omega|+2q^2$. Now $\lambda=(n-k,\alpha)$ is a partition since $n-k=|\omega|-\Delta\ge q$. Its actual $\delta$ is $\Delta$, and (1) holds. We have $n=\Theta(q^4)$ from the staircase term and $\sum_i|b_i|=4q^2$. Each Durfee square contains a $q$-by-$q$ square.

The construction has polynomial unary size. Verification of a tableau in Theorem 1 is polynomial and each tableau admits a unique fixed-length encoding with zero padding. Together with [Panova's binary margin theorem](https://hexagonmath.org/pdf/2611.01117v1), this proves the stated $\#\mathrm P$-completeness under deterministic polynomial-time Turing reductions. The transfer from a feasible-size margin instance itself uses only one coefficient. For another hard family with a positive rule, see [*Two-row Kronecker coefficients via Gaussian forests*](https://arxiv.org/abs/2612.11653).

## 3. Summing common minors without listing the inner partitions

**Theorem 3.** For arbitrary $\lambda=(n-k,\alpha),\mu,\nu$ there is an exact deterministic algorithm in $\exp(O(\sqrt k))\operatorname{poly}(L)$ bit operations, with $L$ the bit length of explicit lists of parts, even in binary. In particular one tail of size $O(\log^2 n)$ suffices for polynomial time on unary inputs.

Take $d=\max(\ell(\mu),\ell(\nu))$. Use formal power sums in two alphabets $X,Y$, keeping weighted degrees through $k$ in each. Write $h_s=0$ for $s<0$ or $s>k$ in this computation, and form

$$
B_{ij}=\sum_{c\ge0} h_{\mu_i+d-i-c}(X)h_{\nu_j+d-j-c}(Y)
\qquad(1\le i,j\le d).
$$

Each sum requires at most $k+1$ consecutive values of $c$, starting at $\max(0,\mu_i+d-i-k,\nu_j+d-j-k)$.

By Cauchy–Binet and skew Jacobi–Trudi,

$$
\det B=\sum_{\tau\subseteq\omega}s_{\mu/\tau}(X)s_{\nu/\tau}(Y)
$$

in the truncated ring. Indeed the selected column indices in decreasing order are $c_j=\tau_j+d-j$. Both determinants use this same ordering, so their reordering signs cancel. For $\tau_i>\mu_i$ the first $i$ selected columns are zero in rows $i$ through $d$ of the first determinant, forcing zero. The same applies to $\nu$.

For a partition $\rho$ let $p_\rho$ denote the power-sum monomial and $z_\rho=\prod_i i^{m_i}m_i!$, where $m_i$ is the number of parts equal to $i$. Extract the equal coefficients by

$$
W_l=\sum_{\rho\vdash l}
z_\rho [p_\rho(X)p_\rho(Y)]\det B\ \cdot p_\rho .
$$

This follows from $p_\rho*p_\sigma=\mathbf1_{\rho=\sigma}z_\rho p_\rho$. Now use (2).

For the cost, the number of partitions of sizes through $k$ is $\exp(O(\sqrt k))$. For $k\ge1$ use the generating product at $x=\exp(-1/\sqrt k)$ and bound its logarithm by $\sum_{m\ge1}\sqrt k/m^2$ using $x^m/(1-x^m)\le\sqrt k/m$. Multiplication by $x^{-k}$ bounds the cumulative count. Hence even dense arithmetic on the two truncated alphabets costs $\exp(O(\sqrt k))$ scalar operations per ring operation. Form $h_s$ by the power-sum formula $\sum_{\rho\vdash s}p_\rho/z_\rho$ and $e_s$ by inserting the sign $(-1)^{s-\ell(\rho)}$.

One may compute the determinant by traces of powers through $d$ and Newton's identities. All coefficients have polynomial bit length in $k+d+L$. For example, multiply $B$ by $(k!)^2$ to clear denominators. Its entries have coefficient absolute sum at most $(k+1)(k!)^2$ since $\sum_{\rho\vdash s}1/z_\rho=1$. Each trace and sum of principal minors used in Newton's identities has coefficient absolute sum bounded by $(2d(k+1)(k!)^2)^{O(d)}$ by expansion. Division by each Newton index is exact for this integral matrix, by the principal minor identity before truncation. The remaining scalar products in (2) introduce only factorial-size factors and denominators of polynomial bit length in $k+d+L$. This proves the bound. By permuting the three shapes and transposing two at a time, one can take $k$ to be the smallest number of boxes off a first row or first column among the three partitions.

## 4. Isolating just one shared row

The edge rule admits a version in which most rows need no separation from their neighbors. Retain only

$$
\delta\ge0,\qquad
\omega_1\ge\max(\mu_2,\nu_2)+\delta. \tag{3}
$$

A bar over a partition deletes its first row. For $\tau\subseteq\omega$ of size $\lambda_1$ put

$$
a=\mu_1-\tau_1,\quad b=\nu_1-\tau_1,\quad
D=\bar\mu/\bar\tau,\quad F=\bar\nu/\bar\tau .
$$

Use a skew diagram in a representation expression to mean its skew Specht module. Set $c=k-a-b$, and skip the term if $c<0$. Write $\boxtimes$ for the external tensor product. Define $Z_\tau$ by the following operations.

1. Restrict $D$ to $S_b\times S_c$ and $F$ to $S_a\times S_c$.
2. Take their tensor product with the two $S_c$ actions identified, retaining the other two groups independently.
3. Induce from $S_a\times S_b\times S_c$ to $S_k$.

**Theorem 4.** Under (3), $g(\lambda,\mu,\nu)$ is the sum over these $\tau$ of the multiplicity of $[\alpha]$ in $Z_\tau$.

**Proof.** At every level $l\le k$ appearing in (2) we have $\tau_1\ge\omega_1-\delta$. Hence the first skew rows are separate from the rest. Their modules are trivial representations on subsets of sizes $a,b$ of an $l$-element set, each induced together with the corresponding lower skew module on the complement. Pairs of such subsets fall into orbits according to intersection size $t$. The stabilizer is the product of the symmetric groups on the four regions. On the common region it acts trivially on both factors.

Remove that region and increase $\tau_1$ by $t$, which is possible since $t\le\min(a,b)$. On the remaining $l-t$ positions the two distinguished subsets are disjoint. Their stabilizer acts precisely as in the construction of $Z$, now with $l-t$ in place of $k$. Conversely given such a disjoint term at level $l-t$, decrease its first inner part by $t$ to recover the original term. The decreased part is at least $\omega_1-(|\omega|-n+l)\ge\omega_1-\delta$, hence at least the next part. The two operations preserve the lower skew diagrams.

Thus $W_l=\sum_t h_t V_{l-t}$, where $V_j$ is the characteristic sum of the disjoint terms at level $j$. As in Theorem 1, (2) leaves just $V_k$. $\square$

### A polynomial witness criterion

Define $\xi_i=\max(0,\omega_i-\delta)$ and $H=\bar\mu/\bar\xi$. Suppose that **each** edge-connected component of $H$ satisfies at least one of the following conditions, for a fixed positive integer $C$.

* It occupies at most two rows or at most two columns.
* All but at most $C\lceil\log_2(2+n)\rceil^2$ of its boxes lie in a single row or a single column.

There is no condition here on the lower diagram of $\nu$. Under (3) this gives a $\#\mathrm P$ rule. The two-row option uses the [forest rule of Lauda and Panova](https://arxiv.org/abs/2612.11653). With just the second option the following argument is independent of that preprint.

In each term $D\subseteq H$. Its components inherit the stated alternatives. Different components occupy disjoint rows and columns since each row and column of a skew diagram is an interval. Thus $D$ is induced from its component modules, by factorization of the skew Schur function.

Here is an explicit expansion of the count in Theorem 4. Fix a deterministic order of components $D_i$, for instance by their top rows. Record sizes $b_i,c_i$ summing to $b,c$ respectively with $b_i+c_i=|D_i|$. For each component record a constituent $\theta_i$ of $D_i$ and a constituent $\beta_i\boxtimes\gamma_i$ of its restriction to $S_{b_i}\times S_{c_i}$. For $F$ record a constituent and its restriction to $S_a\times\prod_i S_{c_i}$, say $\eta\boxtimes\zeta_1\boxtimes\cdots\boxtimes\zeta_h$ for $h$ components, with just $\eta$ if $h=0$. Record for each $i$ a constituent $\pi_i$ of $[\gamma_i]\otimes[\zeta_i]$ together with a witness for its multiplicity. Finally induce the factors $\eta$, all $\beta_i$ and all $\pi_i$ together and record an occurrence of $\alpha$.

All skew occurrences, restrictions and inductions are counted by ordinary Littlewood–Richardson tableaux, with intermediate shapes using left association for a product of several factors. Include these tableaux and intermediate shapes in the record. Empty factors have their unique empty data. To verify the expansion, the orbits of ordered component blocks under $S_b\times S_c$ are indexed exactly by the sizes $b_i,c_i$. Restriction followed by induction over their stabilizers gives the stated component restrictions. Tensoring an induced module with another module amounts to tensoring before induction with the restriction of the second module. This is why the last $c$ positions of $F$ split into the $c_i$, with no extra multinomial factor.

It remains to specify the ordinary Kronecker witnesses for each pair $\gamma_i,\zeta_i$. A constituent of a skew shape occupying at most two rows has at most two rows, by the lattice-word condition. A constituent of a skew shape containing a row of length $h$ has first part at least $h$. Indeed the letters of this row read from right to left form a weakly decreasing segment of a lattice word. Match each occurrence of $j>1$ to a distinct earlier $j-1$ and continue in chains down to the ones. A weakly decreasing segment meets each increasing chain at most once. The column statements follow by transposition. Since $\gamma_i\subseteq\theta_i$, all these bounds on row count or on boxes *outside* the first row pass to $\gamma_i$, and likewise for columns.

For at most two rows use the forest witnesses, transposing $\gamma_i,\zeta_i$ together in the column case. For a one-row factor the test just asks whether $\pi_i=\zeta_i$. In the small-tail case use Theorem 3 to verify an integer index between one and $g(\gamma_i,\zeta_i,\pi_i)$, inclusive. Its bit length is polynomial since the dimensions are bounded by factorials. This last option uses a signed calculation inside a polynomial-time verifier. The edge tableaux of Theorem 1 require no such calculation. Fix the first applicable option in a predetermined order to avoid duplicates. The record has polynomial length with canonical encodings and every test is polynomial. This proves the criterion.

## 5. Checks

For Theorem 1, enumerate partition triples through size 12 with $2\le r\le3$, $\mu$ lexicographically at least $\nu$, $k\le4$, and the stated separation and slack conditions. There are 766 tests, including 346 with positive $\delta$. The tableau counts agreed with independent symmetric group character sums in every case, with 605 nonzero counts.

For reproducibility, take one finite variable per row, ranging over all weakly increasing words in the allowed alphabet. On adjacent rows impose strict increase in every shared column. For each of the first $r-1$ vertices impose the required total net weight on the tuple of words. The last weight is automatic. Count assignments by variable elimination. For comparison use the Murnaghan–Nakayama rule and sum the three character values multiplied together and divided by $z_\rho$ over cycle partitions $\rho$ of $n$.

For the residual binary problem of Theorem 2, all 580 pairs of equal-total margin lists of length three with entries between zero and three were tested. Eliminating nine binary variables with six margin constraints agreed with sorting the 512 binary matrices by their margins.

For Theorem 3, equal-power-sum extraction and (2) agreed with direct character sums for all 1,100 triples through size 7 with the shapes in nonincreasing lexicographic order. For Theorem 4 we tested all 4,931 triples through size 9 satisfying (3) with $\mu$ lexicographically at least $\nu$. For each valid $\tau$, we summed

$$
\frac{\chi^\alpha(\rho\cup\sigma\cup\psi)
\chi^D(\sigma\cup\psi)\chi^F(\rho\cup\psi)}
{z_\rho z_\sigma z_\psi}
$$

over partitions of $a,b,c$ respectively, where union combines cycles and the skew characters use rim-hook removal ending at the inner partition. The aggregate over $\tau$ always agreed with the direct Kronecker coefficient. These checks concern small counts only.

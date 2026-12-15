# Sharp precision for interpolation before division

Suppose the low coefficients of an interpoland have a known factor $p^e$, while its other coefficients and its values at the nodes need not have that factor. Section 7 of Kaiyi Zhang’s *Elliptic Curve Discrete Logarithms in L[1/2] Time* interpolates first, then divides the selected coefficients. We ask how much precision suffices when the nodes collide modulo $p$, including tensor grids with a prescribed output precision. This also gives a finite-precision counterpart to the [modular kernel restriction test](Restriction.md).

## A single matrix pair

Let $\mathcal O$ be a discrete valuation ring with uniformizer $p$ and valuation $v(p)=1$. A free parameter vector $x$ represents admissible inputs. A matrix $A$ gives the samples and $B$ gives the desired outputs. All entries are integral. Given $Ax$ modulo $p^N$, we want $Bx$ modulo $p^h$ for every $x$, with $h>0$. Zero sample precision means no information.

For example, write the polynomial coefficient vector as $D x$ with $D$ diagonal, $p^e$ on the selected coefficients and one elsewhere. If $V$ is the evaluation matrix, take $A=VD$ and $B$ the projection onto the selected coordinates of $x$. This encodes exactly the divisibility promise and the division, without dividing individual samples. One can also take $D$ to be a basis for a full lattice of admissible coefficient vectors and $B$ any desired linear operation integral on that lattice.

Choose invertible integral matrices $U,W$ such that $UAW$ is in Smith form. For each input column $i$ write $a_i$ for the valuation of its diagonal entry, taking infinity on zero columns. Put $b_i$ equal to the minimum valuation in column $i$ of $BW$, with infinity on the zero column.

**Theorem.** The least sample precision is

$$
N_B(h)=\max\big(\{0\}\cup\{a_i+h-b_i:b_i<h\}\big).
$$

An infinite value means that even exact samples do not determine the requested residue. The threshold allows arbitrary decoders.

**Proof.** In the coordinates $x=Wy$ the transformed samples reveal $y_i$ modulo $p^{\max(0,N-a_i)}$, interpreting this exponent as zero on invisible columns. These uncertainties vary independently. In column $i$ their effects disappear modulo $p^h$ exactly when

$$
b_i+\max(0,N-a_i)\ge h.
$$

If this fails, compare the zero input with the single-coordinate perturbation of that size. Conversely if all tests hold, take any lifts of the revealed coordinates, apply $BW$ and reduce. This proves necessity, sufficiency and sharpness. It also shows that the threshold is independent of the chosen Smith bases.

For square interpolation with pairwise unit node differences, the Vandermonde determinant is a unit. Thus for a nonempty selection with common denominator $p^e$ the exact requirement is $N=e+h$. In particular $e+1$ digits are necessary and sufficient for one output digit in this unrestricted polynomial model. A smaller class of interpolands might have extra relations.

## Tensor grids

Take $A=\bigotimes_{j=1}^r A_j$ and $B=\bigotimes_{j=1}^r B_j$. The input is an arbitrary coefficient array on the tensor product. There is no rank-one promise. For each factor compute $a_{ji},b_{ji}$ by the preceding rule. A tensor product of the changes of basis diagonalizes the sample map up to permutations. The sample valuations add. The minimum valuation in a product column of the output map is also the sum, since one can choose a minimizing row independently in each factor. Hence

$$
N_B(h)=\max\left(\{0\}\cup
\left\{ h+\sum_j (a_{ji_j}-b_{ji_j}):
\sum_j b_{ji_j}<h\right\}\right).
$$

Discard any column with $b_{ji}\ge h$ before forming differences. To compute the threshold without constructing the full array, retain for each total $t<h$ the maximum sum of $a-b$ at total output valuation $t$. Start at value zero for total zero, with other totals absent. For each factor update all attainable totals by one column from that factor, discarding sums at least $h$. This takes $O(h\sum_j n_j)$ comparisons and additions for $n_j$ input columns after the individual Smith calculations. This complexity concerns the threshold only. The samples themselves may be exponentially numerous.

The tensor promise matters. Scaling a selected coefficient by $p^e$ in each of two modes scales a doubly selected entry by $p^{2e}$. If the actual promise gives a single factor $p^e$ on a whole rectangle, use the corresponding diagonal matrix in the first theorem.

## A grid where adding the separate losses overestimates the answer

Let $s\ge2$ and use polynomials of individual degree at most one in $r$ variables. Sample on $\{0,p^s\}^r$ and ask for the value at $(p,\ldots,p)$ modulo $p^h$. In each coordinate subtract the first sample row from the second. The two diagonal valuations are $0,s$ and the output valuations are $0,1$. The exact precision is

$$
N=h+(s-1)\min(r,h-1).
$$

For $h=2$ this is $s+1$ at **every** positive dimension. The sum of the separate losses would grow linearly with dimension. Directly, a monomial supported on $j$ variables vanishes at the output to order $j$, so high-order interactions disappear before their sample denominators have to be paid.

## Nonuniform precision and a checkable certificate

Suppose sample coordinate $i$ is available modulo $p^{N_i}$. Put $M=\max_i N_i$ (zero on an empty list). Multiply row $i$ of $A$ and its sample by $p^{M-N_i}$ and apply the single-matrix theorem at precision $M$. The multiplication is an injection from residues at precision $N_i$ into those at precision $M$, with known image.

Equivalently put $H=\max(h,M)$, work modulo $p^H$, and scale each sample row by $p^{H-N_i}$. Recovery is possible exactly when every row of $p^{H-h}B$ is in the span of the scaled sample rows. To prove this, reduce the scaled matrix to Smith form over $\mathcal O/(p^H)$. The annihilator of the kernel in each diagonal coordinate $p^a$ is the ideal $(p^a)$, including the zero case $a=H$. Reversing column operations gives the row criterion. The combination coefficients form a reconstruction certificate. This is the one-slot kernel test applied after matching the precisions.

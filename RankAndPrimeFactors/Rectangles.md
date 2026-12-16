# Combining large rank gaps with integral obstructions

Work over the integers for tensor decompositions and over the rationals for subspace dimensions. The space $W(T)$ of a three-tensor is the rational span of its third slices, viewed as matrices in $A\otimes B$. Write $r(T)=\dim W(T)$ and $R(T)=R_{\mathbb Z}(T)$. Direct sums separate all three coordinates.

## The result

Consider two finite lists of integer three-tensors $P_i$ and $U_j$. For each $P_i$ suppose there is a nonzero rational subspace $S_i\subseteq A_i$ of dimension $a_i$ and a positive integer $b_i$ such that

$$
\dim\{f M:M\in W(P_i)\}\ge b_i
\quad\text{whenever } f\in A_i^*,\ f|_{S_i}\ne0. \tag{1}
$$

Here $f$ is a row and the displayed set is a vector space of rows. No assumption is made on the $U_j$.

**Theorem.** With $r_j=r(U_j)$ and $\epsilon_j=[R(U_j)>r_j]$,

$$
R\left(\bigoplus_i P_i\oplus\bigoplus_j U_j\right)
\ \ge\ \sum_i(a_i+b_i-1)+\sum_j(r_j+\epsilon_j). \tag{2}
$$

Consequently rank is exactly additive for any such list in which $R(P_i)=a_i+b_i-1$ and $R(U_j)\le r_j+1$. For the $U_j$ there is no need for the excess to be visible over a field. The gaps of the $P_i$ can be arbitrarily large, even relative to the largest of the three flattening ranks, as the examples below show.

## A covering bound

For a rational matrix space $W$ define $\tau(W)$ to be the minimum of

$$
\sum_l(p_l+q_l-1)
\quad\text{over covers}\quad
W\subseteq\sum_l X_l\otimes Y_l,\qquad
p_l=\dim X_l>0,\quad q_l=\dim Y_l>0.
$$

Use the empty cover for zero. Each rectangle permits all matrices with the given column and row supports. In particular a list of rank-one generators costs one per member.

We first show
$$
\tau\left(\bigoplus_i W(P_i)\right)\ge\sum_i(a_i+b_i-1). \tag{3}
$$

Take any cover. Choose a maximal set of indices $D$ such that $L=\sum_{l\in D}X_l$ contains none of the full subspaces $S_i$, embedded in the direct sum. We can choose a rational functional $f$ killing $L$ and nonzero on each $S_i$ by avoiding finitely many proper subspaces of the annihilator of $L$. Apply it to the cover. By (1) the image has dimension at least $\sum_i b_i$, since the summands can be varied independently. Thus
$$
\sum_{l\notin D}q_l\ge\sum_i b_i.
$$

In the quotient by $L$, every remaining $\bar X_l$ contains some entire $\bar S_i\ne0$, by maximality. Assign it to one such $i$. In any group assigned to the same $i$, each space after the first adds at most $p_l-1$ dimensions, since they share $\bar S_i$. Moreover the original sum of all $X_l$ contains every $S_i$. Otherwise a functional killing the sum but not that $S_i$ would contradict (1). Therefore, writing $n$ for the number of $P_i$,
$$
\sum_i a_i\le\dim \sum_l X_l
\le\sum_{l\in D}p_l+n+\sum_{l\notin D}(p_l-1).
$$
Adding the preceding bounds proves (3), since each $q_l\ge1$.

## Separating the integral terms

In fact for **any** integer tensor $P$ we have

$$
R\left(P\oplus\bigoplus_j U_j\right)
\ge \tau(W(P))+\sum_j(r_j+\epsilon_j). \tag{4}
$$

Take a decomposition of length $m$. Ignore zero terms and zero blocks, and regard each term as a rank-one matrix times a third vector. Keep the full first and second coordinates of $P$. Compress each $U_j$ to one row and one column by contracting with two vectors of independent variables, all variables separate. Use the rational function field $K$ in these variables. Each nonzero rational product stays nonzero and rank one. Compression is injective on rational matrices by comparing coefficients of the distinct monomials within each block. We do not claim injectivity on matrices over $K$.

The $K$-span of the compressed list contains every diagonal unit $E_j$ at a compressed position. Indeed each $U_j$ has a nonzero slice giving a nonzero multiple of that unit. Adjoin the units to the list and split into connected components whose spans form a direct sum, as in the [component lemma](Components.md). The original compressed terms within each component already span it, by projecting the span equality onto the component. We use the rank-one span bound proved in that lemma. A connected component with joint column and row dimensions $u,v$ has span dimension at least $u+v-1$.

Separate out every component with **both** supports projecting to zero on $P$. Let $J_0$ be the indices of the units in these components and $J_1$ the other indices. Write $m_0,m_1$ for the counts of original terms in the two parts.

For any original slice of a $U_j$ with $j\in J_0$, its compressed image is entirely in the separated part. Thus the partial sum of that part with the original integral slice coefficients already equals the compressed slice. Injectivity on rational matrices gives the same equality before compression. Restricting all three coordinates gives an integral decomposition for the sublist indexed by $J_0$. The [one-term bound](Exact.md) gives
$$
m_0\ge\sum_{j\in J_0}(r_j+\epsilon_j).
$$

Let $d_1$ be the dimension over $K$ of the remaining span. We need the count
$$
m_1-d_1\ge\sum_{j\in J_1}(r_j-1). \tag{5}
$$
For each $j\in J_1$ take $r_j$ independent original slices and keep their coefficient vectors on the remaining terms only. These vectors are independent over $\mathbb Q$. In fact a rational relation would give a combined slice represented entirely by the separated terms. Its compression belongs to the span of the remaining units as well, so is zero by directness. Rational injectivity and independence of the original slices force a trivial relation. The coefficient vectors stay independent over $K$ by a nonzero minor. Their images under compressed synthesis on the remaining terms are multiples of the corresponding units, by the same component projection. Rank-nullity proves (5).

Now consider one remaining component with $t$ units. Project its first and second factors onto $P$ and let the resulting collective dimensions be $p,q$. These projected factors have rational coordinates, so rational and $K$ dimensions agree. The two original dimensions are at least $p+t,q+t$ because of the units. The component therefore costs at least $2t+p+q-1$ dimensions. Here $p+q\ge1$. If both are positive the projected products lie in a rational rectangle of cost $p+q-1$. Otherwise their projections to the matrix block of $P$ are zero.

Together these rectangles cover $W(P)$, since the separated terms vanish on that block and the original integral combinations represent all its slices. Summing over components gives
$$
d_1\ge 2|J_1|+\tau(W(P)).
$$
Combine this with (5) and the bound on $m_0$ to prove (4). Taking $P=\bigoplus_i P_i$ and using (3) proves (2).

## Examples with unbounded gaps

Let $2\le s\le d$ and $N=d+s-2$. Form the tensor for multiplication of an arbitrary polynomial of degree below $d$ by one of degree below $s$, reduced modulo $t^d-2$ and multiplied by $N!$. Put the first input, output and second input in modes one, two and three.

The polynomial is irreducible over $\mathbb Q$ by Eisenstein at two. For any nonzero first input, multiplication in the field is injective on the second input space. Thus (1) holds with $a=d,b=s$. The three flattening ranks are $d,d,s$, by injectivity in either input and surjectivity over $\mathbb Q$ when the second input is one.

Evaluation at $0,1,\ldots,N$ followed by Lagrange interpolation gives $N+1$ integral terms. Indeed the denominator at $j$ is $(-1)^{N-j}j!(N-j)!$, dividing $N!$, and reduction by the monic polynomial preserves integrality. This proves equality with $d+s-1$. The gap above the third flattening is $d-1$, and above the largest flattening it is $s-1$. The scaling is part of this example. We make no assertion that the same interpolation works integrally without it.

For example, a block with $d=s=3$ has rank five and gap two. It can be combined with any number of the arithmetic search tensors and any number of other multiplication blocks from this family. Their integral ranks add exactly. This gives no general additivity claim for arbitrary large gaps.

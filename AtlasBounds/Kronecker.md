# Exactly when rectangular Kronecker stability begins

Write $g(\lambda,\mu,\nu)$ for the Kronecker coefficient. All partitions use zero padding. At a positive height $r$, extend the first $r$ rows of $\mu,\nu$ by $t$ boxes each, and the first row of $\lambda$ by $rt$ boxes. We determine **the exact time of simultaneous stabilization over all short tails** of $\lambda$. A single step at the end of the process can already express every Kronecker coefficient, even if the change comes from just one shared column of a skew diagram.

We give two counting rules. One counts unpaired roots in a coupled tiling of two sets of tables. It works for all triples but can require global search. The other gives polynomially verifiable witnesses when the two diagrams admit enough common cuts. The latter uses a directed graph of row blocks with one scalar direction removed from one loop. We do not establish unrestricted membership in $\#\mathrm P$.

For background see [Campbell](https://arxiv.org/abs/2604.23286) on the positive rule problem and [Pak](https://www.math.ucla.edu/~pak/papers/Polemic4.pdf) on the computational distinction. Rectangular stability is due to [Pak and Panova](https://arxiv.org/abs/1406.2988) and [Vallejo](https://arxiv.org/abs/1408.6219). The usual first-row stability of an entire product is studied by [Briand, Orellana and Rosas](https://dmtcs.episciences.org/articles/2872). The endomorphism calculation below is related to [Manivel's rectangular formula](https://doi.org/10.1090/S0002-9939-09-10086-2).

## 1. The simultaneous threshold

Fix $\mu,\nu$ of size $n>0$. Put
$$
 \omega_i=\min(\mu_i,\nu_i),\quad M_i=\max(\mu_i,\nu_i),\quad
 b=n-|\omega|,\quad d_r=\omega_r-M_{r+1}.
$$
Write $\mu(t)=\mu+(t^r)$ and $\nu(t)=\nu+(t^r)$. For each tail $\alpha$ of size $j$ with $\alpha_1\le n-j$, set
$$
 F_\alpha(t)=g((n+rt-j,\alpha),\mu(t),\nu(t)).
$$
Allow the empty tail.

**Theorem 1.** Fix $0\le k\le n/2$. The least nonnegative integer $T$ after which all $F_\alpha$, $|\alpha|\le k$, are constant, including at $T$, is
$$
 T=\begin{cases}
 0 & k<b,\\
 \max(0,k-b-d_r)& k\ge b .
 \end{cases}
$$
At every step $0\le t<T$ the smallest tail size at which a change occurs is
$$
 j_*= b+\max(0,d_r+t+1).
$$
The upper bound on $T$ continues to hold for any $k<n$ on the valid tails. The relevant width for a particular tail of size $k$ is thus $k-b$, potentially much less than the sufficient width $k$ in [Pak and Panova, Theorem 4.1](https://arxiv.org/pdf/1406.2988#page=7).

### Proof

Use the Frobenius characteristic, writing $*$ for the internal product and $s_{\beta/\tau}$ for a skew Schur function. Standard identities below use Macdonald, *Symmetric Functions and Hall Polynomials*, second edition, Chapter I. At time zero define
$$
 W_j=\sum_{\tau\subseteq\omega,\ |\tau|=n-j}
 s_{\mu/\tau}*s_{\nu/\tau}.
$$
At time $t$ make the same definition with the extended pair and size. This is the characteristic on the final $j$ letters of the fixed vectors on the first $n-j$ letters in $[\mu]\otimes[\nu]$. Restriction and self-duality give the common inner diagram $\tau$. Expanding Jacobi–Trudi on the first row and applying Frobenius reciprocity gives
$$
 F_\alpha(0)=
 \left\langle s_\alpha,\sum_{i=0}^j(-1)^i e_i W_{j-i}\right\rangle . \tag{1}
$$
Indeed the expansion uses $h_{n-j+i}s_{\alpha/(1^i)}$, with sign $(-1)^i$. Pairing against the corresponding invariants and moving the vertical strip to the other argument gives (1). This holds at every time. In particular at the first index where $W_j$ changes, its entire change in Schur coefficients is the change in $F_\alpha$ whenever $n\ge2j$.

A step preserves $b$ and increases $d_r$ by one. Work at the current time, suppressing $t$. If $j<b$ the sum is empty. Otherwise its terms remove $j-b$ cells from $\omega$ to form $\tau$. Whenever $j-b\le d_r$, we have $\tau_r\ge M_{r+1}$. The two skew diagrams each split into independent upper and lower pieces because no column crosses the cut. Extending the top $r$ rows of $\tau$ by one gives a bijection to the new terms. The inverse works since the new inner row at $r$ ends at or beyond $M_{r+1}+1$. The separated skew functions are unchanged. This proves the upper bound and the absence of earlier changes.

For strictness, consider $j=j_*$. Map all old inner diagrams into the new ones by the same extension. The dimension of each skew character counts standard skew tableaux. Sliding the upper part right by one preserves every old standard filling. Indeed, whenever upper column $a$ slides above lower column $a+1$ across the cut, lower column $a$ was also present, since the lower inner row was no longer than the upper one. The old vertical comparison followed by a row comparison gives the new comparison. Thus no paired summand loses dimension.

If $d_r<0$, use $\tau=\omega$. In the diagram with outer row $r+1$ of length $M_{r+1}$, the boundary rows share a column. If $d_r\ge0$, set $D=d_r+1$ and remove $D$ boxes solely from row $r$ of $\omega$. The resulting row ends at $M_{r+1}-1$. If this is below $\omega_{r+1}$, this candidate first becomes a partition upon the step, giving a new nonzero summand. This includes the case of an old end at $-1$. Otherwise it is an old partition and there is again a shared column, now exactly one, in one of the diagrams.

For such a shared column the old vertical pair becomes incomparable after the slide. The upper cell is further right and the lower cell further down. The new row and column order has a linear extension reversing this pair, so dimension increases strictly. The dimension of an internal product is the product of dimensions. Therefore $W_{j_*}$ changes. Equation (1) now proves the assertion. In particular, for $k\ge b$ the test $t<T$ is exactly $j_*\le k$.

## 2. A universal last jump

**Theorem 2.** Fix any integer $D\ge1$. Given any triple of partitions of the same positive size, one can construct $\mu,\nu,r,k,\alpha$ with $n\ge2k$, $|\alpha|=k$, $d_r=D-1$ and $k-b=D$ such that
$$
 F_\alpha(1)-F_\alpha(0)
$$
equals the given Kronecker coefficient. The construction has polynomial size in the unary inputs and $D$. All tails of smaller size are already stable, and the whole family is stable from time one. The specified difference may of course be zero.

### Construction and proof

First replace the input by a triple $A,B,\alpha$ of size $k$ with the same coefficient, satisfying
$$
 A_1-A_2\ge D,\quad B_1-B_2\ge D,\quad A_1>D .
$$
For explicitness, if the originals are $P,Q,R$ of size $m$, take $c=m+D+1$ and $l=m+1$. Use [Ikenmeyer and Panova, Lemma 2](https://doi.org/10.1017/fmp.2024.23) with both length bounds $l$ to obtain
$$
 A=((l+1)c,c+P_1,\ldots,c+P_l),\quad
 B=((l+1)c,c+Q_1,\ldots,c+Q_l),\quad
 \alpha=(c^{2l+1},R).
$$
All parts of $R$ follow the displayed rectangle.

Set $r=\ell(B)$, $s=\ell(A)$, $L=2k$, $T=L+A_1-D-1$. Form a common inner diagram $\tau$ with upper entries
$$
 \tau_i=T+B_1-B_{r+1-i}\quad(1\le i\le r)
$$
and $s$ further entries equal to $L$. In particular $\tau_r=T$. The two outer shapes are
$$
\begin{aligned}
 \mu&=(\tau_1,\ldots,\tau_{r-1},T+D,\ L+A_1-D,L+A_2,\ldots,L+A_s),\\
 \nu&=((T+B_1)^r,\ L^s).
\end{aligned}
$$
The gap assumptions make these partitions. Both have size $n=|\tau|+k$. Their intersection is $\tau$ enlarged by $D$ in row $r$, and $M_{r+1}=T+1$. This gives all claimed parameters.

In $W_k$ every inner diagram except $\tau$ ends in row $r$ at or beyond $M_{r+1}$, and extends without change of either skew character. There are no new terms, since the new minimum possible end in that row is $T+1$, which still gives a partition upon undoing the extension. The $\nu$ skew diagram at $\tau$ is $B$ rotated by half a turn, with character $s_B$ by skew Schur rotation symmetry. It is unchanged by the step up to translation.

In $\mu/\tau$ there is one upper row of length $D$ starting at column $T+1$. The lower piece is a translate of $(A_1-D,A_2,\ldots,A_s)$ ending in its first row at column $T+1$. After the step their fillings become independent. The newly allowed semistandard fillings have last entry of the first lower row at most the first entry of the upper row. Concatenating those rows in that order gives exactly the semistandard tableaux of $A$, preserving content. There are no further comparisons since $A_2\le A_1-D$. The change in $W_k$ is therefore precisely $s_A*s_B$. Equation (1) proves Theorem 2.

## 3. Counting the jump without subtraction

Here is a finite positive rule for the difference in Theorem 2. It also applies to any ordinary rectangular step. It does not require knowing either multiplicity.

Use three alphabets long enough for both sets of partitions, and for the second and third alphabets at least $r$. Make two universes consisting of **all** multisets of triples of letters, of sizes $n$ and $n+r$ respectively. Margins are letter counts on each axis. Each universe is to be tiled separately under the following rules.

* A root is a multiset with all three margins weakly decreasing. These margins are its shapes.
* Its tile has one place for every triple of semistandard tableaux of these shapes on the respective alphabets. At each place take a fresh copy of the root. On each axis replace all occurrences of letter $i$ by the multiset of letters in row $i$ of the respective tableau in any order. Keep one output per place. The outputs over all tiles must cover the universe exactly once.
* Couple the two tilings by requiring that each small root plus the multiset $H$ of triples $(1,i,i)$ for $1\le i\le r$ is a large root.

Choose any such pair, for instance the first in lexicographic order of the lists of roots and assigned outputs using cell counts and row readings. **Count the large roots of the requested new shapes that are not images of small roots.** The construction in Section 2 makes this a rule for every input. Membership can depend on the whole pair of tilings.

### Why coupled tilings exist

Over the complex numbers use the polynomial ring on variables indexed by triples, under the natural action of the three general linear groups. Multisets index monomials. Schur–Weyl duality gives multiplicity $g$ for the corresponding three Schur factors in each homogeneous piece by taking simultaneous symmetric-group invariants. In any tiling, comparing the counts at each weight with the Schur character gives the same root multiplicities. Indeed the tableau content matrix on partition weights is unitriangular in dominance order, as entries in row $i$ are at least $i$, with equality throughout at the highest content.

Order the variables lexicographically by their triples with the earliest most significant. As roots take all leading monomials of highest weight vectors of each weight in lexicographic monomial order. Row reduction gives as many as the multiplicity. These monomials project to a basis of the highest space of that type. Indeed in the inner product induced from the tensor power the monomials are orthogonal, distinct isotypic spaces are orthogonal by unitary invariance, and restriction of coefficients to the leading positions is an isomorphism on the highest space. The determinant of $(x_{1ij})_{1\le i,j\le r}$ is highest, with leading monomial $H$. Multiplication preserves highest vectors and leading monomials multiply, proving the required inclusion.

To fill the places, for a tableau $P$ use the coefficient operator extracting the monomial $\prod Z_{ji}^{m_{ij}}$ in the action of a variable matrix $Z$, with $m_{ij}$ the number of letters $j$ in row $i$. Applied to a root, the three operators together have support among the prescribed relabelings. On a highest vector of one Schur factor the operators give a weight basis. To see this realize the highest vector as a tensor of wedges of the first $h$ basis vectors, one per column of height $h$. At the coordinate specified by the columns of $P$, the resulting polynomial is a product of minors of $Z$ with their first $h$ columns and with rows specified by the tableau. Ordering variables by column then row, its leading term is the product of diagonal entries of those minors, the monomial just specified. These monomials distinguish tableaux by their sorted rows. This gives a triangular independence test and the Schur character gives spanning.

At any output weight the resulting vectors over all places form a basis by block triangularity. Each root projects only to types dominating its own shapes, the operators preserve type, and the diagonal blocks give bases by the preceding two paragraphs. Hall's theorem thus assigns distinct supported monomials to all places of the weight. Doing this at every weight gives both tilings. The step map on roots is injective, so the unpaired count is exactly the desired jump.

### More than one height

Write $R_r=((r),(1^r),(1^r))$ and let $w$ denote a triple of partitions of the same size. For **distinct** heights $r,s$ one has
$
 g(w+R_r+R_s)+g(w)\ \ge\ g(w+R_r)+g(w+R_s).
$
Indeed write $V_u$ for the space of highest vectors of weight $u$ and $D_r,D_s$ for the corresponding principal determinants above. Inside $V_{w+R_r+R_s}$ the subspaces $D_r V_{w+R_s}$ and $D_s V_{w+R_r}$ intersect in $D_rD_s V_w$. The determinants are relatively prime because generic square determinants are irreducible and their degrees differ. Equivalently each singular matrix locus is irreducible by factoring through a space of dimension one less, and the determinant is multilinear. A polynomial divisible by both is divisible by the product. Dividing a highest vector by the product preserves upper unitriangular invariance by cancellation and subtracts the two weights. The dimension formula for a sum of subspaces proves the claim.

Thus a jump cannot decrease on first adding rectangles at any different heights. For a finite list of distinct heights with nonnegative step counts, the entire short-tail family of Theorem 1 has stabilized against all further steps in that list **exactly when** each count has reached its individual threshold. Indeed $b$ is invariant under every step, and each $d_r$ increases only under a step at its own height. Apply Theorem 1 at the current pair, whose size can only have increased.

## 4. A polynomial witness rule with common cuts

For a separate, efficient class take $\lambda=(n-k,\alpha)$ with $|\alpha|=k$, now allowing any valid tail. The answer is zero if $k<b$. Otherwise put $\delta=k-b$ and $p=\max(\ell(\mu),\ell(\nu))$. Make cuts after **every** row $i\le p$ with $d_i\ge\delta$. This includes the possibility of cutting after the final row. Assume at least one cut. Let $B$ consist of the rows through the **first** cut, of height $h$. Call the remaining nonempty blocks between successive cuts, including any final remainder, the ordinary blocks.

**Theorem 3.** The following counting rule is valid with arbitrary block heights. For each fixed positive integer $C$, on the family where all heights are at most $C$ it gives polynomial-size witnesses with deterministic polynomial-time verification, in unary size. No bound on the number of blocks or on $\delta$ is needed.

Write $\mu_I,\nu_I,\omega_I$ for the corresponding lists of rows. For each ordinary block $I$ choose a partition $\sigma_I\subseteq\omega_I$ and two Littlewood–Richardson tableaux counted by
$$
 c^{\mu_I}_{\sigma_I,\rho_I},\qquad
 c^{\nu_I}_{\sigma_I,\eta_I}.
$$
This includes choosing their contents $\rho_I,\eta_I$. Introduce a vector space $E$ of dimension $h$ and two spaces $U_I,V_I$ of dimension the height of each ordinary block. Work with the product of the general linear groups of these spaces. Use the module
$$
 Z=\left((E\oplus\bigoplus_I U_I)\otimes
          (E^*\oplus\bigoplus_I V_I)\right)/\mathbb C\,{\rm Id}_E .
$$
For these choices take the multiplicity of
$$
 S_{\mu_B}E\ \otimes\bigotimes_I
       (S_{\rho_I}U_I\otimes S_{\eta_I}V_I)
 \quad\text{in}\quad
 S_{\nu_B}E\otimes S_\alpha Z. \tag{2}
$$
Sum over the choices. Below we expand (2) into local choices with nonnegative multiplicities.

### Proof of the formula

In each $W_j$, $j\le k$, the inner diagram deletes at most $\delta$ boxes from $\omega$. At every cut the remaining inner row ends at or beyond both next outer rows. Thus the skew pieces have no column comparisons across blocks. Conversely arbitrary blockwise inner diagrams with the stated total size concatenate automatically. Their skew Schur functions multiply across blocks.

For ordinary blocks expand those products by the chosen Littlewood–Richardson tableaux. In the first block temporarily allow the common inner weight $\xi$ to be any weakly decreasing integer list, including negative entries. Before the scalar quotient in $Z$, consider (2) with $\alpha$ replaced by a partition $\gamma$ of $j$. Write $X=E\oplus\bigoplus U_I$ and $Y=E^*\oplus\bigoplus V_I$. By Schur–Weyl duality the multiplicity in question is the coefficient of $s_\gamma$ in the character of the following symmetric-group module on $j$ positions. Take the indicated target multiplicity in
$$
 S_{\nu_B}E\otimes X^{\otimes j}\otimes Y^{\otimes j},
$$
with simultaneous permutation of the positions.

Indeed, on the $X$ side the ordinary targets select the Specht factors $[\rho_I]$ and leave $a=j-\sum_I|\rho_I|$ copies of $E$. Their positions are chosen by induction from the corresponding Young subgroup. On the $Y$ side use $[\eta_I]$ and $a'=j-\sum_I|\eta_I|$ copies of $E^*$ independently. A negative remaining size contributes zero. In the $E$ factor use the natural identification
$$
 {\rm Hom}_{GL(E)}(S_{\mu_B}E,
 S_{\nu_B}E\otimes E^{\otimes a}\otimes (E^*)^{\otimes a'})
 \simeq
 {\rm Hom}_{GL(E)}(S_{\mu_B}E\otimes(E^*)^{\otimes a},
 S_{\nu_B}E\otimes(E^*)^{\otimes a'}).
$$
Decomposing both sides of this last Hom into common constituents of type $\xi$ gives the pair of skew Specht factors for $\mu_B/\xi$ and $\nu_B/\xi$. More explicitly, twist all three weights by the same sufficiently large determinant power and apply tensor adjunction and the Littlewood–Richardson rule. The first multiplicity space is dualized in Hom, which preserves the symmetric-group character. Necessary conditions are $\xi\le\omega_B$ componentwise and
$$
 |\omega_B|-|\xi|+\sum_I (|\omega_I|-|\sigma_I|)=j-b.
$$
Consequently $\xi_h\ge\omega_h-\delta\ge M_{h+1}\ge0$. The temporary extension introduced no extra term. The remaining constituents are precisely the common inner diagrams from $W_j$. Independent induction on the two sides followed by simultaneous permutation gives exactly the internal product defining $W_j$.

Finally $X\otimes Y$ splits into $Z$ and a trivial line by the trace. On the symmetric-group side, choosing the positions in the trivial line convolves the sequence of characters for $Z$ with $h_0,h_1,\ldots$. Its inverse is the sequence $(-1)^i e_i$. This is exactly (1). The sums over ordinary choices may be taken over the same list in every degree, with impossible sizes contributing zero. This proves (2).

### The positive choices and their cost

View the direct summands of $Z$ as directed edges from a left block to a right block, in a fixed order. Each edge carries the corresponding tensor product. The edge from $B$ to itself carries the trace-zero endomorphisms of $E$. Omit it if $h=1$.

1. Distribute the shape $\alpha$ among the edges by iterated Littlewood–Richardson tableaux, choosing the edge shapes $\theta_e$ and all intermediate shapes. This is the direct-sum rule for $S_\alpha$.
2. For each edge module $F$ choose a dominant weight of its incident groups in $S_{\theta_e}F$ and a copy index from one through its local multiplicity. At a loop there is just one group. A zero multiplicity admits no choice.
3. At each vertex combine its weights, including $\nu_B$ at $E$, by iterated Littlewood–Richardson tableaux to reach the targets in (2). For an integer weight with negative entries add a constant to all its entries to make it polynomial, and add the sum of all such constants to every entry of the target. This is a determinant twist. Use the least nonnegative constants and the fixed edge order.

These choices expand (2) exactly. When all block heights are bounded by $C$, step 2 uses only spaces of dimension at most $C^2$ on at most two groups of bounded rank. An explicit algorithm lists the weights of a weight basis of $F$. For the trace-zero loop use the off-diagonal matrix units and $h-1$ zero weights. Form the character of $S_{\theta_e}F$ by semistandard tableaux on these basis letters, adding their weights. There are at most $(k+1)^{C^4}$ tableaux by row multiplicities, with zero if the shape has too many rows. Extract the irreducible multiplicities at dominant weights in decreasing dominance order by comparing the tableau characters of irreducibles, using determinant twists as above. This is a triangular polynomial-time computation. All integers have polynomial bit length. This preprocessing is local and may use subtraction. The subsequent objects are counted once with no signed weights. Fixed-width encodings in the specified orders with zero padding avoid duplicate witnesses.

For example, take $\mu=\nu$ with $m$ pairs of equal rows, of lengths $mD,(m-1)D,\ldots,D$ for $D>0$, and take $k=D$ with arbitrary tail of that size. The cuts give exactly $m$ blocks of height two. The first block contributes a three-dimensional loop, and all other edges have dimension four. Both the number of blocks and the tail size can grow. The bound on block height is substantive. In the construction of Section 2 the very cut whose step realizes an arbitrary coefficient falls short by one.

## 5. Checks and scope

The accompanying program computes the short-tail changes by symmetric group characters and tests the precise first changing size. It separately constructs examples of the universal jump and compares the resulting changes with the input multiplicities. A further check uses the direct character of the trace quotient in (2) on small diagrams, without invoking the proof's alternating first-row expansion for that calculation. The optional finite-domain elimination check counts the newly permitted fillings at one shared column and verifies the result by the dimension formula for the corresponding Schur module.

The simultaneous threshold and the last-jump construction are statements about all inputs in their indicated ranges. The unrestricted tiling is a finite-set interpretation with global compatibility constraints. Only the bounded-height rule here is asserted to supply polynomial verification on its stated family. The stronger computational form of the general Kronecker problem remains unresolved.

[Back to overview](README.md)

# 7. The definite boundary via matrix pencils

Consider a map on **single** real tensors such that two outputs are in the same target orbit exactly when the inputs are in the same ordinary real orbit. Assume the target orbit space is Hausdorff and the quotient map continuous. This includes finite-dimensional real orthogonal actions for a positive definite form and complex unitary actions for a positive definite Hermitian form, since the acting groups are compact. Allow an arbitrary cover of the source by pieces on each of which the map is continuous in the relative topology.

**Theorem 7.1.** In format $n\times n\times2$ every such cover has at least

$$
1+\frac{n(n+1)}2
$$

pieces. The pieces need not be definable, invariant or closed. In particular there is no continuous single-object orbit reduction, even allowing arbitrary output dimension in each fixed format.

## 7.1 From chains to pieces

Suppose distinct orbits $O_1,\dots,O_m$ satisfy $O_i\subset\overline{O_{i+1}}$ in the Euclidean topology. After composing with the quotient, the map is constant on each, with all values distinct. Choose a point of $O_1$ and a piece containing it. Continuity on this piece gives an ambient neighborhood in which that piece meets none of the remaining orbits, by excluding finitely many other values. Choose a point of $O_2$ there and repeat inside the previous neighborhood. At each step all earlier pieces are excluded, proving the bound $m$.

## 7.2 A quadratic chain with all three mode changes allowed

View a pencil as two maps from a source to a target. Write $J_h$ for the pair with first map the identity and second the shift $e_i\mapsto e_{i-1}$, with $e_0=0$. Write $I_j$ for the pair from dimension $j$ to $j+1$ taking $e_i$ to $E_i,E_{i-1}$ for $1\le i\le j$, now with basis $E_0,\ldots,E_j$. Write $P_0$ for one source dimension with zero target. Thus $I_0$ supplies a zero row, $P_0$ a zero column, and $J_0$ is empty.

For each $h$ from $n$ down to $1$, start with $J_h$ plus $n-h$ zero row-column pairs. Hold these zero pairs fixed throughout the stage.

**First move.** In $\lfloor h/2\rfloor$ steps split off boxes one at a time to reach $J_a\oplus J_b$ with $a=\lceil h/2\rceil$, $b=\lfloor h/2\rfloor$. For a step $J_l\oplus J_m\to J_{l-1}\oplus J_{m+1}$ with $l\ge m+2$, start at the latter shift and add $t e_{l-1}$ to the image of the top vector $f_{m+1}$ of the second block. For $t\ne0$ that vector has chain length $l$, the nilpotency index is $l$ and the kernel dimension is two for $m>0$, one for $m=0$. Hence the nonzero fibers give the former pair. These orbits remain distinct even under slice mixing. The minimum rank of a nonzero linear combination changes at the first split, and the largest size of a Jordan block at the unique rank-drop direction distinguishes the remaining splits. Intrinsically, remove the common zero rows and columns, choose an invertible slice, and divide the singular combination by it. This gives a nonzero scalar times the shift multiplied by an invertible polynomial in that shift, preserving all ranks of powers. The zero shift has the same interpretation.

**Second move.** Scale the first source column of $J_a$ to zero. The other columns give $I_{a-1}$, so this produces $P_0\oplus I_{a-1}\oplus J_b$. The maximum rank drops by one.

**Third move.** Repeat

$$
I_j\oplus J_c\ \rightsquigarrow\ I_{j-1}\oplus J_{c+1}
$$

until $j=0$. To see this degeneration, take the subrepresentation of type $I_{j-1}$ on the first $j-1$ columns and rows $E_0,\ldots,E_{j-1}$, modified by a graph into $J_c$. In target coordinates replace $E_i$ by $E_i+F_{c-j+1+i}$, using zero for nonpositive indices. In source coordinates replace $e_i$ by $e_i+f_{c-j+1+i}$ for $1\le i<j$. Here $f_l,F_l$ are the source and target bases of $J_c$. The maps on the graph are the required two inclusions. In the quotient the remaining column $e_j$ has images $E_j,-F_c$, adjoining one more link to $J_c$ up to sign. For $c=0$ this gives $J_1$. Scale the subrepresentation simultaneously at both vertices to kill the off-diagonal block of the two maps. The limit is the indicated direct sum.

For strictness under arbitrary slice mixing, consider the left polynomial kernel of $xA+yB$ over $\mathbb R[x,y]$. Each fixed zero row contributes one degree-zero generator and $J_c$ contributes none. The $I_j$ block contributes a single generator of degree $j$, since its equations are $xz_i+yz_{i-1}=0$ and $x,y$ are coprime. Thus the dimensions of the homogeneous kernel spaces distinguish each step, also when $j$ reaches zero. They are preserved by all three mode changes.

At the end there is one more zero pair and $J_{h-1}$. The number of strict steps is $\lfloor h/2\rfloor+1+\lceil h/2\rceil-1=h$. Successive stages have decreasing maximum rank, with the end of each stage connected to the next by the same pencil. More explicitly, at shared maximum rank the intermediate $I_j$ with $j>0$ has fewer common zero rows than the next regular stage, and before the second move the regular blocks are distinguished by their shift partitions. Thus no orbit reappears except the shared endpoint. Summing the steps and reversing the order gives the chain required in §7.1.

## 7.3 The whole obstruction lies in one nullcone

In fact every pencil used here is in the nullcone of $\mathrm{SL}_n\times\mathrm{SL}_n\times\mathrm{SL}_2$. For an initial regular pair consisting of the identity and a direct sum of shifts, give the two slices weights $1,-1$. Within each shift chain give the target basis successive weights decreasing by two, centered to sum to zero, and the source the same weights, acting inversely on the right. Every identity entry has total weight one. Every shift entry gains two from the basis change, so also has total weight one. This gives a determinant-one contraction to zero. Any pencil with a zero column contracts by weights one on the remaining columns and $-(n-1)$ on the zero column in the column action. The case of a single zero column in dimension one is already the zero pencil.

The same contractions work after changes of basis by conjugating the one-parameter subgroups. Thus Theorem 7.1 still holds on the nullcone alone. All these ordinary orbits have identical values for every special-linear invariant. By the embedding and reflection of exact isomorphism in §1, the chain also persists among distinct symplectic orbits in doubled format, since each limiting family lifts by the same continuous block construction. Those orbits too lie in a single nullcone.

The theorem constrains reductions through continuous pieces. It leaves general decision reductions to definite groups open.

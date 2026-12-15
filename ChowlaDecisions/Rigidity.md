# Simultaneous rigidity under entry changes, slices and degeneration

The binary arrays in [the restriction theorem](Tensors.md) have a stronger property. An adversary may inspect the array, choose the field, overwrite entries by arbitrary scalars, change dimensions, apply arbitrary linear maps and then subtract slices. Even the border rank of what remains is forced to be large if the same maps extract a tensor of large slice rank from the original array.

## 1. A tradeoff at every scale

Use either binary distribution of the restriction theorem with fixed order $d\ge3$ and side $n$. There exist $C,c>0$ depending only on $d$ such that, except with probability at most $\exp(-c n^{1+1/(d-1)})$, the following holds simultaneously over all fields and all choices below. Let $A$ denote the tensor product of $d$ arbitrary linear maps, $E$ an input error supported on $h$ entries, and $B$ an output error of slice rank $b$. Put

$$
 s=\operatorname{sr}(AT)-b,\qquad
 L_n(h)= h\log_2(e n^d/h),\quad L_n(0)=0 .
$$

Then

$$
 s\ge C n^{1/(d-1)},\quad L_n(h)\le c s^d
 \quad\Longrightarrow\quad
 \underline R\big(A(T+E)-B\big)\ge c s^{d-1}.
$$

In particular there is a fixed $\gamma_d>0$ such that changing $\gamma_d n^d$ entries and subtracting $\gamma_d n$ slices together cannot lower the border rank of the original tensor below $\gamma_d n^{d-1}$. Integer budgets are rounded down. The same conclusion holds after invertible changes of basis, with the changed entries measured in the original basis. The identity maps and full slice rank give the assertion for the original tensor by choosing $\gamma_d$ sufficiently small, since $u\log(e/u)$ tends to zero. At this full scale the failure probability can be improved to $\exp(-c' n^d)$.

For the arithmetic versions the same bounds hold for exceptional ordinary densities, also on each fixed progression, under the primitive Dirichlet GRH hypothesis of [Vojdanovski](https://hexagonmath.org/2612.02033v2). This uses the fixed-size pattern argument of Theorem 2 in the restriction theorem. All probability estimates for genuinely independent bits are unconditional.

## 2. Proof

Quotient each output by the span of the vector factors of the removed slices in its mode. Write $A'$ for the resulting product map. The combined dimension loss is at most $b$, so $\operatorname{sr}(A'T)\ge s$ by lifting a slice decomposition and adding at most one slice for each discarded coordinate. The tensor $A'(T+E)$ has border rank no greater than that of $A(T+E)-B$. Reduce the maps of $A'$ to echelon form as in Section 3 of the restriction theorem. **Use the uncorrupted array to choose the box.** Since $d(t-1)<s$ for $t=\lceil s/d\rceil$, there are $m\ge t^d-2t^{d-1}$ independent bit positions in its pivot box.

Fix the pivots and a potential support $J$ for $E$, and expose all bits except those $m$. Retain an independent scalar variable $z_i$ for every $i\in J$, including any that overlap concealed bits. In the selected output box the changed tensor has the form

$$
 X+F(U)+\sum_{i\in J} z_i\,
 U_1[:,i_1]\otimes\cdots\otimes U_d[:,i_d].
$$

Here $X$ places the hidden bits in their pivot positions, $U_j[:,i_j]$ denotes column $i_j$ of the selected $t$ rows of map $j$, and $F$ is the contribution of all exposed entries. This formula holds even if the changes exactly cancel some hidden bits. The pivot columns in $X$ are already specialized to coordinate vectors.

If the changed output has border rank at most $r$, the concealed binary vector lies in the image closure obtained by taking a sum of $r$ simple tensors in the box, subtracting the displayed terms other than $X$, and projecting to the $m$ positions. This is an integer polynomial map of degree at most $d+1$ in

$$
 p=dt(n+r)+h
$$

variables, with coefficient absolute sums at most $r+n^d+h$. As in the restriction proof we may drop the remaining constraints on $U$. Use the simultaneous characteristic bound of Section 2 there with degree $d+1$. Taking $C$ large and $c$ small ensures $p/m$ sufficiently small for $r=\lfloor c s^{d-1}\rfloor$, since $h\le L_n(h)\le c s^d$ and $s\le dt$. The coefficient bound is polynomial in $m$. The conditional exceptional probability is at most $2^{-m/2}$ over the union of all fields.

There are at most $n^{dt}$ pivot choices and $\binom{n^d}{h}\le 2^{L_n(h)}$ possible supports, also valid at zero. The logarithm of the former is $o(t^d)$ uniformly, and the support exponent is at most $c d^d t^d$. Reducing $c$ leaves an exponentially small bound in $t^d$. Summing over $s\le n$ and $0\le h\le n^d$ proves the result. For the full-scale assertion restrict the sum to $s\ge n/2$, proving the stronger probability. No discretization of the scalars or the linear maps was used.

## 3. A consequence for prescribed targets

Suppose a target $Y$ has border rank at most $r$ and the altered restriction differs from $Y$ by $b$ slices. Whenever $b<\operatorname{sr}(AT)$ we obtain

$$
 \operatorname{sr}(AT)-b
 \le C_d\left(n^{1/(d-1)}+L_n(h)^{1/d}+r^{1/(d-1)}\right).
$$

Indeed either a premise fails or the border rank bound applies with $B=A(T+E)-Y$. The conclusion controls the slice rank extracted **before** corruption. This qualification matters. Writing an arbitrary sparse target into previously zero entries can itself create new slice rank.

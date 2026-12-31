# Border subrank can strictly exceed Hilbert–Mumford subrank

**Answer to [Biaggi, Chang, Draisma and Rupniewski, §7(3)](https://arxiv.org/pdf/2402.10674#page=13).** Over every algebraically closed field there is a tensor of format $2\times2\times2\times2\times2\times2\times4\times4$ with border subrank two and Hilbert–Mumford subrank one. The same separation is possible at every order at least eight. Section 5 gives a strict gap in order six at a larger target size.

More generally, let $r\ge2$, $k\ge1$, $m=kr$ and let

$$
N=\frac{m!}{(k!)^r}\ge 3r^2.
$$

For any $s\ge0$ there is a tensor with $m+s$ slots of dimension $r$ and two slots of dimension $2r$ with border subrank $r$ and Hilbert–Mumford subrank strictly less than $r$. One may take $k=3$ for every $r\ge2$. Indeed $N=20$ for $r=2$ and the ratio on increasing $r$ by one is $\binom{3r+3}{3}$, greater than $(r+1)^2/r^2$.

Write $\Delta_a$ for the sum of $a$ pure tensors with matching coordinate indices in every slot. Border subrank at least $a$ means that $\Delta_a$ lies in the Zariski closure of the linear restrictions to size $a$ in every slot. Hilbert–Mumford subrank at least $a$ means a single one-parameter subgroup in the product of the general linear groups can produce a diagonal of size at least $a$ in the limit, allowing fixed changes of bases. We treat tensors as multilinear forms. We allow the subgroup to act in the full spaces, including the two larger slots.

The construction uses two simultaneous changes of subspaces. On those moving subspaces a difference of two bilinear terms cancels identically. On fixed vectors the same cancellation, together with a second vanishing condition, eliminates the intended diagonal entry.

## 1. The tensor

Call a word in $[r]^m$ balanced if each letter occurs exactly $k$ times. There are $N$ such words. Fix $r$ words $P_i$ obtained by adding $i-1$ cyclically to every letter of the word consisting of $k$ consecutive copies of $1$, followed by $k$ copies of $2$, and so on. In each position the $P_i$ use all labels once.

Use vectors $(u,u')$ and $(v,v')$ in the two copies of $K^r\oplus K^r$. For the additional $s$ slots with vectors $z_1,\ldots,z_s\in K^r$, set $c_i=\prod_{h=1}^s(z_h)_i$, taking $c_i=1$ for $s=0$. Form the polynomial

$$
F(X)=\sum_{i=1}^r c_i\left((u'_i v_i-u_i v'_i)X^{2i-2}
                              +u'_i v'_i X^{2i-1}\right).
$$

Choose distinct field elements $\xi_J$ for the balanced words other than the $P_i$. Define $T_J$, the evaluation in the first $m$ slots at the standard basis vectors specified by $J$, by

$$
T_J=
\begin{cases}
0 & J\text{ unbalanced},\\
c_i u'_i v_i & J=P_i,\\
F(\xi_J) & \text{otherwise}.
\end{cases}
$$

One elementary implication will be crucial. For any fixed vectors in the last $2+s$ slots, if $F$ vanishes identically, *all* $T_J$ vanish. Indeed, for $c_i\ne0$ one has $u'_i v_i=u_i v'_i$ and $u'_i v'_i=0$, hence $u'_i v_i=0$.

## 2. Moving restrictions

In the two larger slots substitute $(u,tu)$ and $(v,tv)$. Multiply the output by $t^{-1}$, which can be absorbed in one of the linear maps. Each odd-power coefficient of $F$ before this rescaling is divisible by $t^2$ and each even-power coefficient vanishes. Thus the limit is supported just on the $P_i$ and at $P_i$ equals $c_i u_i v_i$. This is $\Delta_r$ after independent permutations of the first $m$ bases. The dimension of any one of the first slots bounds the border subrank by flattening rank, so equality holds.

## 3. What a one-parameter limit would require

Suppose the Hilbert–Mumford subrank were $r$. There would be ordered bases $b_{j,1},\ldots,b_{j,r}$ of the first $m$ input spaces, with integer weights $w_{j,1}\le\cdots\le w_{j,r}$, and $r$ choices $Y_i$ of the remaining input vectors, giving the following conditions. Put $b_J=(b_{1,J_1},\ldots,b_{m,J_m})$ and $w(J)=\sum_j w_{j,J_j}$. There are words $A_i$ using each label once per position across the $r$ words, with

$$
T(b_{A_i},Y_i)\ne0,\qquad
T(b_J,Y_i)=0\quad\text{if } J\ne A_i,\quad w(J)\le w(A_i).
\tag{1}
$$

Indeed the subgroup fixes its limit, since replacing $t$ by $at$ for fixed $a\ne0$ gives the same limit. In each slot the $r$ lines of linear forms in the diagonal decomposition of the limit are invariant individually. To see this, flatten in any two slots against the rest. The image on the two-slot side is spanned by $r$ matched products of independent forms. Its only rank-one lines are those products, by matrix rank in the two chosen bases. The subgroup preserves this finite set and fixes its members by connectedness, hence fixes the factor lines. Extend the eigenforms to eigenbases and use dual input bases, writing the exponents with the sign appropriate to substitution. Each tensor entry is scaled by $t$ to the sum of its weights. Negative-weight entries must be zero, and weight-zero entries are precisely the corresponding coefficients of the limit. Ordering the first $m$ bases by weight, the matching diagonal entries give $A_i,Y_i$. At fixed $Y_i$ there is just one surviving word, since the remaining slots distinguish the summands. This proves (1), including ties.

Now refine the weights *only for comparing words in (1)*. Add sufficiently small real perturbations, strictly increasing within ties in each slot, making all word weights distinct while preserving strict comparisons. This is possible by avoiding finitely many proper hyperplanes. Condition (1) survives, since only previously tied words can change their comparison and all other words tied with $A_i$ already vanished. We no longer require these comparison weights to be exponents of a subgroup.

For each of the first $m$ bases, replace each vector by a nonzero multiple plus a combination of earlier vectors so that the resulting vectors have distinct last nonzero coordinates in the original standard basis. This is column elimination, cancelling any previously used last coordinate in descending order. Write $\pi_j(a)$ for the last nonzero coordinate index of the resulting vector of index $a$. Each $\pi_j$ is a permutation. Condition (1) is preserved. In the expansion of a changed entry, every term except its nonzero scalar multiple of the original entry has strictly lower word weight.

## 4. The balanced words force a contradiction

Write $\pi(J)=(\pi_1(J_1),\ldots,\pi_m(J_m))$. Each term in the standard basis expansion of the new $b_J$ is indexed by a word coordinatewise at most $\pi(J)$. Every balanced word has letter sum

$$
L=k\sum_{a=1}^r a.
$$

By nonvanishing in (1), the letter sum of each $\pi(A_i)$ is at least $L$. Their total is $rL$, because they use each label once at each position. Thus equality holds for each. In particular $\pi(A_i)$ itself is balanced. More generally whenever $\pi(J)$ is balanced, the only supported word that can occur in the expansion is $\pi(J)$, and it occurs with nonzero coefficient. All other terms have lower letter sum.

Choose $i$ maximizing $w(A_i)$. The $N$ words $J$ with $\pi(J)$ balanced split into classes of size $r$ by adding a common cyclic shift to the letters of $\pi(J)$ and pulling back by $\pi^{-1}$. In every class the mean weight equals

$$
\frac1r\sum_{j=1}^m\sum_{a=1}^r w_{j,a}
=\frac1r\sum_{h=1}^r w(A_h)\le w(A_i).
$$

Since the weights of the $A_i$ are distinct, the mean is strictly less than $w(A_i)$. Hence at least $N/r$ such words have weight strictly below $w(A_i)$. Discard the at most $r$ words mapping to some $P_h$.

At least $N/r-r\ge2r$ distinct ordinary balanced words remain whose standard coefficients vanish at $Y_i$, by (1) and the expansion above. The polynomial $F$ evaluated at $Y_i$ has degree at most $2r-1$ and has all their distinct $\xi_J$ as roots. It is zero. Section 1 now gives $T(b_{A_i},Y_i)=0$, a contradiction.

Finally any nonzero tensor has Hilbert–Mumford subrank at least one by retaining a single nonzero entry and giving every other basis direction positive weight. This proves the stated values for $r=2$. The argument gives a strict separation for arbitrary $r$ under the numerical hypothesis. It does not address whether a separation is possible in order three.

## 5. A six-slot example

Take $r=8$ and four initial slots with labels $0,\ldots,7$. A matching consists of $r$ words using all labels in each position. We construct disjoint matchings of letter sum $14$. The two final slots have dimension $2r$.

For $c=0,\ldots,r-1$ put $f_c(a)=(c-a)\bmod r$, with labels as representatives. Let $h_c$ be the minimum length of the nonempty intervals among $[0,c]$ and $[c+1,r-1]$. For $0\le j<h_c$ rotate within each interval by $j$ steps, writing $\rho$ for this permutation. Take the matching

$$
(a,f_c(a),r-1-\rho(a),r-1-f_c(\rho(a)))\qquad(0\le a<r).
$$

Each coordinate is a permutation, and $a+f_c(a)$ is constant within each interval. Thus the letter sum is $14$. The first three coordinates recover $c,j$, so the $1+2+3+4+3+2+1+8=24$ matchings are disjoint.

Use one matching for the $P_i$ and the others for interpolation in §1, zero elsewhere, with $s=0$. The moving restrictions give $\Delta_r$ as before. After (1) and column elimination each pivot word $\pi(A_i)$ has letter sum at least $14$ and their mean is $14$. Thus equality holds throughout, and the expansion at any pulled-back supported word again has only its leading supported term. For the maximal $w(A_i)$ each interpolation matching has a strictly cheaper pulled-back word, since the matching mean is the mean of the distinct $w(A_h)$. These give at least $2r$ roots of $F$ at $Y_i$, the same contradiction as above. Thus border subrank is eight and Hilbert–Mumford subrank at most seven. Additional slots as in §1 preserve the separation.

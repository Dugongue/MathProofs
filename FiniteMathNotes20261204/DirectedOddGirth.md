# Directed odd girth of generalized pancake graphs

Consider the directed generalized pancake graph $P(m,n)$ with $m\ge2$ colors and $n\ge1$ distinct labels. A move $r_j$ reverses the first $j$ pancakes and increments the color of each of them by $1$ modulo $m$. The directed odd girth is the length of the shortest odd directed simple cycle, or infinity if there is none.

| Parameters | Directed odd girth |
| --- | ---: |
| Odd $m$, any $n\ge1$ | $m$ |
| Even $m$, $n=1,2$ | $\infty$ |
| $m=2$, $n\ge3$ | $9$ |
| $m=4$, $n\ge3$ | $11$ |
| Even $m\ge6$, $n\ge3$ | $m+3$ |

## Short closed walks

Every nonempty directed closed walk has length at least $m$, because any moved label must receive at least $m$ positive increments. The word $r_1^m$ is a simple directed $m$-cycle, proving the odd-modulus case. For even $m$, reducing the colors modulo $2$ sends each directed move to a burnt pancake flip. The burnt graph has girth $8$ for $n\ge2$, and every odd closed walk contains a simple odd cycle of at most its length. Thus no odd directed cycle has length below $9$. For $n=1,2$ the sum modulo $2$ of all colors and the parity of the label permutation changes at every move. The length-one move changes the color sum parity, and a length-two move changes the permutation parity. This gives a bipartition for even $m$. [Compeau, Theorem 10](https://doi.org/10.1016/j.dam.2011.06.013)

## Excluding length $m+1$ for even $m$

Suppose a directed word of length $L=m+1$ closes, with maximum flip length $k$ and successive lengths $j_1,\ldots,j_L$. Every label in the first $k$ positions at the start is moved by a length-$k$ flip and must receive exactly $m$ increments, since $m<L<2m$. Thus each of those labels is omitted exactly once.

Write $A_t=\sum_{u=1}^t(-1)^{u-1}j_u$, with $A_0=0$. If a label is omitted at time $t$, it is reversed on the remaining $m$ steps. A flip of length $j$ sends its included position $p$ to $j+1-p$, and an omitted step leaves its position unchanged. Composing the remaining $m$ reflections must fix its initial position. Since $m$ is even, this says that the alternating sum of their lengths is zero, with the constant $1$ in each reflection canceling in the alternating sum. Deleting step $t$ reverses the alternating signs after $t$, so $A_{t-1}-(A_L-A_t)=0$, or $A_{t-1}+A_t=A_L$. This relation holds at every short flip, meaning $j_t<k$, because that flip omits at least one label among the first $k$.

Set $C=A_L/2$. Let $t<u$ be consecutive short flips, with only full length-$k$ flips between them, and set $s=(-1)^{t-1}$. We have $A_t=C+s j_t/2$. If the number of intervening full flips is odd, their contribution to $A$ is $-sk$, and the sign at $u$ is $s$. The short-flip relation at $u$ would give
$$
 C-\frac{s j_u}{2}=A_{u-1}=C+\frac{s j_t}{2}-sk.
$$
Consequently $j_u=2k-j_t>k$, which is impossible. If the number of intervening full flips is even, $A_{u-1}=A_t$ and the sign at $u$ is $-s$. The same relation gives $j_u=j_t$. The intervening full flips restore the label order, and flip $t$ preserves the suffix after position $j_t$. Thus the two short flips omit the same labels, violating the single omission per label. There cannot be two short flips. With at most one short flip, at least one of the first $k$ labels is included on every step, again contradicting the single omission rule.

## Excluding length $9$ when $m=4$

A directed closed walk of length $9$ would project modulo $2$ to a burnt pancake closed walk of length $9$. Its projection must be simple, because a repeated vertex apart from the return would give a shorter odd closed walk. By the burnt nine-cycle classification, the flip lengths of this projection, up to cyclic shift and reversal, are one of the following lists. Here $c=k-i-j$ and $i,j,c$ are positive. [Blanco, Buehrle and Patidar, Theorem 5.3](https://arxiv.org/abs/1902.04055v4)

$$
(k,k-i,k,k-j,c,k,j,i+j,i),\qquad
(k,i+j,i,k,k-i,j,k,k-j,c).
$$
Partition the first $k$ positions into contiguous blocks $A,B,C$. In the first word their lengths are $i,j,c$. In the second word their lengths are $c,i,j$. Each flip moves whole blocks. The following table records the sets of flip numbers that include each block.

| Word | $A$ | $B$ | $C$ |
| --- | --- | --- | --- |
| First | $1,3,4,6,8,9$ | $1,2,3,6,7,8$ | $1,2,3,4,5,6$ |
| Second | $1,4,5,7,8,9$ | $1,2,3,4,7,8$ | $1,2,4,5,6,7$ |

Thus each of the first $k$ labels is incremented six times when either word is run with forward flips. Cyclic shifts and reversal preserve the multiset of per-label inclusion counts, since the unsigned words return the entire stack to its original order. Each starting label order only relabels this computation. Since $6$ is nonzero modulo $4$, neither form can close.

## Constructions

The forward word
$$
 W=r_1r_2r_1r_3r_1r_2r_3r_2r_3
$$
restores the first three labels and increments each of them by $6$. It is the reverse of the first canonical burnt word with $k=3$ and $i=j=c=1$. For $m=2$, $W$ closes and has length $9$. For $m=4$, append **two** length-three flips. They restore the label order and add $2$ to each of the first three colors, so all three labels receive $8$ increments and the word closes after $11$ moves. For even $m\ge6$, append $m-6$ length-three flips, an even number. They restore the order and increase the total to $m$ increments per label, giving a closed walk of length $m+3$. In each case every shorter odd closed walk has already been excluded. A shortest odd closed walk is simple, by splitting at a repeated vertex and retaining an odd part. These are therefore directed cycles of the asserted minimum lengths.

Finally, the seven-move forward word $(1,3,2,2,2,2,3)$ restores the three labels and increments their colors by $3,6,6$, in the starting order $1,2,3$. Its seven vertices before returning are distinct modulo $3$, as follows from the ordered states
$$
 (1^0,2^0,3^0),\
 (1^1,2^0,3^0),\
 (3^1,2^1,1^2),\
 (2^2,3^2,1^2),\
 (3^0,2^0,1^2),\
 (2^1,3^1,1^2),\
 (3^2,2^2,1^2).
$$
This proves that $P(3,n)$ has a directed $7$-cycle for every $n\ge3$. The paragraph after Theorem 5.1 of Blanco and Buehrle's preprint asserts no such cycle for $P(3,n)$, using a table whose data concern $n=2$. [Blanco and Buehrle, Table 1 and after Theorem 5.1](https://arxiv.org/abs/2204.10494v3)

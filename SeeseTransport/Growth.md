# A power bound for transport through acyclic networks

Use the [network conventions and sweep](Networks.md). The volume of a network is the sum of its gate sizes, counting each incoming port once. It is at most the number of wires. The network supply is fixed throughout.

**Theorem.** On a nonuniversal host there are $\delta>0$ and a single ordinary MSO matching procedure with unary parameters such that for each $s$ there are $c_s>0$ and $k_s$ with the following property. Every supplied network of size $k\ge k_s$ on which the procedure fails to give $s$ terminal pairs has volume at least
$$
 c_s k^{1+\delta}.
$$
Consequently on any sequence of volume $o(k^{1+\delta})$ the sizes of the matchings supplied on terminal restrictions tend to infinity. The exponent depends on the host and the network formulas, independently of the requested matching size.

## A uniform rank bound between full gates

Consider a restriction of size $q>0$ with $h$ designated full gates in topological order. Consider only the interval from the first such gate through the last, inclusive. Its input wires are the first gate's incoming wires and its output wires are the last gate's outgoing wires. This is itself a network of size $q$, since nothing active bypasses a full gate. Truncations and all further restrictions can be selected by single sets of gates and wires, relative to the original supply. The external endpoints of a truncated interval are the wires themselves.

Use the modified sweep of the [one-step argument](Networks.md), preserving the $h$ gate matrices and replacing every other active gate by an all-ones matrix. There exist fixed integers $h\ge2,t\ge2$ such that its generic product rank is always less than $t$ in such an interval.

Indeed, otherwise there are examples with the number of designated full gates and the product rank jointly unbounded. The compatible minors in the one-step argument give $p$ selected input wires per designated gate, where $p$ is the product rank. These are disjoint blocks named by the gates, supplied by one wire mark and one gate mark. Between successive blocks use the first gate's actual matrix on selected ports followed by the bijection through the one-wire selections at intervening gates. This is a supplied **entry** predicate, since the second factor is a bijection read by reachability. It gives a nonsingular matrix between the two blocks. The external order of the blocks is allowed. The [forward theorem](../SeeseTransfer/Forward.md) and [adaptive transfer equivalence](../SeeseTransfer/Equivalence.md) imply universality. For the forward bound, the full product with intermediate generic diagonal weights is invertible. This proves the uniform assertion by taking a failed joint threshold, increasing it to at least two.

The same rank bound applies when there are more designated gates in a longer interval. Restrict the sweep to its first $h$ designated gates and the intervening steps. Additional factors cannot increase the rank of this product. Fresh independent indeterminates in the longer field do not change the subproduct rank.

## Keeping the unused wires

The extension to a full gate in the one-step argument can be made with **nonsingular complement**. If a square invertible transfer has prescribed columns $C$, expand its determinant along those columns. There is a row set $R$ of the same size such that the minor on $R,C$ and the minor on their complements are both nonsingular. Use the transpose for prescribed rows. At the step where all the active ports and no bypass are chosen, the complementary matrix is already an identity. Extending in both directions by the expansion proves the assertion for whole networks. Bypass identities force consistency of every wire over its lifetime in both selections. Thus the unused wires give a restriction in their own right. A previously full gate remains full on either positive-size piece.

Suppose a piece has at least $h$ designated full gates including its ends, and has size $v\ge2t$. By the rank bound and the one-step argument there is a new gate of size at least $v/t-1\ge v/(2t)$. The unused pieces from successive splits have invertible individual restrictions. Their union could have singular cross terms, so we keep them as separate networks.

For use below we specify how to obtain many pieces of substantial size without losing this complement property. In a step on $v$ wires we may choose exactly $\lceil v/(2t)\rceil$ at the new gate. Choose that many of its active incoming ports, then expand along those rows of its active matrix to choose outgoing ports with both minors invertible. The complementary active minor together with all bypasses is invertible. Extend as above. If a smaller full-gate count is needed, designate only the prescribed number of full gates.

## Repeated splitting with a mass bound

Here is a precise version that handles all complementary pieces individually. Start with a size-$q$ interval and $h$ designated full gates including the ends. Put $\alpha=1/(2t)$. In one round, on **every** current piece with fewer than $2h$ designated full gates, use the last construction to split off a fraction at least $\alpha$ carrying one new full gate. Its complement retains the previous designated gates. Since $t\ge2$ and the size $v$ is at least $2t$, both children have size at least $\alpha v$. Never split a finished piece in these rounds.

Take an integer $b$ with $(1-\alpha^h)^b\le1/4$ and perform $B=bh$ rounds. Write $\eta=\alpha^B$. Assume $q\ge 2t/\eta$ to justify every split. Within each group of $h$ rounds an unfinished piece transfers at least the fraction $\alpha^h$ of its size to finished descendants, by following the child with the new full gate until finished. Thus at least $3q/4$ total size is in finished pieces, each of size at least $\eta q$. All these pieces use disjoint wires and their volumes sum to at most the starting volume. This is true even when they have some gate names in common, because volume counts incoming ports.

In each finished piece choose $2h$ of the full gates and take the two disjoint intervals consisting of the first $h$ and the last $h$ chosen gates respectively, including intervening gates. Each interval still has the entire size of that piece. Their volumes together are at most the volume of the piece, since they use disjoint gate steps. An output wire of one may be an input of the other, but it is charged only at its receiving gate. The resulting intervals therefore have total size at least $3q/2$, each has size at least $\eta q$, and the total volume has not increased. All are restrictions and truncations in the original vocabulary. No recursive substitution of increasingly complex formulas occurs.

## Iterating the estimate

Put $q_0=2t/\eta$. Starting from $q\ge q_0$, iterate the preceding construction for
$$
 \ell=\left\lfloor \frac{\log(q/q_0)}{\log(1/\eta)}\right\rfloor
$$
generations. Every interval to be split has sufficient size. The last generation has total size at least $(3/2)^\ell q$, and each interval has volume at least its size because of its first full gate. Hence the starting volume is at least
$$
 \frac{2}{3} q_0^{-\delta} q^{1+\delta},
 \qquad \delta=\frac{\log(3/2)}{\log(1/\eta)}>0 .
$$

Finally apply the [network dichotomy](Networks.md) for $s$ and this fixed $h$. Its proof gives a restriction of size at least $\gamma_s k$ with $h$ full gates on failure of the matching procedure for all sufficiently large $k$. Indeed the threshold in each of the $h$ steps is a fixed number $T_s$ and each step retains at least a fraction $1/(2T_s)$ once the current size exceeds $2T_s$. Use $\gamma_s=(2T_s)^{-h}$. Truncate at the extreme full gates and use the bound just proved. This proves the theorem. $\square$

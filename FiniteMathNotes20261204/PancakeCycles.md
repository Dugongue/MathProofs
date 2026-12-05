# Odd girth of generalized pancake graphs

For $m\ge2$, let $P_m(n)$ be the undirected graph of stacks of $n$ distinct labels, each colored in $\mathbb Z/m\mathbb Z$. An edge reverses a nonempty prefix and adds $1$ or $-1$ to each color in that prefix. The odd girth is the length of the shortest odd simple cycle, or infinity if no such cycle exists.

For $n\ge3$, the odd girth is $9$ when $m$ is even and $\min(m,9)$ when $m$ is odd. For $n=1,2$, it is infinity when $m$ is even and $m$ when $m$ is odd.

## A nine-cycle for every modulus

Begin with $1^0 2^0 3^0$ followed by any fixed suffix. A positive prefix length increments colors and a negative length decrements them. The word
$$
(1,\ 2,\ 1,\ -3,\ 1,\ 2,\ -3,\ 2,\ -3)
$$
gives the following states up to and including the return. Colors in the table are integer representatives.

| Step | First three pancakes |
| ---: | :--- |
| 0 | $1^0 2^0 3^0$ |
| 1 | $1^1 2^0 3^0$ |
| 2 | $2^1 1^2 3^0$ |
| 3 | $2^2 1^2 3^0$ |
| 4 | $3^{-1} 1^1 2^1$ |
| 5 | $3^0 1^1 2^1$ |
| 6 | $1^2 3^1 2^1$ |
| 7 | $2^0 3^0 1^1$ |
| 8 | $3^1 2^1 1^1$ |
| 9 | $1^0 2^0 3^0$ |

The only repeated label orders before the return occur at steps $0,1$, $2,3$ and $4,5$. In each pair, the first color differs by $1$, so the nine vertices are distinct modulo every $m\ge2$. The same word acts only on the first three pancakes for any $n\ge3$. A length-one flip repeated $m$ times gives a simple $m$-cycle for odd $m$.

## Excluding shorter odd cycles

For even $m$, reducing colors modulo $2$ takes every edge to a burnt pancake edge. The two shifts agree modulo $2$ and toggle all burnt sides in the reversed prefix. The image of any odd cycle is an odd closed walk of the same length. Every odd closed walk contains an odd simple cycle of length at most its own, by splitting the walk at repeated vertices and retaining an odd part. The burnt pancake graph has girth $8$ for $n\ge2$, so no odd cycle of length below $9$ can occur. [Compeau, Theorem 10](https://doi.org/10.1016/j.dam.2011.06.013)

For odd $m$, take a closed walk of length $\ell<m$ and track the total signed color change per label as an integer. Its absolute value is at most $\ell$, since a step changes an included label once by $1$ or $-1$. Closure modulo $m$ makes each total a multiple of $m$, so every total is zero. Replaying the same word with colors modulo $2$ therefore gives a closed walk in the burnt pancake graph. If $\ell$ is odd and below $9$, this again contradicts the burnt pancake girth. Together with the explicit cycles, this proves the formula for $n\ge3$.

For $n=2$ and even $m$, the parity of the sum of colors plus the parity of the label order changes at every edge. A length-one flip changes the color sum parity, and a length-two flip changes the order parity. This gives a bipartition. For odd $m$, the signed color change argument maps every walk shorter than $m$ to a closed walk in the bipartite burnt pancake graph $P_2(2)$, so the length-one $m$-cycle is shortest among odd cycles. For $n=1$, the graph is a single edge when $m=2$ and the $m$-cycle when $m\ge3$.

## Scope

Blanco and Buehrle report finding no odd cycles for the even-modulus undirected graphs. The nine-cycle above supplies them for all $n\ge3$. Theorem 7.5 of their version 3 preprint claims pancyclicity above $\min(m,6)$ for odd $m$. Its length-seven assertion fails for every odd $m\ge9$ and $n\ge2$. The directed graphs permit only incrementing flips and have a separate cycle-spectrum question. [Blanco and Buehrle, §1.1 and Theorem 7.5](https://arxiv.org/abs/2204.10494v3)

The Lean file proves the existence of the simple nine-cycle for every $m\ge2$ and $n\ge3$, and the parity transfer for both even moduli and walks shorter than the modulus. It also proves directly that no seven-flip walk returns to the identity for $n=2$ and $m>7$. The general odd-girth lower bound above uses the published burnt pancake girth theorem.

## Short cycles in the directed version

In the directed graph only incrementing flips are allowed. Every nonempty closed walk has length at least $m$, since it moves some label and that label must receive a positive multiple of $m$ increments. Repeating the length-one flip attains $m$, so the directed girth is $m$.

For every even $q$ with $2\le q\le m$, put $r=m-q$. On the first two pancakes, the word $r_1^r r_2 r_1^r r_2^{q-1}$ uses $r_i$ for the incrementing flip of length $i$. Each label gets all $q$ increments from length-two flips. The two runs of length-one flips act on different labels and each supplies another $r$ increments to its label. Thus each label gets $m$ increments in all, and the even number of length-two flips restores the order. This gives a closed directed walk of length $2m-q<2m$. A repeated vertex other than the return would split it into two nonempty closed directed walks and contradict the lower bound $m$ for each. It is therefore a simple cycle. This constructs every even cycle length in $[m,2m)$ for $n\ge2$.

For $n=2$, the construction and the $m$-cycle give the entire directed cycle spectrum below $2m$. If a cycle uses a length-two flip, both labels are moved and each must receive exactly $m$ increments. The number $q$ of length-two flips is positive and even because those flips swap the two labels. Counting increments, the length is $2m-q$. If no length-two flip is used, a simple cycle has length $m$. These directed statements use the walk argument above.

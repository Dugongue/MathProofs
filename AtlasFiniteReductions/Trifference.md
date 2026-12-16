# 378 · A finite lower bound for trifferent codes

For integers $q\ge3$ let $M_q(m)$ be the largest number of words in
$[q]^m$ such that some position separates any three distinct words
into three different letters. Put $x=q-1$ and $S=x^x/(x+1)^{x-1}$.
We obtain
$$
 M_q(m)\ge\left(\frac{4(x+1)}{3x}\sqrt[4]{\frac{2\pi(x-1)}{x}}+o(1)\right)m^{-3/4} S^{m/2}
$$
for fixed $q$ and positive integer $m\to\infty$.

For ternary words this implies, using $q=9$ for the outer alphabet,
$$
 T(n)=\Omega\left(n^{-3/4}(8^8/9^7)^{n/8}\right).
$$
The exponential base comes from [Yubo Sun and Gennian Ge, *Perfect
Matchings and Trifferent Codes*, Theorems 1.1 and 1.2](https://arxiv.org/abs/2612.20852).
We replace the large-girth step by an exact weighted average over pairings.
This gives a polynomial loss at that base and an explicit bound at every
length. The exact exponential rate in the Atlas question remains open.

## Two expectations suffice

Give each vertex on each side of a bipartite graph with $m$ vertices
per side $q$ distinguishable sockets. Match the $qm$ left sockets to the
$qm$ right sockets by a uniform bijection. Allow parallel edges, keeping
their labels. Each perfect matching gives a word of left socket labels
and distinct matchings give distinct words.

Let $L$ count perfect matchings, and let $Y$ count ordered triples of
them with no separating position, including repetitions. Write
$(z)_d=z(z-1)\cdots(z-d+1)$ for falling factorials. We claim
$$
 A=\mathbb E L=\frac{q^{2m}m!}{(qm)_m},\qquad
 \mathbb E Y=A B,\qquad
 B=\sum_{d=0}^m\binom{d+2}{2}\frac{(m)_d x^{2d}}{(xm)_d}.
$$
Indeed, the first count chooses the vertex bijection and one socket at
each vertex, then asks for the specified pairs to occur.

Here is the alternating-cycle argument of Sun and Ge, Lemma 2.1, including
parallel edges. In a bad triple the majority edge at each left vertex
is defined. Two such edges cannot meet on the right, since their two
sets of supporters would intersect. These edges form a perfect matching
$P$. Removing two copies of $P$ from the multiset union leaves another
perfect matching $Q$ by degree counting. On each alternating cycle of
their difference, one member of the triple takes the $Q$ side and the
other two take the $P$ side. This holds even for a two-edge cycle.
Conversely, labeling each cycle by the member taking the $Q$ side gives
exactly one bad triple.

Condition on a particular $P$ being present. The unused sockets have
a uniform pairing. For a second matching differing at exactly $d$ left
vertices, choose these vertices, permute their matched right partners,
and choose new sockets at the $2d$ ends. A fixed point in this permutation
gives a parallel edge. The sum of $3^{\text{number of cycles}}$ over
permutations is $3\cdot4\cdots(d+2)$, since one can insert the new symbol
after any old symbol or start a new cycle of any of three colors.
Multiplying by the probability $1/(xm)_d$ of seeing the chosen socket
pairs gives $B$ on summing. Summing over $P$ proves the claim.

Independently keep each word with probability
$p=\min(1,\sqrt{2/B})$. Delete one word from every surviving unordered
bad triple of distinct words. The expected size left is at least
$$
 A(p-p^3 B/6).
$$
This is a finite lower bound, since each unordered triple contributed six
orders to $Y$. No graph satisfying two separate moment bounds has to be
found. For $B\ge2$ the expression is $(2\sqrt2/3) A/\sqrt B$.

## Evaluating the loss

Put $t=(x-1)m$ and $z=x^{-2}$. Substituting $j=m-d$ gives
$$
 B=\frac{m!\,x^{2m}\,t!}{(xm)!}(1-z)^{-t-1}
 \mathbb E\left[\binom{m-J+2}{2}{\bf1}_{J\le m}\right],
$$
where the integrand is taken to be zero for $J>m$. Here $J$ is the sum of
$t+1$ independent geometric variables of mass $(1-z)z^j$ at $j\ge0$.
Indeed its mass at $j$ is $\binom{t+j}{j}(1-z)^{t+1}z^j$.
Its mean is $(t+1)z/(1-z)$ and its variance is $(t+1)z/(1-z)^2$.
Thus $J/m$ converges in probability to $1/(x+1)$. The expectation divided
by $m^2$ tends to $x^2/(2(x+1)^2)$ by boundedness.

Stirling's formula gives
$$
 A\sim \sqrt{\frac{2\pi m x}{x+1}} S^m,\qquad
 B\sim\frac{x^2m^2}{2(x+1)^2}\,
       \sqrt{\frac{2\pi m(x-1)}{x}}\frac{S^m}{1-x^{-2}}.
$$
This proves the stated estimate. Finally, identify nine symbols with
$(a,b)\in\mathbb F_3^2$ and replace each by $(a,b,a+b,a-b)$.
Each pair of different points agrees in only one coordinate, so three
distinct points leave at least one of the four coordinates separating.
Using $m=\lfloor n/4\rfloor$ and padding by zeros proves the ternary claim.

## Finite checks

The first check enumerates all socket bijections for two vertices per
side and three sockets, testing triples directly. The second reports a
rigorous integer lower bound using only rational arithmetic and integer
square root.

```python
from itertools import permutations, product
from math import comb, factorial, isqrt
from fractions import Fraction as F

def moments(m,q):
    x = q-1
    A = F(q**(2*m)*factorial(m)*factorial(x*m), factorial(q*m))
    term = B = F(1)
    for d in range(1,m+1):
        term *= F((m-d+1)*x*x, x*m-d+1)
        B += comb(d+2,2)*term
    return A,B

L = Y = 0
for w in permutations(range(6)):
    words = [(a,b) for a,b in product(range(3),repeat=2)
             if w[a]//3 != w[3+b]//3]
    L += len(words)
    Y += sum(all(len(set(col))<3 for col in zip(*triple))
             for triple in product(words,repeat=3))
A,B = moments(2,3)
assert (L,Y) == (720*A,720*A*B)
A,B = moments(100,9)
assert B >= 2
print(isqrt((8*A*A)//(9*B)))  # lower bound for length 400
```

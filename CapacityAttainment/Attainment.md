# Which block lengths attain Shannon capacity?

For every positive integer $k$ there is a connected graph of diameter two and **integer** Shannon capacity that attains capacity exactly at multiples of $k$. In fact, the sets of attaining lengths are exactly the additive submonoids of the nonnegative integers. One can prescribe several generators, for example $4$ and $7$, with no other lengths except those forced by concatenation.

This answers question 3 in the concluding discussion of [Sason, *Advances in the Shannon Capacity of Graphs*](https://arxiv.org/pdf/2509.24600#page=44). See also the observation in the introduction of [Alon and Lubetzky](https://arxiv.org/abs/cs/0608021). The proof uses the complementary symplectic pair discussed by [Mergen](https://www.gokhanmergen.com/agentic-information-theory/papers/shannon-union-antiflag.html). We give all the graph estimates here. The key is to bound the **whole code** even when its words use different sequences of components.

[Several channels](Schedules.md) extends the construction to every finitely generated additive submonoid in any finite dimension, and gives much smaller graphs for large first lengths.

## 1. Notation and a 4,473-vertex example

Graphs are finite, nonempty and simple. Distinct nonadjacent letters are distinguishable. In a strong product, written by juxtaposition, one distinguishing position suffices. Write $+$ for disjoint union, $mX$ for $m$ disjoint copies, and $\vee$ for the join, which adds all edges between different parts. A code is an independent set. Its maximum size is $\alpha$. Write

$$
\Theta(X)=\sup_{n\ge1}\alpha(X^n)^{1/n}
=\lim_{n\to\infty}\alpha(X^n)^{1/n},
\qquad
S(X)=\{n\ge0:\alpha(X^n)=\Theta(X)^n\}.
$$

The limit follows by concatenation and padding. The zeroth power is a single vertex.

On the 63 nonzero even-weight binary vectors of length seven let $G$ join distinct perpendicular vectors and $H$ join pairs with dot product one, all over the binary field. Put

$$
X=G^2\vee (8H).
$$

Then $\Theta(X)=504^{2/3}$ and $S(X)=3\mathbb N_0$. Indeed, a word using $G^2$ once and $8H$ twice allows two independent diagonal codes on $GH$ and two free copy indices. This gives $63^2\cdot 8^2=254016$ messages in three uses. The matching upper bound follows below by taking $x=\sqrt[3]{504}$, which lies strictly between 7 and 9. Both parts have price $x^2=8\cdot63/x$. Since $504=2^3 3^2 7$, the upper bound at any length not divisible by three is nonintegral.

The next construction removes this arithmetic explanation for the missing lengths.

## 2. Two product bounds

In $G$ the seven vectors $\mathbf1+e_i$ are independent. The binary matrix with entries $1+u\cdot v$ is the Gram matrix of $\mathbf1+u$ in seven coordinates. It has diagonal one and is zero on distinguished pairs. Tensoring and restricting to a code gives $\alpha(G^a)\le7^a$ by rank.

In $H$ the seven nonzero vectors in the span of $e_1+e_2,e_3+e_4,e_5+e_6$ are independent. Its adjacency matrix $A$ has row sum 32 and $A^2=16I+16J$, where $J$ is all ones. Indeed the dot product on the even subspace is nondegenerate, and distinct nonzero vectors specify independent linear forms. On constants and their orthogonal complement this gives $I+A/4\succeq J/7$. Tensoring the positive semidefinite inequality and restricting to a code gives $\alpha(H^b)\le7^b$.

Each graph has a seven-clique by complementarity. Both admit a random clique covering each vertex with probability $1/9$, by applying a uniform symplectic transformation. Transitivity follows by completing each nonzero vector to a symplectic basis. Restricting the $H$ positions of a code to independent random cliques leaves a code projecting injectively onto the $G$ positions. Take expectations, then reverse the roles to obtain

$$
\alpha(G^aH^b)\le\min(7^a9^b,9^a7^b).
$$

The diagonal of $GH$ is a code of size 63. Pairing as many positions as possible and using seven independent letters elsewhere attains the bound. These arguments work with additional independent alphabets of sizes $m$, each contributing a factor $m$ by partitioning into its letters.

## 3. A weighted inequality for arbitrary choices of parts

Here is a general form useful in both proofs. Each position offers a join of blocks with positive prices. The blocks and prices can depend on the position. Suppose for every list of blocks, including repetitions, the independence number of their product is at most the product of their prices. Then any code $C$ in the product of joins satisfies

$$
\sum_{w\in C}\frac1{\prod_i p(B_i(w))}\le1, \tag{1}
$$

where $B_i(w)$ is the block used in position $i$ by word $w$.

To see this, take $h$ concatenated copies of the code and group the resulting words by total counts $a_j$ of the finitely many block types $B_j$. Within one class the words specify partial assignments of $a_j$ letters of type $j$ in a common array, with blanks elsewhere. Give each type its own slots at each position. Two different words must be distinguished in a slot specified by both, since different blocks in a join cannot distinguish.

Drop unused types and add blank slots so there are exactly $b a_j$ slots of each used type, for some integer $b\ge2$. Write $U=\prod_j B_j^{a_j}$. If the class has size $M$, repeat it $l$ times and fill the remaining slots in type order with an optimal code on $U^{(b-1)l}$. Different outer words retain a distinction, and equal outer words use the same slots for the filling. Thus

$$
M^l\alpha(U^{(b-1)l})\le\alpha(U^{bl}).
$$

Taking $l$th roots and limits yields $M\le\Theta(U)\le\prod_j p(B_j)^{a_j}$. Every class contributes at most one to the $h$th power of the left side of (1). The number of classes is polynomial in $h$ for the fixed code. Taking $h$th roots proves (1).

For a block $mG^aH^b$, both endpoint prices $p_x=m x^a(63/x)^b$ at $x=7,9$ work by Section 2, and so does every intermediate price by geometric interpolation. In particular the greatest block price bounds the capacity of a join of these blocks. This proves the upper bound in Section 1.

## 4. All sets of attaining lengths

**Theorem.** Given any nonzero additive submonoid $S$ of $\mathbb N_0$, there is a connected graph $F$ of diameter two with integer capacity $R$ and $S(F)=S$. There is an absolute $\eta>0$ independent of $S$ such that

$$
\alpha(F^n)\le(1-\eta)R^n\qquad(n\notin S).
$$

Every attaining code uses a balanced selection of blocks in each individual word.

**Proof.** Take a finite set $D$ of positive generators of $S$. Such a set always exists. Take the smallest positive member and the least member of each nonempty residue class modulo that member, discarding zero. Put $m=\max D$ and $R=63\cdot8^{m-1}$. Form the join of the following blocks, each of price $R$ at $x=8$.

| Block | Graph | Balance |
|---|---|---:|
| Negative | $(8R/63)H$ | $-1$ |
| One for each $k\in D$ | $(R/8^{k-1})G^{k-1}$ | $k-1$ |

The join has diameter two since it has at least two parts and contains nonadjacent vertices. A word of length $n$ with $c_k$ positive-type selections (including the zero balance when $k=1$) has balance $d=\sum_k k c_k-n$. A pattern of balance zero exists precisely when $n\in S$. Every such pattern supports $R^n$ messages by pairing all $G$ factors with $H$ factors and using the copy indices freely. The upper bound is (1), so $\Theta(F)=R$.

To handle all other patterns put $u=\log(8/7)$, $v=\log(9/8)$ and $\lambda=119/254$. Take (1) at 7 and 9 with weights $\lambda,1-\lambda$. It gives

$$
\sum_{w\in C} B(d(w))\le R^n,\qquad
B(t)=\lambda e^{ut}+(1-\lambda)e^{-vt}.
$$

This strictly convex function satisfies $B(0)=1$ and $B(-1)=B(1)=128/127$. The secant slopes on either side of zero therefore give $B(t)\ge b=128/127$ for every nonzero integer $t$. This proves the bound with $\eta=1/128$. More precisely the number of unbalanced words is at most $(R^n-|C|)/(b-1)$. This also proves the assertion about equality. $\square$

For example, $D=\{4,7\}$ gives equality at 4, 7, 8 and 11, failure at 17, and equality at every length from 18 onward. Taking $D=\{3\}$ gives integer capacity 4032.

**A common alphabet and a common optimum at length one.** In any finite collection of these nonzero monoids omitting 1 we can choose the same $R$ by using a common multiple of the original prices. Every negative block then has independence number $8R/9$ and every positive block has independence number at most $7R/8$. Join each graph to an independent set of size $R-1$. This becomes the unique maximum code at length one since $R>9$. Its price is $R-1$ at both endpoints. In the averaged inequality each use of this part multiplies the contribution of the word by $R/(R-1)>1$. Thus no attaining word uses the new part and the sets of attaining lengths are unchanged. Pad with universal vertices to the same order and identify the independent sets by relabeling. This gives the same capacity and the same unique one-use optimum for any such finite collection.

**The exceptional monoid $\{0\}$.** Put $Y=63G+64H$. On expanding $Y^n$ by labeled component patterns the sum of prices at 8 is $1008^n$. Every pattern with unequal numbers of the two types gives a strict loss by Section 2, so there is strict loss at every positive length. At length $2j$ the equal-count patterns alone give $1008^{2j}\binom{2j}{j}/4^j$ messages. The central binomial probability has root limit one, so the capacity is the integer 1008. Adding a universal vertex preserves all independence numbers of powers, by replacing that vertex with any original letter. This makes a connected graph of diameter two.

Conversely $0\in S(X)$ and concatenation closes $S(X)$ under addition for every graph. This completes the classification.

## 5. An arbitrarily large loss at every missing length

**Strengthening.** For any additive submonoid $S$ and any $0<\epsilon<1$, we can keep the capacity an integer $R$, retain $S(F)=S$ and have

$$
\alpha(F^n)\le\epsilon R^n\qquad(n\notin S).
$$

The loss concerns the fraction of the ideal number of messages. Taking $n$th roots still gives convergence to capacity.

For $S$ with a positive member, use the same construction with the larger symplectic pair from [Section 1 of the schedules proof](Schedules.md). Only the two elementary product bounds there are needed. Equivalently repeat Section 2 in dimension $2d$, with $a=2d+1$, $b=2^d-1$ and $t=2^{2d}-1$. The diagonal code has size $t$. The endpoint prices for $G_d$ are $a$ and $t/b=2^d+1$, with complementary prices $t/a$ and $b$ for $H_d$. Choose $x=2^{\lfloor d/2\rfloor}$ with $d$ so large that both $x/a$ and $(2^d+1)/x$ exceed $2/\epsilon$.

Replace $63,8$ in the block construction by $t,x$, respectively, so $R=t x^{m-1}$. The interpolated bound and balanced codes are unchanged in form. With equal endpoint weights a word of balance $z$ contributes, after multiplication by $R^n$,

$$
\frac12\left((x/a)^z+(x/(2^d+1))^z\right).
$$

This is one at zero and exceeds $1/\epsilon$ at every other integer. Inequality (1) proves the claim.

For $S=\{0\}$ take a sufficiently high fixed strong power $Y^h$ of the preceding example before adding a universal vertex. Under the normalized prices at 8, the two component types of $Y$ have equal probability. At length $j$ the balance $Z$ is therefore a sum of $j$ independent fair signs. By the two endpoint bounds the ratio $\alpha(Y^j)/1008^j$ is at most $\mathbb E(8/9)^{|Z|}$, since $7/8<8/9$. Each point mass of $Z$ is $O(j^{-1/2})$ by the central binomial estimate, and the geometric series is summable. Choose $h$ so the bound is below $\epsilon$ for all $j\ge h$, in particular all positive multiples of $h$. The resulting capacity is $1008^h$.

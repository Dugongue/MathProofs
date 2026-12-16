# Dense changes with a sharp time scale

Use [the graph notation and partial-word inequality](Capacity.md). Write $n_*$ for the first length with a code larger than $R^n$ on the plus graph.

**Theorem.** There are arbitrarily large path-transfer pairs as in Section 3 of the capacity paper, with capacities $R$ and $R+\delta$, where $\delta=1$. There is also the following family for **each** integer $d\ge2$. There is a real algebraic integer $A$ of degree $d$ such that for every sufficiently large $q$ and every $1\le j\le q$ we can take
$$
 \delta=jA-\lfloor jA\rfloor,\qquad R\asymp N\asymp q.
$$
Each such change has degree $d$. In both families there are constants $b,c,C>0$ independent of $q,j$ such that
$$
 cR/\delta\ \le n_*\le CR/\delta .
$$
For $1\le n\le cR/\delta$ all codes larger than $R^n-bR$ in **every mixed product** are precisely the pure subsets of those sizes. The marked decks agree through $\lfloor N/5\rfloor$ and the graphs differ on two adjacency bits. Constants may depend on $d$.

Thus for fixed degree the changes are dense in the unit interval across pairs. Infinitely often $n_*\gtrsim N^2$ by taking $q=j$ along the lower continued-fraction convergents of $A$, for which $0<jA-\lfloor jA\rfloor<1/j$. For $d=2$ this gives order exactly $N^2$ along that subsequence, since the nonzero integer $j^2 A^2-\lfloor jA\rfloor^2$ gives the opposite bound. Density follows by taking multiples of the positive errors as a mesh. Pairwise deck equality here does not require a single deck shared by different $j$.

## 1. A product with two exact upper bounds

Use the complementary pair in [Mergen's study of superadditivity](https://doi.org/10.5281/zenodo.25173249). On the 63 nonzero even-weight binary vectors of length seven let $G$ join distinct orthogonal pairs, and $H$ join pairs of dot product one. Then
$$
 \alpha(G^a H^b)=\min(7^a9^b,9^a7^b). \tag{1}
$$

Indeed the seven vectors $\mathbf1+e_i$ form a code in $G$. The binary matrix $1+u\cdot v$ is the Gram matrix of $\mathbf1+u$ in seven coordinates, has unit diagonal and vanishes on distinguished pairs. Tensor powers restricted to codes give the bound $7^a$ by rank. A code of seven letters in $H$ consists of the nonzero vectors spanned by $e_1+e_2,e_3+e_4,e_5+e_6$. For the adjacency matrix $D$ of $H$ we have row sum 32 and $D^2=16I+16J$ with $J$ all ones. The alternating dot product on the even subspace is nondegenerate, so two distinct nonzero vectors specify independent linear forms. The constant and orthogonal spaces give $I+D/4\succeq J/7$. Tensoring the positive semidefinite order and restricting to a code gives $7^b$ as upper bound.

Each graph contains a seven-clique by complementarity. Its image under a uniform symplectic transformation includes each vertex with probability $1/9$, since any nonzero vector extends to a symplectic basis. Restricting the $H$ coordinates to independent such cliques and projecting gives $\alpha(G^aH^b)9^{-b}\le7^a$ by expectation. Reverse the roles for the other bound. Pairing $G$ and $H$ factors with the 63-letter diagonal code and using seven letters elsewhere proves equality.

A monomial $G^aH^b$ has price $t^a(63/t)^b$ at $7\le t\le9$ by geometric interpolation. Its step is $a-b$. Products with total step zero attain the product of prices. In a disjoint union treat each individual copy as a separate label. The price of the union is the sum. Prices bound products by partitioning according to the label sequence.

## 2. Balanced distributions

For the unit family take $Y=q(63G+64H)$ at $t=8$. Its price $1008q$ is split equally between steps $1,-1$. For degree $d$ choose an integer $c_d$ prime to 7 with $7^d<63c_d<9^d$. Take 1 for $d=2$. For $d\ge3$ the interval for $c_d$ has length greater than three. Put
$$
 t=(63c_d)^{1/d},\quad P=G^{d-1}+(d-1)c_d H,\quad
 A=d t^{d-1},\quad Y=qP^d+jP.
$$
Here powers are strong products distributed over copies. Eisenstein at 7 gives degree $d$ for $t$, and $t=d\cdot63c_d/A$, so $A$ has degree $d$ too. The price of $P$ is $A$, with step $d-1$ of probability $1/d$ and $-1$ otherwise under price-proportional sampling. In particular $A^d$ is an integer. Each $P^d$ label gives a sum of $d$ independent steps.

In both cases let $s=|V(Y)|$, $B=2s+2$, $T=B+\operatorname{price}(Y)$, $R=T-\delta$. Take
$$
 J_\pm=E_R\vee(Y+U_\pm).
$$
Here $R$ is integral, $R\le B+s$, and $N=R+5s+2\le8s+4$. The path argument gives all deck and edit conclusions. Replace $U_+$ by $E_B$ and $U_-$ by $E_{B-1}$. These replacements preserve outside positions. The outside price is $T$ or $T-1$, giving capacity bounds $T$ and $R$ by the join formula. For the plus outside union $X=Y+E_B$, let $Z$ be the random step from one label sampled proportionally to price, the new singletons having step zero. It has mean zero, bounded support and variance bounded away from zero uniformly in $q,j$. Indeed the $q$ large groups have a positive fraction of the total price. All estimates below are uniform for each fixed family.

## 3. A loss for partial words

For any code of partial words on $X$ using at most $k$ available slots, $k\ge1$, we claim
$$
 \sum_v T^{-s(v)}(1+\eta s(v)/k)\le1 \tag{2}
$$
with $\eta>0$, where $s(v)$ is the number of occupied slots.

Draw labels independently in the $k$ slots. Retain words matching every occupied label. Within this subcode distinctions occur inside common monomials. Apply the partial-word inequality at each endpoint $9,7$, then average with weights $\lambda,1-\lambda$ chosen so $\lambda u=(1-\lambda)v_0$ where $u=\log(9/t)$ and $v_0=\log(t/7)$. For a word of total step $D$ the multiplier relative to its reciprocal product price at $t$ is
$$
 F(D)=\lambda e^{-uD}+(1-\lambda)e^{v_0D}.
$$
This is 1 at zero and at least $1+\gamma$ for some fixed $\gamma>0$ on nonzero integers, by strict convexity and stationarity.

Before averaging over labels change their joint probability by the density
$$
 1+\beta\left(\Re\left[\frac{\exp(iz\sum_i Z_i)}{\phi(z)^k}\right]-1\right),
 \quad \phi(z)=\mathbb E e^{izZ},\qquad z=\epsilon/\sqrt k .
$$
This integrates to one. Uniform Taylor expansion gives
$-C_1 z^2\le\log|\phi(z)|\le-c_1 z^2$ and $|\arg\phi(z)|\le C_1 |z|^3$ for sufficiently small $z$. Fix $\epsilon>0$ small so $|\phi|^{-k}\le2$. For $\beta>0$ small the density is nonnegative. Conditional expectation given a word's $s$ labels replaces $\sum Z_i$ by $D$ and $k$ by $s$ in the density, keeping $z$ fixed. Thus averaging the endpoint inequalities gives a contribution
$$
 T^{-s}F(D)\big(1+\beta(\Re[e^{izD}\phi(z)^{-s}]-1)\big).
$$
For $D\ne0$ the multiplier is at least $(1+\gamma)(1-3\beta)>1$ by choice of $\beta$. For $D=0$,
$$
 \Re(\phi^{-s})\ge (1+c_1sz^2)(1-C_2s^2z^6)
 \ge 1+c_1sz^2/2
$$
after reducing $\epsilon$, since $s z^4\le\epsilon^4$. This proves (2).

If $k\le n\le cR/\delta$, then $(T/R)^s\le e^{cs/k}$. Choosing $c$ sufficiently small gives
$$
 \sum_v R^{-s(v)}(1+\eta' s(v)/k)\le1 \tag{3}
$$
for some $\eta'>0$.

For a code in the join filter at $y\in I^n$ as in the deficit lemma. Let $M$ be the set of $y$ covered by at least one outside word. For $y\in M$ every retained word occupies at least one slot. Each occupied slot is a direction whose entire coordinate line through $y$ lies in $M$. Let $k(y)$ count all such directions. Apply (3) with $k=k(y)$ to bound the deficit at $y$ from below by $\eta'/((1+\eta')k(y))$. For a uniform random vector $V$ on $M$, the conditional entropy of $V_i$ given all other coordinates is at least $\log R$ times the probability that direction $i$ is full. Summing conditional entropies and comparing with the chain rule yields
$$
 \mathbb E k(V)\le\log_R|M|.
$$
Summing deficits and using Jensen therefore gives a loss of at least a constant times $|M|/\log_R|M|\ge R$ if $M$ is nonempty and $R\ge3$, by monotonicity above $R$. The maps into the plus graph preserve outside positions, proving the full mixed assertion.

## 4. A code from a late return

For $S_l=\sum_{i=1}^l Z_i$ there are constants $c_2,C_2>0$ such that
$$
 \Pr(S_l=0)\le C_2/\sqrt l\quad(l\ge1),\qquad
 \Pr(S_l=0)\ge c_2/\sqrt l\quad(l\ge R).
$$
For the unit family condition on the number $K$ of nonzero steps. It is binomial with parameter bounded away from zero and one, so the chance of even parity is bounded below uniformly for large $l$. For the degree family let $K=dM+L$ where $M,L$ count the $P^d,P$ choices respectively. In both cases $K$ has mean comparable to $l$ and variance $O(l)$. The probability $K$ is smaller than a fixed positive multiple of $l$ is $O(1/l)$. The required divisibility in the degree family is $d\mid L$. Here $L$ is binomial with parameter $p=jA/T$ bounded away from one and $lp$ bounded below when $l\ge R$. If $lp$ stays below a sufficiently large fixed constant, use $\Pr(L=0)=(1-p)^l$. Otherwise the roots-of-unity filter gives
$$
 \Pr(d\mid L)=1/d+O_d(e^{-c_3lp})
$$
by bounding $|1-p+p\omega|^l$ for each nontrivial $d$th root. Thus the required residue has probability bounded below. Conditional on $K$, the sum is $d\,\mathrm{Bin}(K,1/d)-K$ in the degree family, and the same with $d=2$ in the unit family. Stirling's bounds at the mean, on admissible $K$ of order $l$, give the estimates.

All balanced label sequences give codes of size equal to product price. Hence $\alpha(X^l)\ge T^l\Pr(S_l=0)$ and $\Theta(J_+)=T$. To avoid a logarithmic loss in the first gain, stop at the first return in $[\lceil n/2\rceil,n]$ for $n\ge2R$. The expected number of visits in that interval is at least $c_4\sqrt n$. Conditional on the first visit, the expected count including that visit is at most $1+\sum_{l=1}^n C_2/\sqrt l$. Independence after the stopping time gives a hitting probability at least $p_0>0$.

Use every stopped label prefix of length $l$ with its exact balanced code and fill the suffix with arbitrary pure letters. Different prefixes are incomparable and differ in a disjoint-union label before either stops. The resulting code divided in size by $R^n$ is at least
$$
 p_0(T/R)^{n/2}.
$$
Taking $n=\lceil C R/\delta\rceil$ for a sufficiently large constant makes this greater than one. This completes the proof.

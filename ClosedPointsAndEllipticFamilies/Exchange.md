# Average rank tests with exceptional charges and simultaneous matrix approximation

## 1. Statement

The one external obstruction used below is the lemma **Obstruction to exchange** in OpenAI, *The Tate conjecture for divisors in positive characteristic*, §2 (19 December 2026). We state its content in §2. Thus the conclusions invoking it are conditional on that lemma. We use neither the Tate conjecture nor any rank conjecture for elliptic curves.

The starting point is that paper's proof of **Rank tests and simultaneous approximation**, including its message registers, affine lines and correction by inversion. The disjoint recovery sets come from [Fazeli, Vardy and Yaakobi, Lemma 7 and Theorem 8](https://arxiv.org/abs/1505.06241v1). Here independent masks turn recovery into uniform sampling on a prescribed row sum. A polynomial threshold on disjoint tensor factors works with two-sided errors, and a code controls which charges must be tested. This also allows the quality of approximation of the letters to vary arbitrarily across the alphabet.

Fix $k=\overline{\mathbb F}_p$. All vector spaces are finite dimensional over $k$. For a square operator $T$ on a nonzero space of dimension $n$ write
$$
 \rho(T)=\operatorname{rank}(T)/n,\qquad
 f(T)=\dim\ker(I-T)/n.
$$

Let $G$ be a finite abelian group of order $q\to\infty$. Let $s$ be a prime power, $h\ge1$, and $a=\lfloor(s+1)/h\rfloor\ge1$. A letter at $x\in G$ is a tuple of operators $u_1(x),\ldots,u_D(x)$ on the same nonzero space $M$ of dimension at most $q^B$ for a fixed $B$. Set $u_0(x)=I$. Let $I_0$ index an array of $h$ rows and $s+1$ columns. A test is any fixed finite sum
$$
 T(z)=\sum_\nu\left(\bigotimes_{e\in I_0}
 u_{\alpha(\nu,e)}(z_e)\right)\otimes D_\nu,\qquad D_\nu\in\operatorname{End}(W),
$$
where $W$ is nonzero and unrestricted. All indices are in $\{0,\ldots,D\}$. All data except $z$ are fixed for that test. Even $D$ may grow.

For prescribed signs $\epsilon_i$ and charge $\xi\in G$, choose the rows independently and uniformly with sums $\epsilon_i\xi$. Write $R_\xi=\mathbb E_\xi\rho(T)$ and $F_\xi=\mathbb E_\xi f(T)$.

Use one list of $L$ templates, each a $D$-tuple on a space of dimension at most $b$. For each $x$ suppose the tuple at $x$ belongs to the Zariski closure of simultaneous direct sums of these templates in arbitrary common bases of $M$, plus error tuples annihilating a common subspace of codimension at most $\eta_x\dim M$. Repetitions are allowed. Fix these bounds before taking each closure. Write $\eta=q^{-1}\sum_x\eta_x$.

**Theorem.** Assume the exchange lemma. Suppose
$$
 F_0\ge\beta+g,\qquad R_\xi\le\beta\quad(\xi\notin E)
$$
where $0\in E\subseteq G$ and $0<g\le 1-\beta$, $0\le\beta<1$. If for fixed $c>0$
$$
 |E|\le q^{1-c},\qquad s^2q\exp(-ag^2/2)\longrightarrow0,
$$
then
$$
 \liminf\max\left\{\frac{\log L}{\log q},\frac{\log b}{\log q},s^4\eta\right\}>0.
$$
In particular a test by projections with mean ranks at least $2/3$ at zero and at most $1/3$ off $E$ suffices when $a/\log(sq)\to\infty$. For arbitrary tests the first hypothesis can be written
$$
 R_0-\mathbb E_0\rho(T-T^2)\ge\beta+g.
$$
Indeed the kernel of $I-T$ on the image of $T$ is its full fixed space. This qualification matters for tests with a large nilpotent part.

**Code version.** Replace the size bound on $E$ by a code $\mathcal C\subseteq G^d$ of size at least $q^{cd}$, for a fixed $c>0$, such that for each ordered pair of different words some coordinate of their difference lies outside $E$. The length $d\ge1$ may vary. Replace $q$ in the exponential error condition by $d q^d$, and $s^4\eta$ in the conclusion by $ds^4\eta$. For symmetric $E$ this is an independent set in a strong power of the Cayley graph with adjacency given by nonzero differences in $E$. For the original assertion greedily select symbols in $G$, removing translates of $E\cup(-E)$ after each selection. This gives at least $q^c/2$ symbols, enough after reducing $c$.

**Alternative for general rank tests.** In the code version one may instead assume
$$
 R_0\ge1-u,\qquad R_\xi\le 1-\delta\quad(\xi\notin E),\qquad
 s^2d\big(au+q^d(1-\delta)^a\big)\longrightarrow0
$$
with $u,\delta\in[0,1]$, dispensing with both the fixed-space and exponential error conditions.

## 2. Amplification and the input lemma

The exchange lemma concerns nonzero registers $A,B'$ each containing a tensor factor $k^N$ with $m=\log_2 N\to\infty$ and $\log_2\dim A=O(m)$. A block operator uses a decomposition of $A$ into copies of spaces from a list of $2^{o(m)}$ types of dimensions $2^{o(m)}$. On each copy tensored with $B'$ it uses the same operator for that type. A local operator acts on just one register. The lemma excludes the exchange of the two distinguished factors, fixing everything else, from the Zariski closure of bounded-length products of block and local operators plus relative rank $o(1)$ errors. Each factor may have its own decomposition. All quantitative bounds precede closure.

First take $a$ independent tests on separate tensor factors with a common charge. Put $l=\lceil a(\beta+g/2)\rceil$. Define
$$
 P=\sum_{|S|\ge l}\bigotimes_{i=1}^a
 \begin{cases}T_i&i\in S,\\ I-T_i&i\notin S.\end{cases}
$$
Split each input into the fixed space of $T_i$ and a complement. On summands with at least $l$ fixed slots, $P$ acts as identity. Indeed all missing terms of the full identity expansion vanish there. Splitting instead into kernel and complement, $P$ vanishes on summands with fewer than $l$ complement slots. Thus $f(P)$ is bounded below by the upper tail at $l$ of independent Bernoulli variables with parameters $f(T_i)$, and $\rho(P)$ is bounded above by that tail with parameters $\rho(T_i)$. These are dimension fractions over the reals, valid in every characteristic.

Averaging each tail replaces its parameters by their means by independence. Hoeffding's inequality therefore gives
$$
 \mathbb E_0(1-\rho(P))\le e^{-ag^2/2},\qquad
 \mathbb E_\xi\rho(P)\le e^{-ag^2/2}\quad(\xi\notin E).
$$
For the alternative use $P=\bigotimes_i T_i$. Multiplicativity of relative rank gives bounds $au$ and $(1-\delta)^a$ respectively. Denote the two bounds by $e_+$ and $e_-$.

## 3. Randomized recovery

Choose an integer $r$ prime to $p$ equal to $|\mathcal C|$ or one less. Label distinct codewords by $j\in\mathbb Z/r$ and write them as $\gamma(j)$. With $\Pi=\mathbb F_s^2$ and $H=(\mathbb Z/r)^\Pi$, use
$$
 A=k[H]\otimes M^{\otimes dC},\qquad
 B'=k[H]\otimes(M^{\otimes h}\otimes W)^{\otimes da},
 \qquad C=2(s^2+s(s+1)).
$$
Here $m=s^2\log_2 r$, so $\log_2\dim A=O(m)$ even for growing $d$.

On the summand of $A$ indexed by $x\in H$, assign one memory slot per coordinate of each of
$$
 \pm\gamma(x_z)\quad(z\in\Pi),\qquad
 \pm\sum_{z\in L}\gamma(x_z)\quad(L\text{ an affine line}).
$$
Add an independent uniform mask in $G$ to every slot, shared across all $x$. Use the tuple at the resulting symbol. The slots for the two signs have separate masks.

For a position $v$ and a guess $j$, choose $ah$ distinct lines through $v$ in a fixed order independent of $x,j$. For row $i$ of each repetition use the line sum with sign $\epsilon_i$ and the $s-1$ other point symbols with opposite sign. Work coordinate by coordinate. The final cell on $B'$ uses $-\epsilon_i\gamma(j)$ in that coordinate minus the sum of the masks on the row's memory slots. This last symbol is independent of $x$. The masked first $s$ cells are independent uniform symbols and the row sum is the required signed coordinate of $\gamma(x_v)-\gamma(j)$. For fixed $x,v,j$ all rows, repetitions and coordinates use disjoint masks. Independence between different guesses or positions is unnecessary.

Take the tensor product of the $d$ amplified operators, with identities on unused slots and on both message labels, acting diagonally in $x$. Call it $P_{v,j}$. On the $x$ summand its expected relative corank for a correct guess is at most $de_+$ by the product bound. For an incorrect guess its expected relative rank is at most $e_-$ by the separating coordinate.

Let $S_{v,j}$ translate the second message by $j$ in position $v$, and in the same fixed order form
$$
 \Phi=\prod_v\sum_j P_{v,j},\qquad
 \Psi=\prod_v\sum_j S_{v,j}P_{v,j}.
$$
Keeping just the correct guess on each $x$ gives $\Phi_0,\Psi_0$ with $\Psi_0=\mathrm{ADD}\,\Phi_0$, where addition sends $(x,y)$ to $(x,y+x)$. The translations commute with all test operators. Telescoping the products, subadditivity of rank and the corank bound for products give
$$
 \mathbb E[\rho(\Phi-\Phi_0)+\rho(\Psi-\Psi_0)]\le 2s^2r e_-,
 \qquad\mathbb E[1-\rho(\Phi_0)]\le s^2 d e_+ .
$$

## 4. Simultaneous approximation and completion

Pass to a subsequence on which all three quantities in the claimed maximum tend to zero, if possible. Let $J$ be the average over $x$ of the sum of $\eta_y$ over its $dC$ masked symbols $y$, counting multiplicities. Then $\mathbb E J=dC\eta$. The preceding error bounds and $\mathbb E(s^2J)=o(1)$ allow a single choice of masks making the sum of all three rank errors and $s^2J$ tend to zero.

For tuples actually given by direct sums plus errors, delete the tuple errors. In either product each individual position sum changes by relative rank at most $J$. Indeed, on each $x$ summand restrict every memory slot to the common kernel for its tuple error. The resulting tensor subspace has relative codimension at most the sum of the slot bounds. Every term at that position agrees there because it reads each stored slot at most once, including after expanding the threshold. This bound costs no factor for the number of guesses. Telescoping now costs at most $s^2J$ per product.

Both corrected products are block operators on a **common** decomposition. A type specifies the ordered template in every memory slot. All choices on the second register depend only on the fixed masks, position and guess, never on $x$. The number of types is at most $L^{dC}$, with dimensions at most $b^{dC}$, both $2^{o(m)}$. The argument persists jointly in Zariski closure since evaluation of both products is polynomial in the stored tuples and finite products of dense sets are dense. Only the first-register tuples are varied here.

Complete $\Phi_0$ to an invertible $Q$ by a change of relative rank $1-\rho(\Phi_0)$, mapping its kernel onto a complement of its image and retaining its action on a complementary domain. Thus $(Q,\Psi_0)$ lies in the joint closure of $(U+R,V+R')$ with $U,V$ block operators on the same decomposition and both errors of relative rank $o(1)$. Indeed add the fixed corrections from $(\Phi,\Psi)$ to the approximating pairs.

Restrict to the open set where $U+R$ is invertible. Complete $U$ separately on each type, identically on repeated copies, to an invertible block operator $\widetilde U$ with
$$
 \rho(U-\widetilde U)=1-\rho(U)\le\rho(R).
$$
The inverse of $U+R$ differs from $\widetilde U^{-1}$ by relative rank at most $2\rho(R)$ by the inverse difference identity. Thus $(V+R')(U+R)^{-1}$ differs from the single block operator $V\widetilde U^{-1}$ by relative rank at most $\rho(R')+2\rho(R)$. Regularity of inversion on this open set gives the corresponding closure statement for $\Psi_0Q^{-1}$. This last operator differs from addition by relative rank at most $1-\rho(\Phi_0)$.

Finally the product Fourier transform on the two message factors exists since $p\nmid r$. The pairing is given by a primitive $r$th root raised to the coordinate dot product. Conjugation takes the permutation of a linear shear to that of its inverse transpose by change of variables. Thus local conjugation gives $(x,y)\mapsto(x-y,y)$ from addition. Applying addition, this reverse shear, then addition yields $(-y,x)$. A local negation completes exchange. Polynomial multiplication preserves the closure assertion for the bounded product, and rank errors add by telescoping. This contradicts the exchange lemma. $\square$

## 5. Why the exceptional charges matter

Take cyclic groups of even order, with $E$ the kernel of reduction modulo two. On a one-dimensional space use two scalar letters indicating the two residue classes. Sum the products of these indicators over parity patterns of even sum in the first row, using identities elsewhere. This is an exact projection accepting every zero-charge array and rejecting every array with charge outside $E$, even in characteristic two. There are two one-dimensional templates with zero error. Hence the theorem cannot allow arbitrary exceptional sets of density one half. In contrast, a large set of exceptions is harmless whenever a sufficiently large separating code exists at the stated error scale.

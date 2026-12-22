# Sparse derivative masks and smoothable simultaneous rank families

Use the matrix of order $j$ partial derivatives of a degree $D$ form, recording coefficients in the monomial basis. For a multilinear form its nonzero entries pair complementary subsets of supports, with no factorials. We give two constructions. The first isolates orders exactly. The second guarantees smoothability and encodes the answers by an invertible triangular transformation over the rationals.

## A polynomial bound for private masks

Consider the following squarefree encoding. A terminal is a designated subset of the letters. All terminals form an antichain, with sizes between two and $D-2$. Basic supports of size $D$ are of two types.

* Each ordinary support contains exactly two terminals partitioning it.
* Each selector support is $X\cup\{z\}$, with $|X|=D-1$. Its terminals are the addresses $A_i$ and their complements in the support. Each address consists of a nonempty initial segment of one ordered list and its own marker outside that list, distinct for different addresses. There is at least one address.

Assume every basic letter occurs in these supports. Coefficients are arbitrary, even indeterminates. At every interior order we want to retain just the entries pairing complementary terminals, up to direct sums with constant identity and zero matrices under invertible operations.

**Theorem.** For $b$ ordinary and $s$ selector supports it suffices to add at most
$$
 b\lfloor D^2/4\rfloor+s(D+1)(1+D+\tbinom D2)
$$
unit monomials with at most $D$ new letters per monomial. This holds simultaneously at all interior orders over the integers and after arbitrary scalar extension.

**Proof.** In each support take the complements of its minimal sets hitting all its terminals. These complements are the maximal terminal-free subsets. Each ordinary support needs one omission in each terminal. On a selector support a minimal set hitting just the addresses uses at most one list letter, since later letters hit fewer addresses. After that choice all unhit addresses require exactly their markers. Hence there are at most $D+1$ possibilities.

A minimal set hitting all terminals contains such a minimal address hitter. To hit the complementary terminals as well, it suffices that the chosen letters are contained in no address. This condition has a certificate of size at most two. A letter outside all addresses suffices, as do two distinct markers. With only list letters the last chosen letter suffices if the condition holds. With one marker and list letters, that marker and the last chosen list letter suffice. By minimality the full hitting set is the union of the address hitter and such a certificate. This proves the count.

For each distinct maximal terminal-free subset $S$ add a unit term on $S$ together with $D-|S|$ fresh private letters. Empty subsets need no term. Splitting the private letters in a partition produces an isolated unit entry since both indices identify the unique support. Otherwise the pure basic side is a nonempty subset of $S$. Every terminal-free basic index occurring in a support has such a partner, by maximal extension in that support. Each partner involving private letters has a single entry, so duplicate partners clear by subtraction. These dedicated columns clear every other entry on their basic rows, and dedicated rows do the same for their basic columns. Only partitions with terminals on both sides remain. For selector supports the side without $z$ contains an address and lies in another address, hence equals both by incomparability. For ordinary supports the claim follows from the two-terminal assumption. This proves the theorem.

For example an arbitrary binary matrix can use disjoint row and column terminals of sizes $k,D-k$ with one ordinary support per unit entry. To insert a common variable in many positions, take address rows and their matching complement columns in a selector support with that coefficient. Other rows may be fresh disjoint sets. A union of a fresh row with a matching complement contains no further terminal when the terminals form the stated antichain and the row letters occur in no other terminal. The count depends on supports, even when their downward closures are exponentially large.

## Smoothability with simultaneous rank recovery

Fix distinct odd indices $3\le k\le D-1$ and arbitrary matrices $M_k$ of sizes $m_k$ by $n_k$ over a polynomial ring over a field of characteristic zero. Assume positive sizes and a nonempty finite list. We construct a homogeneous squarefree form of degree $D$ linear in the matrix entries, with smoothable apolar algebra on **every** geometric fiber. Write $r_k$ for the specialized matrix ranks. There exist constants $a_j$ independent of the entries such that the derivative ranks are
$$
 h_j=a_j+\sum_k\left[\binom{D-k-1}{j-k}+\binom{D-k-1}{D-j-k}\right]r_k,
$$
where invalid binomial coefficients vanish. The full derivative rank sequence recovers every $r_k$. In fact its generating polynomial after subtracting the constant contributions is
$$
\sum_j(h_j-a_j)X^j=\sum_k r_k(X^k+X)(1+X)^{D-k-1}.
$$
The second binomial term contributes the reversed polynomial of the first in degree $D$. Since $k$ is odd, the factor $X^k+X$ has value $-2$ at $-1$. For the largest index divide by its displayed power of $1+X$ and evaluate at $-1$. This gives $-2r_k$. Subtract that summand and descend. Thus any finite number $l$ of matrices fits already in degree $2l+2$. This choice of indices matters because the reversed terms can contribute at earlier orders.

**Construction.** For each $k$ take a separate alphabet. Write $T$ for a set of $D-2$ letters and $P\subset T$ for $k-1$ of them. Identify sets with their squarefree products. Use a vector $V$ of $n_k$ new letters, another letter $z$, and distinct letters $w_p$ for $p\in P$. Make the following list of degree $D-1$ polynomials:
$$
 Tz,\qquad (T/p)w_p V_i\quad(p\in P,\ 1\le i\le n_k),\qquad
 T(M_k V)_l\quad(1\le l\le m_k).
$$
Join the lists across all indices. For each entry $G$ introduce a separate label $y_G$ (indexed by position even for duplicates). Set $F=\sum_G y_G G$. There are at most $\sum_k(1+(k-1)n_k+m_kn_k)$ monomials.

**Proof of the formula.** At a geometric point change the $V$ coordinates so the row span becomes the first $r_k$ coordinate forms. For each $p$ the full family involving $w_p$ still spans the same coordinate space. Thus the span of the list has a monomial basis. Its derivative closure $W$ is the span of all divisors of those monomials. Besides the fixed divisors from the first two groups, the last group contributes precisely
$$
 P V_i Q,\qquad i\le r_k,\qquad Q\subseteq T\setminus P.
$$
Indeed missing any $p$ puts the divisor into the second group, and divisors omitting $V_i$ already divide $Tz$. Contributions for different blocks are disjoint. This proves the first binomial count in degree $j$ for $W_j$.

Let $B$ be the differential polynomial algebra on the nonlabel letters modulo the operators killing every list member. Its degree $j$ dimension equals $\dim W_j$ by the perfect degreewise differential pairing, since killing all list members is equivalent to pairing to zero against all their derivatives of that degree. Order $j$ derivatives of $F$ using no labels consequently have dimension $\dim W_j$. Those using one label span $W_{D-j}$ and are independent of the first space by label degree. Two labels give zero. This proves the formula with $a_j$ obtained by setting all matrices to zero.

**Proof of smoothability.** The apolar algebra of $F$ is the differential polynomial ring modulo operators killing $F$. Its nonlabel part is $B$ and its one-label ideal has square zero. Pairing a one-label operator with an element of $B$ by applying their product to $F$ and taking the constant term identifies this ideal with the full dual $B^*$. Indeed any nonzero resulting polynomial from a one-label operator has some coefficient detected by further nonlabel differentiation, and the dimensions agree by summing the preceding counts. The pairing intertwines multiplication with the dual action. Hence the algebra is $B\oplus B^*$ with product
$$
 (b,f)(c,g)=(bc,bg+cf).
$$

In the adapted coordinates $B$ has as basis the squarefree divisors described above, a downward closed family $\Delta$. A free deformation with parameter $t$ is given by imposing $x_i^2=t x_i$ on the differential variables and killing the squarefree monomials outside $\Delta$. Reduction spans by the indicated basis. At nonzero $t$ the points $t\,1_S$ for $S\in\Delta$ satisfy the equations, and basis evaluations form a triangular matrix in size order with diagonal $t^{|S|}$. This proves independence over the polynomial parameter ring and splitting into distinct points off zero.

Adjoin the relative dual with square-zero multiplication throughout this free family. Each nonzero fiber becomes a product of dual number algebras, since the dual splits along the point idempotents. Each dual number algebra deforms freely to two points by the equation $v^2=s v$. In the space of multiplication tables on a fixed vector space the closure of split algebras is closed and invariant under basis change. It contains every nonzero fiber and hence the special fiber. This gives smoothability also in the given embedding, since any prescribed generating tuple lifts in a basis of the vector space and generation is open by the nonvanishing of a spanning minor.

This conclusion concerns the apolar algebras of the displayed labeled forms. The triangular encoding allows contributions at later orders. It gives no equality between the Waring rank of an arbitrary input form and a derivative rank.


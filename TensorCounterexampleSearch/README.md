# Integral tensor rank and counterexample search

A short decomposition can reveal an arithmetic witness even when it mixes several copies of a tensor. For $n$ direct summands and $h$ terms above their total flattening rank, [the recovery theorem](Copies.md) extracts exact decompositions at the flattening bound for at least $n-2h$ summands. The theorem applies to arbitrary integer three-tensors.

## Goldbach in one tensor

For each even $N=4,6,8,\ldots$ test every integer $2\le p\le N/2$. Test $p$ and $N-p$ for primality by trial division through their square roots. Output $N$ and halt if no test finds two primes. A representation always has a smaller or equal summand in this range. Thus the sole possible output is the least counterexample. The [executable search](Goldbach.md) also has a bounded mode.

Apply the construction below to this program, ignoring the input parameter. It gives a single integer tensor $T_G$ of split flattening rank $r$ such that

$$
R_{\mathbb Z}(T_G)=
\begin{cases}
r & \text{if Goldbach is false},\\
r+1 & \text{if Goldbach is true}.
\end{cases}
$$

Every length-$r$ decomposition supplies the least counterexample. More generally, any decomposition of the direct sum of $n$ copies with fewer than $nr+\lceil n/2\rceil$ terms supplies that same counterexample. Therefore a lower bound of $nr+\lceil n/2\rceil$ for **one** such sum suffices for Goldbach. We do not establish this lower bound for the unrestricted search.

There is an unconditional application. For a nonempty finite window of even targets the [explicit finite tensor](Goldbach.md) has distance to rank drop equal to the minimum number of unordered prime representations, counting changes only in the designated binary entries. For $100,102,\ldots,200$ that distance is three. The direct sum of $n$ copies of this window tensor has integral rank at least $nr_{\rm win}+\lceil n/2\rceil$, even though its rank over every nonzero commutative local ring is $nr_{\rm win}$. The finite tensors can be built directly. The unrestricted construction uses an effective Diophantine representation and gives no small numerical array.

## Other applications

* [Growth in grouped powers](Growth.md) gives a rational counterexample test for the Riemann hypothesis. For twin primes and Collatz the polynomial growth exponent of a single coordinate count records the number of pairs and the length of the terminating initial segment, respectively, allowing infinity.
* [Local solutions and projected products](Projections.md) treats rational feasibility, NP-completeness with ternary factors, the exponent of dense projections of matrix multiplication, and an equivalent computable bound on a single entry for Shannon capacity.
* [Direct sums](Copies.md) includes a Lean-checked quotient-space lemma. All main theorems are written arguments. The Python blocks give finite checks. These results do not settle the underlying conjectures or assert priority.

## From an enumerator to an integer tensor

Here is the common construction, including the details needed to recover outputs from **every** minimum decomposition at the bound. We use ordinary rank, the least number of outer products of three vectors over the specified ring. A grouped product tensors corresponding modes together. A split flattening is a matrix of vectorized slices with an integral left inverse.

**Theorem.** Given a computably enumerable relation $P(e,b)$ on integer inputs and fixed-length integer tuples, there is an effective fixed format and an integer pencil $T(e)$ with only one varying entry. Write $P_e$ for the output set. The third flattening is split of rank $r$. At one copy the integral rank is $r$ when $P_e$ is nonempty and $r+1$ otherwise. Every grouped product of $a\ge1$ members has rank at least $r^a$, with equality exactly when all output sets are nonempty. At equality exactly one first-two-mode matrix factor has a nonzero entry at the designated pivot. This entry is a sign. After sign normalization the matrix factors across slots. Each slot's pivot column contains $3b$ at designated positions for some $b\in P_e$. Every such tuple of slot outputs occurs. All these tensors attain the flattening bound over every nonzero commutative local ring and every nontrivial finite congruence ring.

### Arithmetic constraints

Use the [Davis–Putnam–Robinson–Matiyasevich theorem](https://math.mit.edu/~poonen/papers/aws2003.pdf) to obtain an integer polynomial $f(e,b,w)$ with $P(e,b)$ equivalent to the existence of integral $w$ making $f=0$. Integer signs and tuple coding can be expressed with differences, pairing and nonnegativity via four squares.

For each unknown $x$ among $b,w$ and one extra variable $t$, use stored variables $X,B,C,D'$ satisfying

$$
B^2+C^2+3(D')^2=9+6X^2,\qquad x=X/3.
$$

Every integer $x$ lifts by multiplying a representation of $1+6x^2$ by three in each coordinate. The positive exceptions to representation by the ternary form are $9^j(9l+6)$, by [Blackwell, Durham, Thompson and Treece, Theorem 1(b)](https://arxiv.org/pdf/1508.02694). The target is one modulo three.

Conversely, every rational solution has all four stored coordinates in $3\mathbb Z_{(3)}$, where denominators in $\mathbb Z_{(3)}$ are prime to three. Divide the coordinates by three, writing $b',c',d'$ for the last three. The three-adic valuation of $(b')^2+(c')^2+3(d')^2$ is the minimum of the three term valuations since $-1$ is a nonsquare modulo three and the last valuation has opposite parity for nonzero terms. If $x$ had negative valuation, $1+6x^2$ would have odd valuation and leading unit two modulo three. An odd minimum on the left has leading unit one. Hence $x$ and then all three other divided coordinates are integral at three. In particular integer stored coordinates give integer divided coordinates.

Impose also
$$
(2t-1)(5t-1) f(e,b,w)=0
$$
after substituting divided coordinates and clearing fixed denominators. At integral points the two auxiliary factors are nonzero. Conversely every integral witness lifts with $t=0$. Over $\mathbb Z[1/2]$ take $t=1/2$ with $(b',c',d')=(1/2,3/2,0)$ for this variable, and over $\mathbb Z[1/5]$ take $t=1/5$ with $(2/5,0,3/5)$. Set all other divided inputs except $e$ to zero with triples $(1,0,0)$. At least one of two and five is invertible in each local ring. Finite congruence rings follow from the Chinese remainder theorem.

### Slices and products

Apply the explicit [binary slice construction in Section 1](Projections.md) to these cleared equations. Use one extra ordinary variable $\iota$ for the parameter, fixing it only by replacing the exceptional slice $D$ there by $D_e=D+eE_{\iota 0}$ and omitting the unit $E_{\iota 0}$ from the list. Retain $E_{0\iota}$ and the tie for $\iota$. This imposes $M_{\iota 0}=eM_{00}$. Supply the circuit with copies of $\iota$ as needed. Elimination still splits the flattening and the exceptional slice is still the sum of its first column and $E_{0u}$. In a normalized outer product with pivot one the two factors can each be normalized to have coordinate zero equal to one. Their ordinary coordinates agree by the ties, the slack coordinates vanish, and the remaining equations are precisely the cleared circuit. Such a product replaces $D_e$ by a triangular basis change. Intermediate gate values are polynomials over the integers in the stored coordinates and $e$. Thus for fixed $e$ **all** normalized rational products are integral at three and coincide modulo three.

The split flattenings tensor together. At the lower bound write the flattening as $LY$, where $L$ lists the first-two-mode products and $Y$ is square. A left inverse of the flattening gives a left inverse of $Y$, hence a two-sided inverse by determinants. Thus the products form a split integral basis and remain independent modulo three.

Suppose a rational outer product $fg^t$ in this product slice space has pivot one, with both all-zero coordinates normalized to one. Restrict all but one slot to zero in both indices, obtaining a normalized single-slot matrix $xy^t$. Next fix all other row indices arbitrarily while keeping their column indices zero. Contraction produces $hy^t$ in the same single-slot space. The pivot equations give $h_u=h_0$ and zero slack coordinates. The ties give $h_l=h_0 y_l=h_0 x_l$ at every variable. Hence $h=h_0 x$. Repeating in each slot gives the exact product factorization of $f$, and interchanging rows and columns gives that of $g$.

Divide each basis member of nonzero pivot by that pivot over the rationals. By factorization all resulting matrices have the same reduction modulo three. Thus before division those members reduce to multiples of a single vector. Independence permits at most one. The pivots generate the unit ideal since the slice space contains the product of the exceptional slices. Therefore exactly one pivot is nonzero and it is a sign. Its normalized slot restrictions are integral, so reading the stored outputs and dividing by three gives the promised witnesses. Conversely any tuple of witnesses gives a product of the triangular bases, and the same argument gives the claimed local upper bounds. This completes the proof.

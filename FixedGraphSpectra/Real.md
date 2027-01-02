# Succinct real feasibility in the dimension of one cubic graph

Fix any girth requirement $g\ge3$. There is a finite connected simple cubic graph $X$ with girth at least $g$ and a positive integer $Q$ for which the following language of binary dimensions is $\mathrm{succ}\exists\mathbb R$-complete under polynomial-time many-one reductions,
$$
 \{D\ge1:M_X(D)\ge QD-22\}. \tag{1}
$$
Here $M_X(D)$ maximizes total rank of complex orthogonal projections with zero products on edges. Zero ranks are permitted. The normalized supremum is the known integer $Q$ and for every $D$,
$$
 2\le QD-M_X(D)\le 66+10Q.
$$
On the hard inputs the only deficits are 22 and 33. A second fixed graph has the same completeness for a one-unit decision about the least ambient dimension at a given common rank. Its projective rank is an explicit unattained rational.

The Boolean [fixed-graph theorem](Spectra.md) works across fields. Here the extra power comes from reading a real number at each individual grid site. We make no separation assumption about the two complexity classes.

## 1. From a succinct instance to a single rank

Use the bounded complete problem of van der Zander, Bläser and Liśkiewicz, [The Hardness of Reasoning about Probabilities and Causality, Lemma 6.4](https://arxiv.org/pdf/2305.09508#page=6). Seven Boolean circuits on the same $M$ address bits with $N$ output bits describe lists of equations on variables in $[-1/8,1/8]$. One circuit supplies the index for a constant $1/8$ equation, three give the indices for an addition and three for a multiplication. Use a fixed encoding of the circuits with explicit input and output lists so $M,N$ are at most its length. Padding to such an encoding costs polynomial size. Reject malformed encodings.

For an instance string $x$ take the integer $t$ with binary expansion $1x1$. Over $[t]=\{0,\ldots,t-1\}$ we can now specify the following predicates by deterministic machines running in polynomial time in unary $t$.

* The string is well formed.
* Index $i$ receives a constant equation.
* The triple $(i,j,k)$ occurs in the addition list, or in the multiplication list, respectively.

Indeed $2^M,2^N\le t$, so simply scan the circuit addresses, evaluating the circuits. Positions outside the index range are ignored. Require $t\ge3$. Use [Grid, §§3–4](Grid.md) for the relations, requiring the well-formedness bit. On another axis use one real table $a$ with values in the stated interval. Guard the equations
$$
 a(i)=1/8,\qquad a(i)+a(j)=a(k),\qquad a(i)a(j)=a(k)
$$
by the corresponding predicates, reading each occurrence from the same master table. These are finite rational star-polynomial conditions on unitaries. In particular the table can be the Hermitian part of a unitary divided by eight. The grid forces that part to be diagonal, ruling out spurious solutions by noncommutative assignments.

We have produced a fixed system with a designated product $B$ of commuting projections. Every positive-dimensional solution has $\operatorname{rank} B\ge1$. Equality holds for some solution in dimension $m$ exactly if $m=t^d$ for an encoded feasible instance and the fixed number of axes $d$. Both directions follow from the grid theorem. The Boolean and real tables on the grid extend to witnesses by independent choices of permutations, signs and diagonal phases.

## 2. Keeping the cost bounded at every order

Use a new sign $S$ with $A=(I+S)/2$ and require it to commute with all generators. Work throughout with unitary variables, imposing the sign condition by $S^2=I$ and likewise for all other signs in their own branches. In the $A$ sector impose the preceding grid system. In the complementary sector impose the cyclic system of [FR, §2](../MeasurementExtremaAndRankProfiles/rank.md), with bad projection $B_0$. Explicitly, for products $U,V$ of two signs each and signs $W,K$ use
$$
 UVU^{-1}=V^2,\qquad K=VWV^{-1}W,\qquad B_0=(I+K)/2 .
$$
Its minimum loss is one in positive odd dimension and two in positive even dimension. Squaring permutes the spectrum of $V$ so $W$ cannot conjugate $V$ to $-V$, and the determinant of $K$ forces its negative rank even. Translation and doubling on an odd cycle with alternating $W$ lose one dimension. Use two odd cycles in even dimension.

Form a list of polynomial residuals, using the left multiple by $A$ or $I-A$ of each sector equation's difference. Include **seven** copies of each equation residual, including the global sign and commutation conditions. Add two copies of $AB$ and three copies of $(I-A)B_0$. Let $C(m)$ minimize the sum of their ordinary ranks on $m$-dimensional unitaries. The pure cyclic choice costs at most six, so every minimizer satisfies all the equations exactly. The two sectors then give an orthogonal direct sum. Every nonempty grid sector costs at least two and every nonempty cyclic sector at least three. Consequently
$$
 2\le C(m)\le6,\qquad
 C(m)=2\ \Longleftrightarrow\ m=t^d\text{ for a feasible instance}.
$$
For odd $m$ outside this set the cost is exactly three.

## 3. The two graphs

Apply NuShen's [Boundary Domains II, Corollary 17.4](https://github.com/NuShen1337/Math/blob/2c8e1cd5915f674b67f8ca016aede3349c0ffa0a/Boundary-Domains/II/paper.pdf#page=31). At zero threshold its normalized loss in dimension $11m$ is exactly $C(m)/m$. The factor eleven in the physical dimension matters. Add sufficiently many isolated vertices so the resulting integer cap exceeds 66 and there are at least eleven added vertices. This raises the normalized optimum and cap equally at every dimension. Apply the same paper's Theorem 8.1, which passes to a connected cubic graph with the prescribed girth while adding a nonnegative integer to both. Thus for $X$ and its final cap $Q$ we have $M_X(1)\ge11$ and
$$
 \delta(11m):=11Qm-M_X(11m)=11C(m).
$$
For any $D>0$, direct sums give $11\delta(D)\ge\delta(11D)\ge22$. Padding from the preceding multiple of eleven with zero projections gives $\delta(D)\le66+10Q$ including the first ten dimensions. The map $x\mapsto D_x=11t^d$ takes polynomial time on binary inputs. Its two deficits are 22 and 33. This proves hardness in (1).

For $n=|V(X)|$ adjoin a private clique of size $n$ matching the vertices of $X$, each member joined to all vertices of $X$ except its match. Add one more vertex joined precisely to $X$. For this graph the least complex ambient dimension $P(r)$ with common projection rank $r$ satisfies by [FR, §1](../MeasurementExtremaAndRankProfiles/rank.md)
$$
 P(r)=nr+\min\{D:M_X(D)\ge r\}.
$$
It follows that $P(r)/r$ has unattained infimum $n+1/Q$ with
$$
 2\le QP(r)-(Qn+1)r\le 11Q+65 .
$$
For the upper bound use the failure at the preceding dimension, with $M_X(0)=0$. At $r_x=QD_x-22$ no smaller order than $D_x$ suffices since $Q>66$. Order $D_x+1$ always suffices by direct sum with dimension one, adding at least eleven. Thus
$$
 P(r_x)=nr_x+D_x+1_{\{x\text{ infeasible or malformed}\}} .
$$
In particular the language $QP(r)-(Qn+1)r\le22$ is hard for the same class.

## 4. Membership

Both languages are in $\mathrm{succ}\exists\mathbb R$. For the second, use the ambient bound $\lfloor((Qn+1)r+22)/Q\rfloor$, padding with zeros if needed. Split entries into real and imaginary parts, require self-adjointness and idempotence and impose the edge products entrywise. The rank of a projection is its trace. Require the total trace lower bound or individual trace equalities as appropriate.

For precision about succinctness, in ambient dimension $D$ these existential systems admit formula trees with polynomially many nodes in $D$ and a polynomial-time local description in $\log(2+D)$. Use blocks indexed by equation type, vertices and row and column addresses. Use balanced trees over the middle index for matrix products, and over vertex and diagonal indices for traces. Round index ranges to powers of two, padding sums with zeros and conjunctions with tautologies. Use fixed templates for complex products and variable indices formed by concatenating vertex, part and entry addresses. Integer constants have linear bit length in $\log(2+D)$ and can use binary doubling by multiplication by two and addition of the next bit. Thus a block tag, its indices and a path in a sum, conjunction or local template determine the gate, parent and children by operations polynomial in the binary input length. Equivalently number blocks consecutively with equal padded sizes, with the joining tree first. This gives polynomial-size Boolean description circuits constructible in polynomial time. Only the dimension varies. This proves membership and completes both classifications.

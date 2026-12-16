# Simultaneous universality of optimal tensor decompositions

*Research note for independent review. The results below are conditional on the component theorems identified in Section 1.*

We construct a binary tensor whose normalized rank-one matrices in the slice space recover a prescribed affine scheme. The same tensor tests solvability over local rings and over the integers by attainment of a rank bound. A second construction fixes the tensor and supplies an optimal integral decomposition in advance. Deciding which integers occur in one marked position among all optimal decompositions is then computably enumerable complete. We apply the fixed construction to strict rational lower bounds for Shannon capacity.

## 1. One tensor for a system of polynomial equations

Let $X$ be an affine scheme of finite presentation over $\mathbb Z$. Concretely, $X(R)$ is the set of simultaneous solutions of a finite list of integer polynomial equations in a commutative ring $R$. Use rings with identity and $1\ne0$. Let $T^{[a]}$ denote the tensor power with corresponding modes grouped into three modes. Write $\operatorname{rank}_R$ for the least number of simple terms with factors over $R$.

**Theorem A.** For any $0<\epsilon<1$ there is a binary three-way tensor $T$, a split third flattening of rank $r$, and a distinguished matrix entry called the pivot, with the following properties for every $a\ge1$.

**1. Exact geometry.** In the matrix slice space of $T^{[a]}$, the scheme of rank-one matrices normalized to have all-pivot entry one is isomorphic over $\mathbb Z$ to $X^a$. Here the power is a Cartesian product over $\mathbb Z$. This identifies families of solutions, including infinitesimal ones.

**2. Arithmetic.** For every nonzero commutative local ring $R$, and also for $R=\mathbb Z$,

$$
\operatorname{rank}_R(T^{[a]})=r^a\quad\Longleftrightarrow\quad X(R)\ne\varnothing.
$$

This includes fields, the $p$-adic integers and local rings with nilpotents. The equivalence also holds for finite products of these rings.

**3. Cost of failure.** Over a field or the integers, if $X(R)$ is empty then

$$
\operatorname{rank}_R(T^{[a]})-r^a\ \ge\ \lceil aP^{a-1}/2\rceil
\ \ge\ (r^a)^{1-\epsilon}\qquad(a\ge\lceil4/\epsilon\rceil),
$$

where the first bound holds for all $a$ and $P$ is chosen in the proof. Over each field the geometric border rank is always $r^a$. Over each field and the integers the asymptotic rank of $T$ is $r$.

**4. Optimal decompositions.** Each point of the chart in part 1 extends to a basis of simple slice matrices over $R$, hence to an optimal decomposition, for the rings in part 2. Conversely, any term in a length-$r^a$ decomposition whose matrix factor has unit pivot yields a point of that chart after normalization. There can be many completions of the same point.

**5. Geometric realization.** On any fixed smooth connected projective complex curve of genus at least two with a fixed degree-one determinant, $X_{\mathbb C}^a$ occurs as a specified chart of an incidence locus of stable bundles defined by the existence of a nonzero map. Ranks and bundles can vary. There is also one fixed polarized surface on which the connected components of a projective closure of $X_{\overline{\mathbb Q}}^a$, after extension to $\mathbb C$, occur individually as entire stable-bundle moduli components. The original affine scheme is recovered on the corresponding open pieces.

### Supporting results

From *Finite observations and exact witnesses* we use Theorem 1 and Sections 2–5 of *Optimal binary tensor decompositions and Hom incidence on a fixed curve* (Incidence), and Lemma 5, Theorem 6 and Lemma 7 of *Tensor rank above certified border rank over fields and the integers* (Rank). For the surface we use the main theorem of *One polarized surface for all projective schemes over algebraic numbers*. The surface realization is separate from the fixed-curve construction.

### Proof

**Two blocks.** Use Incidence to form $A=A(X)$ of split slice rank $u$ with its distinguished pivot. On the pivot-one chart the matrix is an outer product with both pivot coordinates one. Its entries in the pivot column record all original variables. The kernel of the pivot functional has a fixed simple basis. Replacing the exceptional slice by any normalized witness therefore gives a simple basis by a triangular change of coordinates over any ring. The chart in power $a$ is $X^a$, and the corresponding replacement in each slot completes every point.

Use a variant of Rank, Theorem 6, to form $B$ of split slice rank $v$. We need

$$
\operatorname{rank}_{\mathbb Z}(B)=v\iff X(\mathbb Z)\ne\varnothing,\qquad
\operatorname{rank}_R(B)=v\quad\text{for every local ring }R.
$$

Here is the modification for general local rings. In the auxiliary equations of that theorem use $(2t-1)(5t-1)f=0$ for each original equation $f=0$. Neither factor can vanish at an integer. Keep the storage and the normalization modulo three unchanged. The storage equation before scaling is $b^2+c^2+3d^2=1+6x^2$. For $t=1/2$ use $(b,c,d)=(1/2,3/2,0)$. For $t=1/5$ use $(2/5,0,3/5)$, since $4+27=25+6$. For each zero input use $(1,0,0)$. These give normalized points over $\mathbb Z[1/2]$ and $\mathbb Z[1/5]$, respectively, after the prescribed scaling by three and denominator clearing. At least one of 2 and 5 is a unit in any local ring, so a triangular basis replacement works there. The argument forcing integral normalization is unchanged. Rational stored inputs still reduce to zero modulo three by Rank, Lemma 5. The reductions of gate values are then fixed. All simple basis candidates with nonzero rational pivot have proportional reductions modulo three, so at most one can occur in a unimodular basis. Its pivot must divide one. This recovers an integral solution, and every integral solution lifts by the same storage lemma.

**Assembly.** Put $h=u+v$, choose an integer $L\ge4/\epsilon$, set $P=(2h)^L$ and take

$$
T=I_P\oplus A\oplus B,\qquad r=P+h,
$$

where $I_P$ is the sum of $P$ disjoint scalar unit tensors. Direct sums use disjoint coordinates in all three modes. The pivot is in $A$. Every grouped power is a direct sum indexed by words in the blocks. Rank-one matrices with all-pivot entry one lie entirely in the all-$A$ block. Indeed every entry is the product of the corresponding pivot-column and pivot-row entries, and both vanish outside that block in their respective directions. This holds over every test ring, proving part 1 scheme-theoretically.

**Local necessity.** Write the flattening as $M=SY$ for a decomposition of length $r^a$, where the columns of $S$ are vectorized simple matrices. A left inverse for $M$ makes the square matrix $Y$ left invertible, hence invertible over a commutative ring. Thus the matrices are a basis of the slice module. Their pivot entries generate the unit ideal because that module contains a matrix with pivot one. Over a local ring at least one pivot is a unit. Part 1 gives a point of $X^a$, hence of $X$. This unit argument alone would fail over the integers.

**Sufficiency and completion.** An $R$-point supplies a simple basis of $A$ and the construction above supplies one of $B$ for each stated ring. For an $a$-tuple use its respective point in each copy of $A$ and tensor the completed bases of $T$. This extends the specified normalized matrix. Finite products work coordinatewise. The lower bound follows from splitness, or reduction to a residue field.

**Failure and amplification.** If $X(\mathbb Z)$ is empty, count the $aP^{a-1}$ blocks with one $B$ and scalar units elsewhere. Each has integral rank above its flattening rank. For a field with no point count the corresponding blocks containing one $A$. Rank, Lemma 7 gives half the count as a lower bound for the additive defect. Its field version follows by doing all the span and projection arguments over that field in place of $\mathbb Q$ and taking decomposition coefficients in the same field. This step avoids assuming tensor rank additivity. Since $r\le2P$ and $P^{\epsilon/2}\ge2$, we have $P\ge r^{1-\epsilon/2}$. For $a\ge4/\epsilon$, $(a-1)(1-\epsilon/2)\ge a(1-\epsilon)$ and $a/2\ge1$. This proves the estimate and the missing integral necessity.

Both blocks admit the integral polynomial degenerations of the cited constructions, with leading coefficient at degree two. Give each scalar unit the same degree by multiplying it by the square of the parameter. The combined polynomial has at most $r$ simple polynomial terms. Taking degree $2a$ in its grouped power bounds the rank by $\binom{2a+2}{2}r^a$ by distributing degree among the three factors. Splitness gives the lower bound. The degeneration gives border equality over fields, and the coefficient bound gives asymptotic equality.

Apply Incidence to the all-$A$ chart for the curve assertion. For the surface take a projective closure over $\overline{\mathbb Q}$ and apply the fixed-surface result separately to each connected component. An affine open need not itself be an entire projective component. This proves Theorem A.

## 2. A fixed tensor with one variable integer

**Theorem B.** There is a single finite binary three-way tensor $U$ of known integral rank $s$, with an explicit optimal integral decomposition, and two fixed row indices $0,i$ and a fixed column index $0$, having the following property. For an integer $m$, ask whether some optimal integral decomposition contains a term $x\otimes y\otimes z$ with

$$
x_0=y_0=1,\qquad x_i=m.
$$

The set of successful $m$ is complete for computably enumerable sets under computable many-one reductions. Every $m$ succeeds over every field and every nonzero commutative local ring, with $m$ interpreted in that ring. The same holds over every finite congruence ring. Only the marked integer varies. The array, optimal length, pivot, and marked position are fixed.

**Proof.** Choose a computably enumerable complete subset $K$ of the integers, for instance codes of halting program-input pairs with a known halting example. By the [Davis–Putnam–Robinson–Matiyasevich theorem, as presented in Poonen's notes, Theorem 6.4](https://math.mit.edu/~poonen/papers/aws2003.pdf), there is a fixed integer polynomial $f$ with

$$
m\in K\iff \exists w\in\mathbb Z^d\quad f(m,w)=0.
$$

Use the Incidence block alone for the affine scheme $Y$ defined by

$$
(2t-1)(3t-1)f(m,w)=0.
$$

Retain $m$ as an input wire. Over the integers the auxiliary factors never vanish. Fix a known member and enumerate certificates until one is found. This supplies an integral point, so a minimum decomposition is constructible once and for all. In any optimal decomposition the simple matrix factors form a basis by splitness. A marked term therefore gives a normalized point of $Y$ whose $m$-coordinate is exactly the specified integer. Conversely such a point extends by triangular replacement to an optimal decomposition with that term. Any pivot-one factorization may be normalized to $x_0=y_0=1$ by reciprocal unit scaling. This proves the equivalence. One can also enumerate decompositions and check the identities directly.

Locally set $t=1/2$ or $1/3$, whichever exists, and set $w=0$. The same basis replacement works for every marked value. Finite congruence rings follow by the Chinese remainder theorem. In power $a$ the all-pivot chart gives $a$ independent copies, so a single term with $a$ prescribed slot coordinates exists exactly when all $a$ integers belong to $K$ over $\mathbb Z$.

Theorem B uses only the Incidence block and the classical representation theorem. The numerical rank is known in advance. The undecidable problem concerns the range of a coordinate among optimal integral decompositions.

## 3. Two links to information theory

**All block lengths at once.** There is a computable encoding $m(G,q)$ of a nonempty finite graph and a nonnegative rational threshold such that

$$
\Theta(G)>q
\quad\Longleftrightarrow\quad
U\text{ has an optimal integral decomposition marked by }m(G,q).
$$

Indeed, use the program that enumerates $n=1,2,\dots$ and halts when $\alpha(G^{\boxtimes n})>q^n$. Each test is finite and exact. Concatenation gives $\Theta(G)=\sup_{n\ge1}\alpha(G^{\boxtimes n})^{1/n}$, so the program halts exactly for that strict inequality. Use its program-input code in Theorem B. In particular the capacity is the supremum of the successful nonnegative rational thresholds. This reduction runs from capacity to the marked problem. It gives neither undecidability nor an algorithm for general capacity. The Diophantine auxiliary witnesses need not be unique.

**Exact finite witnesses.** For a Boolean circuit with $c$ accepting inputs, impose idempotence on each bit, the gate equations and acceptance. Over $\mathbb Z$ the resulting scheme consists of $c$ disjoint copies of $\operatorname{Spec}\mathbb Z$, since the gate values are forced. The normalized chart at power $a$ therefore has $c^a$ complex points. Theorem 1 of *The same finite witnesses in a channel, a tensor and an incidence locus* realizes the same assignments as exactly the nonidentifying settings of a bank of three-output experiments. Independent copies give the Cartesian power. For a graph at a specified length $n$, let the circuit check whether the chosen subset is a zero-error code of size $R^n+1$ for a given baseline alphabet of size $R$. Each code gives exactly one assignment. For the five-cycle at $R=2$ and $n=2$, this gives ten assignments and $10^a$ complex chart points. This counts normalized witnesses. A single witness can extend to several optimal decompositions.

Conversely any bounded fan-in Boolean circuit admits a finite graph with exactly $c$ one-use codes beating a specified baseline by one. Take a clique for each local constraint, with one vertex for each satisfying assignment to its wires. Include unary Boolean constraints for all inputs and a constraint for acceptance. Connect vertices in different cliques when they disagree on a shared wire. With $k$ cliques, an independent set of size $k$ is exactly a consistent choice of one local assignment per constraint. Add a disjoint independent set of $k-1$ vertices and join all its vertices to the original graph. It supplies the baseline and creates no further size-$k$ codes. Redundant true constraints can ensure $k\ge2$. This last construction says nothing about larger block lengths.

## 4. Scope

These results distinguish exact solution spaces, feasibility, and numerical costs. A construction preserving the first can often give the second by taking nonemptiness. The reverse implication needs a separate proof. Neither operation alone determines a sharp cost. The deletion-channel dispersion identity, optimal control laws, metric distortion bounds and rectangular multiplication estimates require their own quantitative arguments. A stronger theory would need operations that transport objectives, distances and error bounds along with feasible solutions.

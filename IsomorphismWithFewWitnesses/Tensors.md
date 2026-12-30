# Few witnesses for tensor comparison with a solvable identity component

This is a written mathematical argument for review. It uses the [graded section lemma](../FiniteFieldTensorEPAudit/circuits.md) and elementary linear algebra to separate the action of the connected unipotent radical from finite components. The finite component group can be nonsolvable. The proof does not require selectors for finite simple groups.

## 1. Statement

Work over an explicitly presented finite field $k=\mathbb F_q$, where $q=p^f$, with a binary prime and a dense irreducible field polynomial. The input gives two compatible lists of dense tensors on named spaces, allowing repeated spaces and dual slots. The change of basis on a space is shared by all its occurrences and acts by inverse transpose on dual slots. Allow simultaneous conditions $\prod_i\det(g_i)^{a_i}=\delta$ with signed binary exponents and nonzero targets. Charge all space dimensions, slots and entries in the input length $N$. This includes ordinary and special-linear tensor comparison.

Use homogeneous determinant targets equal to one for the source stabilizer scheme. Let $H$ denote its geometric reduction, $C=H^\circ$ its identity component, $U=R_u(C)$ the unipotent radical and $F$ the $q$-power Frobenius. Put

$$
d=\dim C,\qquad b_F=|(H/C)^F|.
$$

Here $b_F$ counts geometric components fixed by Frobenius. It equals $[H(k):C(k)]$ by Lang's theorem. The total number of geometric components may be much larger.

**Theorem.** Fix an integer-valued polynomial bound $B=B(N)\ge 1$. Suppose on positive instances the stabilizer scheme is smooth, $C$ is solvable, and $b_F\le B$. Then there is a uniform polynomial-time verifier with no accepting words on negatives and between one and $b_F$ accepting words on positives. In particular the comparison has a FewP verifier, and a UP verifier when $b_F=1$. Smoothness can be replaced by a uniquely verified value of $d$ on positives.

When the hypotheses are promises, this is a promise result. No test recognizing all promised inputs is required. The verifier always requires an actual feasible comparison at its last step. It needs neither the order of $H(k)$ nor the number of its components. For a smooth stabilizer the linear equations at the identity give $d$, using $I+\epsilon X$ with $\epsilon^2=0$. The dual derivative is $-X^t$ and the determinant derivative is $\operatorname{tr}X$. Keep the original determinant exponents over every extension field.

The idea is to certify the flags of successive $U$-fixed spaces. A triangular subgroup obtained from such flags can still contain elements outside $C$. We recover the fixed spaces using the dimension of the span of an orbit over the **prime field**, taking vectors over $k$ and their images over a much larger extension.

## 2. A rank test for a hidden subspace

Let $V,Y$ be finite-dimensional $\mathbb F_p$-spaces, $\dim V\le a$, and let $\mathcal R\subseteq\operatorname{Hom}_{\mathbb F_p}(V,Y)$ be a linear space given by a basis. Write $\mathcal R W$ for the span of the images of all vectors of $W$ under all maps in $\mathcal R$. For $c\ge 0$ set $h=c+1$ and $e=\lceil\log_2(ha+2)\rceil$.

**Lemma.** If a subspace $W\subseteq V$ satisfies

$$
\dim \mathcal R W\le c,\qquad
\dim \mathcal R v>eha\quad\text{for every }v\in V\setminus W,
$$

one can recover $W$ by polynomially many field operations in the displayed dimensions and $c$, using a fixed field model of degree $e$ over $\mathbb F_p$.

**Proof.** Extend scalars to $E=\mathbb F_{p^e}$. Starting at zero, construct

$$
T:V_E^h\longrightarrow Y_E,\qquad
T(x_1,\ldots,x_h)=\sum_i T_i x_i,\quad T_i\in\mathcal R_E .
$$

For each basis map in a single position, with zeros elsewhere, test whether the resulting map $D$ sends $\ker T$ into $\operatorname{im}T$. If it fails, some $T+tD$ has larger rank. Indeed in bases making $T$ an identity block and zeros, $D$ has a nonzero entry in the complementary block. The minor adjoining that row and column to the identity has nonzero linear coefficient in $t$. Its degree is at most $ha+1$, so testing $ha+2$ distinct scalars suffices. Repeat with the first successful change. There are at most $ha$ increases.

At termination, for every $x\in\ker T$ and every position $i$, one has $\mathcal R_E x_i\subseteq\operatorname{im}T$. Expand $x_i$ in a prime-field basis of $E$. If one coefficient vector $v$ lies outside $W$, the corresponding coefficient projection of $\operatorname{im}T$ contains $\mathcal R v$. This contradicts $\dim_{\mathbb F_p}\operatorname{im}T\le eha$. Thus $x_i\in W_E$.

Conversely, for $w\in W$ the $h$ vectors $T_iw$ lie in $(\mathcal R W)_E$ of dimension at most $c$. A nonzero dependence gives a tuple in $\ker T$ whose entries are the corresponding multiples of $w$. The projections of the kernel therefore span exactly $W_E$. Take their span and intersect with $V$. The procedure terminates even without the gap assumptions. $\square$

## 3. The finite calculations used below

Use a polynomial clock on all branches. Check $0\le d\le n^2$ for a supplied dimension, where $n$ is the total named dimension. Use fixed field models, echelon bases, splittings of flags, orderings and zero padding throughout. For a description of the arithmetic with unique certificates and the following section procedure see [Arithmetic and graded sections, Sections 1–3](../FiniteFieldTensorEPAudit/circuits.md). The dependence here is on those sections alone.

* Finite extensions of polynomial degree, decompositions of reduced commutative algebras and all field embeddings used below have polynomial-size arithmetic transcripts. Factor lists are complete, sorted and verified by multiplication and primality or irreducibility tests. The extension rules in Section 1 use prime-power towers and tensor products for coprime degrees, always choosing the first eligible factor. This permits variable characteristic. Every auxiliary transcript, including one used in a failing comparison of numbers, must verify. An invalid transcript rejects the whole word.
* With flags on each space, write $J$ for the strictly block upper triangular algebra in adapted coordinates. The strict kernel consists of the elements acting identically on the grades. The section procedure gives generators and order of its intersection with the tensor stabilizer. In brief, assign opposite level orders to primal and dual blocks so $u-1$ raises levels for $u\in 1+J$. On the subgroup fixing all earlier tensor levels, displacement at the next level is an additive homomorphism. Start with the prime-field coordinates refining the powers of $J$. To kill a displacement coordinate, use the last generator of nonzero image to clear the earlier images, then drop that generator. The surviving leading positions stay independent and the order falls by precisely $p$. Thus this also gives the actual generating list needed here.
* For a commutative reduced unital graded block algebra $A$ and a fixed invertible graded map $r$ to matching target grades, the section procedure counts the maps in $r A^\times$ that admit a lift. The proof uses the prime-field displacement spaces above. At each level it averages a projection onto the displacement space over the remaining homogeneous scalar group of order prime to $p$. This is implemented by retaining precisely the trivial characters on that group, using monomial equations on products of field units. Thus the test needs no guessed choice of a successful scalar or of a lift. For source and target splitting matrices $S,T$, a character $\theta$ has scalar target $\delta/\theta(TrS^{-1})$. This includes the change of basis on each side. In the self-comparison count with $r=1$, multiply the number of liftable graded maps by the strict kernel order to count actual maps.

All coordinates of every map are charged in the dense model. Operations on the tensor coordinates and on pairs of these coordinates use polynomial dimension even with variable arity. A zero-dimensional slot removes its table constraint, and a scalar table must agree. Empty named spaces have determinant one. Discard them and decide the case of total dimension zero directly.

## 4. Extension sizes and the number of components

Let $n\ge 1$ be the total dimension, $a=nf$, $c=Ba$, and take $h,e$ as in the lemma. Use matrix and inverse matrix variables in affine space. Take $s$ scalar equations for the stabilizer including the inverse equations, and an upper bound $D\ge 2$ on their degrees. Such bounds are immediate from tensor arities and the sums of dimension times absolute exponent in the determinant conditions. In particular $s$ and the bit length of $D$ are polynomial. Set $\Delta=D^s$.

The sum of the degrees of the geometric components of $H$ is at most $\Delta$. Further affine linear cuts do not increase that bound. A variety of dimension at most $j$ with this degree sum has at most $\Delta Q^j$ points over $\mathbb F_Q$, even if individual components are defined only over the algebraic closure. These are the cumulative Bézout and point bounds of [Lachaud and Rolland, Theorems 1.1 and 2.1](https://arxiv.org/pdf/1405.3027#page=3). In particular, a subgroup of $H$ defined inside it by linear conditions and missing some point of $C$ has at most $\Delta Q^{d-1}$ points. It contains no entire translate of $C$, since multiplying by the inverse of a point of that translate would give $C$. For $d=0$ a cut missing all components is empty.

We use the structure of solvable groups over a perfect field and Lang's theorem as in [Milne, Algebraic Groups, Chapters 14, 16 and 17](https://www.jmilne.org/math/Books/iAG2017.pdf). The group $U$ is split unipotent, and $C/U$ is a torus of rank $r\le n$. Over $\mathbb F_Q$ one has

$$
|U(\mathbb F_Q)|=Q^{\dim U},\qquad
|C(\mathbb F_Q)|\ge Q^d(1-Q^{-1})^n\ge Q^d/2
\quad(Q\ge 2n).
$$

Indeed the split series gives the first count and Lang's theorem gives surjectivity on points to the torus. Its order is the absolute determinant of $QI-\sigma$ for a finite-order action on its character lattice, by diagonalizing the lattice map in Smith form. The determinant is prime to $p$ and each eigenvalue of $\sigma$ has modulus one.

Choose prime extension degrees $m$ so large that $Q=q^m$ satisfies

$$
Q\ge 2n,\qquad Q>2B\Delta,\qquad Q/\Delta>p^{eha}.
$$

For instance take $m>eha+\lceil\log_2(4B\Delta(n+1))\rceil$. We need several such primes because a field extension can introduce additional rational components.

Put $P=H/C$ and $L=(1+\lceil\log_2\Delta\rceil)^2$. We have $|P|\le\Delta$ and $|\operatorname{Aut}(P)|\le |P|^{\lceil\log_2|P|\rceil}$ by choosing generators one strict enlargement at a time. Thus at most $L$ primes divide the order of the action of $F$ on $P$. Take the first $2L+1$ primes above the displayed threshold. Their sizes are polynomial by the prime number theorem, and trial division suffices. For at least $L+1$ of these primes,

$$
P^{F^m}=P^F,\qquad
[H(\mathbb F_Q):C(\mathbb F_Q)]=b_F\le B.
$$

The equality of indices follows from Lang's theorem on $C$. Call these extensions good. We will not need to identify them individually.

## 5. Certifying the flags and algebra

Guess strict flags from zero to the full space on every named space, and a commutative reduced unital $k$-algebra $A$ of block diagonal matrices on the grades. Use unique echelon coordinates. On each extension define $K(A)$ to be the subgroup of $H(\mathbb F_Q)$ preserving the flags and acting on their grades in $(A\otimes_k\mathbb F_Q)^\times$. Let $K_0$ be the strict kernel in this group. These membership conditions inside $H$ are linear on the matrices. Invertible matrices in a unital matrix algebra have inverses in it by Cayley–Hamilton.

Use Section 3 to test

$$
|K(A)|\ge Q^d/2,\qquad
|K(A)|>B|K(A')|\quad
\text{for every maximal proper unital }k\text{-subalgebra }A'\subset A.
$$

There are polynomially many such tests. In the decomposition of $A$ into fields, restrict one field to a maximal proper subfield containing $k$, or identify two isomorphic fields through a $k$-isomorphism. Indeed a subalgebra is a product of fields, with each original projection using one field factor of the subalgebra. If all projections are onto and use distinct factors, the subalgebra is full. A repeated factor gives an identification. Field degrees and the number of embeddings are polynomial.

On a good extension the first test forces $C$ to preserve the flags and to act on the grades in the geometric algebra of $A$, by Section 4. Since $A$ is reduced, its geometric units form a torus. Thus $U$ acts trivially on the grades. Conversely each element of $C$ acting trivially on the grades is unipotent and hence lies in $U$, since $C/U$ is a torus. In particular $U$ is the reduced intersection of $C$ with the strict kernel, has degree at most $\Delta$, and

$$
U(\mathbb F_Q)\le K_0,\qquad [K_0:U(\mathbb F_Q)]\le B.
$$

The geometric span of the graded image of $C$ is a unital algebra descending to $k$ by Frobenius invariance of its echelon coordinates. If this were a proper subalgebra of $A$ after descent, some $A'$ in the test would contain it. Then $K(A')$ would contain $C(\mathbb F_Q)$, contradicting the second test. Thus for any passing flags the algebra is forced.

To force the flags as well, take each quotient $V$ of a named space by a proposed flag step other than the last. On the $\mathbb F_p$-space $V(k)$ form the linear space of maps

$$
\mathcal R=\operatorname{span}_{\mathbb F_p}
\{g|_{V(k)}:g\in K_0\}
\ \subseteq\ \operatorname{Hom}_{\mathbb F_p}(V(k),V(\mathbb F_Q)).
$$

Compute the matrix span on $V(\mathbb F_Q)$ by closing the identity under multiplication by the given generators and taking prime-field spans. Only then restrict the inputs to $V(k)$. This takes polynomial time since the ambient prime-field matrix dimension is polynomial in $n,f,m$.

Let $W=V^U(k)$ be the $k$-vectors fixed by the geometric group $U$. Each coset of $U(\mathbb F_Q)$ in $K_0$ acts on $W$ by one map. Hence $\dim_{\mathbb F_p}\mathcal R W\le Ba$. For $v\in V(k)\setminus W$ the map $u\mapsto uv$ on $U$ is nonconstant. Its fibers are affine linear cuts in the ambient coordinates. Since $U$ is irreducible, each fiber has at most $\Delta Q^{\dim U-1}$ rational points. Thus the orbit has size at least $Q/\Delta$, and

$$
\dim_{\mathbb F_p}\mathcal Rv\ \ge\ \log_p(Q/\Delta)>eha.
$$

Apply Section 2 and require that the next proposed step modulo the current one equal the resulting subspace over $\mathbb F_p$. These tests uniquely force the successive spaces of $U$-fixed vectors on quotients. The geometric fixed spaces descend by Frobenius invariance. On each nonzero quotient they are nonzero by unipotence.

Conversely, these intrinsic flags are $C$-stable by normality of $U$. Their grades carry a torus action, so the graded span of $C$ is commutative and reduced by simultaneous diagonalization over the algebraic closure. With this algebra $A$ the first size test passes. Every $A'$ misses part of $C$ and gives at most $\Delta Q^{d-1}$ points, proving the second test. The fixed-space tests pass by the lemma.

Perform the tests on **all** the chosen extensions, with fixed choices in the rank procedure, and require a majority of successes. Reject malformed data or invalid arithmetic transcripts outright. For valid data the procedures run within their polynomial bounds even on bad extensions. The true data pass every good extension, and any accepted data pass at least one good extension. Thus the accepted flags and algebra have exactly one record, including all auxiliary computations.

## 6. Counting comparisons

Use the preceding verification on both systems with their own homogeneous stabilizers. On positives a comparison conjugates the two groups, so the promises hold on both sides and every comparison transports the intrinsic flags. Require matching flag dimensions.

In adapted coordinates guess a single echelon subspace $M$ of graded maps between the two systems. Require $M=rA$ for the source algebra $A$ and some invertible graded map $r$. To avoid guessing $r$, project the basis of $M$ on the right by each primitive field idempotent of $A$. Take the first nonzero projection for each factor and sum them. If $M=r_0 A$ for invertible $r_0$, each chosen projection is $r_0$ times a nonzero field element on its own summand. Their sum is therefore invertible. Check invertibility and $M=rA$ with the map so obtained. Use Section 3 to require at least one feasible lift in $rA^\times$.

On negatives the final test cannot pass. On positives every comparison with graded map $g$ supplies the space $gA$. Two distinct such spaces have disjoint sets of invertible maps, and a right translate by $C(k)$ does not change the space. More precisely, the accepting words correspond to the classes of comparisons modulo the subgroup of $H(k)$ preserving the flags and acting on the grades in $A^\times$. This subgroup contains $C(k)$. All auxiliary data are fixed once the subspace is fixed. The number of accepting words is therefore between one and $[H(k):C(k)]=b_F$, proving the theorem.

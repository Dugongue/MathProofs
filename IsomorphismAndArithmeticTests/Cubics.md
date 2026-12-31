# Isomorphism counts on one smooth affine cubic

The method of [OpenAI, *The arithmetic tensor curve*, Paper XX, introduction and the equation labeled graph:quartic](https://raw.githubusercontent.com/openai/math/main/preprints/The-arithmetic-tensor-curve-December-30-2026/XX/paper.tex) puts many data into one point count. Its integral construction uses positivity to test equations, and complements to subtract counts. We use those two operations for bounded witnesses, then replace the positivity test by an affine fibration to obtain results over finite fields. No analytic assertion of that series is needed.

## 1. One positive integral count

Let $V$ be a Boolean verifier circuit with $b$ free input bits. There is a quadratic polynomial graph over $\mathbb Z$, isomorphic to affine space, whose positive integral points are in explicit bijection with the accepting words. Every such point has maximum coordinate exactly two. The construction is polynomial in circuit size and the correspondence preserves multiplicity, including unique witnesses. In particular it applies to any polynomial-time test of a proposed isomorphism.

Use AND and NOT gates and a variable for each wire value, writing the actual positive coordinate as $1+x$. Use the [Rosenberg penalty for products](https://hfs.w.waseda.jp/TGBMMTTFOC.pdf#page=4)
$$
             xy-2xz-2yz+3z
$$
for $z=xy$. On Boolean inputs this equals $xy$ when $z=0$ and $3-2x-2y+xy$ when $z=1$, so it is nonnegative and vanishes exactly as required. For NOT use $(x+z-1)^2$. Force constants and the final output by squares of differences, and include an extra wire forced to one. Write $P$ for the sum of the penalties.

Put $S=\sum_i x_i(x_i-1)$ and let $L$ be the sum of absolute coefficients of $P$. Take the graph
$$
                    w=1-P-(3L+1)S.
$$
For nonnegative integral $x_i$ outside the Boolean cube, $S\ge2$ and every monomial of degree at most two has magnitude at most $2S+1$, since $x_i^2\le2x_i(x_i-1)+1$. Hence $w$ cannot be positive. On the cube, positivity forces every penalty to vanish and $w=1$. Gate values are unique and the extra wire fixes the maximum coordinate.

Given two tests of the same word length with counts $f,g$, a selector choosing between the first test and the negation of the second gives exactly $2^b+f-g$ points. Different lengths can be padded by forcing unused bits to zero **before** taking the complement. Thus any GapP difference can be read from one count by subtracting a known integer. This bounded-witness statement has no unbounded-height or spectral conclusion.

## 2. Affine cubic with signed point counts

Let $k$ be any field. Given affine varieties $U,V$ presented by polynomial equations with explicit arithmetic circuits, we construct a smooth geometrically integral $k$-rational affine cubic $X$ of dimension $D$ and an integer $m$ with
$$
          [X]=\mathbb L^D+\mathbb L^m([U]-[V])
          \qquad\text{in }K_0(\mathrm{Var}_k).
$$
Here $\mathbb L$ denotes the affine line. We use reduced varieties and the usual cutting relation. Two varieties are piecewise isomorphic when they have finite partitions into pairwise isomorphic locally closed pieces. If $U$ and $V$ are piecewise isomorphic then $X$ and $\mathbb A^D$ are piecewise isomorphic. This last assertion comes from actual pieces and requires no cancellation theorem in the Grothendieck ring.

Present $U\sqcup V$ by quadratics $Q_i(x)=0$ in $a$ variables, with a coordinate $u$ equal to one on $U$ and zero on $V$. Use $u^2-u=0$, force unused coordinates to zero on each branch, and multiply the output equations by their branch selectors. Express all calculations by gate variables, each forced by a linear or quadratic equation. Projection forgets the uniquely determined gates and has a regular inverse. Include a new coordinate $z$ and equation $z=0$, with $z$ used nowhere else. Let $m$ be the number of equations. In variables $(x,y_1,\ldots,y_m,t)$ put
$$
            X\colon\qquad \sum_{i=1}^m Q_i(x)y_i+u(t^2-t+1)=1,
            \qquad D=a+m .
$$

This is cubic even in characteristic two. Away from $Q=0$ some $y$-derivative is nonzero. Over $Q=0$ only $u=1$ can occur and $t$ is zero or one, so the $t$-derivative is a unit there. Over an algebraic closure the equation has form $z y_j+R=0$ with $R$ independent of $z,y_j$ and nonzero. Primitivity as a polynomial in $y_j$ and linearity over the fraction field give irreducibility. Solving for $y_j$ on $z\ne0$ gives rationality.

Project to $x$. Off $Q=0$, use the first nonzero $Q_i$ to solve for $y_i$. The fiber there is piecewise trivially $\mathbb A^m$, including the free $t$. Over $U$ it is two copies of $\mathbb A^m$, over $V$ empty. This proves the identity. To obtain the piecewise isomorphism retain one copy over $U$ and move the other over $V$ using the given matching of pieces.

For $k=\mathbb F_q$ the same construction simultaneously gives, for $Q=q^e$ with arbitrary $e\ge1$,
$$
 |X(\mathbb F_Q)|-Q^D=Q^m\big(|U(\mathbb F_Q)|-|V(\mathbb F_Q)|\big).
$$
Equivalently, using the exponential definition of the point-count zeta function,
$$
         Z_X(T)=\frac{Z_U(q^m T)}{(1-q^D T) Z_V(q^m T)} .
$$

### Simultaneous counts without signs

For a single variety $V$ there is a simpler cubic. Present $V$ by quadratics as above with an extra independent equation $z=0$ and include a Boolean dummy forced to zero with its square-minus-itself equation to guarantee degree three. With $a$ variables and $m$ equations take
$$
               X_- = \{(x,y,t)\mid \sum_i Q_i(x)y_i=1\}.
$$
The coordinate $t$ is unused. The same arguments give smoothness, geometric integrality, rationality, $D=a+m$ and $[X_-]=\mathbb L^D-\mathbb L^m[V]$.

One cubic suffices for polynomially many inputs $V_0,\ldots,V_{l-1}$ over the same field. Take $b$ strictly greater than the largest ambient dimension in their explicit presentations, and use
$$
                  V=\coprod_{i=0}^{l-1} V_i\times\mathbb A^{bi}.
$$
Use one Boolean selector per summand, with all pairwise products zero and sum one. This works over small fields as well. Unused coordinates are forced to zero. Then
$$
      \frac{Q^D-|X_-(\mathbb F_Q)|}{Q^m}
               =\sum_{i=0}^{l-1} Q^{bi}|V_i(\mathbb F_Q)|.
$$
Every digit is less than $Q^b$. For any fixed extension the single count recovers every listed count over that extension by radix expansion. The construction has polynomial size.

## 3. Isomorphism and piecewise isomorphism to affine space

Use ordinary or special-linear tensor comparison over an explicit finite field, with independent or shared basis changes, dense arrays and named primal or dual slots. More generally allow simultaneous products of signed determinant powers with specified nonzero targets, having binary exponents. The arrays, slots, dimensions and field presentations are charged to the input. For graphs use permutation matrices preserving colors and adjacency.

**Theorem.** There is a deterministic polynomial-time construction of a smooth geometrically integral rational affine cubic $X$ over the input field such that the following are equivalent.

1. There is a ground-field comparison with the required targets.
2. $X$ is piecewise isomorphic over the ground field to $\mathbb A^D$.
3. Its class equals $\mathbb L^D$ in the Grothendieck ring.
4. Its zeta function equals $1/(1-q^D T)$.
5. $|X(\mathbb F_q)|=q^D$.

Use the signed construction with $U$ the homogeneous source stabilizer and $V$ the comparison space. Keep any inverse matrices as variables forced by inverse equations. Matrix products, sequential slot operations, polynomial-size division-free determinant circuits and repeated squaring give the required polynomial presentations. Inverse determinant powers use inverse matrices. In the graph case the individual matrix entries must be Boolean with pairwise products zero and sum one on each row and each column. These equations force actual permutations in every field.

A ground-field comparison $f$ gives an isomorphism $U\to V$ by $h\mapsto fh$, with inverse given by $f^{-1}$. Thus 1 implies 2 by the explicit pieces above. Statements 2 through 5 follow in succession by cutting and counting over every extension. If 1 fails, $V$ is empty on ground-field points and the identity belongs to $U$, so 5 fails. In fact the equivalence applies after **every** finite extension for the same cubic. In the positive case, given $f$, the piecewise maps have polynomial-size descriptions by the first-pivot rule and translation.

For noncomparison over the ground field use $X_-$ with $V$ the comparison space. Point-count equality at the ground field now means noncomparison. To get the stronger affine-space criterion of the next section, require all entries of the comparison to satisfy $v^q=v$, with powers implemented by repeated squaring. This modification freezes the rational comparison set over every extension. Without freezing, an empty set of ground-field points need not be geometrically empty. The simultaneous construction also permits the two groups, their source and target orders and all comparison counts to be recorded at once.

This use of the zeta function differs from the [smooth projective hypersurface comparison construction](../TensorIsomorphismAndSmoothFanoHypersurfaces/README.md), where a pair of projective varieties encodes comparison by abstract isomorphism while the zeta functions are equal throughout a format.

## 4. Rectification by a polynomial involution

**Lemma.** If $V$ has no geometric point then $X_-$ is carried to a coordinate hyperplane by a polynomial automorphism of the ambient space. One can use an involution fixing $x$ and linear on $(y,t)$.

Indeed $Q=(Q_1,\ldots,Q_m)$ generates the unit ideal by the weak Nullstellensatz and faithful scalar extension. Choose a polynomial column $r$ with $Qr=1$. The matrix
$$
              \begin{pmatrix}I-rQ&r\\ Q&0\end{pmatrix}
$$
squares to the identity by multiplication. Its last coordinate is $Qy$. The involution therefore carries $X_-$ to $t=1$. If $V$ instead has a point over a finite extension, point counting there forbids even an abstract isomorphism with affine space. Consequently in the frozen application noncomparison over the ground field is equivalent to rectification by this kind of polynomial involution, and also to abstract isomorphism with affine space. There is no assumed efficient method for writing down $r$.

## 5. Complexity of the two cubic families

Fix a field. Use syntactic presentations in which the input includes the Boolean circuits and the displayed equations built from them by a fixed convention. The coefficients are integral and interpreted in the field. Equivalently use just the circuits as descriptions. For a fixed finite field one can also check the displayed construction by expanding its degree-three polynomials. We do not require recognizing an arbitrary polynomial up to a change of variables.

For a Boolean verifier $B$, let $V_B$ be the common zero set of $x_i^2-x_i$ on all input and gate bits, the AND and NOT gate equations, and the requirement that the output be one. It is the disjoint union of $f_B$ rational points, where $f_B$ is the number of accepting inputs. Indeed, even over $\mathbb Z$ the coordinate ring before the extra equations is a product of copies of $\mathbb Z$, indexed by assignments. Each failed gate or output equation has value $1$ or $-1$ on a violating assignment. The quotient retains precisely the accepting assignments with their forced gate values.

**Theorem.** For every fixed field the following hold under polynomial-time many-one reductions.

* In the unsigned family $X_-(V_B)$, isomorphism to affine space is coNP-complete. The same holds for rectification to a hyperplane by a polynomial automorphism, even by the specified involution type.
* In the signed family $X(V_B,V_C)$, piecewise isomorphism to affine space is $\mathsf C_{=}\mathsf P$-complete. Over finite fields, equality of the zeta function to that of affine space and equality of the ground-field point count to $q^D$ have the same completeness result.

For the unsigned family the answer is yes exactly when $f_B=0$. For the signed family the answer is yes exactly when $f_B=f_C$, since equal finite split sets can be paired by isomorphisms. Over finite fields necessity follows from the formulas. Equality of two Boolean counts characterizes $\mathsf C_{=}\mathsf P$ by the difference characterization of GapP, see [Fenner, Fortnow and Kurtz](https://doi.org/10.1016/S0022-0000(05)80024-8).

For necessity over general fields, a piecewise isomorphism between the two explicit varieties descends to a finitely generated subring of the field, after inverting a nonzero element, and then specializes to a finite field. Here are details. Refine the matching pieces to constructible sets on which the maps and inverses are each tuples of rational functions with nonzero denominators. Such a finite refinement exists by the local description of regular maps and quasi-compactness, followed by taking differences of successive patches. The partition properties, nonvanishing of denominators, landing in the matching sets, and the two inverse identities can each be asserted by emptiness of finitely many systems of polynomial equations and inequations over an algebraic closure. Replace inequations by equations using auxiliary inverses. Record polynomial identities for one in each resulting ideal, using the Nullstellensatz. Adjoin all the finitely many coefficients of the formulas and certificates to $\mathbb Z$ inside the algebraic closure. At any maximal ideal the residue field is finite by the [finite-type field lemma over $\mathbb Z$](https://stacks.math.columbia.edu/tag/01T9), since $\mathrm{Spec}(\mathbb Z)$ is Jacobson. Reduction preserves all recorded identities. Thus the residue-field point sets are in bijection. Since the Boolean counts are unchanged, the same necessary numerical equalities follow.

In particular the unsigned rectification can be performed over $\mathbb Z$ itself when the Boolean count vanishes. The product-ring argument gives $Qr=1$ integrally and the same matrix works.

## 6. Exact ambiguity

For a Boolean input of the unsigned family put
$$
                  d(X_-)=\frac{q^D-|X_-(\mathbb F_q)|}{q^m}.
$$
Then $d(X_-)=f_B$ over every finite field. This is a number of exceptional base points, equivalently the number of fibers missing an entire affine space in the projection. Counting points on this family is therefore #P-hard by a single call with a known affine correction, and lies in #P over each fixed finite field by guessing coordinates. Related results on degree-three Boolean polynomials appear in [Montanaro](https://arxiv.org/abs/1607.08473). Here smoothness, rationality and the geometric interpretation hold simultaneously.

For every language $L$, the following are equivalent.

1. $L\in\mathsf{FewP}$.
2. A deterministic polynomial-time map sends inputs to these unsigned presentations with $d(X_-)$ polynomially bounded on all inputs, and $L$ holds exactly for the presentations that are **not** isomorphic to affine space.

Replacing the polynomial bound by one gives the analogous equivalence for UP. The forward direction compiles the verifier with unique encodings of paths. The reverse guesses a missing base point, testing the quadratic equations with one encoding. The same argument works on a promise with the multiplicity condition restricted to that promise. Two such maps, one for each polarity, characterize the respective intersections with the complementary classes. A signed deviation of zero or one, normalized by $q^m$ with the positive sign, characterizes SPP by the GapP definition.

For example, compile the [graph pinning verifier](Graphs.md) with its deterministic test of the guessed images. This uses the deterministic polynomial-time construction in that result. The positive defect becomes at most $2^{O(n/2^{(\log_2 n)^\delta})}$ for $n$ vertices and is polynomial whenever the computed pin stabilizer has polynomial index. The [tensor label verifier](../FewWitnessesAndSmallSupports/Tensors.md) gives defect exactly $r_\theta/c$ under its stated structural promises, for ordinary and special-linear comparison. These Boolean encodings describe ground-field witnesses. The algebraic construction of Section 3 follows the actual comparison problem under extension of the field.

The affine-space recognition problems here are encodings of the respective complexity questions. Unrestricted polynomial ambiguity and uniform unambiguous recognition of rectification on these isomorphism instances remain open here.

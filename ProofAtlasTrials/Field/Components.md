# A restriction on the geometry of multiplication witnesses

We keep the field $K=\mathbf C(t)$, elliptic codes and auxiliary sorts of [the finite lift theorem](Proof.md). That theorem forces positive-dimensional witnesses for almost every multiplication input. Here we exclude a large class in **every dimension**, even with reducible or singular fibres once the pieces are specified. This is a structural result, with no effective decomposition claim.

## 1. Decomposing a witness family

Let $W\to S$ be a separated finite-type map of varieties over $K$. Allow constructible conditions on $W$ by first partitioning into locally closed pieces. There is a finite partition of the reduced witness space into locally closed pieces $U$ admitting factorizations

$$
U\ \hookrightarrow\ V\ \longrightarrow\ T\ \longrightarrow\ S_0\ \hookrightarrow\ S
$$

with the following properties.

* $S_0$ is locally closed, and $T\to S_0$ is finite étale.
* $V\to T$ is smooth projective with geometrically integral fibres. The open immersion $U\hookrightarrow V$ meets every geometric fibre.
* For each piece, either every geometric fibre of $V\to T$ is rationally connected or none is. Points count as rationally connected.

**Proof.** Use Noetherian induction on the source. For an integral component work away from intersections with the others. Let $S'$ be the reduced closure of its image and $F=K(S')$. The generic fibre is integral. The algebraic closure $F'$ of $F$ in the function field of the component is finite separable over $F$ by finite generation and characteristic zero. The function field is regular over $F'$. It has a geometrically integral smooth projective model over $F'$ by projective closure and resolution of singularities in characteristic zero. Viewed over $F$, this model and the generic fibre have isomorphic nonempty opens.

Shrink $S'$ to a nonempty open $S_0$ over which $F'/F$ is represented by a finite étale integral cover $T$. Spread out the projective equations, the two opens and their isomorphism with inverse. This uses only finitely many coefficients and identities, after shrinking the base. By smoothness on an open, properness of the projective model and openness of geometric integrality in this smooth proper family, we can arrange the stated fibre properties. The open meets every fibre after shrinking again, since its image contains an open around the generic point of $T$ and the image of the closed remainder under the finite cover is closed and proper. The source open obtained this way is locally closed in $W$. Apply induction to the remainder, taking dense opens on all components first.

Finally rational connectedness is open and closed in smooth projective families in characteristic zero, by Kollár–Miyaoka–Mori, see Kollár, *Rational Curves on Algebraic Varieties*, IV.3.11, and [Debarre, §3](https://perso.imj-prg.fr/olivier-debarre/wp-content/uploads/sites/34/2024/04/On-rationality-problems.pdf#page=6). One may split the parameter cover into connected components. This proves the claim.

## 2. The obstruction

For a piece of the rationally connected kind and any $s\in S(K)$, there is an exact equivalence

$$
U_s(K)\ne\varnothing\quad\Longleftrightarrow\quad T_s(K)\ne\varnothing
$$

with both fibres empty off $S_0$. A point gives its image in $T$. Conversely, over any $K$-rational point of $T_s$ the smooth projective fibre has Zariski dense $K$-points by the combination of [Graber–Harris–Starr](https://arxiv.org/abs/math/0109220) with Kollár–Miyaoka–Mori, as stated by [Hassett and Tschinkel, page 1](https://math.nyu.edu/~tschinke/papers/yuri/08logFano/LFDnew12.pdf#page=1). Density puts a point in the required open. Existence alone on a compactification would not justify this step.

**Theorem.** Take $S=D^{3+r}\times\mathbf A^s_K$, evaluating at the three input codes, auxiliary integer codes and complex constants, as in §5 of [the finite lift theorem](Proof.md). Assume that existence of a witness, with those auxiliaries quantified existentially, defines $z=xy$ exactly. Fix any decomposition as above. Outside finitely many rows and columns, **every successful witness belongs to a piece whose smooth projective geometric fibre is positive dimensional and fails rational connectedness**. For $z=x^2$ the exceptional input set is finite.

Indeed, each composite $T\to S$ is separated quasi-finite. Existence on the union of the rationally connected pieces reduces to a finite disjunction of such tests. After projection the resulting integer relation is contained in the multiplication graph. Apply Corollary 3 of the finite lift theorem. The same argument works with any fixed bounds on degrees of further auxiliary rational functions by treating their coefficients as constants. The exceptional sets may depend on the fixed decomposition and bounds.

The assertion refers to the chosen pieces. It does not classify an entire singular fibre by the birational type of its largest components. A point on the omitted boundary of a dense open must be handled on its own piece.

## 3. Two unrestricted scalars and quadratic tests

**Corollary.** No such definition of multiplication or squaring can use only two unrestricted scalar witnesses $u,v$ and an arbitrary finite Boolean combination of polynomial tests of total degree at most two **in the pair** $(u,v)$. There is no degree bound on the dependence of the coefficients on the other parameters. The auxiliary integer and constant quantifiers here are existential.

On affine parameter charts partition by which polynomials are identically zero in $(u,v)$. Away from the union of the zero loci of the remaining polynomials the Boolean formula has constant truth value on each such parameter part. If true there, the infinitude of $K$ supplies a witness and the test reduces to membership in that part. Otherwise every witness belongs to a plane set of dimension at most one whose geometric curve components are lines or irreducible conics. Apply Section 1 to this remaining constructible family. On each geometric fibre a piece is a locally closed subvariety of that plane set, because the cover of parameters has discrete geometric fibres. The smooth projective models are therefore points or genus-zero curves. Section 2 reduces all tests to quasi-finite ones, proving the assertion.

In particular, passing from one scalar to two and allowing arbitrary quadratic incidences cannot implement the missing multiplication operation. Plane cubics can already have positive genus. The argument gives no interpretation of arithmetic using them.

The same conclusion holds if every test is affine-linear in $v$ with arbitrary degree in $u$. In the preceding argument each nonzero polynomial $A(u)v+B(u)$ has only vertical lines and possibly the closure of the rational graph $v=-B(u)/A(u)$ as geometric curve components. Their smooth projective models again have genus zero. One can mix these tests with the quadratic tests since each curve component still lies on the zero set of a single nonzero polynomial.

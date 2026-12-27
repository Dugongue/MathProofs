# Exponential marking orbits and large surviving factors on a cubic family

We give a limitation on the adaptive strategy of *Joint signs from bounded-degree transporter equations*. Even combining small successive marking orbits with the exact linear span and arbitrary valid determinant cancellations does not imply a small surviving matrix size. The examples nevertheless admit direct orientation recovery.

## The family

Over $k=\mathbb F_3$ take $d$ a sufficiently large multiple of four and put
$$
V=A\oplus kb,\quad \dim A=d,\qquad
Q=S^2 A\oplus kb^2\subset S^2 V.
$$
In the notation of *One cubic kernel suffices for unrestricted ternary orientation*, $n=d+1\equiv1\pmod4$ and $N=S^2 V/Q\simeq A\otimes kb$ has even dimension $d$. Every cubic monomial is divisible by a quadratic in $Q$. The quotient product
$$
\beta((x,s),(y,t))=tx+sy
$$
has zero common radical. Thus the cubic kernel $H=\ker(V\otimes Q\to S^3V)$ has determinant equal to the quotient determinant on automorphisms. Indeed the two exact sequences give the sign of $H$ as the sign on $N$, since $n$ is odd, $d$ even and $\binom{n+2}{2}-\binom{n+1}{2}=n+1$ is even.

The vectors whose multiplication maps have rank at most one form exactly $A$. The square-zero locus is $A\cup kb$, so both summands are intrinsic. The projected automorphism group is $\mathrm{GL}(A)\times k^\times$ and the sign on both $H$ and $N$ is $\det g$ for $(g,c)$, since $c^d=1$. In particular the subgroup $G=\mathrm{GL}(A)$ fixing $b$ already supplies both signs.

## Why small marking orbits cannot shrink this group

We consider genuine markings as in the adaptive strategy. Their stabilizers on the original spaces must be realized exactly as projections of automorphisms of the cumulative named tensor diagrams, with the original transporter variables shared. The diagrams may depend on the individual source and all earlier choices. Take arity at most three, with no bound on the number of relations. This includes ordinary linear and bilinear diagrams. Write
$$
W(d)=\binom d{\lceil d/3\rceil}.
$$

**Proposition.** Suppose each cumulative diagram has width strictly below $W(d)$ and at each stage the next marking has fewer than $3^{d-1}$ images under the surviving source group. Then the terminal projected group still contains $G$, independently of the number of stages.

Assume inductively that $G$ survives. Its subgroup $S=\mathrm{SL}(A)$ fixes the next marking. Otherwise its permutation representation on the orbit, after removing constants over $\mathbb C$, has dimension at least $3^{d-1}-1$. Indeed the first-row transvections have conjugates generating $S$, and the lower special-linear block permutes their nontrivial additive characters transitively, forcing all of them to occur. This proves the assertion about $S$.

To show that $G$ survives too, take the new cumulative diagram on this single fixed source. Introduce an explicit vertex for $A$ with inclusion into $V$, and pin the vector $b$. Its automorphism projection on $A$ contains $S$ by exactness and the previous paragraph. Its width is still below $W(d)$. The finite-field theorem in *Sharp finite-field width for enforcing determinant one by fixed tensors* forces the full $G$ in that projection. The inclusion and pin specify its original action uniquely. This proves the induction.

There is an abstract two-point action by the determinant. The proposition rules out enforcing its point stabilizer by these small diagrams. It also applies when the auxiliary lifts of an original automorphism are nonunique. It does not apply to an arbitrary oracle query that replaces the original maps without implementing the specified stabilizer.

## Residual sizes after arbitrary such markings

First use only $H$, $N$ or their invariant subquotients. Every invariant filtration of $H$ has a step of dimension at least $\binom d3$. For the diagonal sign group of $G$, each three-element coordinate set gives a nonzero weight in $H$: take the difference of two choices of first factor in $x_i\otimes x_jx_l$ for three distinct coordinates in $A$. This weight survives in some step by exactness for the split sign group, and the full permutation orbit of weights survives together. This is sharp in order since $\dim H=O(d^3)$.

At every truncation, including the exact linear span, a surviving simple matrix size of at least $d$ is necessary for the sign on $H$ or $N$, even allowing cancellation by determinant identities on subquotients of sums of tensor words in $V,V^*$ of lengths strictly below $d$. Indeed all actual automorphisms preserve the simple layers of the source algebra filtration. After splitting coefficient fields, each simple matrix factor acts on copies of its natural module, individually invariant under those actual maps. On the indicated original representations the actions factor through the original maps, so these pieces restrict to $G$-modules. Every diagonal weight has support strictly less than $d$ by the word length. A determinant product agreeing with $\det g$ must be nontrivial on some diagonal sign change. Thus some retained split module contains a weight of support size $1\le j<d$. Its permutation orbit forces dimension at least $\binom dj\ge d$. Field norms are products of the determinants of the split conjugate copies, so they do not evade this conclusion.

## Even arbitrary extra determinant representations

There is a second argument that does not require the auxiliary representations to factor through $G$. Suppose the cumulative diagrams and auxiliary linear descriptions have total size polynomial in $d$, and a terminal joint test as in *Joint signs from bounded-degree transporter equations* expresses the requested sign using retained matrix sizes at most $a$. Allow arbitrary multiplicative identities valid on all true transporters. Then
$$
a\ge d-O(\log d).
$$

Indeed take a self-comparison with identity reference. A test for the positive sign can be implemented on the original maps by pinning only the final product to one. For each retained matrix of size $j$ over its coefficient field $E$, use the actual quotient map on a selected layer as in the joint test. The determinant line can be enforced with width at most
$$
[E:k]\binom j{\lceil j/3\rceil}
$$
up to polynomial overhead. To see this, force the exterior actions through degree $\lceil j/3\rceil$ by successive surjective wedge products. Partition $j$ into at most three positive parts bounded by that degree. To avoid a four-legged map into a variable volume line, use a bilinear pairing from the first two exterior spaces into the dual of the third tensored with the volume line. Force that target action by the evaluation and tensor product arrows. The pairing is the wedge product evaluated against the remaining argument. Its nonvanishing forces exactly the determinant on the line. For one or two parts use the line itself or a single pairing. All maps over $E$ are made $E$-linear by named multiplication maps. Norms and products use only polynomial-size auxiliary dimensions as in the joint test.

With the same inclusion and vector pin as above the resulting fixed diagram projects onto exactly $\mathrm{SL}(A)$. All its elements have positive sign, and every determinant-one element of $G$ lifts because the whole $G$ survived the markings and the determinant identities are valid on true lifts. Thus
$$
W(d)\le \operatorname{poly}(d)\max_{1\le j\le\max(1,a)}\binom j{\lceil j/3\rceil}.
$$
Stirling's formula gives the assertion, since the base-two logarithm of the binomial is $j\,H_2(1/3)+O(\log(j+1))$ with $H_2$ binary entropy. This bound concerns fixed joint tests on the original maps. An algorithm that identifies a negative automorphism directly need not perform such a test.

## Direct recovery in arbitrary presentations

For each scalar contraction matrix $B_z$ of $\beta$, solve the simultaneous linear equations $B_z X=YB_z$. In the displayed decomposition the matrices are
$$
B_z=\begin{pmatrix}0&z\\z^t&0\end{pmatrix}.
$$
Block comparison shows that the first projections $X$ are exactly
$$
\begin{pmatrix}aI&u\\0&c\end{pmatrix}
$$
with $a,c$ independent and $u$ arbitrary. In fact the upper left equation equates an outer product with column $z$ to one with row $z^t$ for every $z$, forcing the corresponding fixed row and column to vanish. The remaining blocks give the two scalar diagonals and the same free off-diagonal vector transposed on the other side. Consequently the span of the images of commutators of first projections is precisely $A$. This is intrinsic under changes of coordinates.

Choose $v\notin A$. There is a unique $x\in A$ with $2\beta(v,x)=-\beta(v,v)$ since $\beta(v,-)$ maps $A$ bijectively onto $N$. Then $v+x$ spans the other line. In these coordinates verify the two same-side products vanish and the mixed product is bijective. This recognizes the format and gives a transporter by matching arbitrary bases of $A$ and the recovered lines. A reflection on $A$ supplies the opposite determinant, so the sign set on either prescribed representation is both signs whenever the presentations match. In particular the obstruction is to universal coverage by the specified marking and linear tests, not to orientation recovery itself.

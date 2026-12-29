# All projection degrees for a prescribed finite set of labels

Fix a number field $k$, an integer $d\ge1$, and a finite étale $k$-scheme $S$ of degree $r$, all of whose closed points have degree at most $d$. The empty scheme is allowed. Use the [test fields of bounded specialization degree](LabelledPoints.md). Write $V$ for a smooth projective geometrically integral $k$-variety of dimension $N\ge1$, and $X\subsetneq V$ for a proper closed subscheme.

**Theorem.** For every positive integer $n$ satisfying
$$
 n>d,\qquad n=r\quad\text{or}\quad n\ge r+d+1,
 \tag{1}
$$
where the first inequality is required in both cases, there is a smooth projective geometrically integral $Y/k$ of general type with a dominant generically finite map of degree $n$
$$
 \pi:Y\longrightarrow V
$$
inducing functorially on the test fields
$$
 Y(E)\simeq X(E)\times S(E)
$$
with projection to $V(E)$ given by the first factor. The map is étale at all these points, has full symmetric geometric monodromy, and can have arbitrarily large canonical volume on its source at fixed $n$.

Conversely, when $V(k)$ is Zariski dense and $X(k)$ is nonempty, (1) is necessary even without the requirements on volume and monodromy. In particular this is the complete degree spectrum for any proper closed subscheme of projective space having a rational point. For $r=1$ the possible degrees start at $d+2$. For $r>d$ there is one isolated admissible degree $r$, followed by a gap of length $d$.

This builds on [the sharp universal degree](SharpDegree.md), with simultaneous specialization of labels and a second application of Bertini to the Galois closure. The resolution input is again classical in characteristic zero, as in the setting of the anonymous project *gln*, [resolution statement](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/AlgebraicGeometry/Resolution/Statement.lean).

## 1. Necessity, including at a nonfinite fibre

A rational point in the finite étale locus outside $X$ gives $n>d$. Now fix $x\in X(k)$. The points of the fibre at $x$ of degree at most $d$ form exactly the specified list of degree $r$ counted with residue degrees. Indeed a closed label defines a point over its own residue field, and if that point descended to a smaller field then its label would descend there by functoriality. Conversely every small point of the fibre recovers its label in the same way.

Take a formal arc $\operatorname{Spec} k[[t]]\to V$ through $x$ with generic point in the finite étale locus. In regular completed coordinates a general line works, by avoiding the vanishing of the lowest homogeneous term of a nonzero local equation vanishing on the bad locus. For each small point of residue field $K$ in the fibre, étaleness gives a unique lift over $K[[t]]$. The conjugates give $[K:k]$ distinct geometric generic lifts by separatedness and their distinct reductions. Together these give a Galois-stable subset of size $r$ of the $n$ generic points. If $1\le n-r\le d$, a remaining orbit gives a point over an extension of $k((t))$ of degree at most $d$. Properness extends it to the valuation ring, and the residue point has degree at most $d$. It is therefore one of the prescribed points. After embedding its residue field into the complete ring over $k$ by Hensel lifting, uniqueness at that étale point forces the generic lift to be one of those already counted. This is a contradiction.


## 2. A curve carrying precisely the labels

Assume (1). The pencil construction of [Sections 2–3 of the sharp-degree proof](SharpDegree.md) works for every $n>d$. Start with a simply branched degree-$n$ cover $B\to\mathbb P^1$ of genus greater than $(n-1)(2d-1)$ and at least two. Over $0$ prescribe $S$ together with a single point of degree $n-r$ if $n>r$. The latter degree is greater than $d$. Over infinity prescribe one point of degree $n$. These fibres are separable binary forms, since the ground field is infinite. In the bidegree construction choose the other degree as large as needed. For $n=2$ there are no nonzero binary forms with two distinct double roots or a triple root, so the same simple branching argument applies.

The proof of finiteness uses only primitivity, the genus bound and $2d<2n$. If no rational point is available, work in $\operatorname{Pic}^e$ using any rational degree-$e$ class supplied by the hypothesized infinite list of degree-$e$ points, and minimize the translate degree over the algebraic closure. The rest of the argument is unchanged.

Apply the same base change by $u(t)=t+t^q/\varpi$ with $q>n$ prime. At the chosen place require also that all residue fields occurring in $S$ be unramified. Over a degree-$j$ mark at zero, the additional factor $t^{q-1}+\varpi$ remains Eisenstein over its residue field, so the only small point above it is the mark at $t=0$. All other small points are excluded as before. Thus we obtain a degree-$n$ curve map $g:C\to\mathbb P^1$, unramified over zero, with an inclusion $S\hookrightarrow g^{-1}(0)$ inducing $S(E)=C(E)$ on test fields. The equality uses specialization on the complement. The cover is geometrically connected by coprimality and is simply branched, since the two branch sets were disjoint. It therefore still has geometric monodromy $\mathfrak S_n$.

## 3. Full monodromy and the points on the cover

Embed $V$ by a very ample $H$. Take $F$ of arbitrarily large degree $m$ in the ambient projective coordinates, nonzero on the generic point of $V$ and cutting out $X(E)$ on $V(E)$ for every test. For clarity, combine equal-degree generators by linear combination in a constant extension of prime degree larger than $d$ and their number, then take the norm. Its restriction to $V$ is nonzero because $V$ is geometrically integral and at least one generator is nonzero there. Use powers to allow all necessary divisibilities of $m$.

Take $Q$ general of the same degree and free of projective zeros on the test fields, using the residue-field construction in [the sharp-degree proof](SharpDegree.md). With $g=[s_0:s_1]$ take
$$
 W=\{F s_0+Q s_1=0\}\subset V\times C .
$$
Over the geometric generic point of $V$ this is the pullback of $g$ by the rational function $-F/Q$. Its degree is $n$.

We can ensure that even the **geometric Galois closure** of the curve cover stays connected over this generic point. Indeed let $\widehat C$ be the smooth projective curve of that Galois closure over $\bar k$. Pull $s_0,s_1$ back to this curve and consider the same linear system on $V_{\bar k}\times\widehat C$. It has no fixed component. The coordinates from all monomials times $s_1$ recover the point of $V$, and the remaining coordinate from $F s_0$ recovers the parameter on the line generically. The image therefore has dimension $N+1\ge2$. By Bertini irreducibility the general member is integral. The same argument holds on $V\times C$. These finitely many open conditions over $\bar k$ can all be met because the prescribed congruence class of coefficients is Zariski dense even over $\bar k$. Connectedness for the Galois closure gives full geometric monodromy on the $n$ letters, since the base-changed generic Galois algebra of degree $n!$ is a field.

Resolve $W$ preserving the smooth locus. Over the marks in $S$ and at the test points the curve derivative is nonzero by the condition on $Q$ and unramifiedness. Thus projection is étale there, the resolution has made no changes there, and $C(E)=S(E)$ gives the claimed functorial product.

Finally, as in Section 5 of the sharp-degree proof, the base ideal contains the ideal of $(s_1=0)$. Principalization and adjunction on the auxiliary smooth member give a lower bound by the pullback of
$$
 (K_V+mH)\boxtimes K_C
$$
in additive notation for divisor classes on $V$. Consequently for large $m$ the volume is at least $n(K_V+mH)^N$. This tends to infinity. As before the volume calculation uses birational invariance and does not require the principalization model to preserve point sets.


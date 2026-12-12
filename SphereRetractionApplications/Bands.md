# Zero or one bit of forced entanglement on a fixed six-manifold

Fix a qubit and an ancilla of any fixed complex dimension $k\ge 2$. Prescribe the ground-state ray on a marked two-sphere by letting the qubit run once over its pure states while the ancilla stays in a fixed state. Allow continuous Hamiltonians on the ambient manifold, with spectrum $-1,+1$ and a simple eigenvalue at $-1$.

**Theorem.** There is a fixed closed simply connected smooth six-manifold $M$ and an effective family of marked spheres $A_{e,t}$ for which such Hamiltonians always exist. Among all completions, the minimum of the maximum ground-state entanglement entropy is
$$
\min_H\max_{x\in M} S_2(\rho_H(x))=
\begin{cases}
0 & t\in W_e,\\
1 & t\notin W_e .
\end{cases}
$$
Here $W_e$ ranges over the computably enumerable sets, $\rho_H$ is the reduced qubit state and $S_2(\rho)=-\operatorname{tr}(\rho\log_2\rho)$ with $0\log 0=0$. In the second case, **every** completion realizes **every** qubit density matrix. Even additive approximation of the displayed optimum with error strictly below $1/2$ is undecidable. The spectral gap of the full system is always two.

The input is the marking, encoded as below. There is no restriction on how a completing family varies beyond continuity. The parameter space is a six-manifold. No lattice locality or many-body limit is assumed.

## The topological input

Use the [fixed sphere construction](../DecemberTheoremsAndApplications/SphereRetractions.md). In its notation, for $A=A_{e,t}$ the possible restriction degrees of maps $M\to S^2$ are all integers if $t\in W_e$ and all integers except $\pm1$ otherwise. Moreover every map on $A$ with target $\mathbb{CP}^2$ extends over $M$. Indeed $\pi_3(\mathbb{CP}^2)=0$ by the homotopy sequence of $S^1\to S^5\to\mathbb{CP}^2$, so the Whitehead square condition there holds. Equivalently, map the $r$-sphere of the auxiliary four-complex in that construction to a projective line with degree one, collapse the other two-spheres, and extend across all four-cells. The coefficient of $r$ in the marking is one. Pull back to $M$ and use homotopy extension to impose the exact projective-line map on $A$.

We will also use a consequence of the quadratic equations in that construction. Let $x$ be **any** integral degree-two cohomology class on $M$ with $\langle x,[A]\rangle=1$. If $x^2=0$, pairing the square with the extra basis classes gives twice each defining quadratic in the first block of $x$. Hence that block solves the integral equations. It gives a map to $S^2$ with the same evaluation on $A$, since the marking ignores the extra block. Thus in the negative case every such $x$ has $x^2\ne0$.

## Two levels and three levels

Identify a ray with its orthogonal rank-one projector $P$. A flattened Hamiltonian is $I-2P$. All assertions about existence also apply to arbitrary continuous Hermitian matrices with a simple gapped ground state and the prescribed ground ray, by taking their continuous ground projector. We never require a global choice of phase for an eigenvector.

Identify $A$ with $\mathbb{CP}^1$ by an orientation preserving homeomorphism $b$. In two levels the prescribed ray $b$ extends exactly for $t\in W_e$. A degree-one restriction is homotopic to $b$ and the inclusion of the marked sphere is a cofibration. Consequently every continuous two-level Hermitian extension of $I-2b$ in a negative instance has a repeated eigenvalue somewhere. Extensions as Hermitian matrices always exist by extending their real coordinates.

One extra level guarantees a gapped completion into $\mathbb{CP}^2$ in both cases. Yet in the negative case any such completion $F$ must be surjective. For the hyperplane class $u$, the class $x=F^*u$ evaluates to one on $A$, so $F^*(u^2)=x^2\ne0$. Omitting a point would factor $F$ through a space retracting to a projective line by linear projection, where this square vanishes. For smooth $F$ each regular fiber is an oriented closed surface, possibly disconnected, representing the nonzero homology class dual to $x^2$, since $u^2$ is dual to a point. This last assertion uses smooth representatives of the marking and smooth prescribed data. The projective-space and duality facts are standard, see [Hatcher, *Algebraic Topology*, §§3.2–3.3 and 4.2](https://pi.math.cornell.edu/~hatcher/AT/ATpage.html).

## The reduced state covers the ball

In $\mathbb C^2\otimes\mathbb C^k$ fix a unit vector $a$ of the second factor and prescribe $P=b\otimes aa^*$ on $A$. Any three-dimensional complex subspace containing $\mathbb C^2\otimes a$ suffices for the preceding existence proof. In an affirmative instance choose the two-level extension and keep the ancilla fixed. This attains zero entropy everywhere.

For any completion let $\rho=\operatorname{tr}_{\mathrm{anc}}P$. The [Bloch ball](https://quantum.cloud.ibm.com/learning/en/courses/general-formulation-of-quantum-information/density-matrices/bloch-sphere) identifies qubit states with the closed unit ball in $\mathbb R^3$ via
$$
\rho=\frac12\begin{pmatrix}1+z&x-iy\\x+iy&1-z\end{pmatrix}.
$$
The eigenvalues are $(1\pm\sqrt{x^2+y^2+z^2})/2$. Pure states form the boundary and the prescribed restriction runs once over it. If any interior point is missed, project radially from that point to the boundary. This gives a continuous map $M\to S^2$ fixing the prescribed pure states on $A$, impossible in a negative instance. Thus the entire ball occurs. In particular $\rho=I/2$ occurs, giving one bit, the largest possible entropy of a qubit. This proves the minimum formula. The same argument shows that for every ancillary dimension the obstruction persists under any deformation of the full projectors that keeps the prescribed restriction.

## Effective scope and other charges

The input can be the integers $e,t$ specifying the quadratic homology vector in the fixed basis, or the corresponding effective parametrized piecewise linear sphere from the [construction](../DecemberTheoremsAndApplications/SphereRetractions.md). The boundary prescription uses the same identification of the model sphere with qubit rays throughout. Extension depends only on the marked homology class and the boundary degree. The zero-optimum test on this family is computably enumerable complete under many-one reductions. Even one fixed $e$ with complete $W_e$ suffices. The opposite test, whether every completion reaches one bit, is co-computably enumerable complete.

Replacing $b$ by any map to the pure qubit states of degree $h$ gives the same dichotomy at $h=\pm1$. For every other integer $h$, including arbitrarily large charges, the optimum is zero on every input by the restriction degree formula. This singles out unit charge even though the available completions in the larger system have exactly the same spectral gap for all charges.

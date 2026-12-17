# Universal linear images of fixed graph profiles

Fix a positive integer k. Use the closed conic hull of the log homomorphism counts of a finite graph list on finite simple hosts with all counts positive, or the closed conic hull of the **negative** log densities. Use the same list in the two cases.

**Retraction theorem.** For each p there is such a list of at most $2^p+2$ graphs of vertex connectivity at least k for which each cone C admits rational linear maps
$$
S\colon \Gamma_p\longrightarrow C,\qquad R:C\longrightarrow\Gamma_p,\qquad RS=I,
$$
where $\Gamma_p$ is the almost-entropic cone. The image of S is exposed. Moreover $SR$ sends every point outside that face to its relative interior. The two conventions can use different maps.

This upgrades the face isomorphism of Ben Lund and Chuandong Xu, [Entropy Cones as Exposed Faces of Graph Homomorphism Profiles](https://hexagonmath.org/pdf/2612.02152v1), Theorem 1.1. A face isomorphism alone would require imposing a linear equality on input profiles. The map R works on the entire cone. This distinction matters for exact images that are not closed.

## Repairing a linear map away from a face

Let D be a full-dimensional cone containing a rational vector b with $b+[-1,1]^m\subset D$. Suppose a rational linear map A has distance in the maximum norm at most $\delta(x)$ from D on C, where D is closed and $\delta$ is a nonnegative rational linear form on C. Then
$$
R(x)=Ax+2\delta(x)b
$$
takes C into D, taking $\delta>0$ into the interior. Indeed choose $y\in D$ within the stated bound. For positive defect write the result as $y+2\delta(b+(Ax-y)/(2\delta))$. The perturbation has norm at most one half. At zero defect use closedness. In particular if A inverts S on the zero face, so does R.

For $\Gamma_p$ the vectors $b_T(A)=1_{A\cap T\ne\varnothing}$ indexed by nonempty T belong to the cone by sharing one bit among variables in T. They form a basis, since evaluating a vanishing combination on the full set and then each complement makes every subset sum of coefficients zero. A sufficiently large integer multiple of their sum gives b, as follows by bounding the row sums in absolute value of the inverse basis matrix. The same argument works for any rational invertible linear image using the transformed basis.

For counts take the rational coordinates of Lund–Xu (4.1), the map $A(x)=(a_I)_I$ and defect $U+V+w-a_{[p]}$. Each summand $U,V,w-a_{[p]}$ is nonnegative. Their (3.3) gives the required distance bound with just $U+V$, initially on individual profiles. The estimate extends by scaling, addition and continuity of distance. Their (4.2) and the realization following it identify the zero face with $\Gamma_p$ via A. Apply the repair.

For densities take $A(x)=q$ in (5.2) and $D=D_p$ of (5.3). By their Lemma 5.1 this cone is rationally linearly isomorphic to $\Gamma_p$. By (5.5) the distance bound is $U+V$, again extending to the cone. Take the larger defect
$$
\delta=U+V+\ell+pU+(3p/2)V.
$$
The extra term $\ell+pU+(3p/2)V$ is nonnegative by Lemma 5.2. By (5.8) and the argument immediately after it, the zero face has q as its isomorphism onto D. Repair first in D and then apply (5.4) to return to $\Gamma_p$. This proves the theorem.

## Exact universality, including missing boundary rays

For every output dimension d and connectivity k there is **one fixed graph list** as above such that every computably enumerable $B\subset\mathbb Q^d$ admits integer matrices on the two graph cones whose images equal
$$
\operatorname{cone} B
$$
exactly, with only finite sums allowed. Moreover one can take the matrix on each graph cone to be a fixed linear transformation of the matrix on entropy and linear rank coordinates, in the following precise sense.

Choose p from Ruiyang Chen, [Universal linear images of entropy and rank cones](https://arxiv.org/pdf/2612.24922), Theorem 4. There is an integer L with $L\Gamma_p=L\mathcal R_p(F)=\operatorname{cone} B$ for every field F, where $\mathcal R_p(F)$ is the closed linear rank cone. Fix a positive integer m clearing both retraction denominators. The graph matrices are $mLR$ in their respective conventions, since multiplication by m preserves a cone. No closure is taken after mapping. For example the rays $(1,1/n,1/n^2)$ for positive integers n generate an image missing its limit ray $(1,0,0)$, since every nonzero finite sum has positive second coordinate.

**Decision consequence.** For suitable fixed lists, closedness of the image under a three-row integer matrix is $\Pi^1_1$-complete. Two rows may be fixed and the third quadratic in a positive integer input. Hardness transfers from Chen, Theorem 6, by right multiplication by the fixed integer matrix $mR$. For the upper bound a computable dense sequence comes from rational conic combinations of the computable finite profiles. For a proposed y, closure membership is arithmetic relative to y by approximation. Actual membership is also arithmetic relative to y. Guess an integer bound b and require for every positive n a point of the dense list with norm below b and image within $1/n$ of y. Compactness of the closed bounded ball gives a lift in C. Conversely any lift works after increasing b. Thus failure of closedness is existential over one real vector with arithmetic checks.

## One section for every compact convex target

There is a further link to the universal-section problem of [Universality and strict positivity in linear rank cones](https://hexagonmath.org/pdf/2612.03089v1). In either graph convention, for fixed d and k one compact section cut out by rational linear constraints has a fixed rational projection under which its exposed faces realize all nonempty closed convex subsets of the d-cube.

To see this, enumerate rational open boxes $O_i$ in the cube for $i\ge1$. For binary sequences b put $t(b)=\sum_{i\ge1}2b_i3^{-i}$. Form the compact set
$$
P=\{(t(b),t(b)^2,z): z\in[0,1]^d,\ b_i=1\Rightarrow z\notin O_i\}.
$$
It is effectively closed. At each depth take the finite union over prefixes of the closed ternary intervals with the parabola equation and all restrictions imposed by that prefix. These are nested rational semialgebraic compact sets with intersection P. Rational closed boxes disjoint from one stage are enumerable by real closed field decision and their interiors cover the complement.

Use Chen's Theorem 7 once for P in dimension $d+2$, transferring the resulting compact section through S into the exposed graph face. Its projection is $\operatorname{conv} P$. For a target choose b listing an open cover of exactly its complement. Minimize $y-2t(b)x+t(b)^2$ on the section in the first two output coordinates. On generators this is a square, so every point of the minimizing face projects in the last d coordinates into the target by convexity, and every target point occurs. The exposing coefficients may be real. Exposure here is on the compact section. No assertion of exposure on the entire graph cone is needed.

All results are written deductions from the cited preprints. Priority has not been established.

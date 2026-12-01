# Sharp support sizes for unlabelled rigid-motion calibration

An unlabelled hand–eye instance gives two lists of rigid motions and asks for a common change of frame together with a correspondence between individual observations. Some observations may have no counterpart and some may coincide numerically. We prove that four matched pairs always suffice to determine the entire solution set of any consistent family. Five suffice for simultaneous hand–eye and robot–world calibration. Both numbers are sharp. These bounds give deterministic algorithms for finding the largest exact one-to-one correspondence with no prescribed matching.

## Four motions determine the common centralizer

Write a member of `SE(3)` as `(R,t)`, acting by `x ↦ Rx+t` with `R ∈ SO(3)`. For a finite family `F`, let `C(F)` be the subgroup commuting with every member of `F`.

**Theorem 1.** Every finite family `F ⊂ SE(3)` has a subfamily `F₀` with at most four members and `C(F₀)=C(F)`. There are four rational rigid motions whose common centralizer is trivial and whose proper subfamilies have nontrivial centralizer.

**The screw data.** A motion with `R ≠ I` has a unique affine axis line. To see this, take a unit axis vector `a` for `R`, put `h=a·t`, and solve `(I−R)p=t−ha` on `a⊥`, where `I−R` is invertible. On the line `p+ℝa` the motion translates by the vector `ha`. Off the line it rotates about the line by the angle of `R`. The line is also the set of points whose displacement vector is parallel to `a`, which proves uniqueness. If the rotation angle in `(0,π]` is less than `π`, the skew part of `R` chooses an orientation of the axis. For angle `π` and nonzero axial shift, the shift vector chooses the orientation. For a pure half-turn the axis is unoriented.

Conjugating by a rigid motion carries the axis to its image, its oriented direction to the image of that direction, and the axial shift vector to its rotated image. Thus the centralizer of a screw consists exactly of the rigid motions preserving its oriented axis or, for a pure half-turn, its unoriented axis. Sufficiency follows because the rotation angle, axial shift, and axis with the indicated orientation convention specify the motion uniquely. A pure translation by `v` commutes with `(S,u)` exactly when `Sv=v`.

**Case 1. Two nonparallel axes.** Choose the motions with these axes. A common commuting motion `(S,u)` satisfies `Sa=±a` and `Sb=±b` for nonparallel unit directions `a,b`. A given sign choice determines at most one rotation `S`, since the images of `a,b` determine the image of `a×b`. If `p+ℝa` is one line, its preservation requires `u ∈ p−Sp+ℝa`. The analogous affine line of allowed translations for the other line has a nonparallel direction, so their intersection contains at most one point. The common centralizer of the two motions therefore has order at most four. Whenever it still strictly contains `C(F)`, adjoin an input motion that removes a member outside `C(F)`. Each such step gives a strict subgroup, of at most half the prior order. At most two additional motions suffice.

**Case 2. Parallel axes on at least two different lines.** Choose two motions with different axis lines and let `a` be their common unit direction. Let `w ∈ a⊥` be the orthogonal projection of the displacement from the first line to the second, which is independent of the chosen points on the lines. A rotation `S` preserving both lines with some translation `u` must have `Sa=±a` and `Sw=w`. Indeed the translation cancels in the difference of the two line-preservation conditions. This leaves at most two rotations. For each rotation the motion is determined up to translation along `a`. The group `Tₐ` of translations along `a` is contained in `C(F)` and is normal in the chosen two-motion centralizer, since its rotations preserve `ℝa`. The quotient by `Tₐ` has order at most two. One additional motion suffices if the chosen pair does not already give `C(F)`.

**Case 3. All rotation axes lie on one line.** Choose a screw with oriented axis if any has one, or choose a pure half-turn on the axis. Its centralizer is the common centralizer of the screw motions. If some translation vector `v` is nonparallel to the axis direction `a`, adjoin that translation. In the resulting group `Sa=±a` and `Sv=v`, which leave at most two rotations. The allowed translations for each rotation form one coset of `Tₐ`. Again `Tₐ` is normal in this group and contained in `C(F)`, so at most one further motion is needed. When all translation vectors are parallel to `a`, their common constraint adds at most one motion. The zero translation adds no constraint.

**Case 4. Pure translations.** Two independent translation vectors force `S=I` and leaves the translation arbitrary. If all nonzero vectors are parallel, any one suffices. A family of identities can be replaced by the empty family.

**Sharpness.** In the plane `z=0`, let `H₀,H₁` be pure half-turns about the lines parallel to the x-axis at `y=0,1`. Let `V₀,V₁` be pure half-turns about the lines parallel to the y-axis at `x=0,1`. A motion commuting with `H₀,V₀` fixes their line intersection and has matrix `diag(εₓ,εᵧ,εₓεᵧ)`. Preserving the two other lines forces both signs to be `+1`. Each three-element subfamily consists of two parallel axes and one perpendicular axis crossing both. The half-turn about the perpendicular axis preserves all three unoriented lines. Every smaller family belongs to a three-element subfamily. These examples have integral homogeneous matrices.

The finite subgroup argument also gives a three-motion bound whenever there is a pair of nonparallel screw axes of which one is oriented, or a pair of nonparallel and nonorthogonal screw axes. In the first case only one sign is free. In the second case preserving the nonzero inner product forces the two signs to agree.

## Exact maximum correspondence for hand–eye calibration

Let the input be lists `A₁,…,Aₙ` and `B₁,…,Bₘ` in `SE(3)`. A match is a pair of indices `(i,j)`. A matching is a set of matches using each index at most once. Given `X ∈ SE(3)`, a match is compatible when `AᵢX=XBⱼ`. Each observation has its own vertex even if several observations have identical values.

**Theorem 2.** For rational homogeneous input matrices, one can find an exact real-algebraic `X` and a matching of greatest possible size in deterministic polynomial bit time. The algorithm samples at most `∑_{r=0}^4 binom(nm,r)` systems in twelve unknowns, then runs bipartite maximum matching at each feasible sample. For every consistent input family with known matching, at most four pairs determine its full solution set. The number four is sharp for preservation of that set.

**Proof.** If a family of pairs `M` has a solution `X₀`, its complete solution set is
$$
X_0 C(\{ B_j : (i,j) \in M \}).
$$
Indeed every other candidate is `X₀U` for a unique `U ∈ SE(3)`, and substituting gives precisely `BⱼU=UBⱼ` on every edge. By Theorem 1, some at most four pairs of `M` have the same solution set. For sharpness use the four motions in Theorem 1 with the left and right matrices equal on the given pairs.

Enumerate all sets of at most four pairs and sample any exact solution to the corresponding equations. The empty set is permitted and its sample may be the identity. At each feasible sample construct its full compatibility graph on the two lists and compute a maximum matching. Keep the largest matching encountered and its transform. Now take an optimal transform and matching. The enumeration visits a subfamily of that matching with its entire solution set. Its sample therefore satisfies every edge of the optimal matching. All returned edges satisfy the required equalities and the matching is one-to-one, so the algorithm finds the global optimum.

In homogeneous coordinates write the unknown matrix as `X=(R,t)` and impose `RᵀR=I` and `det R=1`. The equations from a seed are linear in the twelve coordinates `(R,t)`. After clearing denominators these are a constant-size system of degree at most three with integer coefficient bit length polynomial in the input size. Fixed-dimensional real-algebraic sampling gives one algebraic sample or certifies emptiness in polynomial bit time. Its algebraic degree is bounded by a constant and its encoding size by a polynomial. Hence all compatibility checks are exact polynomial-time algebraic equality tests, and bipartite matching is polynomial-time as well. The same proof applies to maximum-weight matching for prescribed rational weights on the candidate edges. An optimal weighted matching is still preserved by some seed. [Basu, Pollack, and Roy, Algorithms in Real Algebraic Geometry, Chapters 12–13](https://link.springer.com/book/10.1007/978-3-662-05355-3)

## Exact maximum correspondence for two calibration transforms

For the same input model, a match is now compatible when `AᵢX=YBⱼ` for `X,Y ∈ SE(3)`.

**Theorem 3.** One can recover an exact pair of transforms and maximum-size matching by examining seed sets of at most five edges, using deterministic polynomial bit time on rational input. For every consistent family, five pairs preserve its full solution set. The bound on preservation of the solution set is sharp.

**Proof.** Given a nonempty consistent family, choose one edge `(i₀,j₀)`. Once `X` is known, that edge determines `Y=Aᵢ₀X Bⱼ₀⁻¹`. Substituting in each remaining equation gives
$$
(A_{i_0}^{-1}A_i)X=X(B_{j_0}^{-1}B_j).
$$
Theorem 2 applied to the relative motion family selects at most four other edges whose equations have exactly the same solutions for `X`. Restoring the anchor gives the five-edge bound for the full pair `(X,Y)`. Enumerate all such seeds, solve each relative system in twelve variables, and build the complete compatibility graph of the sample and its associated `Y`. The empty seed may be sampled at `(I,I)`. The same optimum-preservation argument as in Theorem 2 proves correctness and allows rational weights. Taking inverses and multiplying the known rational matrices preserves polynomial bit complexity.

For sharpness use five pairs with equal left and right members, namely `I,H₀,H₁,V₀,V₁` from Theorem 1. The identity pair forces `X=Y` and the four half-turns then force `X=Y=I`. Any subfamily of at most four pairs that includes the identity still permits a nonidentity commuting motion by Theorem 1. The four half-turns without identity also admit a nontrivial family of solutions. With `H₀` as anchor, `H₀⁻¹H₁` is a translation parallel to the y-axis. The two relative motions `H₀⁻¹V₀,H₀⁻¹V₁` have rotation part `diag(−1,−1,1)`. All three relative motions commute with every translation in the z-direction. Any such translation `X` and `Y=H₀XH₀⁻¹` solve the four equations. This accounts for every subfamily with at most four pairs.

## Relation to existing calibration results

The use of screw axes to solve hand–eye equations is established. Ackerman, Cheng, Shiffman, Boctor, and Chirikjian studied unknown correspondence using Euclidean-group invariants, including a two-pair exact result under independent invariant conditions. Li and collaborators studied unknown correspondence for simultaneous hand–eye and robot–world calibration, with a probabilistic approach to unknown synchronization. The contribution here is the uniform sharp bound on how many equations preserve an entire consistent solution set, and its use to solve exact maximum partial one-to-one correspondence even for degenerate and repeated motions. Measurement error in either list lies outside the exact-input model. [Ackerman et al., Sensor Calibration with Unknown Correspondence](https://pure.johnshopkins.edu/en/publications/sensor-calibration-with-unknown-correspondence-solving-axxb-using-3/) · [Li et al., Simultaneous Hand-Eye and Robot-World Calibration by Solving AX=YB without Correspondence](https://par.nsf.gov/servlets/purl/10041778)

The proofs are mathematical arguments in prose.

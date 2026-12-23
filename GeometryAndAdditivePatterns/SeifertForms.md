# A common ribbon source for prescribed integral Seifert forms

Livingston's question [1] asks whether algebraically concordant Seifert forms can always be realized by concordant knots. We give an integral sufficient condition. The construction uses classical ribbon and band techniques, closely related to Gilmer's work [2]. We make no priority claim for these techniques.

Write $V_i$ for integral Seifert forms on free lattices $H_i$ of ranks $2g_i$, so $\omega_i=V_i-V_i^t$ is unimodular alternating. Suppose $L$ is a metabolizer for $V_1\oplus(-V_2)$, meaning a primitive sublattice of rank $g_1+g_2$ on which the form vanishes identically. Let $p_i$ be the projections and $K_i=L\cap H_i$ using the coordinate inclusions.

**Theorem.** If both $p_iL$ are saturated in $H_i$, the two exact forms admit realizations by smoothly concordant knots. More precisely, there is a common integral Seifert form $W$ such that any chosen Seifert surface realizing $W$ can be enlarged separately to realize the two given forms. The resulting knots each admit a ribbon concordance from the boundary of the chosen surface.

## Integral reduction

Take perpendiculars with respect to $\omega_i$. The sublattice $K_i$ is primitive by primitivity of $L$. We have $p_iL\subseteq K_i^\perp$. For $\{i,j\}=\{1,2\}$,

$$
g_1+g_2-\operatorname{rank}K_j
=\operatorname{rank}p_iL
\le 2g_i-\operatorname{rank}K_i.
$$

Summing the inequalities forces equality in both. Thus saturation gives $p_iL=K_i^\perp$. Pairing elements of $L$ with the coordinate vectors from $K_i$ shows that $V_i$ vanishes in both orders between $K_i$ and $K_i^\perp$. It descends to $K_i^\perp/K_i$. These quotients are free with unimodular alternating forms by extending a basis of each primitive isotropic lattice to a symplectic basis. For this extension one pairs a primitive first vector with a vector of pairing one, splits off the resulting unimodular plane, and repeats in its perpendicular after subtracting first-vector multiples from the other isotropic generators.

The two maps from $L/(K_1\oplus K_2)$ to these quotients are onto. Each is injective since a component in $K_i$ can be subtracted inside $L$, leaving a vector of $K_j$. The vanishing condition on $L$ now identifies the reduced forms isometrically. Denote either by $W$.

## Realizing the prescribed entries

It suffices to treat a single enlargement. Use a symplectic basis ordered as a lift of the reduced basis, the $h$ generators of $K$, and their $h$ symplectic partners. With the convention that each generator pairs to one with its partner, the matrix has shape

$$
\begin{pmatrix}
W&0&B\\
0&0&C\\
B^t&C^t-I&D
\end{pmatrix},
\qquad D=D^t.
$$

Start with the chosen surface for $W$. Along an unused boundary interval attach a disk carrying $h$ standard pairs of orientable bands, as a boundary connected sum. In each pair the feet interleave and the different pairs occupy separate intervals. Use the first band of each pair for its generator. Before adding the partners arrange these generator bands untwisted and disjoint in separate balls, giving a split unlink of $h$ extra boundary components alongside the original knot. The enlarged surface without the partners has zero generator block and zero mixed entries with the original surface.

Insert the partners, using the interleaving to give the stipulated intersection signs. All entries already prescribed between old and generator curves stay unchanged. A full twist in a partner changes its diagonal entry by one with selectable sign. A signed full clasp of a partner strip with another strip changes the corresponding two off-diagonal entries by the same unit. Indeed the two signed crossings contribute one to the linking with a normal pushoff, and the skew part is fixed by the abstract surface. Use strips traversed only by the corresponding basis curve in a disk-and-band presentation. The reduced basis may first be taken to be the geometric band basis, transforming the requested entries accordingly. Such a band presentation comes from cutting along a system of arcs to a disk. The partner can be routed out and back along a narrow path in the complement of the surface to the intended strip. The complement is connected since the surface has boundary, and the two parallel runs cancel their linking contributions away from the clasp. This changes only the partner, so deleting the partners restores the original split picture. Repetition realizes $B,C$ and the off-diagonal entries of $D$, followed by the diagonal adjustments. The skew part then supplies all remaining entries. The same construction starting from a disk with unrestricted twists and clasps realizes any required initial $W$.

The boundary operation births $h$ split circles and attaches the $h$ partner bands by oriented saddles. The trace is connected with two boundary components, Euler characteristic zero and no local maxima. It is a smooth ribbon concordance. Reversing one such concordance and composing with the other proves the theorem.

This argument also permits any finite collection of enlargements of a common reduced form. In the original two-form question the projections can have finite index greater than one in the perpendicular lattices. The induced correspondence then identifies sublattices, and the argument does not establish an integral identification of the full quotients.

## References

1. C. Livingston, [problem 1.42 in the K3 problem list](https://bpb-us-e2.wpmucdn.com/websites.umass.edu/dist/b/22144/files/2026/04/K3-problem-list-watermarked.pdf#page=44).
2. P. Gilmer, [Ribbon concordance and a partial order on S-equivalence classes](https://doi.org/10.1016/0166-8641(84)90016-6), 1984.

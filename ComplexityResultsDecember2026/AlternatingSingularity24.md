# Exact singularity certificate complexity for the 24-vertex Möbius ladder

Status: finite mathematical certificate from a structured circulant witness; informal for independent review. No Lean audit.

Let ALTSING_24(A)=[rank A<=22] on alternating 24 by 24 matrices over F_2, with 276 strict-upper-triangular input bits. Then C_1(ALTSING_24)=248.

**Witness.** Number vertices 1,...,24 cyclically. Let A have edges {i,i+1} and {i,i+12}, with indices modulo 24. Its adjacency symbol is z+z^{-1}+z^12. Multiplication by z gives p(z)=z^2+1+z^13. Since z^24-1=(z^12-1)^2 in F_2, every common root of p and z^24-1 satisfies z^12=1 and hence z^2+z+1=0. The two primitive cube roots occur and are simple roots of p because p'(z)=z^12=1 at them. Therefore gcd(p,z^24-1)=z^2+z+1 and rank A=22. Its kernel is spanned by the repeating patterns 110 and 101.

For a rank-22 alternating matrix, flipping one edge ij makes it invertible exactly when the coordinate labels (u_i,v_i) and (u_j,v_j) from a kernel basis are independent in F_2^2. Thus the edges whose single flip stays singular are exactly the edges within one of the three residue classes modulo three, each of size eight. There are 3 binom(8,2)=84 such candidate free edges.

**Four rotating conflict triples.** The following four triples consist of edges in the three different residue classes:

1. {1,10}, {8,11}, {3,24};
2. {1,7}, {11,17}, {6,12};
3. {1,4}, {5,14}, {15,24};
4. {1,13}, {2,14}, {3,15}.

For each triple, deleting the endpoints of any two of its edges leaves a 20 by 20 principal matrix of rank 20. This is verified by binary Gaussian elimination on the explicit cycle-plus-antipode matrix; all twelve ranks are 20. Rotating every vertex by three positions preserves A and the residue classes. The first three triples have orbits of size eight under this rotation, and the fourth has orbit size four. The resulting 8+8+8+4=28 triples partition all 84 within-class edges: their orbitwise edge lengths within each residue class are respectively 3,2,1,4 in the first class and 1,2,3,4 in the other two classes.

If F is the set of entries left free by a singularity certificate at A, Pf(A+X_F) must vanish identically as a multilinear Boolean polynomial. The singleton coefficients exclude edges across residue classes. For two disjoint candidate edges e,f, the x_e x_f coefficient is Pf(A[V\V(e,f)]), equal to one whenever the displayed 20 by 20 principal matrix is invertible. Thus F contains at most one edge from each of the 28 rotating triples. Hence |F|<=28, so every certificate fixes at least 276-28=248 entries.

Conversely every singular alternating 24 by 24 matrix has a two-dimensional kernel subspace. Among its three nonzero vectors one has support at most 16, because their total support is at most 48. Fixing every edge meeting that support leaves at least binom(8,2)=28 entries free and preserves singularity. Hence C_1<=248, proving equality.

The rotation-orbit construction here is a finite certificate. It does not prove the same clique partition for all orders divisible by 12.

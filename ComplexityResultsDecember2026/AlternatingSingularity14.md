# Exact singularity certificate complexity for 14-vertex alternating matrices

Status: finite mathematical certificate, informal for independent review. No Lean audit.

Let ALTSING_14(A)=[rank A<=12] for alternating 14 by 14 matrices over F_2, with 91 strict-upper-triangular input bits. Then C_1(ALTSING_14)=81.

Take A with row bit masks, in column order 1,...,14, equal to (139C,0744,3DFB,0B95,2DAD,0254,2526,141D,205F,1C2B,22D6,221C,0285,0D54) in hexadecimal. Its kernel is exactly the two-dimensional space with nonzero masks 03FF,3C1F,3FE0. It is therefore singular.

For even S subset [14] compute principal Pfaffians p(S) by p(empty)=1 and p(S)=sum_{j in S\{i}} a_ij p(S\{i,j}) mod 2, with i the least vertex of S. This gives p([14])=0. The edges e with p([14]\V(e))=0 are exactly the 10 edges inside {1,...,5}, the 10 inside {6,...,10}, and the 6 inside {11,...,14}. Label these e1,...,e26 in lexicographic order within the three groups. The following 10 sets partition the 26 labels, and each set is a clique under the conflict relation p([14]\V(e,f))=1:
  {11,4}, {1,19}, {2,12,24}, {21,5,14}, {10,22,15},
  {9,26,13}, {17,3}, {25,18,7}, {6,23,16}, {20,8}.
The Pfaffian recurrence and masks independently determine every stated finite value.

If F is the set of entries left free by a singularity certificate at A, Pf(A+X_F) vanishes as a multilinear Boolean polynomial. Its x_e coefficient is p([14]\V(e)); its x_e x_f coefficient for disjoint edges is p([14]\V(e,f)). Therefore F contains only the 26 labelled edges and at most one edge from each displayed clique. Hence |F|<=10, so every certificate fixes at least 91-10=81 entries.

Conversely, every singular alternating 14 by 14 matrix has a kernel subspace of dimension two. Among its three nonzero vectors one has support at most floor(28/3)=9. Fixing all entries meeting that support preserves singularity while leaving at least binom(5,2)=10 entries free. Thus C_1<=81, proving equality.

The proposed formula for every even n>=16 remains open in the available analysis.

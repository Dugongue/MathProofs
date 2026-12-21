# Exact singularity certificate complexity for 16-vertex alternating matrices

Status: finite mathematical certificate, informal for independent review. No Lean audit.

Let ALTSING_16(A)=[rank A<=14] on alternating 16 by 16 matrices over F_2, with 120 strict-upper-triangular input bits. Then C_1(ALTSING_16)=105.

Take the alternating matrix A whose row bit masks, in column order 1,...,16, are (CF20,ED18,F780,B6B2,F5CA,53C9,DD30,EB3C,3AF7,49AD,805F,33C3,297C,199E,82F7,44DF) in hexadecimal. Its kernel is exactly the 2-dimensional space with nonzero masks 07FF,F83F,FFC0, so A is singular.

For even S subset [16], compute principal Pfaffians recursively by p(empty)=1 and p(S)=sum_{j in S\{i}} a_ij p(S\{i,j}) mod 2, where i is the least vertex of S. This gives p([16])=0. The edges e with p([16]\V(e))=0 are exactly the 15 edges inside {1,...,6}, the 10 inside {7,...,11}, and the 10 inside {12,...,16}. Label these e1,...,e35 in lexicographic order within each group. The following 15 sets partition all 35 labels, and each set is a clique under the relation p([16]\V(e,f))=1:
  {26,5}, {28,6}, {7,16}, {1,18}, {4,29,23},
  {9,17,27}, {3,22,31}, {33,11,20}, {25,30,8}, {10,21,34},
  {2,19,35}, {12,32}, {15}, {13,24}, {14}.
The row masks and Pfaffian recurrence determine every stated finite value.

If F is a set of free entries in a certificate of singularity at A, Pf(A+X_F) is the zero multilinear Boolean polynomial. Its x_e coefficient is p([16]\V(e)), and its x_e x_f coefficient for disjoint edges is p([16]\V(e,f)). Thus F lies among the 35 labelled edges and contains at most one edge from each displayed clique. Hence |F|<=15 and every certificate fixes at least 120-15=105 entries.

Every singular alternating 16 by 16 matrix has a 2-dimensional kernel subspace. Among its three nonzero vectors one has support at most floor(32/3)=10. Fixing all entries meeting that support preserves a kernel vector and leaves at least binom(6,2)=15 entries free. Thus C_1<=105, proving equality.

The proposed equality for all even n>=18 remains open in the available analysis.

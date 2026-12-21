# Exact singularity certificate complexity for 18-vertex alternating matrices

Status: finite mathematical certificate, informal for independent review. No Lean audit.

Let ALTSING_18(A)=[rank A<=16] on alternating 18 by 18 matrices over F_2, with 153 strict-upper-triangular input bits. Then C_1(ALTSING_18)=138.

Take A with row bit masks, in column order 1,...,18, equal to (06C36,2A555,0D1FB,32EF4,3E96F,1B45D,25FBE,1E24C,2F656,20DC8,2EB6B,2C659,14164,2C5BB,13DD5,22DB6,250B8,1AF5A) in hexadecimal. Its kernel is exactly the 2-dimensional space with nonzero masks 00FFF,3F03F,3FFC0, so A is singular.

For even S subset [18], compute principal Pfaffians recursively by p(empty)=1 and p(S)=sum_{j in S\{i}} a_ij p(S\{i,j}) mod 2, with i the least vertex of S. This gives p([18])=0. The edges e with p([18]\V(e))=0 are exactly the 15 edges inside each of {1,...,6}, {7,...,12}, and {13,...,18}. Label them e1,...,e45 in lexicographic order within those groups. The following 15 triples partition the 45 labels, and every pair within each triple satisfies p([18]\V(e,f))=1:
  {1,19,37}, {20,6,32}, {17,2,41}, {22,7,31}, {34,5,16},
  {3,21,38}, {25,35,12}, {42,27,4}, {33,10,18}, {9,36,28},
  {40,15,23}, {11,45,30}, {13,39,24}, {26,43,8}, {44,29,14}.
The row masks and recurrence determine every finite value.

If F is the set of entries left free by a singularity certificate at A, the multilinear polynomial Pf(A+X_F) is zero. Its x_e coefficient is p([18]\V(e)); its x_e x_f coefficient for disjoint edges is p([18]\V(e,f)). Hence F lies among the 45 labelled edges and contains at most one from each displayed triple. Thus |F|<=15 and every certificate fixes at least 153−15=138 entries.

Every singular alternating 18 by 18 matrix has a 2-dimensional kernel subspace. The supports of its three nonzero vectors total at most 36, so one has support at most 12. Fixing all entries meeting its support leaves at least binom(6,2)=15 free entries while preserving singularity. Thus C_1<=138, proving equality.

The analogous formula for all even n>=20 remains open in the available analysis.

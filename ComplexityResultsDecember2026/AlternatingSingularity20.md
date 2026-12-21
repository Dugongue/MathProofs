# Exact singularity certificate complexity for 20-vertex alternating matrices

Status: finite mathematical certificate, informal for independent review. No Lean audit.

Let ALTSING_20(A)=[rank A<=18] on alternating 20 by 20 matrices over F_2, with 190 strict-upper-triangular input bits. Then C_1(ALTSING_20)=169.

Take A with row bit masks, in column order 1,...,20, equal to (20D58,87C14,CA932,37081,16827,13E54,DAE21,C6608,90605,771E0,919E3,75477,F8E2A,B82FE,F8A9A,47044,87F78,47A09,ADAC4,575C6) in hexadecimal. Its kernel is exactly the 2-dimensional space with nonzero masks 03FFF,FC07F,FFF80, so A is singular.

For even S subset [20], compute principal Pfaffians recursively by p(empty)=1 and p(S)=sum_{j in S\{i}} a_ij p(S\{i,j}) mod 2, where i is the least vertex of S. This gives p([20])=0. The edges e with p([20]\V(e))=0 are exactly the 21 edges inside {1,...,7}, the 21 inside {8,...,14}, and the 15 inside {15,...,20}. Label them e1,...,e57 in lexicographic order within those groups. The following 21 sets partition the 57 labels, and every pair within each set satisfies p([20]\V(e,f))=1:
  {1,48,32}, {3,46,24}, {42,43,5}, {33,54,6}, {25,7,56},
  {36,53,8}, {10,27,44}, {11,51,39}, {41,49,12}, {52,13,29},
  {45,22,15}, {57,37,16}, {55,18,23}, {50,19,30}, {34,20,47},
  {2,31}, {35,4}, {9,26}, {28,14}, {17,40}, {21,38}.
The masks and recurrence determine every stated finite value. The clique list, rather than the search that found it, is the certificate.

If F is the set of entries left free by a singularity certificate at A, the multilinear polynomial Pf(A+X_F) is zero. Its x_e coefficient is p([20]\V(e)); its x_e x_f coefficient for disjoint edges is p([20]\V(e,f)). Hence F lies among the 57 labelled edges and contains at most one from each displayed clique. Thus |F|<=21 and every certificate fixes at least 190−21=169 entries.

Every singular alternating 20 by 20 matrix has a 2-dimensional kernel subspace. Its three nonzero vectors have total support at most 40, so one has support at most floor(40/3)=13. Fixing all entries meeting that support leaves at least binom(7,2)=21 free entries and preserves singularity. Hence C_1<=169, proving equality.

The analogous formula for all even n>=22 remains open in the available analysis.

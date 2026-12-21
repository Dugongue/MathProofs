# Exact singularity certificate complexity for 10-vertex alternating matrices

Status: finite mathematical certificate with a reproducible Pfaffian recurrence; informal, for independent review. No Lean audit.

For a 10 by 10 alternating matrix A over F_2, take its 45 strict-upper-triangular entries as input bits and let ALTSING_10(A)=[rank A<=8]. The maximum 1-certificate complexity is C_1(ALTSING_10)=39.

**Witness and finite tables.** Take A with row bit masks, in column order 1,...,10, equal to (076,129,181,3C2,301,283,089,36C,29E,1B8) in hexadecimal. Equivalently, its upper-triangular 1-entries are
  12,13,15,16,17,24,26,29,38,39,47,48,49,4-10,59,5-10,68,6-10,78,89,8-10,9-10.
The vector with support {1,2,3,4,5,6,9} (mask 13F) is in its kernel, so A is singular.

For even S subset [10], compute its principal Pfaffian p(S) by p(empty)=1 and
  p(S)=sum_{j in S\{i}} a_ij p(S\{i,j}) mod 2,
with i the least vertex of S. This gives p([10])=0. Among the 45 edges e, exactly these 12 have p([10]\V(e))=0:
  e1=12, e2=13, e3=16, e4=23, e5=26, e6=36,
  e7=45, e8=49, e9=59, e10=78, e11=7-10, e12=8-10.
The pairs of these edges with nonzero complementary 6-vertex Pfaffian are exactly
  (1,7),(1,9),(2,8),(2,9),(2,10),(2,12),(3,10),(3,11),
  (4,7),(4,8),(4,10),(4,12),(5,7),(5,9),(5,10),(5,11),
  (6,8),(6,9),(6,11),(6,12),(7,10),(7,12),(8,10),(8,11),(9,11),(9,12).
Each table entry follows from the displayed two-term-at-a-time Pfaffian recurrence.

**Lower bound.** If F is the set of entries left free by a singularity certificate at A, the multilinear polynomial Pf(A+X_F) vanishes identically. Its coefficient for x_e is p([10]\V(e)), and for x_e x_f when e,f are disjoint is p([10]\V(e,f)). Thus F consists only of the 12 listed edges and is an independent set in the pair-conflict graph above. Its vertices partition into six cliques:
  {1,7}, {3,10}, {2,9,12}, {5,11}, {4,8}, {6}.
Every independent set has at most six vertices, so every certificate fixes at least 45-6=39 entries.

**Upper bound.** Every singular alternating 10 by 10 matrix has a kernel subspace of dimension two. One of its three nonzero vectors has support at most floor(20/3)=6. Fixing all edges meeting that support preserves a kernel vector and fixes at most 45-binom(4,2)=39 entries. Hence C_1<=39, proving equality.

The proposed formula for every even n>=12 remains open in the available analysis. This concerns entry-query certificates, not arithmetic-time complexity of rank computation.

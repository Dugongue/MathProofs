# Exact singularity certificate complexity for 12-vertex alternating matrices

Status: finite mathematical certificate with a reproducible Pfaffian recurrence; informal, for independent review. No Lean audit.

For a 12 by 12 alternating matrix A over F_2, take its 66 strict-upper-triangular entries as input bits and let ALTSING_12(A)=[rank A<=10]. The maximum 1-certificate complexity is C_1(ALTSING_12)=60.

**Witness and finite certificate.** Take A with row bit masks, in column order 1,...,12, equal to (FF6,A55,4EB,114,E8B,305,187,C55,A69,933,095,393) in hexadecimal. A is alternating: its diagonal bits are zero and row i bit j equals row j bit i. Its kernel is exactly the 2-dimensional space with nonzero masks 0FF, F0F, FF0, so A is singular.

For even S subset [12], compute the principal Pfaffian p(S) recursively from p(empty)=1 and
  p(S)=sum_{j in S\{i}} a_ij p(S\{i,j}) mod 2,
where i is the least vertex of S. This gives p([12])=0. The edges e with p([12]\V(e))=0 are exactly the six edges in each of the groups {1,2,3,4}, {5,6,7,8}, {9,10,11,12}. Number them lexicographically within each group:
  e1=12,e2=13,e3=14,e4=23,e5=24,e6=34;
  e7=56,e8=57,e9=58,e10=67,e11=68,e12=78;
  e13=9-10,e14=9-11,e15=9-12,e16=10-11,e17=10-12,e18=11-12.
The following six triples partition these 18 edges, and every pair within each triple has p([12]\V(e,f))=1:
  {1,10,14}, {18,4,8}, {11,5,16}, {12,13,6}, {9,3,15}, {17,2,7}.
These 18 singleton and 18 displayed pair Pfaffian values are reproducible from the recurrence and masks.

**Lower bound.** If F is the set of free entries in a singularity certificate at A, the polynomial Pf(A+X_F) must vanish at every Boolean assignment. It is multilinear, so every coefficient vanishes. Its x_e coefficient is p([12]\V(e)); its x_e x_f coefficient for disjoint edges is p([12]\V(e,f)). Thus F lies in the listed 18 edges and contains at most one from each of the six displayed conflict cliques. Hence |F|<=6 and every certificate fixes at least 66-6=60 entries.

**Upper bound.** Every singular alternating 12 by 12 matrix has a 2-dimensional kernel subspace. The supports of its three nonzero vectors total at most 2n=24, so one has support at most 8. Fix all entries meeting this support; the at least four remaining vertices contribute at least binom(4,2)=6 free entries, and the kernel vector persists under every completion. Thus C_1<=60, proving equality.

The proposed equality for all even n>=14 remains open in the available analysis. This concerns entry-query certificates, not arithmetic-time complexity of rank computation.

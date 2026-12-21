# Exact singularity certificate complexity for 8-vertex alternating matrices

Status: finite mathematical certificate with a reproducible Pfaffian recurrence; informal, for independent review. No Lean audit.

Let ALTSING_8(A)=[rank A<=6] for an 8 by 8 alternating matrix over F_2, with its 28 strict-upper-triangular entries queried individually. Let C_1 be the maximum, over singular inputs, of the fewest entries whose values force singularity. Then C_1(ALTSING_8)=25.

**Witness.** Use the alternating matrix A with row bit masks, in column order 1,...,8, equal to (2A,F5,A2,91,EA,97,92,7E) in hexadecimal. Equivalently, its upper-triangular 1-entries are
  12,14,16,23,25,26,27,28,36,38,45,48,56,57,58,68,78.
The vector with support {1,2,3,5,6} is in its kernel, so A is singular.

For an even vertex subset S, compute its principal Pfaffian p(S) over F_2 by p(empty)=1 and
  p(S)=sum_{j in S\{i}} a_ij p(S\{i,j}) mod 2,
where i is the least vertex of S. Direct application gives p([8])=0. Among the 28 edges e, exactly seven have p([8]\V(e))=0:
  e1=12, e2=13, e3=23, e4=47, e5=48, e6=56, e7=78.
For two disjoint edges among these, the pairs with p([8]\V(e,f))=1 are exactly
  (e1,e5),(e1,e7),(e2,e4),(e2,e6),(e2,e7),
  (e3,e4),(e3,e5),(e3,e6),(e4,e6),(e6,e7).
These small Pfaffian computations can be checked from the displayed recurrence alone.

**Certificate criterion and lower bound.** If F is the set of entries left free in a certificate at A, Pf(A+X_F) must vanish identically as a multilinear polynomial on the Boolean cube. The coefficient of x_e is p([8]\V(e)); the coefficient of x_e x_f for disjoint edges is p([8]\V(e,f)). Hence F must be a subset of {e1,...,e7} and an independent set in the conflict graph listed above. On {e1,e2,e3,e4,e5,e7}, the conflicts form the six-cycle e1-e5-e3-e4-e2-e7-e1, whose independence number is 3. Vertex e6 conflicts with e2,e3,e4,e7; its only possible partners e1,e5 conflict with one another. Thus every independent set has size at most 3. Every certificate at A fixes at least 28-3=25 entries.

**Upper bound.** At any singular 8 by 8 alternating A, its kernel has dimension at least 2. Among the three nonzero vectors in any 2-dimensional kernel subspace, one has support at most floor(16/3)=5, since each coordinate occurs in either zero or two of them. Fixing all edges meeting that support preserves this kernel vector under every completion, and fixes at most 28-binom(3,2)=25 entries. Hence C_1<=25. Combining with the witness gives equality.

The analogous exact formula for all even n>=10 remains open in the available analysis. This result is for entry-query certificates, not arithmetic-time complexity of matrix rank.

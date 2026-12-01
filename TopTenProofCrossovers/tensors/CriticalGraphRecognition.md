# Recognizing saturated tensor networks on arbitrary graphs

Let \(G\) be a nonempty finite simple undirected graph with positive bond widths \(r_e\). Put \(d_v=\prod_{e\ni v}r_e\), using the empty product one. A nonzero tensor is saturated if its mode-\(v\) support has dimension \(d_v\) at every vertex.

**Theorem.** For dense rational input satisfying saturation, exact membership in the complex tensor network of \(G\) is decidable in deterministic polynomial bit time, with the graph and widths variable. The same is true of exact membership over the reals. The graph and widths can also be recovered in deterministic polynomial bit time from the tensor alone, if any saturated model exists, up to width-one edges.

Compress each physical support to dimension \(d_v\) by rational basis selection and left inverses. These local operations and the corresponding injections preserve exact membership. In the compressed spaces, saturation forces every local realization map to be invertible. The critical graph tensor is the tensor product of its edge tensors \(\Omega_e=\sum_{j=1}^{r_e}e_j\otimes e_j\), regrouped at the vertices. The exact test is thus recognition of this fixed-partition local linear orbit. [Landsberg, Qi and Ye, critical network geometry](https://arxiv.org/abs/1105.4449) · [Bernardi, De Lazzari and Gesmundo, graph tensors](https://arxiv.org/abs/2101.03148)

For an edge \(e=uv\), let \(S_e\subset V_u\otimes V_v\) be the column space of the flattening with row modes \(u,v\). At each endpoint \(v\), define
\[
A_{v,e}=\{X\in\operatorname{End}(V_v):(I\otimes X)S_e\subseteq S_e\},
\qquad B_{v,e}=A_{v,e}'.
\]
Use the corresponding tensor position for the other endpoint. A prime denotes the commutant inside the matrix algebra on that site. Check the following conditions.

1. \(\dim S_e=d_ud_v/r_e^2\) at every edge.
2. Each \(B_{v,e}\) becomes a full matrix algebra of degree \(r_e\) over \(\mathbb C\), and \(A_{v,e}=B_{v,e}'\).
3. At each site the algebras \(B_{v,e}\) for distinct incident edges commute elementwise.

In the graph tensor basis, \(S_e=\mathbb C\Omega_e\otimes V_{u,\mathrm{ext}}\otimes V_{v,\mathrm{ext}}\), where \(V_{v,\mathrm{ext}}\) groups all incident factors except \(e\). Contracting the complementary vertices spans every external endpoint index independently. Expand an endpoint operator in matrix units on its external space. It preserves \(S_e\) exactly when each coefficient on the \(e\)-factor sends \(\Omega_e\) into its own line. The isomorphism from the dual of one end of \(\Omega_e\) to the other implies each coefficient is scalar. This gives \(A_{v,e}=I\otimes\operatorname{End}(V_{v,\mathrm{ext}})\) and \(B_{v,e}=\operatorname{End}(\mathbb C^{r_e})\otimes I\). Arbitrary local invertibles simply conjugate the algebras. Necessity follows.

For sufficiency the commuting split simple algebras at a site induce a unital map
\[
\bigotimes_{e\ni v}B_{v,e}\longrightarrow\operatorname{End}(V_v).
\]
The source is a simple matrix algebra of dimension \(d_v^2\), so the map is injective and then an isomorphism. The defining module for a full matrix algebra is unique up to isomorphism. It gives a site factorization \(V_v=\bigotimes_{e\ni v}V_{v,e}\) of the prescribed dimensions, with each \(B_{v,e}\) acting on its designated factor. Condition 2 makes each \(A_{v,e}\) the full algebra on the remaining factors.

The pair support \(S_e\) is invariant under the two external full matrix algebras. Applying their matrix units to pick any external coordinate of any vector and move it to every coordinate proves that \(S_e=W_e\otimes V_{u,\mathrm{ext}}\otimes V_{v,\mathrm{ext}}\) for some \(W_e\subset V_{u,e}\otimes V_{v,e}\). Condition 1 makes \(W_e\) a line. A generator has Schmidt rank \(r_e\), since otherwise the physical support at an endpoint would have dimension less than \(d_v\). Membership of \(T\) in its pair supports puts \(T\) simultaneously on all these edge lines. They are on disjoint edge-pair factors, so this intersection is their tensor product, with one-dimensional factors at isolated sites. This intersection identity follows by choosing a complement to each line and distributing tensor products across direct sums. Each edge line is equivalent to the canonical edge line through invertible maps on its ends. An overall nonzero scalar is absorbed at any site. This proves exact membership.

Support bases, the two endpoint algebras, and their commutants are obtained by rational linear systems. For condition 2, test that the center has dimension one, the algebra dimension is \(r_e^2\), and the regular trace pairing \(\operatorname{Tr}(L_{xy})\) is nondegenerate. The trace pairing criterion follows by filtering the regular module by powers of the radical, as in the [triangle computation](ExactTriangle.md). In characteristic zero these tests commute with scalar extension and give a full matrix algebra over \(\mathbb C\). Products and dimension comparisons suffice for the other checks. All matrix dimensions are polynomial in the dense input, and rational minor bounds apply to the fixed sequence of linear algebra operations, giving polynomial bit complexity.

## Graph recovery and real recognition

For a nonedge \(uv\), the same graph-basis calculation gives \(\dim S_{uv}=d_ud_v\). Consequently any saturated realization determines every width, including width one for a nonedge, by
\[
r_{uv}^2=d_ud_v/\dim S_{uv}.
\]
Compute this for all pairs from their actual support ranks. Reject if any quotient is not a positive integer square or if the product of the recovered incident widths at any site differs from \(d_v\). Delete width-one edges and run the recognition test on the resulting weighted graph. This checks existence and recovers the unique graph and widths after ignoring width-one edges. Parallel edges can instead be fused into one edge whose width is their product, by grouping bond indices.

For real membership require in addition that each \(B_{v,e}\) split over \(\mathbb R\). The proof of sufficiency then uses real site bases and real edge lines. An algebra passing the complex test is central simple over \(\mathbb R\), hence is \(\operatorname{Mat}_r(\mathbb R)\) or, for even \(r\), \(\operatorname{Mat}_{r/2}(\mathbb H)\). The signature difference of the same regular trace form is \(+r\) in the split case and \(-r\) in the quaternionic case. In \(\operatorname{Mat}_s(D)\) for \(D=\mathbb R,\mathbb H\) the trace is proportional by a positive factor to the real part of the matrix trace. At a diagonal entry the quadratic form \(\Re(q^2)\) has inertia \((1,0)\) or \((1,3)\) respectively. A pair of opposite off-diagonal entries forms a hyperbolic block, since each subspace alone is isotropic and the pairing between them is nondegenerate. The two signature differences are therefore \(s\) and \(-2s\). Exact rational symmetric congruence computes inertia in polynomial bit time. This proves real recognition and recovery.

For equal-width cycles, the result gives deterministic decision for dense block-preserving TRACE-TI. Earlier TRACE-TI work records a randomized complex algorithm, and studies black-box TRACE in a broader variable-change model. The result here starts from an explicit tensor and uses the known site partition. It is also distinct from the orbit-closure intersection test for two tensor-network parameter assignments. [Murthy, Nair and Saha](https://drops.dagstuhl.de/entities/document/10.4230/LIPIcs.MFCS.2020.72) · [Lysikov and Walter](https://arxiv.org/abs/2411.04639)

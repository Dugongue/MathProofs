# Two transfers from graphs to equations and epimorphisms

## 1. Parameterized equation solving in one infinite dihedral group

Let \(D_\infty=\langle r,s\mid s^2=1,\ srs=r^{-1}\rangle=\mathbb Z\rtimes C_2\). The constant \(r\) always denotes the same fixed generator. An input consists of an odd integer \(n\ge5\) in binary and a finite simple graph \(G\), used to specify the following equations. Use a variable \(x_v\) at each vertex and private \(z_e,t_e\) on each edge. Orient edges arbitrarily for writing the equations:
\[
 x_v^2=1,\qquad [t_e,r]=1,\qquad
 x_u x_v=z_e r z_e^{-1}t_e^n\quad(e=u\to v).
\]
The graph describing where equations meet is the interaction graph \(G\). We also consider the ordinary word version obtained by replacing powers with the explicit auxiliary equations below.

**Theorem.** Existence of a solution over the fixed group \(D_\infty\) is XNLP-complete for the width of a supplied path decomposition, and XALP-complete for the width of a supplied tree decomposition. The bounds hold with either the interaction graph or the primal graph of the ordinary word version as the supplied decomposition graph. Over the interaction graph the problem is W[SAT]-hard and in W[P] for feedback vertex number, and can be solved in \(2^{O(r_G)}|I|^{O(1)}\) time and polynomial space for feedback edge number \(r_G\) and input length \(|I|\). The hardness statements for the interaction graph hold on connected, \(2\)-degenerate sources of girth \(\Omega(|V(G)|^{1-\epsilon})\) for every fixed \(0<\epsilon<1\). The only named group constant besides the identity is \(r\).

The coefficient completion \(\widehat{\mathbb Z}\rtimes C_2\) preserves and reflects solvability. For each prime \(p\), the group \(\mathbb Z_p\rtimes C_2\) instead tests homomorphism to \(C_{p^{v_p(n)}}\) if \(p\mid n\), with solvability automatic if \(p\nmid n\). The individual \(p\)-adic tests can all pass while the integral and full profinite tests fail, already for \(G=C_7\) and \(n=35\).

The complexity input is Jason Davies's odd-cycle homomorphism theorem, including its certified width transfer and its feedback-edge algorithm. The fixed-group construction and completion comparison below supply the new deductions. [Davies, Theorems 1 and 15 and Lemma 11, Hexagon 2611.00633v1](https://hexagonmath.org/2611.00633v1)

### Exact transfer, including witnesses

In \(D_\infty\), an element of square one is the identity or a reflection \(r^a s\). The centralizer of \(r\) consists of rotations and every conjugate of \(r\) is \(r\) or \(r^{-1}\). Consequently the right-hand side of an edge equation is a rotation whose exponent is \(\pm1\) modulo \(n\), so it cannot be the identity. The left-hand side cannot consist of one identity and one reflection, since its product would be a reflection. It also cannot consist of two identities. Hence both ends of every edge are reflections. If \(x_u=r^{a_u}s\) and \(x_v=r^{a_v}s\), their product is \(r^{a_u-a_v}\). Thus vertex reflection exponents modulo \(n\) yield a homomorphism \(G\to C_n\), with any values assigned to isolated vertices.

Conversely choose integer representatives \(a_v\) of a given homomorphism's colors. For each oriented edge there is exactly one sign \(\sigma_e\in\{1,-1\}\) with \(a_u-a_v\equiv\sigma_e\pmod n\), since \(n\ge5\). Put \(x_v=r^{a_v}s\), choose \(z_e=1\) for sign \(1\) and \(z_e=s\) for sign \(-1\), and put \(t_e=r^{(a_u-a_v-\sigma_e)/n}\). These choices satisfy all equations. When there are no isolated vertices, there is more precisely one set of solution choices in bijection with \(\mathbb Z^{|V(G)|+|E(G)|}\) over every homomorphism \(G\to C_n\): independently add a multiple of \(n\) to each vertex exponent and choose the rotation coordinate of each \(z_e\). The parity coordinate of \(z_e\) and all of \(t_e\) are then forced. Hence restricting vertex exponents to \([0,n-1]\) and the rotation coordinate of every \(z_e\) to zero gives exactly one canonical witness per color assignment.

### Ordinary equations of bounded length and preservation of width

Read the binary digits \(b_1,\ldots,b_\ell\) of \(n\) most significant first. Replace \(t_e^n\) by a final private variable \(p_\ell\), with private intermediate variables and equations
\[
 p_0=1,\qquad p_i=p_{i-1}p_{i-1}t_e^{b_i}.
\]
For \(b_i=0\) omit the last letter. These equations uniquely force the binary-prefix powers, so add no witness choices. Each word equation has at most six letters and the output size is polynomial in the bit length of the input. Counters and input scans emit this translation in logarithmic space.

A primal graph places a clique on the variables of each equation. In a supplied tree decomposition of \(G\), attach at one bag containing \(u,v\) a chain of bags for each edge, with the four private or endpoint labels \(z_e,t_e,x_u,x_v\) and the two adjacent power variables in each chain bag. This covers the commutation, power, and final edge equations and increases width to at most \(\max(w,5)\). For a path decomposition insert the chain after the chosen bag, retaining the whole old bag at every inserted position. This costs at most four additional variables per bag. Process several edges assigned to a bag sequentially. Both constructions need only logarithmic-space scans plus width-sized output if desired. Conversely delete all private variables from the supplied primal decomposition. Every edge of \(G\) survives as a co-occurrence because its two endpoints occur together in the final edge equation. Empty bags may be retained. Thus the source width is at most the supplied width for the expanded system. Input is given by the stated template, including its tags if expanded, so reading \(G,n\) is direct.

The equivalence now transfers the upper and lower bounds in Davies's Theorem 1 and the algorithm in Theorem 15. In particular the binary \(n\) causes no parameterized space loss: Lemma 11 caps \(n\) for the decision algorithm without changing the graph. The feedback and girth statements use \(G\) itself. The expanded primal graph includes the auxiliary cliques and has no asserted girth bound. General equations over virtually abelian targets have separate decision and complexity theories. The present statement isolates the exact parameterized behavior and coefficient comparison for these fixed-generator, bounded-word-length systems. [Davies](https://hexagonmath.org/2611.00633v1) · [Elder, Shen and Weiss, equation reductions and virtually abelian targets](https://oa.tib.eu/renate/server/api/core/bitstreams/83e8d428-857c-4c6c-a84c-ecf0c79f7840/content)

### Integral and local coefficient models

For \(R=\mathbb Z_p\) or \(\widehat{\mathbb Z}\), form \(R\rtimes C_2\), with inversion by the second factor. Use the same fixed \(r=(1,0)\). These are torsion-free additive coefficient rings, so the involution, centralizer, and conjugation calculations hold verbatim. If \(R/nR\) is nonzero, it is \(\mathbb Z/p^{v_p(n)}\) in the \(p\)-adic case and \(\mathbb Z/n\mathbb Z\) in the profinite case. Reducing reflection exponents yields precisely the asserted graph test. Each coloring lifts because the prescribed differences minus the selected signs belong to \(nR\). If \(p\nmid n\), choose all vertex and conjugator variables to be the identity and use the rotation with coordinate \(-1/n\) at every \(t_e\).

The group with coefficients \(\widehat{\mathbb Z}\) is the actual profinite completion of \(D_\infty\). Every finite-index normal subgroup contains \(r^m\) for some positive \(m\), giving a cofinal family of quotients with rotation coordinate \(\mathbb Z/m\). For \(n=35\), the two nontrivial independent tests are \(C_7\to C_5\) and \(C_7\to C_7\). The first comes from a closed walk with six forward steps and one backward step, and the second is immediate. The integral and completed tests require \(C_7\to C_{35}\), which is impossible by Davies's Lemma 11. In the product of the independent primewise coefficient models the sign choices for a conjugator may differ by prime. The actual profinite completion retains a single sign coordinate per variable. [Davies, Lemma 11](https://hexagonmath.org/2611.00633v1)

## 2. Local presentations do not determine epimorphism counts to the dihedral group of order eight

Write \(D_8\) for the dihedral group of order \(8\). For a square binary matrix \(M\) of order \(N\), use a generator pair \(a_{i,\xi},b_{i,\xi}\) for every \(1\le i\le N\) and \(\xi\in\{0,1\}\), an extra pair \(a_*,b_*\), and central generators \(c_1,\ldots,c_N,c_*\). All named generators have square one. Distinct pairs commute elementwise. Prescribe
\[
 [a_{i,\xi},b_{i,\xi}]=\prod_{j=1}^N c_j^{M_{ji}},\qquad
 [a_*,b_*]=c_* .
\]
Call the resulting group \(G_M\). The sparse presentation encoding makes all fixed rules implicit and stores the support of the displayed commutator vectors. A generator query returns its incident entries, with labels. A query at one of the two letters of a pair returns that pair's commutator support. A query at a central letter returns the pairs in whose commutator support it occurs. The extra pair and its coordinate are public fixed positions. With row and column weights at most three, every answer has an absolute bound on its number of entries.

**Theorem.** Each \(G_M\) is class two of exponent four, has order \(2^{5N+3}\), always surjects onto \(D_8\), and satisfies
\[
 \#\operatorname{Epi}(G_M,D_8)=2^{5N+3-\operatorname{rank}_{\mathbb F_2}M}.
\]
In the sparse presentation model the exact count is computable in polynomial time if the full input is supplied. For a fixed \(\epsilon>0\), approximating its base-two logarithm to additive error \(\epsilon N\) with success probability \(2/3\) on every input requires \(\Theta(N)\) randomized generator queries, for both worst-case and worst-case expected query complexity, even when computation is free. There are also two sequences of these marked presentation incidence graphs with the same local limit and different limiting normalized logarithmic counts. The normalization here divides by \(5N+3\), the number of declared generators and the base-two logarithm of the group order.

The query input is Yoshida's Theorem 1.4(i) on sparse binary matrix rank. The local-limit input is Yoshida's Theorem 1.1. The new step is an exact surjective count in a sparse nonabelian group model, with the same output target for every instance. [Yoshida, Hexagon 2611.01037v1](https://hexagonmath.org/2611.01037v1)

### Normal form and count

Let \(J\) be the set of pairs, \(V=\mathbb F_2^J\oplus\mathbb F_2^J\), and \(C=\mathbb F_2^{N+1}\). Write \(w_i\in C\) for column \(i\) extended by a zero final coordinate, repeating it at both paired indices in \(J\). Put \(w_*=c_*\). Use the following multiplication on \(V\oplus C\):
\[
 (x,y,z)(x',y',z')=
 \left(x+x',y+y',z+z'+\sum_{k\in J}x_k y'_k w_k\right).
\]
The correction is bilinear and hence a group cocycle. This multiplication realizes all named generators as standard basis elements and satisfies their stated relations. Conversely these relations collect any word into the corresponding ordered product with exponents zero or one. The model separates all such products and shows that the presentation defines exactly this group. Its order is \(2^{2|J|+\dim C}=2^{5N+3}\). All commutators are central. The extra pair has nontrivial commutator and its product has order four, while every square in the group is central of exponent at most two.

A surjection onto \(D_8\) must send some generator pair to noncommuting involutions, since all other generator pairs commute by the presentation. In \(D_8\) these two involutions are reflections and generate the target. There are exactly eight ordered pairs of this kind: each of four reflections has precisely two noncommuting reflection partners. Every other input pair then lands in the center by the cross-pair commuting relations. All the \(c_j\) also land in the center by surjectivity. If a duplicated pair were noncommuting, its duplicate would have to have the same commutator, although its images are central. Thus the only possible noncommuting pair is the extra one.

The other \(4N\) pair generators independently have two central image choices each. Central images correspond to linear functionals \(C\to\mathbb F_2\) killing the image of \(M\), with \(c_*\) sent to the nontrivial central element. There are \(2^{N-\operatorname{rank}M}\) such functionals, and each set of these choices gives a surjection by the presentation. Multiplying \(8\), \(2^{4N}\), and \(2^{N-\operatorname{rank}M}\) gives the formula. Equivalently the number of distinct kernels of such epimorphisms is one eighth of the count, since the postcomposition action of the eight automorphisms of \(D_8\) is free on epimorphisms, and two have equal kernel exactly when they differ by an automorphism.

### Oracle complexity and local limits

A column query to \(M\) answers the entire response at one letter of its pair. A row query answers the response at a central letter, by duplicating the returned positions. Fixed relations and the extra pair are handled without any input queries. From the purported logarithmic count, subtract it from \(5N+3\) to estimate rank. Yoshida's Theorem 1.4(i) now gives the lower bound with its stated error and success parameters, for both expected and worst-case costs. Reading all \(N\) columns and applying Gaussian elimination attains the upper bound. In particular the lower bound concerns the oracle model, and holds even on the promise that a surjection always exists and the source group order is known. [Yoshida, Theorem 1.4(i)](https://hexagonmath.org/2611.01037v1)

For the local assertion define a marked graph with a vertex for every declared generator. Mark the first and second letter of each ordinary pair by their roles and their duplicate index, and mark the central letters by their role. Join the two letters of each pair, and join each letter of a pair to each central vertex in its nonzero commutator support. Give the extra pair and its central letter separate marks. This is a graph for the sparse data, with a bounded number of edges at every vertex.

For each of the two graph sequences \(X_i^0,X_i^1\) in Yoshida's Theorem 1.1 use \(M=\operatorname{Adj}(X_i^j)\). An original vertex gives five marked positions, four pair letters and one central letter. The new adjacencies either stay within one original vertex or move along one original graph edge. A rooted radius-\(R\) ball in a chosen position is thus determined by the rooted radius-\(R\) ball of the original vertex and the position chosen. Outside the three extra vertices, choosing a uniform presentation root is exactly choosing a uniform original vertex and one of its five positions uniformly. The extra vertices form a separate three-vertex component, whose proportion tends to zero. Thus the two marked presentation sequences have the same local limit. Yoshida's two distinct limiting normalized ranks \(a_0,a_1\) give distinct limiting normalized logarithmic counts \(1-a_0/5\) and \(1-a_1/5\). This is a failure of local determination of an exact invariant of map counts to a fixed nonabelian group. [Yoshida, Theorem 1.1](https://hexagonmath.org/2611.01037v1)

For related group-counting results using obstruction theory, see Samperton and Weiss. Those theorems concern different inputs or counting all homomorphisms. The exact formula and sparse-oracle transfer above are proved directly. Both sections contain written arguments, and scientific priority of the consequences remains unchecked beyond the cited comparisons. [Samperton and Weiss](https://arxiv.org/abs/2602.02885)

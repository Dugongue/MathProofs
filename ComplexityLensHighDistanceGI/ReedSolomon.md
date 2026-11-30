# Graph isomorphism on graphs of high minimum glue support

Write
\[
\gamma(G)=\min_{0\ne x\in\mathbb F_2^{V(G)}}|\operatorname{supp}(x)\cup\operatorname{supp}(A_Gx)|.
\]
This is the minimum site support of a nonzero word of the graph glue \(L_{A_G}\). The literature identifies it with one plus the minimum degree among local-complementation representatives. [Javelle–Mhalla–Perdrix, characterization and high-distance examples](https://arxiv.org/abs/1204.4564)

**Theorem.** For every fixed real \(0<\alpha<1\), there is a deterministic polynomial-time transformation \(G\mapsto T_\alpha(G)\) such that \(\gamma(T_\alpha(G))\ge |V(T_\alpha(G))|^\alpha\), and \(G\cong G'\) if and only if \(T_\alpha(G)\cong T_\alpha(G')\). Every isomorphism of transformed graphs yields an original isomorphism by polynomial-time contraction of intrinsic blocks, and every original isomorphism lifts. Consequently a polynomial-time GI algorithm on the stated high-support class suffices for general GI in polynomial time. The same transfer holds for finding and exactly counting isomorphisms, and for canonization.

## 1. An explicit large-support bipartite pad

Choose a power of two \(q=2^m\) with \(m\ge2\) and enumerate \(\mathbb F_q\). The field can be constructed deterministically in time polynomial in \(q\), for example by enumerating degree-\(m\) binary polynomials and testing divisibility by every monic binary polynomial of degree at most \(\lfloor m/2\rfloor\) until an irreducible one is found. Let \(C\) consist of vectors of evaluations at all \(q\) points of polynomials of degree less than \(k=q/2\) over this field. The difference of any two codewords is a codeword and a nonzero polynomial has at most \(k-1\) roots, so \(d(C)\ge q-k+1\). A nonzero vector of weight at most \(k\) cannot lie in the Euclidean dual \(C^\perp\), since degree less than \(k\) suffices to interpolate arbitrary values at its support and thus produce a nonzero dot product. Hence \(d(C^\perp)\ge k+1\).

Fix one binary basis of \(\mathbb F_q\) and expand every field symbol in that basis. The resulting binary linear code \(D\) has length \(w=mq\), dimension \(mk=w/2\), and minimum distance at least \(q/2+1\). For the dual, choose the binary basis dual under the nondegenerate trace pairing \(\operatorname{Tr}_{\mathbb F_q/\mathbb F_2}(uv)\). Nondegeneracy follows because the trace is a nonzero linear map (its defining polynomial \(X+X^2+\cdots+X^{2^{m-1}}\) is nonzero of degree less than \(q\)), and multiplication by a nonzero element permutes the field. The binary dot product of the ordinary-basis expansion of \(c\) and the dual-basis expansion of \(z\) is \(\operatorname{Tr}(\sum_i c_i z_i)\). If it vanishes for all \(c\in C\), then it also vanishes after multiplying each \(c\) by any field scalar. Nondegeneracy forces the field-valued dot product itself to vanish for all \(c\in C\). Thus \(D^\perp\) is exactly the dual-basis expansion of \(C^\perp\), and \(d(D^\perp)\ge q/2+1\). In both expansions each nonzero field symbol contributes at least one nonzero bit.

Find systematic binary coordinates for \(D\) by Gaussian elimination and use its generator matrix \([I\mid P]\). Let \(B\) be the adjacency matrix of the simple bipartite graph
\[
B=\begin{pmatrix}0&P\\P^{\mathsf T}&0\end{pmatrix}.
\]
For \(x=(u,v)\), a glue word has outputs \(Pv,P^{\mathsf T}u\). Its site support contains the support of each binary word \((u,P^{\mathsf T}u)\in D\) and \((Pv,v)\in D^\perp\). One of these is nonzero for every \(x\ne0\); choosing \(u=0\) or \(v=0\) shows that the minimum site support equals \(\min(d(D),d(D^\perp))\). This is the standard systematic-code construction of bipartite graph glue. [Javelle–Mhalla–Perdrix, reduction from linear-code minimum distance](https://arxiv.org/abs/1204.4564)

Add any missing edges of a cycle through all \(w\) sites and denote the new simple graph by \(H\). It is 2-vertex-connected because the cycle stays connected upon deleting any single vertex. The adjacency difference \(\Delta=A_H+B\) has maximum column weight two. If the site support of \((x,A_Hx)\) has size \(s\), then the site support of \((x,Bx)\) has size at most \(s+|\operatorname{supp}(\Delta x)|\le s+2|\operatorname{supp}(x)|\le3s\). Thus
\[
\gamma(H)\ge (q/2+1)/3.
\]

## 2. Attach the pad while preserving isomorphisms

Choose one distinguished vertex \(a\in V(H)\). For each vertex \(v\) of the input \(n\)-vertex graph \(G\), put a disjoint copy \(H_v\) of \(H\), with distinguished vertex \(a_v\). The only edges between distinct copies are \(a_va_u\) for \(vu\in E(G)\). The construction has \(N=nw\) vertices. In any nonzero input vector \(x\), some restriction \(x|_{H_v}\) is nonzero. On that copy the outside contribution to \(A_{T_\alpha(G)}x\) changes only the distinguished output coordinate. Changing one coordinate loses at most one site from the support union, so
\[
\gamma(T_\alpha(G))\ge(q/2+1)/3-1.
\]

Choose an integer \(c>\max(1,\alpha/(1-\alpha))\). For sufficiently large fixed integer \(K\), choose the smallest power of two \(q\ge K n^c\) for positive \(n\). Then \(w>n\) and
\[
(q/2+1)/3-1\ge (nq\log_2 q)^\alpha.
\]
Indeed at fixed \(K\) the ratio of the left side to the right tends to infinity, since \(c(1-\alpha)>\alpha\), and raising \(K\) handles all finite exceptions. More explicitly \(q^{1-\alpha}/(\log_2 q)^\alpha\) is eventually increasing in \(q\), so increasing \(K\) preserves the bound once the original choice of \(K\) guarantees it for sufficiently large \(n\). One can choose \(c\) using a rational exponent strictly between \(\alpha\) and \(1\) and use only this rational in fixing the constants. Map the empty graph to a single edge, which has minimum glue support two and is smaller than every nonempty output. Recovery in that case returns the empty graph directly. All pad construction and graph construction steps are polynomial at fixed \(\alpha\).

A 2-connected subgraph that meets \(H_v\setminus\{a_v\}\) and the exterior of \(H_v\) would be disconnected by deleting \(a_v\), which every path between these two sets must cross. Therefore every maximal 2-connected block which contains a nonroot lies inside a single \(H_v\), and since each \(H_v\) is 2-connected, the block must be all of \(H_v\). Every block with roots only has order at most \(n<w\). It follows that the pads are precisely the maximal 2-connected blocks of order \(w\). Standard depth-first search finds these blocks in polynomial time. Contract each such block to one vertex, dropping internal edges. The resulting graph is exactly \(G\), and contraction transports every isomorphism of transformed graphs. Each isomorphism of the original graphs lifts by transporting their copies along the given isomorphism and using the fixed copy labels inside the pads. Thus the equivalence and the search transfer hold.

## 3. Exact counts and canonization

For a nonisolated input vertex, its root is the unique vertex of its block incident to the exterior, so internal lifts must map root to root. For an isolated input vertex there is no corresponding restriction. If \(i\) of the \(n\) input vertices are isolated, the number of lifts of every original isomorphism is the same number
\[
|\operatorname{Aut}(H,a)|^{n-i}|\operatorname{Aut}(H)|^i.
\]
One can obtain the two factors by queries to a promised exact-count algorithm. One query counts automorphisms of \(H\). Another counts automorphisms of two copies of \(H\) connected by a single root-to-root edge; its count is \(2|\operatorname{Aut}(H,a)|^2\). Both auxiliary graphs meet the same high-support promise when \(q\) is chosen as above with \(\max(n,2)\) in place of \(n\), because each has at most \(2w\) vertices and minimum support at least \(\gamma(H)-1\). Exact integer square root and division recover the two factors and original count. For canonization, canonize the transformed graph and sort its recovered pads by the smallest canonical vertex label in each pad. Contracting into that order gives a canonical copy of the input. These transfers work entirely through the high-support promise.

## Scope

The result uses a rooted attachment and block contraction, and padding guarantees every nonzero glue word has support at least a fixed sublinear power of the entire transformed graph order. It supplies a positive transfer from solvers on those inputs to unrestricted GI. The construction does not provide a solver for all high-support graphs or make a claim at a fixed positive fraction of the entire output order. The code-to-bipartite-graph ingredient and the connection to local minimum degree are known; priority for this particular GI reduction has not been established.

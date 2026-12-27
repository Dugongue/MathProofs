# Boolean factors and exact traces in every nontrivial circuit-degree interval

We work with arbitrary binary languages and nonuniform oracle circuits. At length \(m\) a positive integer budget \(k\) allows size \((m+2)^k\), counting inputs, gates and wires, including the ordered input wires of oracle gates. Allow constants, negation and binary conjunction and disjunction. The three versions are unrestricted depth, depth \(k\lceil\log_2(m+2)\rceil\) with at most \(k\) oracle gates per path, and depth \(k\) with unbounded conjunction, disjunction and majority. Degrees are taken under mutual reducibility in the chosen version. Tagged union realizes join. No effectiveness of circuit selection is required.

## Theorem

Fix languages \(B,H\). Call a version active if \(H\) does not reduce to \(B\) in it. Suppose at least one is active. One continuous family of languages indexed by subsets \(A\) of the positive integers gives, in every active version, degrees \(e_A\) with the following properties. Write \(0=[B]\) and \(1=e_{\mathbb N}\), using positive integers throughout.

1. \(0=e_\varnothing<1<[B\oplus H]\). The map \(A\mapsto e_A\) embeds the Boolean algebra of sets modulo finite differences, with actual binary joins and meets. Each piece is a direct factor of the **entire** interval \(I=[0,1]\). In fact
   \[
   I\longrightarrow [0,e_A]\times[0,e_{A^c}],\qquad
   x\longmapsto(x\wedge e_A,x\wedge e_{A^c})
   \]
   is an order isomorphism with inverse join. Both meets exist against arbitrary \(x\in I\).
2. For arbitrary families \(\mathcal L,\mathcal U\) of subsets, there is a degree above all \(e_L\) and below all \(e_U\) if and only if some set \(D\) satisfies \(L\subseteq^*D\subseteq^* U\) for every lower and upper constraint separately. Here \(\subseteq^*\) allows a finite difference. Even if a single interpolating language is tested in different active versions on different constraints, the same conclusion holds. Thus every unfillable cut stays unfillable, with no size restriction.
3. For a fixed active version the possible pairs
   \[
   \mathcal J_x=\{A:e_A\le x\},\qquad
   \mathcal K_x=\{A:x\wedge e_A=0\},\qquad x\in I,
   \]
   are **exactly** the pairs of orthogonal countably generated ideals modulo finite sets. That is, each is the collection of sets almost contained in some member of an increasing sequence, and every member of one has finite intersection with every member of the other. Improper ideals are allowed. The realizing \(x\) may depend on the version.

This strengthens a sparse-length embedding in two directions. It determines the action of the Boolean pieces on all intermediate degrees and prescribes both traces of one intermediate degree. For example, for any partition into infinite blocks one can arrange that the pieces below \(x\) are precisely those almost covered by finitely many blocks, while every nonzero piece meets \(x\) nontrivially.

## Separated lengths

We give the details independently. The starting sparse-length idea also appears in *Every nontrivial interval of circuit degrees contains a compact universal family for finite joins*, §2. Reductions compose after increasing the budget. For logarithmic depth this uses the constant bound on the number of oracle gates on a path. The versions are nested in strength, since majority has logarithmic-depth polynomial-size bounded-fan-in circuits. For instance carry-save addition reduces a list of bits to two binary summands in logarithmically many constant-depth stages, followed by a parallel prefix addition and comparison.

Choose working lengths \(n_i\), alternating with unused reserve lengths, all at least 4. At the \(i\)-th working and reserve lengths require hardness of \(H\) against \(B\) at budget \(i^4+10\) in the strongest active version. Such lengths are arbitrarily large since any finite set of exceptions can be hardwired. At a working length write \(c_i\) for the **least** successful budget in any one fixed active version when discussing that version. For each version it tends to infinity faster than \(i^3\), by the same choice in the strongest version with the following precaution. Choose the hardness budget there large enough to simulate budget \(i^4+10\) in every active version. The simulation overhead depends only on the budget. In particular all \(c_i>i^4+10\), and they are finite by truth tables.

After choosing any raw length \(n\), working or reserve, take the next raw length larger than \(2^{2^n}\). At a working length also take the next length larger than \(n_i^{i(1+\max c_i)}\), using the maximum over the active versions there. These requirements are finite at every step.

Use \(B\) with a tag, and under a second tag use the \(H\)-tables at precisely the working lengths \(n_i\) with \(i\in A\), returning zero otherwise. This defines \(e_A\) and is continuous in the product topologies. At an input length \(m\) a fixed polynomial query bound \(P(m)\) permits a latest working length \(n_i\le P(m)\), if any. All earlier tables have \(2^{n_j}<\log_2 n_i\) entries, so each query to an earlier table can be answered by a hardwired disjunction of equality tests in polynomial size and logarithmic depth, or constant depth with unbounded fan-in. The same holds for earlier tables padded with ignored trailing bits, testing only the raw bits. When applying this argument to composed reductions, take \(P\) large enough for **all** the underlying payload lengths. Choices of cases are nonuniform at each input length. A tagged query of fixed length can always be split into its finitely many possible tags using a multiplexer.

Thus \(e_A\le e_D\) exactly for \(A\subseteq^* D\). Indeed a reduction failing this test would at \(m=n_i\) for infinitely many \(i\in A\setminus D\) compute \(H\) there using only \(B\) and earlier hardwired tables at a fixed budget. Later lengths exceed every fixed polynomial eventually. The reserve lengths give the same contradiction for \(H\le e_{\mathbb N}\). Finite exceptions in the forward simulation cost only a fixed budget increase. Joins correspond to unions by length selection.

## Factoring arbitrary intermediate degrees

Fix \(x=[X]\in I\) and a reduction of \(X\) to the top with polynomial query bound \(P\). Color each input length by the latest working index accessible under this bound, leaving the finitely many initial lengths uncolored. Let \(x_A\) be \(B\) joined with \(X\) restricted to lengths colored in \(A\), returning zero elsewhere. Then \(x_A\le x,e_A\) by the earlier-table argument and \(x_A\vee x_{A^c}=x\).

We need the following stronger observation. If \(y\le e_A,\ z\le e_{A^c}\) belong to \(I\), and \(w\le y\vee z,e_A\), then \(w\le y\). Choose reductions witnessing the hypotheses, and at each length of \(w\) use a common polynomial bound on working lengths for both computations, including the substitutions for \(y,z\). If the latest index belongs to \(A\), use the join reduction, retaining queries to \(y\) and replacing \(z\) by its computation from \(B\) and earlier tables. If the latest index is outside \(A\), use the reduction to \(e_A\) with only \(B\) and earlier tables. The latter also works if there is no index. In both cases \(B\le y\), giving a fixed budget as claimed.

Apply the observation with \(y=x_A,\ z=x_{A^c}\). It proves the ambient meet assertion, since any common lower bound can first be joined with \(0\). Applying it with arbitrary \(y,z\) proves that the displayed inverse works in both directions. In particular \(e_A\wedge e_D=e_{A\cap D}\) by splitting \(D\) into its two parts. Also \(x\wedge e_A=0\) exactly when \(x\le e_{A^c}\).

## Cuts and necessary traces

For any language \(X\) let \(D_k\) consist of the indices where the raw \(H\)-table is computable using \(X\) at budget \(k\). If \(e_L\le[X]\), then \(L\subseteq D_k\) for some \(k\), by hardwiring the input tag. If \([X]\le e_U\), each \(D_k\setminus U\) is finite by composition and hardness. For mixed versions use \(D_k\) in the strongest active version throughout. The single set
\[
D=\{i:i\in D_i'\}
\]
can be chosen by the following slower diagonal, which avoids any uniformity assumption on the upper constraints. Take \(D_i'=D_{h(i)}\), where \(h(i)\to\infty\) so slowly that a budget \(h(i)\) computation from \(X\) followed by a budget \(h(i)\) reduction of \(X\) to any \(e_U\) uses queries shorter than the next raw length and, when \(i\notin U\), yields a \(B\)-circuit at budget at most \(i^4\). Such a choice works uniformly in \(U\) since for each fixed budget the query polynomial and the substituted budget above are independent of all table values and the set \(U\). For each lower or upper constraint its fixed budget is eventually covered. This proves interpolation reflection. The converse uses \(e_D\).

For \(x\in I\) now take \(D_k\) in its own version. Then \(\mathcal J_x\) is generated by the \(D_k\), since \(B\le x\) and one can choose the indicated circuits independently at each length. For \(\mathcal K_x\), use the coloring of \(X\) above. Let \(E_k\) consist of the indices for which **every** length of that color admits a budget \(k\) circuit for \(X\) from \(B\). The identity \(x_A=x\wedge e_A\) shows that \(E_k\) generate \(\mathcal K_x\). Finite exceptions involve only finitely many lengths per color. Orthogonality follows from the Boolean meets.

## Prescribing both traces

Let increasing lists \(J_j,K_j\), \(j\ge1\), generate the desired ideals. At index \(i\) find the first \(j\le i\) with \(i\in J_j\cup K_j\), breaking ties in favor of \(J\). Call this a \(J\)- or \(K\)-index with label \(j\), leaving it neutral if there is none. The \(J\)-indices with label at most \(t\) differ from \(J_t\) by only finitely many indices, since \(J_t\cap K_t\) is finite. The same holds for \(K\).

Join \(B\) with one table per working index, under a separate tag, giving a degree \(x\). On a \(J\)-index use the raw \(H\)-table padded to length \(n_i^{d_i}\), where \(d_i=j\), ignoring trailing bits. All padded lengths precede the next raw length. At every other index use an unpadded table formed by keeping the first \(t\) entries of the raw table in lexicographic order and setting the others to zero. Put \(b=j\) on \(K\)-indices and \(b=i\) on neutral indices. Take the first \(t\) for which this modified table fails budget \(b\) from \(B\). Such a \(t\) exists by hardness, and the preceding table succeeds. Changing one value by a hardwired equality test gives a successful budget at most \(C(b+1)\) for an absolute constant \(C\), including depth and oracle rounds. The modified table reduces uniformly to the raw table by comparing the input to the cut point. All versions support this comparison by the disjunction over the first unequal bit. Thus \(x\in I\).

No fixed reduction of the raw table to the modified one and \(B\) can succeed at infinitely many of these indices. Indeed substituting its budget \(C(i+1)\) implementation into any fixed reduction, hardwiring earlier tables, gives a \(B\)-budget \(O(i+1)\). For logarithmic depth each path has a fixed number of substituted oracle calls, each on the raw length, and for constant depth the same path count holds. This contradicts \(c_i>i^4+10\). On a \(J\)-index of bounded label, a raw query can be padded at fixed polynomial cost. Conversely along a subsequence of labels tending to infinity the current padded table is inaccessible at raw length at any fixed budget, and the earlier tables cannot suffice. Consequently \(e_A\le x\) holds exactly when \(A\) is almost contained in the \(J\)-indices of bounded label. For the test \(x\le e_{A^c}\), the modified tables on \(A\) can be supplied from \(B\) at fixed budget precisely for bounded labels \(b\), by construction and the earlier-table argument. Indeed any purported reduction at an index of \(A\) can use only earlier working tables in addition to \(B\), and substituting them gives a fixed budget from \(B\) alone. An infinite set of \(J\)-indices in \(A\) is impossible: an alleged fixed reduction from their padded lengths using \(e_{A^c}\) would give raw \(B\)-budget \(O(i+1)\) since \(d_i=j\le i\), with any applicable depth and rounds bounds preserved after hardwiring earlier tables. Thus \(x\le e_{A^c}\) holds precisely for sets almost contained in the \(K\)-indices of bounded label.

Together with the factorization this completes the proof.

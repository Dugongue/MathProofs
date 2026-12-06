# Closed certificates for specified derivative stages

## 1. A closed audit for arbitrary positive compact fibres

Use the binary witness coordinate of the intrinsic observation. A fibre is a nonempty compact \(K\subseteq C=2^{\mathbb N}\). The input provides its entire hit table \(H_K(s)=\mathbf 1_{K\cap[s]\ne\varnothing}\), with a finite query to the observation for each binary word \(s\). If \(G\subseteq C\) is compact and \(H_G\) is its table, then
\[
 DG\cap[s]\ne\varnothing\iff
 \forall m\ge1\ \exists (u_1,\ldots,u_m)
 \bigl(u_i\succeq s,\ u_i\text{ pairwise incompatible},\ H_G(u_i)=1\bigr).
\]
Indeed \([s]\) is clopen, so its intersection with \(G\) has an accumulation point precisely when it is infinite. Finitely many distinct points can be separated by a finite common depth. In the other direction, an occupied incompatible family gives that many distinct points.

Let a coded well-order \(W\) on a subset of \(\mathbb N\) be supplied. Add a fresh greatest label \(t\), with no new bottom label, to obtain \(W^+\). For \(a\in W^+\) let \(o(a)\) be the order type of its strict predecessors, so \(o(t)=|W|\). The initial hit table \(H_K\) is part of the fixed input. The least ordered label has ordinal stage zero and must reproduce \(H_K\). In particular the new top itself is stage zero if \(W\) is empty. No least-element, successor, limit, or ordinal-notation computation is needed in producing the boundary data.

Ask for bits \(H_a(s)\), intended to be the hits of \(D^{o(a)}K\). For each label \(a\), word \(s\), and integer \(m\ge1\), ask also for \(E_a(s,m)\), intended to say that the finite witness on the right of the displayed test exists using the table \(H_a\). Impose the equations
\[
\begin{aligned}
 E_a(s,m)=1 &\iff \exists (u_1,\ldots,u_m)\text{ as above, with hits in }H_a,\\
 H_a(s)=1 &\iff H_K(s)=1\  \text{ and }\
      \forall b<_{W^+}a\ \forall m\ge1\ E_b(s,m)=1.
\end{aligned}
\]
For each witness search use a fixed effective coding by natural numbers. If \(E_a(s,m)=1\), include the least valid code for the incompatible family, certified by checking that family and rejecting each smaller code. If it is zero, require an auxiliary number zero and impose rejection of every candidate code as separate finite checks. If \(H_a(s)=0\) while \(H_K(s)=1\), include the least code \((b,m)\) witnessing failure on its right-hand side. If \(H_a(s)=1\), check all candidate predecessor labels and integers separately. Use zero auxiliary numbers when the input miss forces a zero or no failure witness is needed. Pad unused label coordinates by zeros. Thus each applicable number and bit has a uniquely prescribed interpretation once its inputs are known.

These are countably many tests, each inspecting finitely many coordinates of the audit and the supplied input. Tuple size and the number of lesser candidates are finite once the selected natural number is furnished. Finite initial lists are tested by applying the first finitely many tests whose requested coordinates have all appeared. This is a prefix-closed tree on \(\mathbb N\), decidable relative to the input. Every failed full test is detected at a finite prefix, and its branch space consists exactly of the full audits. Tree membership is continuous in the original input, including the characteristic data for the domain and relation of \(W\).

For a well-order, induction on \(a\) proves both existence and uniqueness of all bits and least witnesses. For correctness at a successor, the intersection condition includes the derived set at the preceding stage, which is contained in all earlier stages. At a limit, the preceding successor stages are cofinal, and nested compact subsets intersect inside \([s]\) exactly when they all meet it. At stage zero the condition is vacuous beyond the fixed hit table. This proves \(H_a(s)=\mathbf 1_{D^{o(a)}K\cap[s]\ne\varnothing}\). The same finite checks define boundary data on an arbitrary relation code. The ordinal interpretation and uniqueness here use the well-order premise.

## 2. Exact solution spaces and the single deletion property

Append one binary tape \(x\) to the audit. Require it to extend a chosen word \(s\), and for every initial segment \(v\) of \(x\) require \(H_t(v)=1\). The tape requirements use finite checks. Consistency with every prefix is equivalent to belonging to the closed derivative. For a fixed valid input the completed audit is independent of \(x\) and unique. Projection onto \(x\) is therefore a homeomorphism from this closed certificate space onto \(D^{|W|}K\cap[s]\). In particular the inverse is continuous on each fibre even when the uniquely determined audit has no computable name relative to the input. The decoded cylinder can equivalently be any fixed finite intrinsic ray cylinder, using the finite cylinder conversions. A finite union of prefix conditions is clopen and can be checked at a common depth.

There are additional exact queries on the same pair. An input may request an audit alone, then the closed certificate space is a singleton. Requiring a chosen hit bit or miss bit gives a singleton or empty certificate space with that precise truth condition. One may request a ray at rank exactly \(\alpha\) by supplying consecutive stage labels of positions \(\alpha,\alpha+1\). Require every prefix to hit the earlier stage and include the least length of a prefix that misses the later stage. Checking minimality is finite. The least length is locally constant on the rank stratum, so projection gives a homeomorphism onto that stratum as well. The same reasoning permits countably many prescribed survival and failure requirements, using one least missing-prefix witness for every failure. The space of tapes satisfying all the requirements has the subspace topology. The inverse into the augmented certificate space is continuous because each finite collection of its least lengths is determined by finite prefixes.

To compile any of these closed certificate trees into the established recurrent input of the critical pair, encode each natural number \(j\) by \(0^j1\). Keep the compact binary prefix condition requiring that every completed digit prefix be accepted, allow all valid silent endings and keep \(0^\infty\) even for an empty branch space. An occupied finite prefix is detected by testing only its completed blocks. The recurrent rays are precisely the full certificate lists. The fixed critical pair encodes those lists by integral degree tuples with unique gate variables. Its built-in default of arbitrary finite length supplies the computable bounded filling after any nominated four-simplex is deleted, even on an input with no certificate. Its localization switch depends only on a prime invertible in the target ring. This composition adds neither a source simplex nor a new target requirement. Homeomorphism here refers to integral degree solutions, or to their canonical cellwise PL realizations, with the product topology on their codes.

Omitting the auxiliary searches at the last label gives a second certificate format with the same top hit table. Their exact extraction costs are distinguished in [the limit and finite audit theorem, §4](LimitRank.md).

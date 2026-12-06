# Negation-normal compilation by polarity-specific boundaries

Let \(C\) be a Boolean circuit on \(n\) variables with \(s\) gates, arbitrary unary NOT gates, and binary AND and OR gates. Suppose every AND is decomposable (its two input scopes are disjoint), and every OR is deterministic (its child functions cannot both be true). A scope is the set of variables occurring syntactically below a gate. A signed state \((g,+)\) requests the function at \(g\), while \((g,-)\) requests its complement.

**Theorem.** Choose a sign for the output and form the signed dependency graph below. At each signed state propagate the indicated conditioning sets down to the child states, and let \(b\) be the maximum size of a propagated set. The requested function has a deterministic decomposable circuit in negation normal form of size \(O((n+1)(s+1)2^{2b})\), constructible in \(2^{O(b)}\operatorname{poly}(n+s)\) time given \(C\). The construction introduces no common variable tree.

For a simple graph \(H\) of maximum degree three and the graph DNF \(f_H=\bigvee_{uv\in E(H)}x_ux_v\), apply this theorem with output sign negative. Every such circuit for \(f_H\) therefore satisfies
\[
 \log_2(s+1)+2b \ \ge\ \Omega(\operatorname{tw}(H)) - O(\log(n+1)).
\]
In particular a logarithmic-boundary or sufficiently small sublinear-in-treewidth boundary gives an exponential size lower bound up to polynomial factors.

## Signed dependencies and boundaries

Write \(V_g\) for the scope of a gate. For a NOT gate use the opposite sign at its child. For a positive OR, use both positive children. For a negative OR, use both negative children. For a positive AND, use both positive children. For a negative AND, fix an order \(l,r\) and request both signs of \(l\) and the negative sign of \(r\). The latter case uses
\[
 \neg(l\wedge r) = \neg l\ \vee\ (l\wedge\neg r).
\]
This OR is deterministic, and the AND is decomposable because the original AND was decomposable. Discard signed states not reached from the chosen output.

All boundaries start empty at the output. Along each dependency from a parent state \((g,\sigma)\) to a child state \((c,\tau)\), pass the intersection of the parent's boundary with \(V_c\). The child accumulates all its incoming conditions by union. In addition, only at a negative OR pass the entire overlap of the child scopes to both children. All boundaries \(B_{g,\sigma}\) are determined by one topological sweep from parents to children. Each is a subset of the corresponding gate scope.

## Compiling the signed states

For every assignment \(\alpha\) of a state boundary, build a circuit for the corresponding signed function conditional on \(\alpha\), using variables only from \(V_g\setminus B_{g,\sigma}\). The positive and negative functions of a literal or constant restrict directly. Keep references to previously built state circuits, with no duplication of their internal DAGs.

Here is a reconstruction operation used for the child of each state. If \(T\subseteq B_{c,\tau}\) is the part of its boundary intended to be fixed, and \(\theta\) sets \(T\), reconstruct the child's signed function restricted to \(\theta\) only. Disjoin over all completions \(\eta\) on \(B_{c,\tau}\setminus T\) the conjunction of the literal cube for \(\eta\) with the table circuit for \((c,\tau,\theta\cup\eta)\). The cube and table circuit have disjoint scopes. The cube choices are disjoint, so the OR is deterministic. The resulting scope is contained in \(V_c\setminus T\).

For a NOT, a positive OR, or either sign of AND, take \(T=B_{g,\sigma}\cap V_c\) for every child. A NOT simply uses the reconstructed circuit for the opposite child sign. For a positive OR, the reconstructed positive children stay disjoint under the common restrictions because the original OR was deterministic. For a positive AND, use decomposability of the original scopes. For a negative AND, use the displayed disjoint-case identity. At the negative AND the two circuits for the opposite signs of \(l\) need not have identical syntactic scopes, but they compute opposite functions under the very same restriction, so the new OR is deterministic.

For a negative OR over \(l,r\) let \(K=(V_l\cap V_r)\setminus B_{g,-}\). Partition into the assignments \(\kappa\) to \(K\). In each branch the two negative children are reconstructed with \(T=(B_{g,-}\cap V_c)\cup K\) fixed. All shared variables are assigned, so their conjunction is decomposable. Conjoin the literal cube for \(\kappa\) to that conjunction, and disjoin the branches. Their cubes make the OR deterministic. This implements the complement of the original OR, because inside a branch both original children must be false.

For a fixed parent-boundary assignment and a fixed branch, the reconstruction of child \((c,\tau)\) uses at most \(2^{|B_{c,\tau}|-|T|}\) cubes and table references, each adding \(O(n+1)\) gates. At a negative OR, summing over the parent's \(2^{|B_{g,-}|}\) assignments and the \(2^{|K|}\) branches costs a factor
\[
 2^{|B_{g,-}|+|K|+|B_{c,\tau}|-|T|}
 = 2^{|B_{g,-}|+|B_{c,\tau}|-|B_{g,-}\cap V_c|}
 \le 2^{2b}.
\]
The branch overhead alone is also bounded by \(O((n+1)2^{2b})\), since \(K\) is contained in each corresponding child boundary. At all other states the corresponding estimate uses an empty \(K\). The number of states is at most \(2s\). The output boundary is empty, so its single table entry is the desired negation-normal form.

## Applying the treewidth lower bound

For the negative output of a circuit for \(f_H\), the target is the graph CNF \(\bigwedge_{uv\in E(H)}(\neg x_u\vee\neg x_v)\). Flip all variables to apply the unstructured DNNF lower bound for monotone CNFs of bounded arity and degree. The flip preserves size and decomposability in negation normal form. The graph CNF has arity two, maximum degree three and primal graph \(H\). Isolated vertices can be discarded for treewidth; using incidence treewidth yields the same asymptotic conclusion since every graph edge is subdivided once in the incidence graph. The theorem of Amarilli, Capelli, Monet and Senellart gives size \(2^{\Omega(\operatorname{tw}(H))}\) for every DNNF of that CNF. Combining with the constructed size bound proves the claim. [Connecting Knowledge Compilation Classes and Width Parameters](https://arxiv.org/abs/1811.02944)

The parameter concerns overlap only at OR gates used negatively and the propagation needed to maintain those restrictions. For example, a primitive circuit consisting of a decomposable, deterministic negation-normal circuit in which all its OR gates have disjoint scopes has boundary zero under either output polarity. No condition involving a supplied variable tree enters the proof. The general graph-DNF lower bound for arbitrary circuits without a boundary hypothesis remains open here. General negation normal form conversion can be expensive even for structured deterministic decomposable circuits. [Structured d-DNNF Is Not Closed under Negation](https://www.ijcai.org/proceedings/2024/0398.pdf)

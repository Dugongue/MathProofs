# Compiling Boolean circuits across a shared-variable boundary

A Boolean circuit can pass variables to more than one child, so a local bound on the overlap at a single gate may accumulate down a path. The following width accounts for the variables whose values an ancestor must still know. It also treats already deterministic disjunctions differently, since they may combine overlapping scopes without conditioning on the overlap.

Let \(C\) have \(N\) variables, \(s\) gates, and fan-in at most two. Each gate \(g\) has the scope \(V_g\) of its syntactically occurring variables. A subset of its OR gates may be specified as deterministic, meaning that the two children have disjoint sets of satisfying assignments on the combined scope. The specification can be empty.

Define the boundary sets \(B_g\) by processing the gates from the output toward the inputs. Start with empty sets. Along every parent-child edge \(g\to c\), pass \(B_g\cap V_c\) to \(B_c\). At every AND and every OR without specified determinism, also pass the shared scope of its two children to both. At a NOT or a specified deterministic OR the inherited intersections alone suffice. A gate with multiple parents accumulates the union of these contributions. These are the unique least sets satisfying the propagation constraints, because every addition is forced and the graph is acyclic. Write \(b=\max_g|B_g|\).

**Theorem.** A uniform algorithm constructs an equivalent deterministic decomposable circuit of size at most \(O((N+1)s\,2^{3b})\), with arbitrary NOT gates allowed. The construction time is \(2^{O(b)}\operatorname{poly}(N+s)\). Consequently the supplied representation of width \(O(\log(N+s))\) gives polynomial-time exact rational-weight model counting and satisfiability, and polynomial-delay enumeration of satisfying assignments. Correctness uses the given determinism guarantees only at the specified OR gates.

## Proof

For every gate \(g\) and assignment \(\alpha\) to \(B_g\), construct one circuit for \(g\) restricted by \(\alpha\), with scope contained in \(V_g\setminus B_g\). Compute all these small circuits bottom-up, sharing references to circuits already formed. Leaves can be simplified directly.

First consider reconstituting a restricted child. If \(T\subseteq B_c\) and \(\tau\) fixes the values on \(T\), the child function restricted just to \(\tau\) is the disjoint OR, over assignments \(\eta\) to \(B_c\setminus T\), of the conjunction of the literal cube for \(\eta\) with the already constructed circuit at \((c,\tau\cup\eta)\). The conjunction is decomposable since the literal cube uses only boundary variables. The OR is deterministic because different cubes prescribe different values. The result has scope contained in \(V_c\setminus T\).

A NOT with given \(\alpha\) is the NOT of this restricted-child reconstruction with \(T=B_g\subseteq B_c\). At an already deterministic OR, use the reconstruction in each child with \(T=B_g\cap V_c\). Taking their OR stays deterministic, since for every completion these circuits reproduce the original child truth values. Neither case introduces any parent-boundary variable.

Now take an AND or an OR without specified determinism, with children \(l\) and \(r\). Let
\[
K=(V_l\cap V_r)\setminus B_g.
\]
For each assignment \(\kappa\) to \(K\), reconstruct each child with boundary part \(T_c=(B_g\cap V_c)\cup K\) fixed by \(\alpha\cup\kappa\). The setup of \(B_c\) guarantees \(T_c\subseteq B_c\). Call the resulting child circuits \(L\) and \(R\). Their scopes are disjoint, because all shared variables are fixed. For an AND combine as \(L\land R\). For an OR combine as \(L\lor(\lnot L\land R)\). The latter OR is deterministic, and its internal AND is decomposable because negation preserves the scope. In either case conjoin with the literal cube for \(\kappa\) to restore the fixed variables of \(K\), using a decomposable AND. Sum the branches by deterministic OR over \(\kappa\). Each branch is exact on its cube, so the resulting gate implements the desired restriction of \(g\).

There are at most \(s2^b\) table entries. Each uses at most \(2^b\) branches for \(K\), since \(K\) lies in both child boundaries. A reconstruction in a branch uses at most \(2^b\) literal cubes with at most \(N\) literals each and references to existing circuits. This proves the size bound, and the output boundary is empty.

Exact counting follows by the weighted accepting-assignment recurrences for deterministic decomposable circuits. Over the rationals the terms are sums of products containing at most one prescribed factor for each variable. Products of the input denominators provide polynomial-bit common denominators, and the numerators have polynomial bit length as well. One may use weights \(1\) for both bit values to count ordinary witnesses. For testing a specific partial assignment, replace by zero the weight of any inconsistent literal. An exact positive count is equivalent to a remaining witness. Depth-first branching on the variables, visiting only branches with a positive count, enumerates all witnesses with polynomial delay after compilation.

## A transfer to width-sensitive lower bounds

Suppose the explicit DNF families of the accompanying sparse transfer theorem are formed from Hamiltonian cycle verifier circuits and a fixed polynomially bounded path stretching function. If a binary Boolean circuit of size \(s\) computes the resulting DNF at parameter \(n\), with boundary width \(b\) relative to any valid OR determinism guarantees, then the two proved translations give arithmetic circuits for the Hamiltonian cycle enumerator of size \((s+1)2^{3b}\operatorname{poly}(n)\). In particular, the formal Hamiltonian-cycle lower bound stated in the cited manuscript would imply
\[
\log_2(s+1)+3b=\Omega((\log n)^{4/3}).
\]
This consequence concerns a specific width of a representation. Polynomial-size unrestricted Boolean circuits for the same DNFs already exist. [Formal proofs of the separation of VP from VNP and the nonexistence of arithmetic natural proofs](https://github.com/anthropics/formal-math/blob/vp-vnp/vp-vnp/paper.pdf).

The proof uses conditional compilation and sharing, which also appear in bounded-treewidth knowledge compilation. The present input parameter comes from the existing circuit's syntactic scopes, including propagation through shared subcircuits and already deterministic OR gates. [Connecting Width and Structure in Knowledge Compilation](https://arxiv.org/abs/1709.06188).


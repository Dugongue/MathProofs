# Equal length counts do not ensure polynomial-time maps

In §4.5 of [*Polynomial-Time Axioms of Choice and Polynomial-Time Cardinality*](https://link.springer.com/article/10.1007/s00224-023-10118-y), Grochow proposes a principle called PAC6, in which a cumulative-density bound guarantees an honest polynomial-time surjection. The paper also predicts that the analogue of PAC5 for arbitrary languages, without its polynomial-time decidability assumption, is false. The same pair of decidable languages settles both statements.

**Theorem.** There are decidable binary languages \(A\) and \(B\) with exactly \(2^{n-1}\) strings of each length \(n\ge 1\), and with neither containing the empty string, for which neither direction has a polynomial-time injection or an honest polynomial-time surjection. The surjection claim holds even under the weaker honesty condition that each target string \(y\) has at least one preimage of length at most \(q(|y|)\), for a fixed polynomial \(q\).

With \(c_A(n)=|\{x\in A:|x|\le n\}|\) and \(c_B\) defined similarly, the conclusion has \(c_A(n)=c_B(n)\) for every \(n\). This refutes PAC6 as stated. It also establishes the predicted failure of PAC5 when the languages are allowed to be decidable outside \(\mathsf P\), since polynomial-time embeddability of p-cardinalities implies a polynomial-time injection. The version of PAC5 which requires both languages in \(\mathsf P\) is a separate question.

## Construction

Enumerate all polynomially clocked deterministic string transducers \(f\), treating a timeout or rejection as undefined. A sufficiently generous monotone clock of the form \(C(n+1)^d\) ensures every partial polynomial-time map in the p-cardinality model occurs on its required inputs. Also enumerate all positive integer choices of \(C,d\) for the witness-length bound \(q(n)=C(n+1)^d\). Every polynomial honesty bound is dominated by one of these.

The construction visits each injection requirement \((f,A,B)\) and \((f,B,A)\), and each surjection requirement \((f,q,A,B)\) and \((f,q,B,A)\), in a computable order. At the start of a stage, both languages have permanent membership assignments through a common length \(L\), with exactly half of each positive-length slice included. All strings longer than \(L\) are unassigned. Initially \(L=0\) and the empty string is excluded on both sides. Use \(S\) and \(T\) for the designated source and target of the current stage.

### Blocking an injection

Choose \(N>\max(L,1)\) such that \(2^N\) exceeds the number of already included strings of \(T\). Examine \(f\) on all strings of length \(N\).

- If some \(f(x)\) is undefined or already excluded from \(T\), include \(x\) in \(S\).
- If some defined \(f(x)\) has undecided membership in \(T\), include \(x\) in \(S\) and exclude \(f(x)\) from \(T\).
- Otherwise all \(2^N\) outputs lie among the already included strings of \(T\). Two inputs collide. Include these two strings in \(S\).

Each case blocks a total injection from \(S\) to \(T\). Reserving at most two inclusions in a source slice of length \(N\ge2\) and at most one exclusion in a fresh positive-length target slice is compatible with the half-slice counts.

### Blocking an honest surjection

Choose \(N>L\) such that \(2^N\) exceeds the number of already included strings of \(S\) plus \(q(N)\). There are finitely many forbidden length-\(N\) target strings to avoid.

- Exclude from consideration every output of \(f\) on an already included source string.
- At each undecided source length \(m\) with \(L<m\le q(N)\), exclude from consideration any string \(y\) with more than \(2^{m-1}\) preimages of length \(m\) under \(f\). At most one output \(y\) at each length \(m\) can have that many preimages.

These two steps forbid fewer than \(2^N\) targets. Choose an allowed string \(y\) of length \(N\) and include it in \(T\). For every undecided source string \(x\) of length at most \(q(N)\), exclude \(x\) from \(S\) if \(f(x)=y\). The chosen \(y\) has no preimage from previously included source strings. At each newly touched source length \(m\), at most half the slice is excluded. Thus all exclusions are compatible with the half-slice counts. The permanent assignments ensure \(y\in T\) but no \(x\in S\) of length at most \(q(|y|)\) maps to \(y\).

### Completion

After either stage, extend the permanent assignments through a common cutoff \(L'\) that is at least \(L+1\) and at least the lengths touched by the stage. Fill the unassigned entries at each new length lexicographically until exactly half of that slice is in the relevant language. The preceding bounds guarantee this is possible for both languages. Each stage involves finite searches using known clocks, and the cutoff increases without bound. To decide membership of a given string, run the construction until the cutoff reaches its length. Every requirement is permanent, proving the theorem.

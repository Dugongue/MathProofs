# Approximating minimum unrestricted IPS gate count

A near-polynomial-factor approximation to minimum IPS gate count would imply \(P=NP\), even for sparse unsatisfiable width-three CNFs accompanied by valid IPS proofs. The reduction adapts the monotone-assignment construction of Alekhnovich, Buss, Moran and Pitassi to arithmetic circuits that compute IPS certificates. Its sparse CNFs have at most three clause occurrences per variable, and two distinct clauses share at most one variable. The algebraic estimates hold over every field. The complexity equivalence below uses the fixed field \(\mathbb F_2\).

## Model and claim

For a CNF \(\Phi\) on variables \(x\), let \(F_j(x)\) be the product of the falsity factors for clause \(j\). A positive literal \(v\) has factor \(1-v\), and a negative literal \(\neg v\) has factor \(v\). Also include the Boolean polynomials \(v^2-v\) in \(F\). An IPS circuit has placeholders \(y\) indexed by all these polynomials and obeys the polynomial identities \(C(x,0)=0\) and \(C(x,F(x))=1\). In particular, the identities are formal even over \(\mathbb F_2\). We count binary arithmetic gates in a division-free circuit over the field, with field constants, variables and placeholders as leaves. Addition, subtraction and multiplication are available. Write \(G(\Phi)\) for the minimum count over unrestricted IPS circuits, permitting arbitrary degree and arbitrary use of placeholders. [Grochow and Pitassi, Definition 1.1](https://www.cs.toronto.edu/~toni/Papers/jacm-gp.pdf).

Given a constant-free monotone circuit \(A\) on \(n\ge1\) input variables with AND and OR gates, let \(k\) be the minimum number of input ones making its output one. In polynomial time we construct a sparse width-three CNF \(\Phi_A\), a valid IPS circuit for it, and an integer \(L\ge1\) with
\[
 Lk\ \le\ G(\Phi_A)\ \le\ 4Lk .
\]
From any \(g\)-gate IPS refutation of \(\Phi_A\), we can recover a satisfying input to \(A\) with at most \(g/L\) ones. From any satisfying input of weight \(q\), we can construct a refutation with at most \(4Lq\) gates, linear in the placeholders. The initial proof comes from the all-ones input and so is available without computing \(k\).

## Sparse circuit encoding

First replace larger fan-in gates, if present, with binary trees. Discard unused gates. Routes to different input pins receive distinct variables even when their original source agrees. To implement these routes, attach to each original source with outgoing wires a fresh copy gate and a binary tree of copy gates with a distinct leaf for each outgoing wire. A copy gate has one incoming signal and reproduces that signal. The original source drives only the first copy gate. Count the original output's wire to a fresh sink copy gate as an outgoing wire and use that sink as the output \(o\). The circuit has the same satisfying inputs with the same input weights. Its number \(s\) of non-input gates, including copies, is linear in the length of the original explicit circuit. It still has \(k\ge1\), since all-zero input makes every gate zero, and all-one input makes every gate one.

Each gate gets its own variable. For AND, OR and copy gates, respectively, put in the following forward clauses, where \(a,b\) are input signals and \(z\) is the gate output.
\[
\begin{array}{c|l}
\mathrm{AND} & \neg a\lor\neg b\lor z\\
\mathrm{OR} & \neg a\lor z,\quad \neg b\lor z\\
\mathrm{copy} & \neg a\lor z
\end{array}
\]
Also put in \(\neg o\). Set \(L=5s+1\). For each input \(x_i\), use \(L-1\) private variables \(z_{i,1},\ldots,z_{i,L-1}\) and set \(z_{i,L}=x_i\). Its forcing chain consists of \((z_{i,1})\) and the \(L-1\) implications \(\neg z_{i,j}\lor z_{i,j+1}\). The full chain forces \(x_i=1\). With \(x_i=0\), a proper subset is satisfied by making the chain true before a missing clause and false after it. With \(x_i=1\), assigning every chain variable one satisfies all its clauses. Thus the full CNF sets every input to one, forces the gate outputs one in topological order, and contradicts \(\neg o\).

Every original AND or OR output appears in at most two input-to-output gate clauses and at most one outgoing copy clause. A non-sink copy output appears in its defining clause and at most two outgoing uses, and \(o\) appears only in its defining clause and the negative unit. The input and forcing-chain variables also occur at most three times. Among clauses for original AND or OR gates, different gates have disjoint variable sets because their input pins are distinct copy leaves and their output variables are distinct. The two clauses for one OR gate share only its output. A copy clause contains at most one variable of any single original gate clause. For it to contain both a gate's output and one of its own pin variables would require a cycle in the original circuit. Distinct copy clauses are distinct edges of an acyclic directed graph, so share at most one variable. A forcing-chain clause touches outside its chain only at \(x_i\), and two different clauses within a chain share at most one variable. Unit clauses also satisfy the overlap bound.

The CNF has at most \(nL+2s+1\) clauses. Variable indices and circuit references can be encoded with logarithmically many bits in the size of the construction. The CNF and the explicitly supplied proof below therefore have polynomial total bit length in the original input.

## Lower bound and satisfying-input extraction

Consider the clause placeholders in the input cone of a valid IPS circuit. The referenced clauses are unsatisfiable. Indeed, at a Boolean assignment satisfying them, every referenced clause polynomial and every Boolean polynomial vanishes. The output would then equal both \(C(x,0)=0\) and \(C(x,F(x))=1\). In particular the cone must contain the placeholder for \(\neg o\), since the all-ones assignment satisfies all other clauses.

Let \(T\) be the set of input chains whose entire \(L\) clause placeholders lie in the cone. Set exactly the inputs in \(T\) to one. Extend this assignment to the chains using the missing-clause property above, and evaluate the gates according to the Boolean circuit. This satisfies all referenced forcing-chain and gate clauses. If the output were zero, it would satisfy the negative output unit too. Unsatisfiability of the referenced clauses proves that \(T\) satisfies \(A\).

A connected binary circuit cone of \(g\) arithmetic gates has at most \(g+1\) distinct leaves. If there are \(g'\le g\) gates in the cone and \(h\) leaves, the connected underlying graph has at least \(g'+h-1\) edges and the gates receive at most \(2g'\) edges, even allowing a repeated input. The \(L|T|\) chain placeholders are distinct from the output unit placeholder, so \(g+1\ge L|T|+1\). Scanning circuit references and counting full chains extracts \(T\) in polynomial time. Taking an optimal proof gives \(G(\Phi_A)\ge Lk\).

## Explicit IPS refutations

Fix a satisfying input of weight \(q\). Write \(\widehat P=P(x,F(x))\) for substitution into a circuit polynomial \(P\). For every used wire variable \(v\) evaluating to one, the following construction makes \(P_v(x,0)=0\) and \(\widehat P_v=1-v\). For the first variable of each selected chain, take its unit placeholder. For an implication \(a\to z\) with \(a\) evaluating to one and clause placeholder \(y_j\), use
\[
 P_z=y_j+(1-z)P_a .
\]
This costs three binary arithmetic gates and substitutes to \(a(1-z)+(1-z)(1-a)=1-z\). It applies along the forcing chains, at copy gates and at OR gates by choosing a true predecessor. At an AND gate whose two inputs are true, use
\[
 P_z=y_j+(1-z)(P_a+aP_b).
\]
This costs five gates and substitutes to \(ab(1-z)+(1-z)((1-a)+a(1-b))=1-z\). These equations hold in the polynomial ring over the chosen field. By induction each \(P_v\) is homogeneous linear in \(y\) and uses only clause placeholders. Reuse each previously built subcircuit at all its outgoing uses. Finally take \(C=P_o+y_{\neg o}\). Then \(C(x,0)=0\) and \(\widehat C=(1-o)+o=1\). The arithmetic gate count is at most
\[
 3q(L-1)+5s+1=3q(L-1)+L\le4Lq.
\]
The formula accompanied by the proof built from \(q=n\) is the reduction's output.

## Approximation gap

For \(0<c<1/2\) and sufficiently large \(N\) define, with base-two logarithms,
\[
 h_c(N)=2^{(\log N)^{1-1/(\log\log N)^c}} .
\]
Dinur and Safra prove gap hardness for minimum-weight satisfying assignments of depth-three monotone formulas at this scale. Their formulas are instances of our circuit input after binary expansion. Let \(M\) be the source size parameter and let \(N\) be the total bit length of \((\Phi_A,C_0)\), including the furnished proof. Polynomial growth gives \(N\le M^a\) for a constant \(a\) at sufficiently large \(M\). Fix \(c<c'<1/2\) and set \(t=\log\log M\). For sufficiently large \(M\),
\[
 \log\log h_{c'}(M)-\log\log h_c(M^a)
 =t-t^{1-c'}-\bigl(t+\log a-(t+\log a)^{1-c}\bigr)
 \longrightarrow+\infty .
\]
Consequently \(4h_c(N)<h_{c'}(M)\) for all sufficiently large \(M\). The finitely many smaller source sizes can be solved by exhaustive search. [Dinur and Safra, Theorem 3 and Propositions 4–5](https://citeseerx.ist.psu.edu/document?doi=15273161421d39c100125f6d9e2e149ee09de30c&repid=rep1&type=pdf).

An algorithm producing a proof within \(h_c(N)\) of \(G(\Phi_A)\) would yield, by extraction, a satisfying assignment with at most \(4h_c(N)k\) ones. The value gap also transfers. For the source promise \(k\le B\) versus \(k>h_{c'}(M)B\), the reduced optimum is at most \(4LB\) in the first case and greater than \(Lh_{c'}(M)B\) in the second case. Thus a polynomial-time \(h_c(N)\)-factor approximation, either by producing a proof or by returning a value between \(G(\Phi_A)\) and \(h_c(N)G(\Phi_A)\), implies \(P=NP\). In particular this holds for approximation factors \(2^{(\log N)^{1-\varepsilon}}\) for every fixed \(0<\varepsilon<1\).

## Exact search if \(P=NP\)

For arbitrary width-three CNFs over \(\mathbb F_2\), testing whether a proposed IPS circuit is invalid belongs to NP. If its gate count is \(g\), the candidate identities \(C(x,0)\) and \(C(x,F(x))-1\) each have degree at most \(3\cdot2^g\). A nonzero polynomial of this degree has a nonzero evaluation over \(\mathbb F_{2^{g+2}}\). An invalidity certificate specifies which identity fails, a monic irreducible binary polynomial of degree \(g+2\) representing the extension, and the evaluation point. Each of these data has polynomial bit length. To test irreducibility of a degree-\(d\) polynomial \(p\), compute \(\gcd(p,X^{2^i}-X)\) for \(1\le i\le\lfloor d/2\rfloor\) by repeated squaring modulo \(p\). A reducible \(p\) has an irreducible factor of some such degree \(i\), and that factor divides \(X^{2^i}-X\). Evaluation in the represented field also takes polynomial time. This establishes the coNP verification bound for validity without assuming a deterministic polynomial-time identity test.

If \(P=NP\), this validity predicate is in P. Given a valid initial proof with \(g_0\) gates, candidate proofs with at most \(g_0\) gates have polynomial bit length in the input. In particular a topologically ordered encoding needs two indices and an operation type per gate, plus the output reference, and field constants are bits. Pad the description to a fixed polynomial length. The existence of a valid proof under a smaller gate bound, or with a specified encoding prefix, belongs to NP with the deterministic verifier. Under \(P=NP\), polynomial-time decision on these questions first gives the exact minimum gate count and then recovers a shortest proof one encoding bit at a time.

Over \(\mathbb F_2\), the following are therefore equivalent for supplied-proof width-three CNF inputs, for each fixed \(0<c<1/2\). First, \(P=NP\). Second, the exact minimum-gate proof can be produced in polynomial time. Third, a proof of gate count at most \(h_c(N)\) times optimum can be produced in polynomial time. The implication from approximation to \(P=NP\) already applies to the sparse formulas above.

## Attribution and scope

The forcing chains, monotone gate clauses and extraction from an unsatisfiable set of used clauses adapt Alekhnovich, Buss, Moran and Pitassi's minimum-proof-length reduction. The additions here are the bounds for unrestricted division-free IPS gates, the sparse occurrence construction, the formal polynomial-identity certificates with a supplied initial proof, and the resulting IPS minimization statements. [Alekhnovich, Buss, Moran and Pitassi, Sections 3 and 6](https://mathweb.ucsd.edu/~sbuss/ResearchWeb/kproveApprox/jslnearfinal.pdf).

The result concerns approximating the minimum proof size. On the reduced family the input already includes a valid polynomial-size refutation, and ordinary proof search may return any proof within a suitable polynomial of optimum. The equivalence is conditional on the complexity of minimization and leaves \(P\) versus \(NP\) open. This is a written mathematical proof without a Lean kernel check.

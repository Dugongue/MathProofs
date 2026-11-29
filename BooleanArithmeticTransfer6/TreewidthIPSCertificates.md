# IPS certificates from a tree decomposition

A bounded-width primal tree decomposition suffices to construct a solution or a division-free IPS refutation for finite-domain systems of polynomial equations. The algorithm certifies each infeasible bag assignment by a formal polynomial identity. For CNFs it yields a syntactically multilinear circuit using only the clause polynomials.

## Input and output

Let \(F\) be a field with exact arithmetic and \(D\subseteq F\) a nonempty finite domain of size \(q\). Variables \(x_1,\ldots,x_n\) take values in \(D\). Each constraint \(P_j(x)=0\) is given by a division-free fan-in-two arithmetic circuit with a declared scope containing its input variables. Let \(S\) be the total explicit size of these circuits and scopes. The primal graph has an edge between every pair of variables appearing together in a scope.

Supply a nice primal tree decomposition of width \(w\) with empty leaf and root bags. In addition to introduce, forget and join nodes, allow a one-child check node of unchanged bag for each constraint, with its scope contained in that bag. Let \(M\) count all nodes. The algorithm returns either a solution in \(D^n\), or a division-free circuit satisfying the formal IPS identities
\[
 C(x,0,0)=0,\qquad C(x,(P_j(x))_j,(B_i(x_i))_i)=1,
 \quad B_i(x_i)=\prod_{a\in D}(x_i-a).
\]
The placeholders for \(P_j\) and \(B_i\) are denoted \(y_j\) and \(z_i\), respectively. The circuit is homogeneous linear in all placeholders. Arithmetic work and output circuit size are bounded by
\[
 O\!\left(nq^2+q^{w+1}\big((w+1)M+S\big)\right).
\]
Field inversions are performed on known nonzero scalars during construction. The output circuit uses their values as constants and contains no division gates. The bound is in arithmetic operations and circuit gates, and yields a bit complexity bound up to polynomial factors for finite fields with efficient explicit representations. [Grochow and Pitassi, Definition 1.1 and the Hilbert-like form](https://www.cs.toronto.edu/~toni/Papers/jacm-gp.pdf).

An ordinary tree decomposition can be put in this form without increasing width. Each scope is a clique and hence is contained in a bag. For the latter fact, root the tree and pick the deepest topmost node among the connected bag subtrees for the scope variables. Pairwise subtree intersection forces that node to belong to every one of those subtrees. Binarize junctions with copies of the bags. Along each original edge first delete variables from the departing bag that do not belong to the arriving bag, then insert the new ones, one at a time. Make the root and leaves empty with such paths, and insert check nodes as bag copies. This uses \(O((w+1)(M_0+1)+m)\) nodes for an original \(M_0\)-node decomposition and \(m\) constraints. Host bags can be selected by the topmost-node rule while scanning scopes. Disconnected or isolated variables can be assigned from their own bags.

## Certifying a rejected bag assignment

For \(a\in D\) set \(\lambda_a=\big(\prod_{d\in D\setminus\{a\}}(a-d)\big)^{-1}\). Define
\[
 L_{i,a}(x_i)=\lambda_a\prod_{d\in D\setminus\{a\}}(x_i-d),\qquad
 I_{X,\sigma}(x)=\prod_{i\in X}L_{i,\sigma_i}(x_i)
\]
for a bag \(X\) and assignment \(\sigma:X\to D\). The Lagrange identities
\[
 \sum_{a\in D} L_{i,a}=1,\qquad
 (x_i-a)L_{i,a}=\lambda_a B_i
\]
hold formally over \(F\). The first follows because the degree is at most \(q-1\) and the two sides agree at all \(q\) distinct points. The second follows by multiplying the defining product. Write \(\widehat H=H(x,P(x),B(x))\).

At each node, mark a bag assignment feasible if it extends to the variables and satisfies the checks in the node's subtree. For each infeasible bag assignment store a circuit reference \(C_{X,\sigma}\) such that \(C_{X,\sigma}(x,0,0)=0\) and \(\widehat C_{X,\sigma}=I_{X,\sigma}\). References at different nodes with the same bag are stored separately. Feasibility transitions and certificates are as follows.

- An empty leaf has the feasible empty assignment.
- An introduce node adds \(i\) to its child's bag. Its infeasibility agrees with that of the restricted child assignment. Variable \(i\) occurs nowhere in the child's subtree by connectedness of the bags containing \(i\). Multiply the child's certificate by \(L_{i,\sigma_i}\).
- A forget node removes \(i\) from its child's bag. Its assignment is infeasible exactly when every extension \(\sigma\cup\{i=a\}\), \(a\in D\), is infeasible in the child. Add the corresponding \(q\) child certificates. The substituted sum equals \(I_{X,\sigma}\) by the first Lagrange identity.
- A join node has two children with the same bag. Outside the bag their variable sets are disjoint by connectedness. Two feasible extensions of the same bag assignment can be joined. For infeasibility, reuse a certificate from an infeasible child.
- A check node evaluates its constraint at \(\sigma\). Reuse an infeasible child certificate when available. For a feasible child and a violated constraint construct the local circuit below. If the child is feasible and the constraint evaluates to zero, keep the assignment feasible.

The check-node rule uses the full polynomial circuit even when it has high degree. Fix \(P=P_j\), \(X\) and \(\sigma\) with \(p_0=P(\sigma)\ne0\), and abbreviate \(I=I_{X,\sigma}\). For every gate or leaf \(g\) of \(P\), build a circuit \(E_g\) with
\[
 E_g(x,0,0)=0,\qquad \widehat E_g=I\big(g(x)-g(\sigma)\big).
\]
A scalar leaf gives zero. A variable leaf \(x_i\) gives
\[
 E_{x_i}=z_i\,\lambda_{\sigma_i}\!\!\prod_{h\in X\setminus\{i\}}\!L_{h,\sigma_h}.
\]
For sums and differences use the same operation on the two \(E\) circuits. For a product of gates \(g,h\), use
\[
 E_{gh}=h(x)E_g+g(\sigma)E_h .
\]
The product rule follows by expanding \(h(x)(g(x)-g(\sigma))+g(\sigma)(h(x)-h(\sigma))\). Both required identities follow by induction on gates, with shared references for repeated gates. Every \(E_g\) is homogeneous linear in the domain placeholders. The desired check certificate is
\[
 C_{X,\sigma}=p_0^{-1}(y_j I-E_P).
\]
Its substitution is \(p_0^{-1}(P(x)I-I(P(x)-p_0))=I\). Its value with placeholders set to zero is zero. The proof uses polynomial identities and applies in positive characteristic and to domains that are proper subsets of the field.

If the empty root assignment is feasible, recurse through recorded feasible child choices at forget nodes, and glue the extensions at joins. This returns a solution. If the empty assignment is infeasible, its certificate substitutes to the empty product \(1\), and is the returned IPS refutation. Each circuit is assembled from identities checked by the inference rules above, so the construction or a replay of its trace needs no polynomial identity tests.

## Complexity and the CNF case

Precompute the \(\lambda_a\) and the \(nq\) univariate circuits \(L_{i,a}\) in \(O(nq^2+q^2)\) operations when \(n\ge1\). With no variables, evaluate the scalar constraints directly. At a rejected check state, compute \(I\) and all one-variable-deleted products by one prefix sequence, one suffix sequence and an extra product per omitted position. This costs \(O(|X|+1)\) gates. Evaluate the gate values \(g(\sigma)\) and build the \(E_g\) circuits in \(O(\operatorname{size}(P)+|X|+1)\) operations and gates, reusing the original constraint circuit references. The total across all check states is bounded by the stated expression.

At other nodes assign each bag state a table index using the variable order in that bag. A forget node has \(q\) extensions per state, but the total across its states is exactly the size of the child table, at most \(q^{w+1}\). This bounds all the sums and state lookups by \(O((w+1)M q^{w+1})\), including indexing overhead. Keeping the circuit as a DAG preserves sharing. The same state budget covers retrieving a feasible solution.

For a CNF use \(D=\{0,1\}\) and write each clause as its multilinear falsity polynomial \(P_j\), the product of \(1-x_i\) for positive literals and \(x_i\) for negative literals. Drop tautological clauses and repeated literals. At a falsifying assignment \(\sigma\), this product is exactly \(\prod_{i\in\operatorname{scope}(P_j)}L_{i,\sigma_i}\), because \(L_{i,0}=1-x_i\) and \(L_{i,1}=x_i\). Replace the general check circuit by
\[
 C_{X,\sigma}= y_j\!\!\prod_{i\in X\setminus\operatorname{scope}(P_j)}\!L_{i,\sigma_i}.
\]
This uses only clause placeholders, including for an empty clause. The entire proof circuit is syntactically multilinear in the \(x_i\) and the \(y_j\). At a check multiplication, all factors use disjoint variable sets. At an introduce multiplication, the newly introduced variable cannot occur in the child's subtree or its circuit. The other rules introduce only addition or sharing. The substituted circuit also has disjoint variable sets at multiplication gates, since a check multiplier omits the clause scope. For each check node, order its bag variables outside the scope and share their partial products in a binary prefix tree over assignments. With \(d\) variables outside the scope, there are fewer than \(2^{d+1}\) products. Exactly one assignment to the scope falsifies the clause, so this bounds the total extra gates at the check. The full CNF certificate uses \(O(M2^{w+1}+n)\) arithmetic gates, and search takes \(O((w+1)M2^{w+1}+S+n)\) time on the supplied nice decomposition.

For a CNF of clause width at most \(r\ge1\), a supplied incidence decomposition of width \(t\) also suffices. Replace each clause vertex appearing in a bag by the variables in that clause, keeping the variable vertices already present. The resulting bag size is at most \(r(t+1)\). The bags containing a variable become the union of its original subtree and the clause subtrees that contain that variable. Each such clause subtree meets the original variable subtree at an incidence edge bag, so this union is connected. Every clause scope is contained in a resulting bag. The primal construction then applies.

## Attribution and checks

The feasibility table is standard bounded-treewidth constraint satisfaction. The contribution here is an explicit formal IPS certificate attached to each infeasible bag state, particularly the centered-gate circuit for arbitrary polynomial constraints and the syntactically multilinear clause-only specialization. Related bounded-treewidth compilation also shares conditional computations across a decomposition. [Freuder, Complexity of K-Tree Structured Constraint Satisfaction Problems](https://mlanthology.org/aaai/1990/freuder1990aaai-complexity/), [Darwiche, Compiling Knowledge into Decomposable Negation Normal Form](https://ijcai.org/proceedings/1999/42).

An independent finite control used sparse polynomial arithmetic over \(\mathbb F_2,\mathbb F_3,\mathbb F_5\), including proper-subset and singleton domains. It compared 180 systems of random circuit constraints on a branching decomposition against 1,980 complete assignments. All 51 feasible and 129 infeasible cases agreed. It checked 8,290 bag states, 3,948 substituted bag certificates, 1,236 violated-constraint base identities, 9,374 centered-gate identities and 1,024 clause-only base identities, in 107 ms. These are exact finite checks and the universal argument is the written proof above. This supplies a structural proof-search guarantee, makes no optimality claim for these non-affine circuits, and leaves \(P\) versus \(NP\) open. There is no Lean kernel check.

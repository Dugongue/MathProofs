# A truth-table boundary for binary read-two shortlex canonization

Let \(F\) be a fixed family on finite Boolean words. At length \(n\), each output coordinate is specified by a Boolean truth table on at most two raw positions. The wiring and tables depend on \(n\), and a deterministic logspace transducer on \(1^n\) prints their descriptions. Every raw position occurs in at most two output predicates. Let
\[
 C_F(x)=\min_{\mathrm{shortlex}}\{y:F(y)=F(x)\}.
\]
A family is length-preserving when every fiber is contained in one input length. Constant output bits, such as a self-delimiting length tag, are permitted and read no input positions. For variable-length output, a circuit returns the length together with a word padded with zeros to the input length.

A table depends essentially on a position if changing that position can change the output. Fix a set \(\Gamma\) of permitted essential two-input tables. Constant and unary tables are permitted independently of \(\Gamma\). A parity table is XOR or its complement. A table with a singleton fiber has one output value on exactly one pair \((p,q)\) and the other value on the other three pairs. Every essential two-input Boolean table is of one of these types. Indeed, a split into two pairs either separates the two diagonals, giving parity or its complement, or separates the rows or columns, making the table unary. Swapping the order of the two positions preserves each type. In the singleton case it exchanges \((p,q)\) with \((q,p)\). A displayed table that depends on only one of its positions is treated as unary on that position. A repeated position, if allowed in the input syntax, is also evaluated as a unary table.

## Theorem

Every length-preserving family using \(\Gamma\) has a nonuniform \(\mathsf{AC}^0\) shortlex canonizer if and only if \(\Gamma\) does not contain both a parity table and a table with a singleton fiber.

If \(\Gamma\) has no parity table, the upper bound allows fibers containing more than one length. If \(\Gamma\) contains both types, one logspace-uniform length-preserving family using the two chosen tables and constant length tags has a last shortlex output bit that computes parity under literal projections. A literal projection may substitute a constant, an input bit, or the complement of an input bit.

When arbitrary fibers are allowed, every family using \(\Gamma\) has a nonuniform \(\mathsf{AC}^0\) shortlex canonizer if and only if \(\Gamma\) has no parity table. The lower bound in this case uses one parity table, unary projections, and constant tags.

## Upper bound without parity tables

Fix the input length \(n\) and let \(z=F(x)\). The circuit evaluates all bits of \(z\) in constant depth. For every candidate length \(\ell\le n\), discard candidates with a different output length. A surviving candidate has a bitwise constraint to agree with each coordinate of \(z\). A unary constraint fixes its raw bit, and a disagreeing constant makes the candidate infeasible. A table with a singleton fiber either fixes both raw bits to its singleton pair or imposes its three-pair relation. The latter relation is fixed by the table and its input order. Thus, after identifying the pinned positions, every constraint on two unpinned positions has a relation fixed by the wiring at \(\ell\).

The graph with raw positions as vertices and essential binary predicates as edges has maximum degree two when multiplicity is counted. A pair of parallel edges forms a component on two vertices and can be handled by testing all four assignments. The remaining components are isolated vertices, paths, and cycles. Check inconsistent pins and constraints with both endpoints pinned directly. Remove the pinned vertices from each path or cycle. Each surviving component is an interval in the fixed traversal order. The whole uncut cycle is one extra case. The interval constraints are the fixed three-pair relations on its internal edges, with boundary restrictions determined by at most two neighboring pins. The two ends of an interval obtained by deleting one cycle vertex may use the same pin.

For each candidate length, hardwire the feasibility and lexicographically least assignment for every possible interval and boundary choice. The local minimum uses the original input position order, even when that order differs from traversal order. There are \(O(\ell^2)\) intervals and a constant number of boundary values per interval. Whole uncut cycles and isolated vertices have fixed additional entries. For any given interval and boundary values, the candidate circuit identifies an actual component by an AND of the unpinned conditions at its internal vertices and the required pin conditions immediately outside it. The endpoints of a path need no exterior pin. The uncut cycle is tested by the condition that all its vertices are unpinned. These tests have constant depth with unbounded fan-in.

Reject the length if a selected component is infeasible. At a feasible length, output the pinned values and the selected local minima. The local choices are independent. If a competing assignment differs, its first differing position is in one component and the local minimum wins at the first difference in that component. Hence the combined assignment is the lexicographic minimum at this length. A constant-depth selection over all candidate lengths returns the least feasible length and its word. At least one length is feasible because the input is in its own fiber. The number of precomputed entries and circuit gates is polynomial in \(n\), and all tests and selections use a constant number of layers. The bound is nonuniform and does not require computing the fixed traversal orders inside the circuits.

## Upper bound with parity tables and unary predicates

Suppose there is no essential table with a singleton fiber and the family is length-preserving. Every binary constraint on a candidate \(y\) in the fiber of \(x\) is then
\[
 y_i\oplus y_j=x_i\oplus x_j.
\]
This equation holds for either table orientation and for both XOR and its complement. On any connected component of the fixed binary-predicate graph, \(y_i\oplus x_i\) is one constant bit. A nonconstant unary predicate at any vertex of the component forces that bit to zero. In an unpinned component, let \(m\) be its least original position. The optimal flip makes \(y_m=0\), so every bit of the canonical assignment there is \(x_i\oplus x_m\). Isolated and unused positions follow the same rules. The components, their first positions, and the presence of unary pins are hardwired for each length. This gives a nonuniform \(\mathsf{AC}^0\) circuit for the whole word. Length preservation allows the same-length witness \(x\) to be used in the equation.

## Last-bit parity lower bound

Fix one permitted parity table and one permitted table with singleton pair \((p,q)\), in its displayed argument order. For each \(k\ge1\), use length \(3k+1\). Its positions are ordered in blocks as
\[
 a_1,b_1,a_2,c_2,b_2,\ldots,a_k,c_k,b_k,a_{k+1},c_{k+1},
\]
with variables having an empty index range omitted. Equivalently, the first block is \((a_1,b_1)\), every block with \(2\le i\le k\) is \((a_i,c_i,b_i)\), and the last block is \((a_{k+1},c_{k+1})\). For every \(1\le i\le k\), output the parity-table values on \((a_i,b_i)\) and \((c_{i+1},a_{i+1})\), and the singleton-table value on \((b_i,c_{i+1})\). The actual graph of these predicates is a path. In particular every bit has read at most two. At every length include a constant self-delimiting length tag. At other lengths output only that tag. Counters for positions and table indices generate the family in logspace from the length.

For input bits \(\delta_1,\ldots,\delta_k\), let \(e_1=\delta_1\oplus q\), let \(e_i=\delta_i\) for \(2\le i\le k\), and set \(e_{k+1}=0\). Supply the word
\[
 a_i=e_i,\qquad b_i=1-p,\qquad c_i=e_i\oplus q,
\]
using the corresponding index ranges. This is a literal projection of the input bits. Its singleton-table outputs are the three-pair value since the supplied \(b_i\) is \(1-p\). Equal output labels at this length impose
\[
 b_i=a_i\oplus e_i\oplus(1-p),\qquad
 c_{i+1}=a_{i+1}\oplus q,\qquad
 (b_i,c_{i+1})\ne(p,q).
\]
The first two equations are valid for either parity table. Transposing the chosen singleton table simply transposes the values named \(p,q\) when the table is used, so the same construction applies in its actual argument order.

Every prefix satisfying the constraints through its current \(a_i\) extends to a full word. The two parity equations determine their associated auxiliary bits, and the next three-pair relation always permits at least one value of \(a_{i+1}\). Therefore the lexicographic minimum starts with \(a_1=0\). Earlier constraints determine \(c_i\) once \(a_i\) is chosen, and determine \(b_i\) from \(a_i\). When \(a_{i+1}\) is considered, value zero is forbidden precisely when \(b_i=p\), since it would give \(c_{i+1}=q\). The greedy choice at that position is consequently
\[
 a_{i+1}=b_i\oplus(1-p)=a_i\oplus e_i.
\]
The physically last output coordinate of the canonizer is \(c_{k+1}\), so the projection gives
\[
 C_F(x)_{3k+1}=c_{k+1}=\left(\bigoplus_{i=1}^k e_i\right)\oplus q
 =\bigoplus_{i=1}^k\delta_i.
\]
The resulting family cannot have polynomial-size constant-depth circuits of unbounded fan-in AND, OR, and NOT gates. Otherwise substituting the projection and keeping the last output gate would give such circuits for parity. With OR as the singleton table, \(p=q=0\), so this example uses a projection without negated input literals. [Furst, Saxe, and Sipser, *Parity, Circuits, and the Polynomial-Time Hierarchy*](https://doi.org/10.1007/BF01744431)

## Paired lengths with one parity table

Suppose the permitted parity table is \(P(a,b)=a\oplus b\oplus\epsilon\), where \(\epsilon=0\) for XOR and \(\epsilon=1\) for its complement. For each \(k\ge1\), pair a short length \(s_k=2k+1\) and a long length \(t_k=2k+2\). Give the two lengths a common constant prefix beginning with zero and containing a self-delimiting encoding of \(k\). For the unpaired lengths use a prefix beginning with one and encoding the input length. The two types of prefixes are disjoint, and prefixes for distinct pairs are distinguishable. At short length output \(P(a_i,a_{i+1})\) for \(1\le i\le k\) after this prefix, where the path variables occur in their path order and \(a_{k+1}\) is the physically last bit. At long length output the first \(k\) raw bits after the common prefix. Ignore unused raw positions. At unpaired lengths use only their separate tags. The count and the positions of the outputs are logspace uniform. Short path variables have read at most two, and long raw positions have read at most one.

On a parity input \(\delta_1,\ldots,\delta_k\), supply the long input with first \(k\) raw bits \(\delta_i\oplus\epsilon\) and all other bits zero. Every such word has a representative of length \(s_k\), because the equations \(a_i\oplus a_{i+1}=\delta_i\) can be solved from either value of \(a_1\). A short representative is always shorter than its long counterparts, and the common prefix excludes all other lengths. The least short representative has \(a_1=0\), so its physically last bit is \(a_{k+1}=\bigoplus_i\delta_i\). The input map is a literal projection, and the selected output bit is the known position \(s_k\) in the padded output convention. This gives the lower bound for arbitrary fibers with any permitted parity table. The upper bound without parity tables already handles arbitrary fibers.

# Recovering an order or reversible bit from the operations themselves

This is the main structural argument. It uses the succinct tree convention of [Spectrum](Spectrum.md), with **no free wire maps**. A fixed finite algebra has tables, every state available as a leaf, and a designated nonconstant Boolean root observation $b$. The depth bound is unary. Interior operations and leaf states are selected by address circuits. The following results apply to an algebra of observed states, including the quotient in [Contexts](Contexts.md).

## A directed graph on distinguishable pairs

An elementary unary map fixes every port but one of a table to arbitrary constants. A one-hole context is exactly a composition of these maps, including the identity. Let $M$ be their transformation monoid. Make a directed graph on ordered unequal pairs. Draw an edge from $(x,y)$ to $(u,v)$ when an elementary map sends the former to the latter, omitting collapsed pairs. A collapsed pair cannot separate later, so reachability means exactly one-hole transport. Every path is implemented by a fixed term with one hole.

Test also whether $M$ contains a map $r$ of image size two, called a reset here. This requirement is substantive. One can find all possibilities by finite composition of maps on the fixed carrier. We do not require a polynomial bound in the carrier size on that enumeration. A reset acts as a physical truth-value encoder inside the algebra. A Boolean observation at the root alone need not have that power.

**Theorem I.** Suppose a reset exists and there are exactly two strongly connected components on ordered pairs, exchanged by reversing both entries. Then the carrier admits a total order, unique up to reversal among orders invariant under all elementary maps. Every table is monotone in that order. All upper thresholds and ordered bit encodings needed for the monotone part of the spectrum theorem can be implemented by existing one-hole contexts. With an increasing nonconstant root observation the classification is P for unary dependence, NP-complete for disjunction alone, coNP-complete for conjunction alone and PSPACE-complete for both. A decreasing observation reverses acceptance. Arbitrary root observations are treated below.

**Proof.** There can be no edge between the two components, since reversal would give an edge back. Choose one component as the tentative strict order. Exactly one orientation of every pair belongs to it. Orient the two outputs of $r$ as low and high accordingly.

For any $x<y$ there is a context taking the pair to a pair separated by $r$ in that orientation. Follow it by $r$. The resulting two-valued test sends $x$ low and $y$ high. No oriented pair can go from high to low under this test. A directed triangle would therefore have to be constant under every such test, impossible. A tournament without a directed triangle is a total order. Every elementary map preserves it weakly, hence each table is monotone by changing one input at a time. Any invariant total order containing one oriented pair contains its entire reachable component, proving uniqueness up to reversal.

Conversely, under the same two-component assumption, transitivity of the orientation already guarantees a reset. Send the least and greatest elements to any two consecutive levels by a path inside the component. Monotonicity traps the entire image between these two levels. Thus in this case a test of triangles replaces transformation-monoid enumeration. Each required pair transport uses a simple path of length less than the number of ordered unequal pairs.

To make a specific upper threshold, separate its two adjacent boundary states as above. Monotonicity forces the entire cut. From the two reset states reach any ordered pair of levels by strong connectivity. This supplies the exact encoders and decoders used in the square proof. For an increasing nonconstant root test choose output levels on opposite sides of its cut. Internal simulations use only actual contexts, with constant overhead for a fixed library. The upper bounds in Spectrum allow more wire maps than are needed here. This proves the theorem.

## When all pairs communicate

**Theorem II.** Suppose the ordered-pair graph is strongly connected and the root test is internally realizable: some member of $M$ maps the two fibers of $b$ to two distinct single states. Let $\mathcal B=\{b\circ m:m\in M\}$. For every table $f$ inspect the Boolean tensor $c\circ f$ for every $c\in\mathcal B$. No order is required. Inspect two-port squares with any two distinct levels on each port.

* An odd square gives PSPACE-completeness.
* With no odd square, a checkerboard gives parity completeness.
* Otherwise the language is in P.

The hypothesis on the root can be relaxed to internal realizability of every nonconstant test used for a lower-bound witness. If the root is constant the decision is trivial.

**Proof.** Every $c$ is readable into a fixed pair by using its context then the internal root encoder. Every unequal input pair in either order can be reached from that pair. Thus an odd square can be oriented as AND or OR, with arbitrary input and output signs. The checkerboard likewise gives XOR. The macros compile as in Spectrum. An upper bound of polynomial space is immediate.

With no odd square use a fixed base point $a$ and the even-square identity to write
$$
 c(f(x_1,\dots,x_r)) =
 ((r-1)\bmod 2)c(f(a,\dots,a))\ \oplus\
 \bigoplus_i c(f(a,\dots,x_i,\dots,a)).
$$
Every child predicate already belongs to $\mathcal B$. Parity expansion therefore closes even when there is no preferred order on the states. If checkerboards are absent as well, at most one section varies for each current predicate, so one can follow one child, changing predicate as necessary. This proves all cases.

**Why the encoder matters.** Over the three-element field take addition and every unary affine map, with root test equality to zero. All ordered unequal pairs communicate by affine maps. Every one-hole context is affine and has image size one or three. The zero test on addition has an odd square on the levels zero and one, but the algebra cannot return its truth bit by any two-valued term: every term is affine. This refutes the inference from a visible square to a reusable gate in the absence of an encoding proof. It does not require any complexity separation.

## Nonmonotone observations reveal a finer classification

Under Theorem I suppose the library has an OR square and no AND square. List the states in recovered order and let $k$ be the number of times the root label changes between adjacent states. If the bottom label is zero the problem belongs to the $k$th difference level over NP. If the bottom label is one it belongs to its complement. Both bounds are complete under the maximum condition below. Here the level is defined by taking the parity of membership in $k$ nested NP sets, the usual nested difference definition. At $k=0$ the answer is constant. In the AND-only case reverse the order first.

Indeed each threshold event at a change is in NP by single-path evaluation. They are nested, and the answer toggles at each crossed change. For hardness it is important that an arbitrary many-level maximum gate need not be available. The following additional condition suffices for the matching lower bound: a fixed term realizes binary maximum on the $k+1$ selected representative levels, one per constant run of the observation, and the term can be iterated with polynomial address translation. Use the first representative as default. For each of the $k$ nested NP predicates supply all candidate witnesses as leaves, giving the corresponding representative on success and default on failure. Take their maximum. The deepest successful level determines the observed bit. Repetition of a fixed binary term has polynomial address translation by tracing which argument a leaf belongs to, even if the term duplicates arguments.

Without the maximum condition only the difference upper bound is automatic. For example a binary threshold-OR table and unary monotone maps on a long chain may yield at most two possible outputs at the first branching gate after fixing its address. No conclusion of full multilevel maximum synthesis follows from one OR square.

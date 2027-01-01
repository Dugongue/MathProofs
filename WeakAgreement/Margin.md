# Strict improvement, inverse polynomial improvement and average improvement

Consider the approximation problem of [Two sharp approximation thresholds](../ObservationFibers/Phase.md). A finite input $S$ excites a nonempty set of fields with equal positive amplitudes $|S|^{-1/2}$. The admissibility requirement for the vertical velocity at the origin is

$$
v_x(t)=O(t^{-2})\quad(t\to\infty).
$$

Two admissible real unit vectors agree when $v_x(t)-v_y(t)\to0$ as $t\downarrow0$. Let $M_S$ be the class of the finite input and $N_S$ its path component within that class, using the norm on real coefficients. The fields are horizontal initial data for viscosity-one unforced incompressible Navier–Stokes in three dimensions. Their linear map is bounded above and below into $L^2$, arbitrarily small into $B^1_{2,\infty}$, and gives global smooth solutions at positive times. The vertical heat flow is zero.

Use either $D=M$ or $D=N$. An answer can be **any** explicitly supported permitted unit vector $Y_S$, even outside the admissible set. As in the cited theorem use exact real algebraic entries with polynomially testable zero and sign, for instance square-free polynomial and rational isolating interval of degree bounded by 16. All upper bounds below use just square roots and rational arithmetic. The two scores are

$$
F_D(Y_S,S)=\max_{z\in D_S}|\langle Y_S,z\rangle|^2,\qquad
G(Y_S,Y_T)=|\langle Y_S,Y_T\rangle|.
$$

Take expectations over independent runs on the two inputs, also when $S=T$. For $D_S=D_T$ define the **surplus**

$$
J_D(S,T)=\tfrac12\mathbb E F_D(Y_S,S)
+\tfrac12\mathbb E F_D(Y_T,T)
+\mathbb E G(Y_S,Y_T)-1 .
\tag{1}
$$

Returning one fixed unit vector guarantees nonnegative surplus universally. The question is how much more can be required. Individual fidelity and agreement lower bounds $f,g$ give surplus at least $f+g-1$. We allow the allocation to depend entirely on the inputs.

## Theorem

There is a fixed list of fields with marked pairs as in the cited theorem. For every decision oracle $A$ retain member $A(q)$ of each pair marked by $q$, together with all unpaired fields. On the promised admissible finite inputs the following are exact criteria for polynomial-time procedures. Relativize all classes and procedures to $A$. Randomized time bounds are worst-case.

| Required on every equivalent pair | Whole class $M$ | Path component $N$ |
| --- | --- | --- |
| Deterministic, $J_D>0$ | $\mathsf P=\mathsf{NP}$ | $\mathsf P=\mathsf{PSPACE}$ |
| Randomized, $J_D>0$ | Always | Always |
| Randomized, $J_D>0$, perfect fidelity | Always | $\mathsf{NP}=\mathsf{PSPACE}$ |
| Randomized, inverse polynomial surplus | $\mathsf{RP}=\mathsf{NP}$ | $\mathsf{BPP}=\mathsf{PSPACE}$ |
| Randomized, inverse polynomial surplus, perfect fidelity | $\mathsf{RP}=\mathsf{NP}$ | $\mathsf{ZPP}=\mathsf{PSPACE}$ |

Perfect agreement, in either margin regime, gives the deterministic row even with randomness. Perfect fidelity means expected fidelity one on every input. Inverse polynomial means $J_D\ge (2+m)^{-c}$ for **some** constant $c$, with $m$ the combined encoding length of the two inputs. In the strict rows there is no quantitative bound. In fact the positive constructions in those rows can ensure at least $2^{-(2+m)^c}$ for some constant $c$.

Even **average** inverse polynomial surplus for the path problem, over the specific distributions of §5, suffices for $\mathsf{BPP}=\mathsf{PSPACE}$. Both marginals there are efficiently samplable and supported on singleton names. A separate balanced prediction test on efficiently samplable pairs has exactly the same criterion.

The change from the earlier thresholds is substantial in two respects. No constant gap is needed, and the fixed-length output list used to recover a polynomial-space computation can now have arbitrary polynomial size. We use [the polynomial-space list theorem](Lists.md).

## 1. Constructing the finite classes

Use the two systems of [Canonization and finite cancellation, §1](../ObservationFibers/Cancellation.md). We specify the details that determine the complexity of the new input distribution. Take disjoint finite blocks of fields. Use the short-time tests for block squared masses. At infinity require the vanishing of the following homogeneous quadrics.

* Between all coordinates of distinct blocks set each cross product to zero, so only one block can be active.
* Each block is a finite bipartite graph. Each vertex has a group of coordinates constrained equal by squared differences. For distinct nonadjacent vertices set the product of their distinguished coordinates equal to zero.
* For a position requiring a specified oracle reply, pair its field with a field individually required to have square zero. Missing coordinates are zero. A vertex with any failed requirement disappears.

The two observation constructions realize exactly these tests by the plateau formula at zero and the periodic leading term at infinity, with the common data map and smallness stated above. Only the support inside a block and the list of long-time equations have changed. All blocks, fields and tests are fixed before $A$.

The admissible finite names are whole surviving vertex groups and unions of two endpoint groups of an edge. In normalized group coordinates every edge gives a circle. A single isolated vertex gives two antipodes. Whole classes are entire active blocks, and on blocks without isolated vertices path components correspond precisely to graph components, including all signs. A positive finite name at an isolated vertex has a singleton path component. Every real class and every component is compact and contained in finitely many coordinates.

Use disjoint types of blocks as follows. Each block has a parameter string $z$ of length $n\ge1$ and unary parameter $1\le a\le n$. Distinguish **short** and **long** names by the following actual syntax. Short field labels contain a self-delimited block identifier and the indicated local information, of polynomial length in $n$ uniformly in $a$. Every long field label additionally writes a unary length segment of size

$$
D_0=(n+2)^a .
$$

For example give a long vertex the name of its position at the end of a unary interval of this length, writing out that interval. This explicit length convention is part of the theorem. There is no compressed addressing of long fields in an answer. One may also require $8a\le g_0(n)$ for any prescribed polynomial-time unary-evaluable, nondecreasing unbounded positive integer function $g_0$. This leaves every fixed $a$ available for all sufficiently large $n$, and bounds all relative name lengths by $(m+2)^{g_0(m+2)}$ eventually for a single input of length $m$, since a name uses at most two polynomial-size groups.

**History blocks.** Include one long singleton vertex and one short vertex per syntactically accepting transcript of the universal unary-clock nondeterministic acceptance problem on $z$. Check all local transitions with the reported oracle answers. Use one unconditional coordinate and a conditional position for each query in the short vertex, as above. Exactly honest histories survive. These blocks have no edges.

**Path blocks.** For a uniform polynomial-space transducer returning the $q$-bit word $H(z)$ with known polynomial $q$, use the reversible paths of [Two sharp approximation thresholds, §2](../ObservationFibers/Phase.md). Each vertex is now a singleton. Initial vertices are short and every other vertex is long. We recall the construction. For a single machine step $U\mapsto F(U)$ on fixed-width configurations use the reversible operation $(U,V)\mapsto(U,V\oplus F(U))$. To iterate twice a previous power use an extra zero register, fill it from the source, apply that power from the extra register into the target, then undo the fill. Recursing to a configuration clock uses polynomial space. The resulting sequence has length with polynomially many binary digits. Descending the three subintervals gives the operation at any given binary position in polynomial time. Copy out the output word by exclusive-or into a separate label, and reverse the entire sequence on the computation registers.

Use all register states and $q$-bit labels at every prefix length. Join consecutive states by the indicated permutation, inserting a transition vertex. For oracle steps use two alternative transition vertices paired directly with each other by the query in the unchanged source register. This pair replaces the decoy convention for that step. Neither vertex is individually forced to zero before permissions. Include the corresponding two potential transitions in the full graph. Only the correct one then survives. The update is invertible even on unclean registers, so the retained graph consists of disjoint paths with exactly one short vertex each. With clean registers at the start, the final registers are clean and the final label is the initial label exclusive-or $H(z)$. Both endpoints can be named from their own label alone. Graph adjacency and permissions use only polynomial time on names.

Include transducers for the universal polynomial-space word on Boolean inputs of [Lists, §1](Lists.md), its multilinear extension, and the balanced bit of §5 there. Use natural binary encodings of the arguments with the size parameter, and separate type markers. These are a fixed finite number of uniform polynomial-space machines. The notation $n$ for block input length is distinct from the dimension of the field cube when necessary.

All validity and ordinary comparison checks take polynomial time in the explicit inputs. For path equivalence use polynomial space by following the reversible sequence backwards from a specified position to the initial vertex, maintaining the current state and a binary counter. History blocks require only equality of the positive names for path equivalence. The shortest and then first equivalent finite name is therefore obtainable by polynomial-time prefix tests if $\mathsf P=\mathsf{NP}$ for ordinary classes, and if $\mathsf P=\mathsf{PSPACE}$ for components. Indeed the candidate length never exceeds the input length. Ordinary existence with a prefix is in $\mathsf{NP}$ and component existence with a prefix is in polynomial space by enumeration.

## 2. Why an arbitrarily small strict gain has consequences

Fix a polynomial clock for the alleged procedure. Choose a fixed $a$ large enough that on **every short vertex** in the indicated blocks no possible answer has room to name even one long position of that block, for all sufficiently large $n$. The short name bound has an exponent independent of $a$. A long singleton is still writable in polynomial time in $n$ for this fixed $a$.

For the whole-class problem take $T$ to be the unconditional long vertex of a history block and, on a positive instance, $S$ any true short vertex. For the component problem take $T$ to be a final clean vertex with label $j$, and $S$ its initial clean vertex, with unknown label $j\oplus H(z)$.

In each case let $V$ be the coordinate space of the surviving short vertices in the relevant class or component, $U$ that of its long vertices and $W$ the orthogonal complement of their sum. Every direction being tested lies in $U\oplus V$. The answer to $S$ has zero $U$ projection. Put $\alpha=\mathbb E F_D(Y_S,S)$, $\beta=\mathbb E F_D(Y_T,T)$. The expected squared $W$ norms are bounded by $1-\alpha,1-\beta$. Thus

$$
\begin{aligned}
\mathbb E G(Y_S,Y_T)
&\le \Pr(Y_T\text{ has a nonzero position in }V)
 +\sqrt{(1-\alpha)(1-\beta)}\\
&\le \Pr(Y_T\text{ has a nonzero position in }V)
 +1-\tfrac12(\alpha+\beta).
\end{aligned}
$$

In particular

$$
J_D(S,T)\le\Pr(Y_T\text{ has a nonzero position in }V).
\tag{2}
$$

There is no residual error in (2). The argument only uses orthogonality, and works even for coupled answers with the same marginal laws.

In the deterministic history case, any strict gain therefore reports an accepting history on the known long input. Verify each reported short history and its replies. No false instance can pass. In the deterministic component case take $j=0$. The list of reported clean initial labels must contain $H(z)$, with no bound on the degree of its polynomial size. [Lists, §§1–4](Lists.md) applies since the transducers include the multilinear extension, and gives $\mathsf P=\mathsf{PSPACE}$. Finitely many excluded sizes can be handled directly. This proves deterministic necessity.

If agreement is perfect, independent runs on the same input have absolute inner product one. The finite coin space implies that every possible answer is fixed up to sign. Replacing the random tape by zeros makes the procedure deterministic with the same scores.

## 3. Independent coins with no specified margin

For the ordinary class, always return an actual finite representative. With probability one half return the input. Otherwise guess a binary encoding of length at most the input length and return it if admissible and ordinarily equivalent, reverting to the input on failure. Give every possible length positive probability by a fixed finite number of bits and default on overflow. Both inputs can return the shorter of them with probability at least exponentially small in a polynomial in their combined length. Thus fidelity is perfect and agreement strictly positive. If $\mathsf{NP}=\mathsf{PSPACE}$ the same argument works for a path component by guessing also a polynomial-size accepting certificate of the path predicate.

Conversely with perfect fidelity every possible answer lies, up to sign, in the tested compact set. Run the component procedure nondeterministically on $T$ with $j=0$, guessing its coins. Only one short position can appear with nonzero coefficient, namely the true initial label. By (2) some run reports it. Thus testing acceptance by the output word of any polynomial-space decider is in $\mathsf{NP}$, by the universal Boolean transducer. This proves the perfect-fidelity equivalence for strict gain.

When fidelity need not be perfect, the path problem admits strict gain without any complexity assumption. In the history blocks return the input. In a path block also return the input if it is short. There is just one such input in each component. For an input containing a long position, the entire range of field label lengths of its block is polynomially bounded in its input length. Sample an available coordinate vector $e$ of this block with a distribution giving every retained position probability at least $p=2^{-B}$ for some integer $B$ polynomially bounded in the long input length and **common to the block**. For example sample a padded label up to a common syntactic upper bound with a fixed number of bits, using a fixed initial vertex on failure. Normalize

$$
x_T+\epsilon e,\qquad \epsilon=p/64 .
$$

The squared component perpendicular to $x_T$ after normalization is at most $\epsilon^2$ by nonnegativity and the lower norm bound one. Hence fidelity is at least $1-\epsilon^2$. Against any equivalent input $S$, its own answer retains each original position with coefficient at least $1/(2\sqrt2)$ since there are at most two singleton vertices in an excitation. With probability at least $p$ the sample for $T$ hits one such position and contributes at least $\epsilon/2$ there. Thus expected agreement is at least $p\epsilon/(4\sqrt2)>\epsilon^2$, enough for strict positive surplus. Two short equivalent inputs coincide. These constructions give the stated exponential lower bounds.

## 4. Inverse polynomial surplus

In a history block (2) gives an inverse polynomial chance of a true accepting history. Repetition and verification give one-sided error. In a path block the reported clean initial labels, with $j$ removed by exclusive-or, give a polynomial-size list covering the correct word with inverse polynomial probability. For the extension transducer this implies $\mathsf{BPP}=\mathsf{PSPACE}$ by [Lists](Lists.md). Under perfect fidelity, repeat until a nonzero clean initial position is reported. It is necessarily correct and expected time is polynomial. Applying the Boolean transducer gives the $\mathsf{ZPP}$ criterion. These implications use that a fixed $a$ gives inputs of length polynomial in the original argument lengths.

For the upper bounds recover the shortest and then first representative of §1 by prefix tests. Under $\mathsf{RP}=\mathsf{NP}$ use amplified one-sided tests for ordinary equivalence, reverting to the input unless the answer passes a deterministic equivalence check. This gives perfect fidelity and agreement arbitrarily close to one. Under $\mathsf{BPP}=\mathsf{PSPACE}$ use amplified bounded-error tests for path equivalence and discard empty, malformed or forbidden outputs in favor of the input. Each run returns the correct canonical form with probability at least $1-\eta$ for any fixed $\eta>0$, by a union bound over polynomially many bits. Expected fidelity is at least $1-\eta$ and agreement at least $(1-\eta)^2$. Choose $\eta$ small enough for constant surplus. Under $\mathsf{ZPP}=\mathsf{PSPACE}$ run the exact expected-time procedures with a fixed polynomial cutoff large enough for probability at most $\eta$ of timeout, returning the input on timeout. This preserves perfect fidelity. The deterministic upper bounds follow from §1.

## 5. Average surplus on singleton inputs

Here the order of quantifiers matters. Use the extension transducer. For cube dimension $l$, choose uniform $y\in K_l^l$ and an independent uniform label $j$ of field-element length. Take the block encoding $y$ at exponent $a$ and the pair

$$
S=\text{clean initial vertex labelled }j\oplus P_l(y),\qquad
T=\text{clean final vertex labelled }j.
$$

Each marginal is efficiently samplable for fixed $a$ since both labels are individually uniform given $y$. The coupling uses the true permutation. We make no efficiency assumption about sampling it.

The exact randomized criterion remains $\mathsf{BPP}=\mathsf{PSPACE}$ if one requires only that **one procedure** have inverse polynomial mean surplus on these pairs for every sufficiently large fixed $a$, eventually in $l$. The polynomial may depend on $a$. Indeed choose a fixed $a$ beyond the procedure's short-output bound. Apply (2) pointwise and average. Given just $y$, sample $j$, run the procedure only on $T$ and list the reported initial clean labels with $j$ removed. This hits $P_l(y)$ with inverse polynomial probability on average. The list theorem applies. Conversely the path procedure of §4 works uniformly, even with constant surplus and even on all equivalent pairs.

There is also a **jointly samplable** prediction problem requiring no hidden coupling. Use the balanced-bit transducer with uniform $(y,w,b')$ from [Lists, §5](Lists.md). Set $a=1$ and give the two clean singleton names at initial and final position both labelled zero. They are always in the same whole class and in the same path component precisely when the bit is zero. The labels and the two names are produced in polynomial time without evaluating the bit. The two outcomes are equiprobable. Consequently a randomized procedure predicting path equivalence on these pairs with probability at least $1/2+l^{-c}$ for some constant $c$ and every sufficiently large $l$ exists if and only if $\mathsf{BPP}=\mathsf{PSPACE}$. A predictor of the complement is equally good by negation.

All assertions concern finite names in a fixed family of regular flows. None requires an instrument capable of deciding a limiting equality.

# Deciding arithmetic activation through hidden polynomial states

A finite alphabet of local operations may generate infinitely many different tests. The tests may be arbitrarily deep, the unobservable state may grow without bound, and one public parameter may be reused throughout an experiment. We give a decision theorem for the expressive power of the **entire** family, with an algorithm returning the exact minimal resource inventories. The relevant interaction is a second difference at the observable output under synchronized executions. Inspecting all the coefficients at individual nodes would give a wrong answer.

The method combines the Hilbert method for polynomial grammars with elementary finite differences and integer definability. We distinguish the decision problem for a library, the complexity of evaluating systems built from a fixed library, and the possibility of recovering its resource diagram.

## 1. Experiments and their language

Take a finite many-sorted tree grammar. Each sort carries a finite control label and a tuple of integer registers of fixed length. A production takes a fixed list of child sorts, a tuple of fresh integer inputs local to this occurrence, and a tuple of integer inputs $p$ shared by **all** nodes of a tree. Each tree has the same finite list of shared parameter positions. The production computes its parent label and integer registers. It may branch on child labels and residues of the available integers modulo a fixed positive integer $m$. In each branch the label is fixed and the register updates are polynomials with integer coefficients. Nullary productions are allowed. Use finitely many scalar integer readouts of the same kind at designated roots. Incorporate a readout as a last production. Shape restrictions may be imposed by any finite tree automaton, using the product grammar. The grammatical choices of tree are independent of the input values and the updates are total.

For a finite legal tree $T$, denote its readout by
$$
                         f_T: \mathbb Z^{n(T)}\to\mathbb Z.
$$
Its inputs list $p$ only once and each local position once. The **visible language** allows conjunctions of integer affine equations and atoms $y=f_T(x)$ with scalar variables and integer constants. Variable sharing, including feeding outputs into other atoms, is unrestricted. Hidden register values and control labels are unavailable to the equations. The trees in a formula are explicitly chosen, without quantifying over trees.

A resource vector $b\in\mathbb N^d$ is attached to each production. The cost of a tree is the sum over its nodes. An inventory $s$ enables each tree costing at most $s$ coordinatewise. The inventory is reusable across readout atoms. The result also applies when some or all coordinates are unrestricted.

For any scalar map $f$ define
$$
 D_f(r;x,y)=f(r+x+y)-f(r+x)-f(r+y)+f(r).
$$
Call a tree **nonlinear on a residue class** if $D_{f_T}(r;mx,my)$ is nonzero for some integer vectors $r,x,y$. Call it **nonaffine** if $D_{f_T}(0;x,y)$ is nonzero for some $x,y$. A tree of the first kind is necessarily of the second.

## 2. Main theorem

From the finite library one can compute both antichains of minimal inventories admitting a nonaffine tree and a tree nonlinear on a residue class. For every minimal inventory the algorithm can supply a tree and finite input tuples witnessing the corresponding failure. On **all** inventories the following classification holds.

| Enabled tests | What the visible language can express | Existential feasibility |
|---|---|---|
| All affine | Affine equations over $\mathbb Z$ | Decidable |
| Some nonaffine, all affine on residue classes | Every Boolean constraint on an internally definable two-element set, with a translation of the whole language to Presburger arithmetic | Decidable and NP-hard |
| Some nonlinear on a residue class | Multiplication on the actual integer sort, with an effective translation both ways between positive existential formulas and integer Diophantine problems | Computably enumerable complete |

In the first two rows every first-order sentence is decidable. In the third the first-order theory is computably many-one equivalent to true arithmetic. The first two rows are distinguished even at the level of positive existential definability. The two-element set cannot be defined there in the affine row. Multiplication cannot be defined even in first-order logic in the middle row.

For the ordinary polynomial complexity version charge a unary bound on intermediate coefficient growth as specified in §5. Then the first row is in P and the second is NP-complete. The classification by expressiveness and the computation of both antichains require no growth charge.

In particular the minimal stocks that activate unrestricted arithmetic and those that activate Boolean choices, are computable even when deep experiments can grow integers too large for a direct polynomial-time evaluation.

## 3. Detecting both defects simultaneously across all depths

We first ignore costs. Run four copies on the **same tree**. For the residue test the inputs in the four copies are
$$
                  r+mx+my,\quad r+mx,\quad r+my,\quad r .
$$
For the global test use $x+y,x,y,0$. In each local tuple the corresponding base and increment integers are fresh. For the shared tuple they are the same everywhere.

Fix the residues of all shared base and increment coordinates, considering all possibilities in turn. Write each such coordinate as its chosen residue plus $m$ times a separate indeterminate. Use the field
$$
                              K=\mathbb Q(t_1,\ldots,t_h)
$$
of rational functions in these indeterminates. They are held fixed as elements of the coefficient field during every production. This step prevents independent subtrees from selecting incompatible values for a shared parameter.

Refine each sort by the four labels and the residues of all four register vectors. Every local choice of base and increment residues can be handled by a separate production using independent integer inputs for their quotient coordinates. For fixed child sorts and these residue choices all branches and output residues are determined, because the polynomials have integral coefficients. The updated register vectors are polynomial maps over $K$. Generate the independent integer inputs by an auxiliary sort with constant zero and successor and predecessor productions. Each required quotient gets its own occurrence. This creates an ordinary finite polynomial grammar over $K$ with no external inputs. Its target sort produces the signed sum of the four readouts.

Every derivation gives an element of $\mathbb Z[t_1,\ldots,t_h]$. Evaluation at any integer tuple is a valid four-run experiment. Conversely every four-run experiment arises this way. A polynomial over $\mathbb Q$ vanishes on the entire integer grid only if it is identically zero, by successive univariate specialization. Hence existence of an observable difference is exactly nonzeroness of some generated target. Sharing a public parameter is essential here. Treating its occurrences as fresh integers could make a zero difference appear nonzero.

### Why this infinite grammar test terminates

We recall the polynomial grammar argument, see [M. Bojańczyk, *The Hilbert Method for Transducer Equivalence*](https://www.mimuw.edu.pl/~bojan/upload/journalssiglogBojanczyk19a.pdf). For each sort $A$ write $S_A\subset K^{n_A}$ for its generated tuples. If the target is always zero, take the ideal $I_A$ of all polynomials over $K$ vanishing on $S_A$, including the unit ideal for an empty sort. These ideals have finite bases by the Hilbert basis theorem.

For each production $A\leftarrow P(A_1,\ldots,A_k)$ and each generator $g$ of $I_A$, its pullback $g(P)$ belongs to the sum of the child ideals in disjoint variable blocks. Indeed it vanishes on the product of the child sets. To prove the ideal assertion, quotienting by that sum gives the tensor product of the child coordinate rings over $K$. Each ring injects into functions on its generated set. Finite sums of products of functions are faithful on the Cartesian product in this tensor sense. For two factors, express a sum using linearly independent functions in the first factor. Holding the second argument fixed forces all coefficients to vanish as functions of the second argument. Iterate for more factors. Nullary productions require literal vanishing at the supplied constant.

Now search for finite polynomial lists satisfying those pullback inclusions and containing the target coordinate in the target ideal. All ideal membership claims can be witnessed by finite polynomial combinations over the effective countable field $K$. Such lists prove vanishing by induction on trees, and the preceding paragraph proves their existence whenever vanishing is true. In parallel enumerate derivations looking for a nonzero target. Exactly one search succeeds. This is a mathematical decision argument, with no size estimate for the invariant ideals.

The synchronization at a production concerns the four versions of **each** child. Different child occurrences remain independent after fixing the shared parameters symbolically. This is why the product-ideal step applies to the refined sorts.

## 4. From a difference to an interpretation

Fix a tree. On any residue class of its inputs all control decisions and intermediate residues are fixed by induction on nodes. Substituting $r+mx$ yields an integral polynomial in $x$. The residue defect vanishes throughout precisely when every one of these polynomials is affine. Indeed additivity after subtracting the constant forces a homomorphism from a free abelian group. The same argument applies globally to the unrestricted defect.

**All affine.** Values at zero and the standard basis vectors give the whole map. Existential projection of a system of affine equations over the integers gives either the empty set or a coset of a subgroup. On one integer coordinate a nonempty finite such set is a singleton. Smith normal form solves feasibility, and first-order questions reduce to Presburger arithmetic.

**Affine on residues.** A finite disjunction over residues gives a Presburger graph, using the affine polynomial in quotient coordinates on each residue. The translation is effective even for varying trees. Multiplication would define the nonnegative squares by projection. They are not ultimately periodic, contrary to one-dimensional Presburger definability.

Suppose now $f$ is one of these maps and is nonaffine globally. Write
$$
 f(r+mx)=b_r+A_r x
$$
for standard representatives $r$. If two slopes differ then for some $i$ the expression $f(x+me_i)-f(x)$ has nonconstant finite range. Otherwise the common slope $A$ gives a periodic function $m f(x)-Ax$, nonconstant because $f$ is nonaffine. In either case the range $B$ of the expression is a finite nontrivial set defined by existential conjunctions. Compute its two smallest elements $a<b$. The system
$$
                 u\in B,\qquad v\in B,\qquad u+v=a+b,\qquad
                 u=a+(b-a)z
$$
defines exactly $z\in\{0,1\}$. The two ordered assignments are the only ones since if both values exceeded $a$ their sum would be at least $2b$. Any fixed Boolean relation can now be imposed by choosing one Boolean indicator per satisfying tuple, requiring that their sum be one and taking coordinate sums weighted by these indicators. This gives NP-hardness with a single fixed nonaffine tree.

**Nonlinear on one residue class.** Restrict to this class and then to a line $r+mtv$ with $v$ an integer vector at which the highest nonzero homogeneous part does not vanish. The resulting univariate polynomial has degree $d\ge2$. Apply $d-2$ forward differences of step one to obtain $g(t)=at^2+bt+c$ with $a\ne0$. All of this uses finitely many copies of a fixed readout on affine inputs. The test
$$
                     g(x+y)-g(x)-g(y)+g(0)=2az
$$
defines $xy=z$ exactly. Conversely polynomial evaluations, finite control and residue branches have positive existential Diophantine descriptions. A residue condition is an affine equation with a new quotient variable. Finite unions of systems can be encoded by products of sums of squares. Thus existential expressiveness equals that of the integers with multiplication. Computable enumerability completeness follows by the [Davis–Putnam–Robinson–Matiyasevich theorem](https://doi.org/10.1070/IM1971v005n01ABEH001004), with natural numbers represented by sums of four squares. First-order truth follows in both directions by ordinary interpretation and representing signed integers by differences of naturals.

## 5. Encoding and cost

For each production $p$ choose integers $d_p\ge1$ at least its maximum total degree and $c_p\ge1$ so that, on integer arguments of absolute value at most $2^B$, every output has absolute value at most $2^{c_p+d_p B}$. The sum of absolute coefficients per branch gives such constants. At a node put
$$
               H=c_p+d_p\max(1,H_1,\ldots,H_k),
$$
where the child bounds are $H_i$. Charge the root value in unary, with fixed label data. With fixed external library parameters as in §6 one includes their fixed bit lengths in the baseline. Malformed size declarations can be rejected by computing with saturation just beyond the declared bound.

On arguments of bit length at most $L\ge1$, the root and every intermediate integer have bit length at most $(1+L)H+2$ by induction. In the affine case it suffices to evaluate at zero and unit vectors, and then solve an integer linear system in polynomial time. In the residue-affine case guess the input residues for each atom, enforce them by integer affine equations, and compute the affine coefficients from values at $r,r+me_i$. All coefficients now have polynomial bit length, and a polynomial-size integer linear system suffices on each guessed branch. This proves the claimed upper bounds. A fixed witness tree costs only a constant in the lower bounds. For trees using multilinear operations with child blocks in disjoint variables, sharper charges can sometimes be obtained by adding child bit bounds directly. No such improvement is needed here.

## 6. One finite answer for all stocks and all parameter values

The following strengthening gives the antichain assertion of §2. Add an external integral vector $a$ of arbitrary fixed length, available at every node, used in polynomial updates and residue tests. At any specialization $a$ is held constant in all equations, distinct from the shared *variables* $p$. Both $a$ and the inventory $s$ may vary when classifying the library.

**Joint classification theorem.** On each fixed residue class of $a$ modulo $m$, for **each** of the two activations there is a computable finite list
$$
                       (b_i,g_i),\qquad
              b_i\in\mathbb N^d,\quad g_i\in\mathbb Q[a]
$$
such that activation holds exactly when
$$
             \exists i\quad b_i\le s\ \text{and}\ g_i(a)\ne0.
$$
Each entry comes from an actual tree and four actual input assignments independent of $a$. In particular **one finite pool of experiments suffices simultaneously over every integral specialization and every inventory**, including unbounded inventories. The least stocks at any specialization are the minimal $b_i$ among the surviving entries. No degree or height bound on the unknown trees is assumed.

**Proof.** Freeze the parameter residues and form the grammar of §3 treating $a$ as formal variables in updates, using the frozen residues in all control decisions. For each tree and fixed tuple of integer input assignments of the prescribed four-run form, the output defect is now a polynomial in $a$. The assignment means the base and increment data, so the four runs have the required dependencies. These polynomials give an infinite union of the displayed kind. We work over the algebraic closure of the rationals on this single formal residue branch. Formal evaluation away from the specified integral class is solely an algebraic device.

Maintain a finite list of discovered pairs. To decide whether a missing witness exists, partition stock space according to which listed $b_i$ it dominates. Use finite threshold intervals on each coordinate, including the unbounded last interval. On each resulting box the parameter set where all currently affordable defects vanish is an algebraic set $V$. Any missing witness in that box can also occur at its upper corner, allowing infinity as an upper bound, because all the listed affordability tests are constant throughout the box. Any finite tree affordable at the corner is affordable somewhere in the box.

For the finite bounds at this corner augment the original sorts by the accumulated costs, saturating at one more than the bound, and accept only affordable roots. This is a finite tree automaton. The added integer-generating productions of §3 cost zero. Decompose $V$ into irreducible components over the algebraic numbers by effective polynomial ideal decomposition, discarding empty sets. For each component use its function field as coefficient field in §3, adjoining also the independent shared indeterminates there. These fields are effective by reduction modulo the component prime ideal and ordinary fraction arithmetic. A polynomial is zero in that field exactly when it vanishes identically on the component. The grid specialization argument remains valid in characteristic zero. Thus the grammar test decides whether some affordable experiment has a defect which is nonzero somewhere on the component. This test ranges over the algebraic set and does not ask whether it possesses integral points.

If all tests vanish, the list is complete. Otherwise choose the resulting tree and integer base and increment inputs giving a defect nonzero in the component field. Restore the formal polynomial $g(a)$ before restriction to that component and append it with the actual tree cost $b$. These assignments can be found by enumeration since their existence has been decided.

For termination introduce $d$ extra variables $z$ and track the ideal
$$
                   (z^{b_i}g_i(a):i\text{ listed})
                   \subseteq\mathbb Q[a,z].
$$
Each extension strictly increases this ideal. If the new $z^b g$ were generated by earlier terms, comparing the coefficient of $z^b$ would express $g$ through the earlier $g_i$ with $b_i\le b$. They all vanish on the chosen component, since the new tree is affordable at the corner. This contradicts the choice of $g$. The ascending chain condition proves termination. The algorithm never has to decide integer feasibility of the resulting zero loci. $\square$

**Expressive converse.** Suppose on each of finitely many residue classes one prescribes two finite lists of this form, for global nonaffinity and for nonlinearity on a residue class, with the second activation implying the first. Each list can be realized exactly. Clear denominators and use one nullary experiment of cost $b_i$ per entry, set to zero outside its prescribed branch. For an entry of the first kind read
$$
                       g_i(a)\,(x\bmod 2)
$$
with residues zero and one. For the second kind read $g_i(a)xy$. Refine the modulus by taking the least common multiple with two. The first map is residue-affine and fails the global test of affineness precisely for $g_i(a)\ne0$. The second has both defects precisely there. Nesting gives exactly the desired pair. Thus these finite unions of resource thresholds times polynomial nonvanishing tests on residue classes describe the full range of activation diagrams for this grammar model.

## 7. Two mechanisms in concrete form

**Transport through a hidden tensor.** Fix integral matrices $L_\sigma,R_\sigma$, integer columns $u,v$ and a bilinear observer $B$. Start a pair of registers at $(xu,yv)$ and apply the same word of updates $(l,r)\mapsto(L_\sigma l,R_\sigma r)$ before reading $l^{\mathsf T}Br$. A word $w$ yields $xy$ times
$$
                         (L_w u)^{\mathsf T}B(R_w v).
$$
Activation is equivalent to the observer not annihilating the span of reachable vectors in the tensor product generated from $u\otimes v$ by $L_\sigma\otimes R_\sigma$. Starting with a nonzero initial vector, that span stabilizes by words of length at most the product of the two dimensions minus one. Indeed equality at successive lengths gives invariance, and every strict growth adds at least one dimension. For zero initial tensor no word activates. Independent movement of the two factors would give a different span. For instance simultaneous swaps starting from $(e_1,e_1)$ never activate an off-diagonal observer, while one independent swap suffices. This is a linear instance of the synchronized grammar test.

**A singular parameter locus and two prices.** In a library with shared integer inputs $x,y$ form hidden registers $l=(x,ax)$ and $r=(y,by)$, with external integers $a,b$. At cost $(1,0)$ expose the parity of $x$. At cost $(0,1)$ expose only the determinant of $l,r$. At cost $(2,0)$ expose their first-coordinate product. The determinant is $(b-a)xy$. On the diagonal $a=b$ the only minimal arithmetic stock is $(2,0)$, and off it there is a second one, $(0,1)$. The stock $(1,0)$ always exposes Boolean choice. Replacing the second slope by $a+P(a,b)$ makes the exceptional locus any prescribed polynomial zero locus. The classification remains effective at each input even though asking whether an exceptional integer parameter exists, with the polynomial varying in unrestricted dimension, contains Hilbert's tenth problem over the integers.

The restrictions to total polynomial updates with finite residue control and freely instantiated local inputs are substantive. An unbounded equality guard could recognize a zero of a polynomial chosen by an input, while arbitrary quantification over experiment trees changes the visible language. The theorem concerns expressiveness through arbitrarily deep finite experiments in the specified interface.

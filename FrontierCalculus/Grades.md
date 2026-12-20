# Realizing a nested diagram of complexity levels in one integer game

## The theorem

Fix any finite resource set $I$. Choose two positive depths $p,q$. Prescribe **any** nested upward families of installed subsets in this order:

$$
B_1\supseteq B_2\supseteq\cdots\supseteq B_p\supseteq B_\infty
\supseteq A_1\supseteq A_2\supseteq\cdots\supseteq A_q\supseteq A_\infty .
$$

Repetitions, empty families and universal families are allowed. The deepest family containing the installed subset gives its grade. There is one finite library of integer linear observations realizing the entire diagram under the following common input syntax.

| Deepest attained grade | Truth problem |
|---|---|
| None | In P |
| $B_j$ | Complete for $\Sigma_j^P$ for odd $j$, $\Pi_j^P$ for even $j$ |
| $B_\infty$ | PSPACE-complete |
| $A_j$ | Complete for $\Sigma_j^0$ for odd $j$, $\Pi_j^0$ for even $j$ |
| $A_\infty$ | Many-one equivalent to true first-order arithmetic |

Use polynomial-time reductions for finite complexity classes and computable reductions for arithmetic classes. In particular $B_1$ is NP-complete and $A_1$ is computably enumerable complete. The complementary decision problems give the dual polarities. The table makes no separation assumption for P, NP, the polynomial hierarchy or PSPACE.

**What is fixed.** Every move ranges over integers. Every input is a finite alternating prefix ending existentially and a conjunction of rows. Block widths are unrestricted. The last block is numbered 1, its predecessor 2, and so on. A variable is designated left or right. A row has residual
$$
f=\sum_{\ell=1}^{s}\epsilon_\ell x_{i_\ell}y_{j_\ell}-b,\qquad
1\le s\le2,\quad \epsilon_\ell\in\{-1,1\},\quad b\in\mathbb Z.
$$
Here $x$ is left and $y$ right. Ground comparisons of integer constants can also be used, solely to allow a baseline rejection. The depth of a row is the largest block number it touches. There is a fixed list of observation matrices by depth, constant past a fixed cutoff. Arbitrarily deep input prefixes require no new hardware.

For a depth-$j$ row the terminal test uses fresh private integer coordinates $z$, with
$$
f+c_jz=0,\qquad M_{j,S}z=0.
$$
The matrix consists of mandatory rows and the rows labeled by installed resources $S\subseteq I$. All $z$ are existentially chosen at the end. No coordinate of one occurrence is shared with another, and no other access to $z$ is available. The game, row syntax and allowed prefixes are the same at every inventory. Resources supply only homogeneous linear tests on these local coordinates. A rule that let the user bypass the matrices or directly test an unobserved residual would change the theorem.

## Computing the grade from the matrices

The set of possible corrections is the ideal
$$
J_j(S)=c_j\ker_{\mathbb Z} M_{j,S}\subseteq\mathbb Z.
$$
It is computed by taking the gcd of the images of an integral kernel basis, for instance from Smith normal form, with empty gcd zero. A row says exactly $f\in J_j(S)$. Adding observations can only shrink this ideal. We construct the following three values, writing $B_j=B_\infty$ beyond $p$ and $A_j=A_\infty$ beyond $q$:

| Condition | Ideal | Effect |
|---|---|---|
| $S\notin B_j$ | $\mathbb Z$ | No restriction |
| $S\in B_j\setminus A_j$ | $2\mathbb Z$ | Parity test |
| $S\in A_j$ | $0$ | Exact equality |

For each maximal subset outside $B_j$, make a coordinate of weight one. For each maximal subset outside $A_j$, make a coordinate of weight two. For a coordinate labeled by $F$, every resource outside $F$ sets it to zero. It is free exactly when $S\subseteq F$. The linear correction is the sum of the surviving weighted coordinates. A free unit coordinate permits every correction. In its absence a free double coordinate permits exactly the even ones. Otherwise the correction is zero. This proves the table for all subsets at once.

Weights two can be removed by one mandatory coordinate per depth with a mandatory row equating it to the sum of the double coordinates. Give the added coordinate and all originals weight one. Thus all matrix and correction entries may be $0,1,-1$. A common matrix across depths is possible by taking a direct sum of the finitely many designs and using a depth-specific correction row selecting the required block.

The use of labeled linear constraints has a classical analogue in [monotone span programs](https://web.vu.lt/mif/s.jukna/boolean/Babai-Gal-Wigderson-span-programs.pdf#page=2). The integral image ideal here distinguishes residue information from exact information. The two-term residual syntax is motivated by [Ganz's theorem on Manin systems](https://hexagonmath.org/pdf/2612.00484v2#page=2). The private observations and quantified game semantics are additional structure.

## Why the upper bounds hold

Eliminate each private vector by its ideal. At grade zero all variable rows disappear. At a finite Boolean grade $B_j$, only the final $j$ blocks can affect the predicate. Each relevant move is observable only modulo two. Replacing it by a bit is exact by surjectivity, and a polynomial-time matrix remains. If the prefix is shorter, prepend dummy blocks to reach $j$. The unbounded Boolean grade gives polynomial space by depth-first evaluation of the finite game.

At a finite arithmetic grade $A_j$, rows touching a block earlier than the last $j$ see only residues. Every such earlier move can be replaced by a bit, even where it occurs with a variable from the exact suffix. This follows by induction on the prefix since the terminal relation is identical for moves with the same residue and every continuation. Expand the finite prefix as a finite tree of conjunctions and disjunctions of $j$-block arithmetic predicates. The expansion is computable, with no polynomial size requirement. These predicates are effectively closed under finite conjunction and disjunction: rename variables apart and merge like quantifiers over the nonempty domain. Short suffixes are padded as before. For unrestricted arithmetic, code signs by natural numbers to translate directly to first-order arithmetic.

## The same gates give both lower bounds

Work in $\mathbb F_2$ on the Boolean side and $\mathbb Z$ on the exact side. Use terminal existential anchors $u$ on the left and $v$ on the right with $uv=1$. The value of a left register $x$ is $xv$ and of a right register $y$ is $uy$. Tie copies by $xv-uy=0$. Their normalized product is $xy$, since $uv=1$. Thus a product can be assigned to a new register by one two-term row. Constants and successor use a pinned value or a difference of normalized values. These operations only require the displayed row syntax.

To impose $a+b=c$, use multiplication and successor to test
$$
(ca+1)(cb+1)=c(c(ab+1))+1
$$
and the same equality with $(a,c)$ replaced by $(a+1,c+1)$. The two residuals are $c(a+b-c)$ and $(c+1)(a+b-c)$. Their difference is $a+b-c$. This works even in characteristic two. Every intermediate expression can be assigned its own final register, linked by rows. The equivalence uses no division by a variable.

For $B_j$ use the last $j$ blocks to play the variables of a complete quantified Boolean circuit problem ending existentially. Multiplication and successor give AND and NOT. The only unit in $\mathbb F_2$ is one. All gate witnesses belong to the last block. Truth therefore transfers with the same prefix, including a universal first block. For $B_\infty$ use arbitrary such prefixes. Ending existentially costs at most one dummy block in the unrestricted case.

For $A_j$ take a complete natural predicate with the specified alternating prefix and a recursive matrix. Replace **each natural move** by four unrestricted left integers representing the sum of their squares, a surjection by Lagrange's theorem. A late anchor cannot change this number: over $\mathbb Z$, $v=\pm1$, so $(xv)^2=x^2$. This is why raw signed values are not used as the code. Use terminal witnesses for these sums and for the Diophantine representation of the recursive matrix by Davis–Putnam–Robinson–Matiyasevich. Restrict any additional natural witnesses by four squares. Split polynomial equalities into sums of products and use the gates above. Completeness can always take $u=v=1$. Conversely every satisfying play recovers exactly the numbers already played, independently of the final anchors. Thus strategy equivalence holds even when the first move is universal. For $A_\infty$ apply prenex conversion, adding a final existential block if needed. This proves all the lower bounds.

## Intrinsic classification for arbitrary nested correction ideals

The same table works without specifying the grades in advance. Suppose the fixed integer matrices satisfy
$$
J_1(S)\subseteq J_2(S)\subseteq\cdots
$$
with a constant tail. This can be enforced automatically by providing independent correction channels of depths $1$ through $j$ to a row of depth $j$ and summing their corrections, stopping at the library cutoff. The resulting generator is the running gcd. More generally check nesting by divisibility. Write $m_i$ for the nonnegative generator. The effective grade depends on just two lengths:

* $a$ counts the initial zero ideals, where rows are exact.
* $b$ counts the initial proper ideals, including zero ideals.

A length is infinite if the corresponding condition reaches the constant tail. If $a>0$, use $A_a$. Otherwise use $B_b$, taking $B_0$ to mean the baseline. In particular the pair $(a,b)$ can be strictly more informative than the complexity label. It records the residue tests that remain if exact measurements are weakened.

**Upper bounds.** In a purely modular game every nontrivial modulus divides $m_1$. The first $b$ blocks counted backward use only a fixed finite alphabet of residues modulo $m_1$. In an exact suffix of finite length $a$, the earlier blocks need only residues modulo $m_{a+1}$, since every row involving one of them uses a divisor of this number. Apply the finite-prefix expansion above. The case of only unrestricted rows is immediate.

**Lower bounds for composite moduli.** Suppose $a=0$ and use a Boolean game of $k\le b$ blocks. Choose a prime $p\mid m_k$. It divides every modulus used by these blocks. Introduce anchors in the last block as before. For every raw move $X$, first copy its normalized value $Xv$ to a fresh terminal register by a two-term equality using the move's depth. This is exact modulo $p$. Thereafter all operations are terminal, modulo $m_1$.

Choose a positive exponent $L$ at least every exponent in the prime-power factorization of $m_1$ and divisible by the Euler totient of each of those prime powers. In every component modulo $l^e$ of $m_1$, raising to $L$ sends multiples of $l$ to zero and units to one. Decode each copy by this power. Use multiplication for AND and $1-x$ for NOT, the latter imposed by the additive identity above. These two operations preserve the componentwise Boolean encoding.

If the Boolean game is true, use anchors one, copy the actual moves modulo $m_1$ and play the winning strategy separately in each prime-power component, combining existential choices by the Chinese remainder theorem. Even weaker early copy equations then hold. Conversely reduce a winning integer strategy modulo the chosen $p$, restricting universal moves to zero and one. Terminal anchor choices cannot affect any decoded bit, since multiplication by a unit preserves zero versus nonzero in a field. Existential moves therefore commit to their bits when made. The decoded circuit over this component supplies a winning Boolean strategy. With $b=\infty$ the same argument handles arbitrary finite prefixes. The exact-suffix lower bounds use only exact rows as before.

Thus an engine can analyze an existing nested instrument by integer kernels, or synthesize one from an arbitrary requested flag of resource families. This conclusion concerns fixed instruments. Input-dependent binary moduli are not used in these complexity upper bounds.

## How much hidden dimension?

With entries restricted to $0,\pm1$ the **minimum** private dimension for prescribed ideals on all subsets is computable, even when a single observation matrix is required across depths. The facet construction gives a finite upper bound. At candidate dimension $d$ each resource and the mandatory part need at most $d$ rows, since a rationally independent sublist defining the same rational kernel defines the same integral kernel by intersection with $\mathbb Z^d$. Enumerate these finite lists and all correction rows and compare their ideals with the specification. This is an exact search, not a claim of polynomial efficiency.

Any inclusion-minimal coalition of size $s$ making the ideal proper requires $d\ge s$. Each resource must add a row outside the span of all others in the coalition and the mandatory rows. Such chosen rows are independent. The same proof applies to a minimal coalition making the ideal zero. Along a chain every strict ideal shrink requires a strict kernel dimension drop.

For a sharp example with $1\le t<s$, require resources $1,\ldots,t$ for a parity test and all $s$ for exactness. Take $s$ hidden coordinates of unit weight. Resource one imposes $z_1=\sum_{i>t}z_i$. Each other resource $i$ imposes $z_i=0$. Missing an early resource leaves an unrestricted unit contribution. Once all early resources are present the correction is twice the surviving late sum. All $s$ are necessary for zero. Thus the minimum dimension is $s$.

## Seven grades with three switches and five hidden integers

Take one shared observation matrix design. Per occurrence use five private integers $(x,y,z,r,s)$ and correction signals $X=x+s$, $Y=y+s$, $Z=z+r$ for depths one, two and all later depths respectively. The switches impose

| Switch | Homogeneous equations |
|---|---|
| A | $x=s$, $z=y+r+s$ |
| B | $x=s$, $y=s$, $r=0$ |
| C | $x=-s$, $y=s$, $z=r$ |

All entries belong to $\{0,1,-1\}$. Direct substitution gives the following generators of the three **separate** image ideals. Each row occurrence uses its own witnesses.

| Installed | Generators | Truth problem |
|---|---|---|
| None | $(1,1,1)$ | P upper bound |
| A | $(2,1,1)$ | NP-complete |
| B | $(2,2,1)$ | $\Pi_2^P$-complete |
| A and B | $(2,2,2)$ | PSPACE-complete |
| C | $(0,2,2)$ | Computably enumerable complete |
| A and C | $(0,0,2)$ | $\Pi_2^0$-complete |
| B and C, with or without A | $(0,0,0)$ | True arithmetic |

For example A alone gives $X=2s$, $Y=y+s$, $Z=y+2r+s$. Adding B gives $X=Y=Z=2s$. Adding C to A instead forces $s=y=x=0$ and $Z=2r$.

**Optimality for this table.** Seven different ideal profiles require at least three binary switches. In any shared linear design the joint signal map to three coordinates has rank three modulo two. Indeed the empty installation can give an odd first signal, A can give an odd second with even first, and B an odd third with both earlier ones even. At C all signals are even. The integral kernel at C therefore reduces into a subspace of dimension at most $d-3$ modulo two. This kernel is saturated, since its quotient is the image of an integer matrix and hence free. Consequently its rank equals the dimension of its reduction. Along C, AC, ABC two strict ideal drops require two strict rational kernel drops, so its rank is at least two. Thus $d\ge5$ even allowing arbitrary integer coefficients. This lower bound concerns realization of the specified ideal table, not every possible language with these complexity upper and lower bounds.

The independent-coordinate construction requires six distinct facet columns here. General linear mixing saves one while keeping signed unit entries.

## Formal scope

The Lean excerpt checks unit normalization and the two-equation additive identity over any commutative ring. The matrix construction, complexity classification and quantifier argument are written proofs.

```lean
import Mathlib.Tactic.Ring

theorem signedAnchor {R : Type} [CommRing R] (u v x y a b c : R)
    (unit : u*v = 1) (copy : x*v = u*y) :
    ((x*v)*(u*y) = x*y) ∧
    ((x*v)^2 = x*y) ∧
    ((c*a+1)*(c*b+1) = c*(c*(a*b+1))+1 ∧
      ((c+1)*(a+1)+1)*((c+1)*b+1) = (c+1)*((c+1)*((a+1)*b+1))+1
      ↔ a+b=c) := by
  have prod : (x*v)*(u*y) = x*y := by
    calc
      _ = x*y*(u*v) := by ring
      _ = x*y := by rw [unit, mul_one]
  refine ⟨prod, ?_, ?_⟩
  · rw [pow_two, ← prod]
    rw [← copy]
  · constructor
    · rintro ⟨p,q⟩
      have h : a+b-c = 0 := by
        calc
          _ = (((c+1)*(a+1)+1)*((c+1)*b+1) - ((c+1)*((c+1)*((a+1)*b+1))+1)) -
             ((c*a+1)*(c*b+1) - (c*(c*(a*b+1))+1)) := by ring
          _ = 0 := by rw [p,q, sub_self, sub_self, sub_self]
      exact sub_eq_zero.mp h
    · intro h
      rw [← h]
      constructor <;> ring
```

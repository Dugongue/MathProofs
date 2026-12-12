# One coordinate of an integral determinant system

## Deciding two overlapping bilinear observations

A prescribed determinant is one equation $x_i r_j-r_i x_j=k$. What happens when we can reuse the second coordinates in another system but cannot see the first coordinates? On a cycle, eliminating the first coordinates over the rationals produces sums of reciprocals of products. Over the integers there is an exact elimination by **addition and divisibility alone**.

Write PAD₀ for positive existential arithmetic over $(\mathbb Z,0,1,+,\mid)$, with $0\mid t$ meaning $t=0$. Subtraction and binary integer coefficients in linear expressions are harmless abbreviations. Write EPAD for existential Presburger arithmetic with divisibility, including order.

**Theorem A (projection).** Given any finite directed multigraph with integer edge labels $k_{ij}$, the relation on integers $r_i$ defined by

$$
\exists (x_i)\in\mathbb Z^V\quad \bigwedge_{i\to j} x_i r_j-r_i x_j=k_{ij}
$$

has a polynomial-time, polynomial-size PAD₀ definition. The same holds with any vectors pinned to constants. Thus one may glue any number of determinant systems using arbitrary PAD₀ constraints on their second coordinates, including identifications, affine equations and divisibilities. There is no restriction on the cycles or on the number of occurrences of a coordinate.

**Theorem B (two applications).** Allow unknown integer rows and columns, constant operands and prescribed integer right sides. Each equation observes exactly one of the two displayed forms. Each of the following feasibility problems is polynomial-time many-one equivalent to PAD₀ satisfiability.

1. On $\mathbb Z^3\times\mathbb Z^3$, observe $u_1v_2-u_2v_1$ or $u_2v_3-u_3v_2$.
2. On $\mathbb Z^2\times\mathbb Z^3$, observe $u_1v_1+u_2v_2$ or $u_1v_3+u_2v_2$.

In both problems the relations induced on the shared column coordinates $v_2$ are exactly the PAD₀ relations. Thus both are decidable and neither defines the graph of integer multiplication there by existential conjunctions. In the second problem a row may participate in both observations.

**Theorem C (nonnegative coordinates).** If all unknown shared coordinates are required to be nonnegative, both problems are NEXP-complete. In case 1 this means every $u_2,v_2$, in case 2 every $v_2$. The other coordinates remain integers. Hardness uses only right sides −1, 0 and 1 and fixed constant operands. **Even when every entry of every vector in case 1 must be nonnegative, with no constant operands, labels in $\{-1,0,1\}$ and each vector used in at most four equations, feasibility is NEXP-complete.** The signed problems are NP-hard and in NEXP. We make no assertion that the NEXP lower bound carries over to them.

The results concern individual observations. Permitting arbitrary sums per equation, as in Manin's bilinear problem, changes the language. Even the scalar pairing with sums implements multiplication and addition after fixing a unit. For example, $ab=1$ gives a common sign, and $Xb=aY$ identifies the represented integers on the two sides. Products and addition then use $XY=Zb$ and $Xb+X'b=Zb$.

A further extension in §8 allows either sign and an integer multiple of $r_i r_j$ on each edge. The signs and shifts may vary around cycles. **Theorem E in §9 gives the full dichotomy for $2\times 2$ forms with affine access to the visible coordinates.** It also handles arbitrary scale changes.

## 1. A single modulus removes every cycle obstruction

**Lifting lemma.** Let $n$ be the number of vertices, $|k|\le K$, $K\ge0$, and $M=(n+1)(K+1)$. Suppose $r_i\ne0$ and integers $x_i$ satisfy

$$
M r_i r_j\mid x_i r_j-r_i x_j-k
\tag{1}
$$

on every edge. Then there are integers $y_i\equiv x_i\bmod M r_i$ realizing **all** the determinants exactly.

**Proof.** Multiplying each vector by $\epsilon_i=\operatorname{sign}(r_i)$ and each label by $\epsilon_i\epsilon_j$ reduces the proof to $r_i>0$. Reduce $x_i$ modulo $M r_i$ to $a_i$ in $[0,M r_i)$. Among the $n+1$ half-open intervals of length $L=K+1$ partitioning $[0,M)$, one interval $[b,b+L)$ misses all $a_i/r_i$. Add $M r_i$ to $a_i$ precisely when $a_i/r_i<b$, obtaining $y_i$. Every new slope lies in $[b+L,b+M)$. Hence

$$
|y_i r_j-r_i y_j-k| < (M-L) r_i r_j+K < M r_i r_j
$$

for any pair under consideration. The left-hand expression inside the absolute value is still a multiple of $M r_i r_j$, so it is zero. Undo the signs. ∎

**Sharp threshold.** The least positive modulus valid for every diagram on $n$ vertices at label bound $K$ is $nK+1$. For $n>0$ and $M>nK$, sort the reduced slopes on the circle of circumference $M$. The $n$ gaps, including the closing gap, sum to $M$. Cut at the end of a gap of length at least $M/n>K$. After adding $M$ to the slopes before the cut, the range has length strictly less than $M-K$. The preceding proof applies. Conversely for any $1\le M\le nK$, distribute $M$ among $n$ integer labels $0\le k_i\le K$ on an oriented cycle. Set $r_i=1$, $x_0=0$ and $x_{i+1}=x_i-k_i$ up to the last vertex. The closing edge passes modulo $M$, but summing exact equations would give $0=M$. This includes a loop when $n=1$. For $n=0$ the least modulus is trivially 1.

The Lean theorem `ManinRegisters.determinantLifting` checks the positive-register lifting lemma with the explicit interval modulus $(n+1)(K+1)$. The sharp threshold and the remaining arguments are written proofs.

## 2. Encoding local frames

Condition (1) still contains products of unknowns. We now eliminate them. First treat primitive columns $v_i=(x_i,r_i)^t$ with $r_i\ne0$. Complete each to an integral frame

$$
F_i=\begin{pmatrix}x_i&z_i\\ r_i&p_i\end{pmatrix},\qquad \det F_i=1.
$$

Our formula keeps only $r_i,p_i$ and the residues of the top row modulo $M$. Impose $\gcd(r_i,p_i)=1$, expressible by $\exists w\ (r_i\mid w\wedge p_i\mid w-1)$, and determinant one modulo $M$. These tests suffice to realize a frame. Bézout gives one integral top row. In its basis together with the bottom row, the required top row modulo $M$ has first coefficient one, so adding an integral multiple of the bottom row realizes both residues.

For an edge of nonzero label $k$, introduce the following tests. They express that a transition matrix $T=\left(\begin{smallmatrix}a&b\\k&d\end{smallmatrix}\right)$ of determinant one carries the first bottom row to the second and agrees with the two frames modulo $M$. We do **not** introduce unbounded products with $a$ or $d$.

* Set $H=M|k|$. Guess residues $A,D$ modulo $H$ for $a,d$ and require
  $$
  H r_i\mid r_j-kp_i-A r_i,\qquad
  H r_j\mid r_i+kp_j-D r_j.
  $$
* Require $k\mid AD-1$. Compute $B=(AD-1)/k\bmod M$. Test
  $$
  F_i\begin{pmatrix}A&B\\k&D\end{pmatrix}\equiv F_j\pmod M.
  $$

Indeed the quotients $a=(r_j-kp_i)/r_i$ and $d=(r_i+kp_j)/r_j$ are integers with the guessed residues. Thus $b=(ad-1)/k$ is integral with residue $B$. The first bottom coordinate of $F_iT$ is $r_j$, and the second is
$(d r_j-r_i)/k=p_j$. Its top row differs from that of $F_j$ by an integral multiple of $(r_j,p_j)$, since both frames have determinant one. The multiple is divisible by $M$ by coprimality and the residue test. Consequently $\det(v_i,v_j)$ agrees with $k$ modulo $M r_i r_j$.

On a zero edge require the two bottom rows to agree up to a common sign and the two top rows to agree modulo $M$ with that same sign. This also gives (1), by the same integral shear argument. Conversely, given an exact solution, primitive columns linked by zero edges agree up to sign. Choose the frames compatibly on each such component, choosing one completion and its negative. On a nonzero edge use $T=F_i^{-1}F_j$, whose lower left entry is the determinant. This proves necessity of all the tests. Sufficiency follows from the lifting lemma. No frame needs to survive the final adjustment.

## 3. Removing all restrictions on the diagram

**Pins.** Include one vertex $e$ of second coordinate 1. For every constant $(c,d)^t$ prescribe second coordinate $d$ and determinant $c$ against $e$ in that order. A simultaneous shear $x_i\mapsto x_i-x_e r_i$ preserves all determinants and puts every constant at its specified value. This also works for the zero vector.

**Contents.** A vertex incident to a nonzero label has positive content $c_i=\gcd(x_i,r_i)$ dividing the absolute label. Guess it between 1 and the largest absolute label. Replace the vector by its primitive part, impose $r_i=c_i s_i$ on second coordinates, and on nonzero edges divide the label by $c_i c_j$, rejecting inexact divisions. For vertices incident only to zero labels with $r_i=0$ we may always use the zero vector and delete all their edges. For each remaining vertex incident only to zeros choose a nonzero primitive second coordinate $s_i$ subject only to $s_i\mid r_i$. The signed scaling factor $r_i/s_i$ will be applied after solving. This preserves precisely the required zero determinants. A zero loop imposes nothing and nonzero loops are impossible.

**Horizontal primitive vectors.** If $s_i=0$ its primitive vector is $(\epsilon_i,0)$ with $\epsilon_i=\pm1$. Guess the sign once and check every incident determinant directly, using $\epsilon_i s_j$ for an outgoing edge and $-s_j\epsilon_i$ for an incoming edge from $j$. Remove these vertices before applying §2. They can be restored verbatim. The original number of vertices after adding the anchor is a valid upper bound for the interval argument, and the original maximum absolute label bounds the new ones.

**Formula size.** Nonzero is a positive existential predicate. Use $\exists t\ \gcd(x,5t+2)=1$. For $x=0$ this is impossible, and for $x\ne0$ choose $t$ prime by prime by the Chinese remainder theorem to avoid the single forbidden residue at each prime dividing $x$ other than 5. All finite choices above have polynomial bit length. Encode bounded integers in bits using $2e-1\mid1$ for a bit $e$. Boolean gates have constant-size truth tables. Addition, comparison, multiplication and exact division of bounded integers use polynomial-size Boolean circuits with one variable per wire. For a bounded coefficient times an unbounded integer, use doubling and conditional addition along its bits. Thus even $H r_i$ and $k p_i$ with guessed $k$ are permitted. Residues of unbounded entries modulo the fixed $M$ use divisibility by a constant. Per-vertex choices are shared across incident edges, and tests on inactive edges are guarded by their local flags. Allowing conjunctions and disjunctions avoids expanding global cases. This proves Theorem A.

## 4. Recovering arithmetic from only the column coordinates

For case 1 use row view $(u_1,u_2)$ and column view $(v_1,v_2)$ for the first determinant, and $(u_3,u_2),(v_3,v_2)$ with negated right side for the second. For case 2 use one row vector $(-u_2,u_1)$ and column views $(v_1,v_2),(v_3,v_2)$ in **one graph**, keeping the same row vertex for both forms. The resulting determinant is the negative of the dot product. This proves the upper bounds even with mixed rows.

For the converse use fresh rows for each construction, so in either observation the row can supply any integral linear functional of its column view $(t,r)$. In case 1 even when $u_2$ is nonnegative, the coefficient of $t$ in observation 1 must be nonpositive and in observation 2 nonnegative. We address this sign explicitly below. First work over signed integers.

* **Copy.** Use the second view for all copies of a given register. Two fresh row functionals take values $(1,0)^t$ on every copy and $(0,1)^t$ on one auxiliary column. The rows are independent, so the second views are equal. Conversely choose the common second view $(1,r)$ and auxiliary view $(0,1)$. The first hidden coordinates of every copy remain free. Pin 0 and 1 using a constant row reading $r$.
* **Coprime sum.** On three fresh first views $P,Q,R$, use two rows with output columns $(1,0)^t,(0,1)^t,(1,1)^t$. This says precisely that $P,Q$ form an integral basis and $R=P+Q$. Thus the registers satisfy $\gcd(x,y)=1,\ z=x+y$. Conversely Bézout completes any such bottom row to a basis.
* **Division.** Use first views $P,Q$ with registers $x,y$. Force $P$ primitive by a row taking value 1. A second row vanishes on $P,Q$ and takes value 1 on an auxiliary column. Thus $Q$ is an integer multiple of $P$. Conversely for $y=mx$ choose $P=(1,x), Q=mP$, the row $(-x,1)$ and auxiliary column $(0,1)$. This includes $x=y=0$.

Write $A(x,y,z)$ for the coprime sum. Over $\mathbb Z$ ordinary addition is equivalent to
$$
\exists a,p,q\quad A(x,a,p)\wedge A(q,a,y)\wedge A(p,q,z).
$$
Necessity of $z=x+y$ is immediate. Conversely choose $p=x+a,q=y-a$. If either summand is zero take $a=1$. If $x+y=0$ and $x\ne0$ take $a=1-x$. Otherwise seek $a$ coprime to $xy$ with $x+a$ coprime to $x+y$. At each prime dividing $xy(x+y)$ at most one residue is forbidden, since a prime dividing both $xy$ and $x+y$ divides $x$. Use CRT.

Finally any positive existential formula can use just conjunctions, with existential selectors. Use $2e-1\mid1$ for every bit and set the root bit to 1, propagating a parent bit by splitting it at disjunctions and copying it at conjunctions. At a leaf replace $f\mid g$ by $f\mid g+h$ with $1-e\mid h$, where $e$ is the activation bit. For equality use $0\mid f-g$. Variables may all be existentially quantified outside after renaming. This proves Theorem B. NP-hardness already follows by requiring bits and exact-one clauses. Decidability follows from the classical Lipshitz–Bel'tyukov theorem, and a multiplication definition would contradict the undecidability of Hilbert's tenth problem over the integers.

## 5. Nonnegative registers and the complexity jump in expressive power

Theorem A with the added inequalities gives an EPAD upper bound. For hardness it suffices to implement addition and divisibility over the naturals, including zero. Here are all the sign details for the first problem. For the second problem the rows impose no sign restriction and the same gadgets work.

* In the second view take $(1,r),(0,1)$ as before, with rows $(1,0),(r,-1)$, giving output columns $(1,0)^t,(0,-1)^t$. The coefficients of the hidden coordinate are nonnegative.
* In the first view choose determinant $+1$ for the basis $P,Q$ with bottom row $(x,y)$. The inverse has first column $(y,-x)^t$. Negate its first row, so the output columns become $(-1,0)^t,(0,1)^t,(-1,1)^t$. Both coefficients of the hidden coordinate are nonpositive.
* For division choose $P=(1,x)$, $Q=mP$ and the auxiliary column $(0,1)$. Use $(-1,0)$ taking value $-1$ on $P$ and $(-x,1)$ for the vanishing and auxiliary tests. These also have nonpositive first coefficients. All auxiliary column registers are nonnegative.

Sign changes on an entire row of outputs preserve the earlier soundness proofs. Pinning the register by a constant operand needs zero coefficient on the hidden coordinate.

For natural addition set $X=x+1,Y=y+1,Z=z+2$ by coprime additions with 1. Impose
$$
A(X,a,p),\qquad A(p,Y,s),\qquad A(Z,a,s).
$$
This forces $Z=X+Y$. Conversely choose $a\ge0$ coprime to $XZ$ with $X+a$ coprime to $Y$. Every prime dividing $XZY$ forbids at most one residue because a prime dividing both $XZ$ and $Y$ divides $X$. CRT gives such $a$.

For precision, an EPAD sentence reduces in polynomial size to this natural-number language. Replace integer variables by differences of naturals. Compute signed linear expressions as pairs using ordinary additions and doubling. At each test split a difference into its two sign cases, recording the absolute value by an addition. Comparisons use a slack variable, strict ones an extra 1. Divisibility depends only on absolute values. To negate $a\mid b$ for naturals use either $a=0,b>0$ or $b=c+t$, $a\mid c$, $0<t<a$. This follows from Euclidean division. Push negations to atoms first. For positive Boolean combinations use activation bits with complements summing to 1. At a guarded equality $u=v$ use $u+h=v+h'$ with both slacks divisible by the complement bit. At a guarded $u\mid v$ use $u\mid v+h$ and the same slack condition if $u>0$. To cover $u=0$ as well, instead introduce $u',v'$ with guarded equalities to $u,v$ and the unguarded atom $u'\mid v'$. Inactive leaves can take both new values zero. All additions computing terms are total. This construction uses only polynomially many copies and fixed constants.

Theorem C follows from [Barros, Cadilhac and Pérez, Theorem 1.1](https://arxiv.org/pdf/2606.14167). For the underlying decidability and upper bound see also [Lechner, Ouaknine and Worrell, *On the Complexity of Linear Arithmetic with Divisibility*](https://www.cs.ox.ac.uk/people/james.worrell/LICS-main.pdf).

## 6. Four occurrences suffice over the nonnegative integers

Consider case 1 without constant vectors. For the upper bound perform the two determinant reductions separately. In each, require a horizontal primitive vector to be $(1,0)$, since a nonzero vector with register zero now has positive first coordinate. A horizontal vector incident only to zeros can still be replaced by zero. Positive-register vectors, once restored at their original scale, become entrywise nonnegative by a common shear $(t,r)\mapsto(t+Nr,r)$ for sufficiently large $N$, preserving the horizontal vectors. The two systems can choose independent shears. This proves the upper bound.

For hardness check the hidden entries of every gadget in §5. In the second view a row represents $(u_2,-u_3)$, so both copy rows give nonnegative original entries. In the first view it represents $(-u_2,u_1)$. The division gadget already has nonnegative entries, taking $m=0$ when $x=y=0$. For the coprime sum use only instances $A(x,y,z)$ with $y>0$. All uses in the addition construction have this property by choosing $a>0$ in the CRT step. Choose
$
P=(h,x)^t,\quad Q=(j,y)^t,\qquad hy-jx=1,\qquad h,j\ge0.
$
For positive $x,y$ this follows by adding a sufficiently large multiple of $(x,y)$ to the top row. For $x=0$ we have $y=1$ and use $h=1,j=0$. The two row functionals are $(-y,j),(-x,h)$, as required. Unused entries may be set to zero. Conversely the gadget equations imply their arithmetic relations regardless of signs.

There is no need to pin any vector. Impose $A(o,o,t)$ to force $o=1$ and then $A(b,o,o)$ to force $b=0$, using distinct copies for repeated occurrences. Always use a fresh column per occurrence. Replace an unbounded copy operation by a chain of copy operations on at most three columns each. A middle operation takes one occurrence and the two connectors to its neighbours, with fresh auxiliary column and rows. The connectors have the same second view $(1,r)$ on both sides. Each ordinary column is used by at most two arithmetic rows and two copy rows. A connector sees at most four copy rows, an auxiliary column at most two rows, and each copy row sees at most three columns plus the auxiliary column. Arithmetic rows have degree at most three. The size increases linearly. This proves the restricted claim of Theorem C.

The signs of the labels, unlike the signs of the entries, are allowed to vary. The same reduction does not prove hardness for entrywise nonnegative dot products. In fact case 2 on entirely nonnegative vectors is in NP. A variable entry exceeding the largest absolute right side contributes only zero products, so replacing every such entry by zero preserves all equations.

## 7. A witness-size consequence even without order

A polynomial upper bound on the bit length of ordinary solutions already fails in the signed problems. Start at $x_0=3$. Require $x_i-1,x_i,x_i+1$ each to divide $x_{i+1}$ and exclude zero. Since $x_i$ is coprime to each neighbour, $|x_{i+1}|\ge |x_i|(|x_i|+1)$. Positive multiples give solutions. With linearly many constant-size gadgets this forces at least $2^n$ bits after $n$ steps. This is a lower bound on explicit witnesses, independent of the complexity of compressed certificates.

## 8. Signs and integer shifts on arbitrary edges

The argument extends beyond determinants with consistent coordinate choices. One may observe the symmetric form $x_i r_j+r_i x_j$ on some edges and the alternating form on others, even around a cycle with an odd number of sign reversals. The following more general version allows any integer shift on each edge.

**Theorem D.** The projection and size assertion of Theorem A holds for a diagram of equations
$$
x_i r_j-\sigma_e r_i x_j-c_e r_i r_j=k_e,\qquad
\sigma_e\in\{1,-1\},\quad c_e,k_e\in\mathbb Z.
\tag{8}
$$
One may also pin arbitrary vectors. All edge data are part of the input. In particular, identifying the register of a vertex with a linear form in other registers is allowed. The hidden coordinate can occur in many edges with unrelated signs and shifts.

**Pinning without a common shear.** Add a vertex with register 1 and impose a loop with $\sigma=-1,c=k=0$. It forces the hidden coordinate to be zero. Ordinary determinant edges to this vertex now pin the desired first coordinates. If loops are disallowed the loop can be replaced by a second register-one vertex and one edge of each sign with zero labels and shifts between the two.

**Preparation.** Separate contents as in §3. The entire left side is homogeneous of degree one in each endpoint, so only $k$ is divided, even for a loop where it is divided by the square of the content. For $k=0$ the same unrestricted choices of primitive second coordinate at vertices incident only to zero labels are valid. Horizontal reductions are direct evaluations of (8) and all shifts vanish on those edges. Do not discard zero-labelled loops in this version. We now have primitive vectors with nonzero registers. Use $n$ bounding their number, $K$ bounding the new absolute labels and $C$ bounding the absolute shifts. Take the even modulus
$$
M=2(2n+1)(K+C+1).
$$

**Test on frames.** Keep one frame $F_i$ per vertex as in §2. For an edge $i\to j$ compare $F_i$ with
$$
G_j=
\begin{pmatrix}\sigma&c\\0&1\end{pmatrix}
F_j
\begin{pmatrix}1&0\\0&\sigma\end{pmatrix}.
$$
This is unimodular and its first column is $(\sigma x_j+c r_j,r_j)^t$. Its bottom row is $(r_j,\sigma p_j)$ and its top residues are computable from the stored ones. For $k\ne0$ use §2 with $G_j$ in place of $F_j$. For $k=0$ use the following more flexible test. Guess $\epsilon=\pm1$ and $B$ modulo $M$, require
$$
r_j=\epsilon r_i,\qquad M r_i\mid \sigma p_j-\epsilon p_i-B r_i,\qquad
F_i\begin{pmatrix}\epsilon&B\\0&\epsilon\end{pmatrix}
\equiv G_j\pmod M.
$$
These are exactly the conditions on bottom rows and residues for a transition of determinant one with lower left entry zero. In fact the true upper right entry is $(\sigma p_j-\epsilon p_i)/r_i$. Exact solutions pass using arbitrary completions, since the true comparison is $F_i^{-1}G_j$. Conversely we obtain (8) modulo $M r_i r_j$ on every edge by the top-row shear calculation. Every test still has polynomial size.

**Simultaneous lift.** Give each vertex two copies, indexed by $\tau=\pm1$, with initial first coordinate $\tau x_i$ and unchanged register. Each edge gives two ordinary determinant congruences from $(i,\tau)$ to $(j,\tau\sigma)$ with right side
$$
\tau(k+c r_i r_j).
$$
This uses products only in the proof of sufficiency. The absolute value is bounded by $(K+C)|r_i r_j|$. The vacant-interval proof of §1 works with this bound in place of $K$, since the label error is now at most $(K+C)|r_i r_j|$ and an empty interval of length $K+C+1$ still exists among the at most $2n$ slopes. Take the first $2n+1$ disjoint intervals of that length in $[0,M)$. The same sign normalization applies for negative registers. Write the resulting exact first coordinates as $y_{i,\tau}$. They agree with $\tau x_i$ modulo $M r_i$.

Set $y_i=(y_{i,+}-y_{i,-})/2$. This is integral because $M$ is even. Subtracting the two exact edge equations and dividing by two gives
$$
y_i r_j-\sigma r_i y_j=k+c r_i r_j
$$
on every edge, including loops. Finally restore the removed vectors and scales. This proves Theorem D. In particular a reversal around a cycle needs no consistency assumption on the signs. The averaging argument uses the order-two symmetry and makes no claim for arbitrary rational scale changes.

## 9. A dichotomy for arbitrary binary bilinear observations with one visible coordinate

There is a general way to remove the restriction on scale changes in §8. Its key is to correct the slopes by solving a linear system **over the integers** after choosing a modulus from one nonsingular minor. Its determinant clears all the denominators at once.

**Theorem E.** Fix a finite family of integer $2\times2$ matrices. Each vertex carries a pair $(x_i,r_i)$, with $r_i$ visible and $x_i$ hidden. An edge prescribes a single value of the bilinear form of its chosen matrix on its two endpoints. Repeated vertices, arbitrary graphs, pinned pairs and affine integer equations on visible coordinates are allowed.

* If every rank-two matrix has zero upper left entry, projection onto all visible coordinates has a polynomial-size PAD₀ definition computable in polynomial time. This upper bound also holds for input matrices satisfying the same test and for arbitrary PAD₀ constraints on the visible coordinates.
* If a rank-two matrix has nonzero upper left entry, integer feasibility with affine visible constraints is c.e.-complete, already on disjoint two-by-two blocks of edges linked only by the visible equations. This direction also works with separate row and column sorts.

In coordinate-free terms the zero test is vanishing of the form on the two kernels of the visible functionals. The assertion concerns one hidden scalar per vertex. It does not presume that visible linear constraints are available in every language of bare observations. Sections 4–6 constructed them for particular languages.

### 9.1. The hard direction

Take a matrix with entries $a,b,c,d$ in row order, $a\ne0$ and $\Delta=ad-bc\ne0$. Give two row vertices visible coordinates $a u_i$ and two columns visible coordinates $a v_j$ using affine constraints, where $u,v$ are unrestricted register pairs. With hidden entries $x_i,y_j$ the bilinear form is
$$
a\big((x_i+c u_i)(y_j+b v_j)+\Delta u_i v_j\big).
$$
Prescribe $a\Delta\delta_{ij}$. This asks exactly that the integral matrix $\Delta(I-uv^t)$ factor as one column times one row. This happens iff $u^tv=1$ by taking determinants. For sufficiency any nonzero integral matrix of rank one factors integrally by taking the primitive direction of one column and writing every column as an integer multiple of it. Zero also factors. The shifts on hidden coordinates are freely reversible. Put $u=(X,1-Z)^t,\ v=(Y,1)^t$ to obtain $XY=Z$. Affine constraints and these products implement arbitrary integer polynomial systems. The Davis–Putnam–Robinson–Matiyasevich theorem gives hardness and enumeration gives membership.

### 9.2. Reduction to nonhorizontal primitive pairs

A rank-one integer matrix is an integral outer product by the same argument. For a zero label choose a vanishing linear factor. For a nonzero label guess two signed factors of that integer and prescribe the resulting two unary linear equations. Rank zero is immediate. Pins are also unary equations. A condition $a x_i+b r_i=t$ with $a\ne0$ is an observation against a common vertex $(0,1)$ by using $a x_i r_0-r_i x_0+b r_i r_0=t$. As in §8 pin this vertex by its register and a sign-reversing loop. This auxiliary observation belongs to the class being eliminated. The case $a=0$ is visible. When an original operand is constant it can equally be substituted first.

We are left with
$$
A_e x_i r_j-B_e r_i x_j-C_e r_i r_j=k_e,\qquad A_e B_e\ne0.
\tag{9}
$$
The choices in the preceding paragraph change only bounded right sides and the active list of equations. Apply the content and horizontal reductions of §3, retaining loops. Every term scales by the product of the two contents. For zero labels at a vertex incident only to zeros, scaling that vertex by any nonzero signed integer preserves the equations. For horizontal primitive vectors the equations are linear in the opposite registers. In the remaining problem reuse the letters $r_i,k_e$ for the nonzero primitive registers and the divided labels.

### 9.3. One minor controls all the lifts

Let $L$ be the integer matrix with edge row $A_e e_i^t-B_e e_j^t$ (combine contributions for a loop), let $s_i=x_i/r_i$, and write
$$
b_e=C_e+k_e/(r_i r_j).
$$
Fix $H\ge1$ bounding the absolute entries of $L$ and all $|C_e|+|k_e|$. Let $p=\operatorname{rank}L$ and choose a nonsingular $p$-row, $p$-column minor $D=L_{I,J}$ of determinant $\delta$, taking $\delta=1$ for rank zero. Set
$$
R=(p+1)!\,H^{p+1}+1,\qquad M=|\delta|R .
$$

Suppose the polynomial left side of (9) minus its label is divisible by $M r_i r_j$ on every edge. Then $Ls-b=M z$ with $z$ integral. Let $h$ be zero off $J$ and $h_J=-M D^{-1}z_I$. Each $h_j$ is an integer multiple of $R$ by the adjugate formula. The residual $L(s+h)-b$ vanishes on $I$ and belongs to $R\mathbb Z$ in every entry. For any other row $e$, the residual is $L_{e,J}D^{-1}b_I-b_e$, because the rows in $I$ span the row space. Up to sign this is the determinant of the bordered matrix with rows $I,e$ and columns $J,b$ divided by $\delta$. Its absolute value is at most $(p+1)!H^{p+1}/|\delta|<R$. It must vanish. The same calculation in rank zero just bounds $|b_e|$. Replacing $x_i$ by $x_i+h_i r_i$ now gives exact integers and preserves primitivity. The converse implication is immediate.

### 9.4. Testing the congruences without products of unknowns

Use the unimodular vertex frames of §2, represented by their bottom rows and top residues. For one edge suppress subscripts on $A,B,C,k$ and set
$$
U=\begin{pmatrix}A&-C\\0&1\end{pmatrix} F_i,\qquad
V=\begin{pmatrix}B&0\\0&1\end{pmatrix} F_j .
$$
Their determinants are $A,B$ and their bottom rows are $(r_i,p_i),(r_j,p_j)$. The desired observation is the determinant of their first columns. Use modulus $P=|A| M$ on this edge, and store vertex top residues to a common multiple of all such moduli, for example $M\prod_e |A_e|$. The coprimality and determinant tests of §2 are performed at this common modulus.

Seek an integral transition $T=\left(\begin{smallmatrix}a&b'\\k&d\end{smallmatrix}\right)$ by testing the three conditions
$$
\det T=AB,\qquad (r_i,p_i)T=A(r_j,p_j),\qquad UT\equiv A V\pmod P.
\tag{10}
$$
For an exact solution take $T=\operatorname{adj}(U)V$. Conversely suppose (10) holds for the realized frames. The top row of $UT-A V$ is $m(r_j,p_j)$ for some integer $m$. Indeed the bottom rows coincide and the determinants agree, giving rational proportionality, and the bottom pair $(r_j,p_j)$ is primitive. Both entries are divisible by $P$, hence $P\mid m$. Taking the determinant of the first column of $U$ against the first column of $UT$ gives
$$
A k=A\det(U_1,V_1)-m r_i r_j.
$$
This is the exact congruence needed in §9.3.

For clarity, (10) has the following PAD₀ implementation.

* If $k\ne0$, determine the residues of $a,d$ modulo $P|k|$ by the quotient tests of §2 with numerators $A r_j-kp_i$ and $B r_i+kp_j$ and respective denominators $r_i,r_j$. Require $k\mid ad-AB$ on residues and use $(ad-AB)/k$ modulo $P$ for $b'$. The missing second bottom equation follows from $k(b'r_i+d p_i)=d A r_j-AB r_i=A k p_j$.
* If $k=0$, guess signed factors $ad=AB$, test $a r_i=A r_j$, and guess a residue $b_0$ modulo $P$. Require $P r_i\mid A p_j-d p_i-b_0 r_i$. This supplies the actual $b'$ in the required residue class. In either case the last test in (10) is a finite modular calculation.

All integers used as bounded coefficients have polynomial bit length by the factorial bound, including the product of the edge moduli if needed. After choosing the active diagram, an ordinary polynomial-time rational elimination on the bounded matrix $L$ selects the minor. This can be included in the formula by unrolling a polynomial-time Boolean circuit on the branch bits. Equivalently guess $I,J$, test the minor is nonzero and all its single-row, single-column borders vanish, which characterizes maximal rank by the Schur complement. Determinants of these bounded matrices admit polynomial-size bit circuits by fraction-free elimination. Unbounded register entries modulo a bounded variable modulus are read by guessing a bounded residue and testing divisibility of the difference. All remaining products have a bounded factor, as in §3. Thus the construction is polynomial without listing all diagrams. This proves Theorem E.

### 9.5. Exact complexity within the decidable case

Return to a fixed family with affine visible equations and pinned pairs, allowing each vertex on either side of observations.

**Rank two present.** In the decidable case feasibility is polynomial-time equivalent to PAD₀ satisfiability, and the projected relations realize all PAD₀ relations. Take one available observation as in (9) with $AB\ne0$. To impose $X\mid Y$ give its endpoints registers $r=A Y$ and $s=B X$, using affine equations to fresh vertices. Use the same observation from a pinned $(0,1)$ to the second endpoint, with label $-B$, so that $B y+C s=B$. The zero-labelled original edge now reads $AB(xX-Y)=0$. Conversely $xX=Y$ permits $y=1-CX$. This handles zero divisors in the sense of the predicate $0\mid Y$ as well. The selector construction of §4 finishes the reduction. Throughout, scalars with no other occurrence can occupy isolated visible vertices.

**Only ranks zero and one.** Discard the zero matrices after checking their labels. Write each remaining form as a nonzero integer times a product of primitive integer linear functionals, using gcds of columns and rows. Call the primitive functionals occurring on either side directions, identified up to sign. There is a polynomial algorithm if the list is empty or consists of a single direction $p x+q r$ with $|p|=1$. In every other case feasibility is NP-complete.

Membership in NP follows from the bounded-factor guesses in §9.2 followed by integer linear feasibility for equalities. To see hardness, first suppose there is a purely visible direction, or at least two directions. In the former case use the visible primitive direction $\alpha$ to constrain $r$ to $\pm1$ by taking a product equal to 1 after removing the fixed scalar. A fresh partner can take either unit value by primitivity. In the latter case with no purely visible direction choose independent $\alpha,\beta$. Impose $\beta=0$ by pairing against a pinned partner on which the opposite functional is 1. Its integer kernel has primitive generator $v$ of nonzero visible coordinate $r_0$. Impose the product of $\alpha$ and its opposite primitive functional on a fresh vertex equal to $\alpha(v)$, again restoring the fixed coefficient on the edge. Since the first vertex is an integer multiple of $v$, the only possibilities are $v,-v$, and both occur. In both cases this defines a bit by $r=r_0(2b-1)$ for a fixed nonzero $r_0$. Affine exact-one clauses now give NP-hardness.

Suppose instead there is a single direction with $m=|p|\ge2$. A zero product on fresh vertices of visible values $R,S$ is feasible exactly when $m\mid R$ or $m\mid S$, since $\gcd(p,q)=1$. Set $R=X,S=X-1$ to code bits by residues 0 and 1. Enforce an exact-one clause by requiring that the sum of the three bits be 1 modulo $m$ and that in each pair at least one be zero modulo $m$. The congruence uses an affine equation with a fresh visible quotient. This works even for $m=2$ and proves hardness.

Finally for $|p|=1$, the values $t_i=p x_i+q r_i$ are entirely independent of the visible values at unpinned vertices. The visible equations are linear. Pins separately prescribe $t_i$. After checking fixed scalar divisibility, solve the remaining graph of $t_i t_j=k$ as follows. Vertices incident to nonzero labels or pinned to nonzero values must be nonzero, and all others may be set to zero. Reject conflicting zero pins or zero edges between forced nonzero vertices. In each component of nonzero edges propagate from a root value $t\ne0$ along a spanning tree. Every value is $a_i t$ or $b_i/t$ with nonzero rational coefficients of polynomial bit length. The remaining equations and pins give constant checks or determine $t$ or $t^2$. In the latter cases test the at most two integer candidates directly, using exact square roots. Otherwise integrality asks that $t$ be a multiple of the lcm of the reduced denominators of the $a_i$, and that it divide every $b_i$, which must first be integral. Testing the positive lcm itself suffices. Isolated pins are immediate. This completes the classification without an integer factorization oracle.

### 9.6. Consequence without any visible constraints

For bare observations with separate row and column sorts there is also a useful sufficient test. If some pair of rational lines annihilates every rank-two form on their product, the problem is decidable. Choose primitive lattice generators and complete them to unimodular bases. In those bases every rank-two form has zero upper left entry. Apply Theorem E and existentially quantify all visible coordinates. For vertices shared across the two sides use the same line and basis on both sides. This implication needs no ability to copy a register. The converse in Theorem E used that ability and is asserted only with the specified affine access.

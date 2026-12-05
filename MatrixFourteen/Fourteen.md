# Fourteen products are necessary and sufficient for the three-by-two by two-by-three matrix product

Work in the exact division-free scalar model. Raw inputs can be reread, an instruction writes one temporary scalar register, and a write-only output copies a register. A paid product multiplies two nonconstant quantities. All additions and scalar multiplications are free in the product count.

**Theorem.** The multiplicative complexity of $(3,2,3)$ is fourteen over the integers, rationals and reals. Thirteen products fail over the reals at every register width. An integer program using fourteen products and five registers realizes the upper bound. For the cumulative table at $H=3$, the global and local counts each belong to $\{40,42\}$. The only unresolved decision up to transposition is $(3,2,2,10,2)$.

## The ten-product rectangle at two registers

Write $(a_i,b_i)$ for the three rows of the left matrix and $(e,f),(g,h)$ for the rows of the right matrix. The known ten-product program uses the quadratics
\[
 Q=h(e+f),\quad M_i=(a_i+h)(b_i+e+f),\quad
 P_i=a_i(e+b_i),\quad S_i=b_i(g-a_i).
\]
Its row outputs are $P_i+S_i$ and $M_i-P_i-Q$. This is the inner-dimension-two specialization of Rosowski's construction. The appendix includes an integer instruction list at width three. [Rosowski, Theorem 2](https://arxiv.org/pdf/1904.07683#page=5)

Here is a two-register exclusion for this entire quadratic decomposition, including attempts to nest products. At the origin, take the homogeneous linear parts of all gate operands. Assume their products are the displayed ten quadratics up to nonzero scalings and permutation, optionally after invertible row, inner and column basis changes or transposition. No program with this property works at width two in characteristic zero.

To prove this, for gate $i$ replace its computed product, as an algebraic generator, by $G_i=(U_i-U_i(0))(V_i-V_i(0))$. The original product differs by an affine combination of its operands and a constant. By induction in any execution order the centered operands are their homogeneous linear parts $\ell_i,m_i$ plus constant-coefficient combinations of earlier $G_j$. This is an identity about the actual program polynomials. Its quadratic products $p_i=\ell_i m_i$ are independent in the displayed decomposition: the monomials $a_i f$ and $b_i g$ first distinguish the $M_i$ and $S_i$, and the remaining $P_i$ and $Q$ are independent. Consequently the output coefficient columns $c_i$ for the $G_i$ are uniquely determined by the displayed row identities.

The outputs have zero cubic part. Substitution yields a linear relation among the vector-valued cubics
\[
       c_i p_j\ell_i,\quad c_i p_jm_i \qquad(i\ne j).
\]
The coefficients on terms for earlier $j$ are precisely the coefficients of the earlier generators in the two centered operands (with the factors exchanged). All 180 cubics are independent. The certificate below expands their coefficients over the integers and finds 180 pivots modulo 101. Full rank modulo this prime implies full rank in characteristic zero. Changing the input and output bases, swapping the two factors, and scaling or permuting the products preserve independence. It follows that every actual operand is affine.

Each $M_i$ has two independent genuinely mixed factors. Computing such a gate requires both registers to contain affine values, since neither factor is a raw input. At a noninitial gate of this kind all previously computed quadratic register information is gone. Earlier output writes involve earlier products only, and subsequent outputs involve only the current and subsequent products, by the affine-operand result. Use the final write to each output if it was written more than once. Independence of the quadratics puts the earlier and later output coefficient columns into disjoint coordinate subspaces. A minimal linear dependence cannot straddle this cut. But the columns of $M_i,P_i,S_i$ form a minimally dependent triple for each $i$, and those of $Q,M_1,M_2,M_3$ form a minimally dependent four-set. They connect all ten columns, a property preserved by invertible changes of output basis. At most the first gate could require both registers, whereas all three $M_i$ do. This rules out the stated family. A width-two program with a different quadratic decomposition remains possible on this evidence.

## The lower bound for thirteen products, independent of width

Work over the complex numbers. A split quadratic is a product of two homogeneous linear forms. From any program with at most thirteen paid products form their split quadratics by taking the product of the homogeneous linear parts of each pair of operands. Their span $W$ contains all nine output quadratics: degree two of $UV$ is $U_0V_2+V_0U_2+U_1V_1$. Take an independent split basis $P_i$ from these products. Write $Y$ for the nine-dimensional output space. The quotient $W/Y$ has dimension $k\le4$.

Stack the three rows of $A$ and the three rows $(-B_{2j},B_{1j})$ into a six-by-two matrix. The nine entries of $AB$ are its two-by-two minors with one row from each block. Their common zero set is the union of the linear space $A=0$, the linear space $B=0$, and the cone of stacked matrices of rank at most one. Indeed if neither block vanishes, a nonzero row of either block forces all rows of the other block onto the same line and conversely.

Choose one linear factor of each split basis product. The simultaneous kernel of all the chosen factors is a linear space $L$ inside this zero set, since all basis products vanish there. There are finitely many such $L$. Each one lies in at least one of the three components, by irreducibility of a linear space. A linear space of matrices of rank at most one has either a fixed left line or a fixed right line. For a direct proof, sums of two rank-one matrices have rank two if both pairs of factor lines differ. If the space contains two matrices with different left lines, their common right line must then be the right line of every nonzero member.

Consider the six-dimensional linear slice of the stacked space with rows $(x_j,t x_j)$ for $j=1,\ldots,6$. Choose one scalar $t$ avoiding the finitely many fixed right lines of the spaces $L$ that lie in the rank-one cone and have fixed right line. A space in that cone with fixed left line meets the slice in vector dimension at most one. Thus a linear subspace of the slice of dimension at least two, lying in one of the $L$, must be pure on one side (all $A$ rows zero or all $B$ rows zero).

Now choose any basis of $W/Y$ from the product cosets, and choose one factor of each of these $k$ products. On the slice their simultaneous kernel has dimension at least $6-k\ge2$. All outputs vanish on the slice, so on this kernel every product in $W$ vanishes. It is contained in the finite union of the spaces $L$, hence in a single $L$ over the infinite field. The preceding argument proves that the span of the $k$ chosen factor restrictions contains either the entire three-dimensional space of first-block coordinate functionals or the entire three-dimensional space of second-block coordinate functionals. These alternatives are exclusive.

The alternative is the same for **every** choice. Flipping one factor or exchanging one quotient basis element changes only one selected vector. The union of two adjacent selections spans at most $k+1\le5$ dimensions, so it cannot contain both three-dimensional coordinate spaces. The graph of quotient bases is connected by single basis exchanges, by linear basis exchange. All factor choices within a basis are connected by single flips. This also covers choices sharing coincident factors. A basis product cannot have zero quotient coset: a nonzero output combination $Y_C$ has Hessian rank $4\,\mathrm{rank}(C)\ge4$, whereas a split quadratic has rank at most two. The Hessian formula follows from two off-diagonal blocks with entries $C,C^T$, one per inner coordinate.

By symmetry call the side invariably contained the first side. Projection to the second-block coordinates takes any selected factor span to dimension at most $k-3\le1$. Two products in different projective quotient classes have independent cosets, which can be completed to a basis. Thus *any* two nonzero second-block projections of their factors must lie on the same line. All the factor projections together span the whole three-dimensional second block. Otherwise a nonzero second-block slice direction would annihilate all factors, belong to the kernels of all product Hessians, and hence to the common kernel of all output Hessians. This last kernel is zero, as is seen from the nine coordinate outputs.

It follows that all nonzero second-block projections must come from a **single** projective quotient class. Indeed, take any two nonproportional such projections. Their gates must be in one class, and a nonzero projection from another class would have to be proportional to both.

One class cannot supply those projections. One gate alone supplies at most two vectors. Pick a gate $P$ in the class with some nonzero second-block projection. For any other basis gate $P'$ of that class, $P-cP'=Y_C\ne0$ for some scalar $c\ne0$. The Hessian on the right has rank at least four. On the left it has rank at most four. Equality forces $\mathrm{rank}(C)=1$ and the four factor functionals of $P,P'$ to span exactly the Hessian image of $Y_C$. Write $C=u v^T$. The second-input part of that image has one copy of the line of $v$ for each of the two inner slots. On the slice its second-block projection therefore lies in the single line of $v$ (the stacking signs only change the two scalar multipliers). This line is fixed by the nonzero projection already supplied by $P$. Applying the argument to each $P'$ puts all those projections on one line. This contradicts dimension three, completing the lower bound.

## Sharpness and counts

For the matching upper bound write the right input rows as $(e_1,e_2,e_3)$ and $(g_1,g_2,g_3)$. Precompute $Q_j=g_j(e_1+e_j)$ for $j=2,3$. For each left row $(a,b)$ form $P=a(e_1+b)$ and emit $P+b(g_1-a)$. For each $j=2,3$ emit $(a+g_j)(b+e_1+e_j)-P-Q_j$. This is two shared products and four per row, for a total of fourteen. The two corrections, $P$ and two operand registers suffice. The included Lean instruction list verifies the nine outputs and the product count. The geometric lower bound is a written proof. The rank computation in the rectangle argument is exact finite-field elimination.

For each $D=\mathbb Z,\mathbb Q$, let $g_D$ and $l_D$ be the global and local feasibility indicators for $(3,2,2,10,2)$, respectively. Transposing and exchanging the input matrices preserves the instruction budgets and the single-pattern local test. Using the forty previously witnessed tuples and the real exclusion above,
\[
           c_D(3)=40+2g_D,\qquad u_D(3)=40+2l_D,\qquad g_D\le l_D .
\]
Equality of these counts is equivalent to equality of those two indicators. The exclusion for the known rectangular formula does not decide the indicators. The preceding census reduction is reproduced in the appendix.

## Cubic rank certificate


```python
"""Check the cubic coefficient matrix of the ten-product rectangular formula."""

from collections import Counter


def linear(*variables):
    return Counter(variables)


# Input indices 0 to 5 are the three rows of A. Indices 6 to 9 are B.
factors = [(linear(9), linear(6, 7))]
output_columns = [(0, -1, 0, -1, 0, -1)]
for row in range(3):
    a, b = 2 * row, 2 * row + 1
    factors.extend([
        (linear(a, 9), linear(b, 6, 7)),
        (linear(a), linear(6, b)),
        (linear(b), {8: 1, a: -1}),
    ])
    for first, second in [(0, 1), (1, -1), (1, 0)]:
        output_columns.append((0,) * (2*row) + (first, second) + (0,) * (4-2*row))


def cubic_column(target, source, which_factor):
    coefficients = Counter()
    for x, a in factors[source][0].items():
        for y, b in factors[source][1].items():
            for z, c in factors[target][which_factor].items():
                monomial = tuple(sorted((x, y, z)))
                for output, weight in enumerate(output_columns[target]):
                    if weight:
                        coefficients[output, monomial] += a * b * c * weight
    return {key: value % 101 for key, value in coefficients.items() if value % 101}


def column_rank():
    pivots = {}
    for target in range(10):
        for source in range(10):
            if source == target:
                continue
            for which_factor in (0, 1):
                column = cubic_column(target, source, which_factor)
                while column:
                    row = min(column)
                    multiplier = column[row]
                    if row not in pivots:
                        inverse = pow(multiplier, -1, 101)
                        pivots[row] = {i: v * inverse % 101 for i, v in column.items()}
                        break
                    for i, v in pivots[row].items():
                        residue = (column.get(i, 0) - multiplier * v) % 101
                        if residue:
                            column[i] = residue
                        else:
                            column.pop(i, None)
    return len(pivots)


assert column_rank() == 180
print("Verified 180 independent columns modulo 101.")
```

## Fourteen-product instruction list


```lean
import Mathlib.Tactic.Ring

namespace MatrixH3Fourteen

inductive Source where
  | input (i : Fin 12)
  | reg (i : Fin 5)

inductive Cmd where
  | add (i : Fin 5) (x y : Source)
  | sub (i : Fin 5) (x y : Source)
  | mul (i : Fin 5) (x y : Source)
  | emit (i : Fin 5)

open Source Cmd

def program : List Cmd := [
  add 0 (input 6) (input 7),
  mul 0 (reg 0) (input 10),
  add 1 (input 6) (input 8),
  mul 1 (reg 1) (input 11),
  add 2 (input 6) (input 1),
  mul 2 (reg 2) (input 0),
  sub 3 (input 9) (input 0),
  mul 3 (input 1) (reg 3),
  add 3 (reg 3) (reg 2),
  emit 3,
  add 3 (input 0) (input 10),
  add 4 (input 6) (input 7),
  add 4 (reg 4) (input 1),
  mul 3 (reg 3) (reg 4),
  sub 3 (reg 3) (reg 2),
  sub 3 (reg 3) (reg 0),
  emit 3,
  add 3 (input 0) (input 11),
  add 4 (input 6) (input 8),
  add 4 (reg 4) (input 1),
  mul 3 (reg 3) (reg 4),
  sub 3 (reg 3) (reg 2),
  sub 3 (reg 3) (reg 1),
  emit 3,
  add 2 (input 6) (input 3),
  mul 2 (reg 2) (input 2),
  sub 3 (input 9) (input 2),
  mul 3 (input 3) (reg 3),
  add 3 (reg 3) (reg 2),
  emit 3,
  add 3 (input 2) (input 10),
  add 4 (input 6) (input 7),
  add 4 (reg 4) (input 3),
  mul 3 (reg 3) (reg 4),
  sub 3 (reg 3) (reg 2),
  sub 3 (reg 3) (reg 0),
  emit 3,
  add 3 (input 2) (input 11),
  add 4 (input 6) (input 8),
  add 4 (reg 4) (input 3),
  mul 3 (reg 3) (reg 4),
  sub 3 (reg 3) (reg 2),
  sub 3 (reg 3) (reg 1),
  emit 3,
  add 2 (input 6) (input 5),
  mul 2 (reg 2) (input 4),
  sub 3 (input 9) (input 4),
  mul 3 (input 5) (reg 3),
  add 3 (reg 3) (reg 2),
  emit 3,
  add 3 (input 4) (input 10),
  add 4 (input 6) (input 7),
  add 4 (reg 4) (input 5),
  mul 3 (reg 3) (reg 4),
  sub 3 (reg 3) (reg 2),
  sub 3 (reg 3) (reg 0),
  emit 3,
  add 3 (input 4) (input 11),
  add 4 (input 6) (input 8),
  add 4 (reg 4) (input 5),
  mul 3 (reg 3) (reg 4),
  sub 3 (reg 3) (reg 2),
  sub 3 (reg 3) (reg 1),
  emit 3]

def readSrc {R : Type*} (z : Fin 12 → R) (v : Fin 5 → R) : Source → R
  | .reg i => v i
  | .input i => z i

def step {R : Type*} [CommRing R] (z : Fin 12 → R)
    (st : (Fin 5 → R) × List R) (cmd : Cmd) : (Fin 5 → R) × List R :=
  let get := readSrc z st.1
  let put := fun (i : Fin 5) (x : R) => (fun j => if j = i then x else st.1 j, st.2)
  match cmd with
  | .add i x y => put i (get x + get y)
  | .sub i x y => put i (get x - get y)
  | .mul i x y => put i (get x * get y)
  | .emit i => (st.1, st.1 i :: st.2)

def isMul : Cmd → Bool
  | .mul _ _ _ => true
  | _ => false

theorem fourteen_five_registers :
    (MatrixH3Fourteen.program.filter MatrixH3Fourteen.isMul).length = 14 ∧
    ∀ {R : Type} [CommRing R] (z : Fin 12 → R),
      (MatrixH3Fourteen.program.foldl (MatrixH3Fourteen.step z) (fun _ => 0, [])).2 =
        [z 4 * z 8 + z 5 * z 11,
         z 4 * z 7 + z 5 * z 10,
         z 4 * z 6 + z 5 * z 9,
         z 2 * z 8 + z 3 * z 11,
         z 2 * z 7 + z 3 * z 10,
         z 2 * z 6 + z 3 * z 9,
         z 0 * z 8 + z 1 * z 11,
         z 0 * z 7 + z 1 * z 10,
         z 0 * z 6 + z 1 * z 9] := by
  constructor
  · decide
  · intro R _ z
    dsimp [program, step, readSrc, List.foldl]
    simp only [List.cons.injEq, and_true]
    repeat' apply And.intro
    all_goals ring

end MatrixH3Fourteen
```

# Appendix. Earlier reduction of the excess-three census

Let $m,d,n\ge2$ be the dimensions of the ordinary product. A division-free scalar program has read-only inputs, write-only output copies, at most $r$ nonscalar binary products and at most $s$ temporary registers. Work over $D=\mathbb Z$ or $\mathbb Q$. Put $h=r-mn-d+1$. In the cumulative table at $H=3$, $2\le d\le4$, $0\le h\le3$, $k=h+d-1$, $r=mn+k$, $\min(m,n)\le k/(d-1)$, $\max(m,n)\le2dk$, and $0\le s\le r+3$. A local pass uses one event pattern over the reals and every $\mathbb Z_p$ or $\mathbb Q_p$, respectively. The coefficients can vary by place.

**Result.** Forty tuples have integer programs at their stated caps. All but seventeen of the other tuples fail already over the reals. The remaining tuples are $(2,2,3,10,2)$, its transpose, and $(3,2,3,13,s)$ for $2\le s\le16$. Consequently $40\le c_D(3)\le u_D(3)\le57$. Two real lower bounds and the program responsible for this reduction are proved below. The exact count and local-to-global equality for the seventeen tuples remain undecided here.

## Two bounds valid for all program patterns

Work over an infinite algebraically closed field of characteristic zero. A valid real program extends to this field, for example from the reals to the complex numbers. Write the quadratic outputs as combinations of $R\le r$ split quadratics $P_i=\ell_i m_i$ (products of homogeneous linear forms). This follows by tracking degrees zero, one and two, since the quadratic part of a product is the product of its linear parts plus a scalar multiple of each operand's quadratic part. Discard dependent products and products with unused output coefficient, as needed. These changes are only for a product lower bound.

**First bound.** One needs $r>d(m+n-1)$. Let $N=d(m+n)$ count the inputs. Stack the two factor rows of each product in a $2R$ by $N$ matrix $L$. For an $m$ by $n$ matrix $C$, the Hessian of the scalar output combination with weights $C$ has the form
\[
H_C=L^T D_C L,\qquad D_C=\operatorname{diag}_i
  \begin{pmatrix}0&w_i(C)\\ w_i(C)&0\end{pmatrix},
\]
with nonzero linear functions $w_i$. The true Hessian has rank $2d\,\mathrm{rank}(C)$, and the intersection of its kernels over all $C$ is zero (use the coordinate outputs). Hence $L$ has column rank $N$. For generic rank-one $C=xy^T$, every $w_i(C)$ is nonzero. The rank inequality for the composition through $2R$ coordinates gives $2d\ge2N-2R$.

Suppose equality holds. Set $K=\ker L^T$. Equality in the rank inequality says $K\subset D_C\,\mathrm{im}(L)$, equivalently $D_C^{-1}K\subset K^\perp$. For fixed $b,b'\in K$ this gives the rational function identity
\[
\sum_i \frac{b_{2i-1}b'_{2i}+b_{2i}b'_{2i-1}}{w_i(xy^T)}=0 .
\]
Group proportional denominators. The reciprocals of the remaining bilinear polynomials in $x,y$ are linearly independent over the constant field. To prove this, a bilinear polynomial of matrix rank at least two is irreducible. Clearing denominators and reducing modulo that irreducible isolates its coefficient. Every remaining denominator is a product of one linear form in $x$ and another in $y$. Reciprocals of distinct projective linear forms in $x$ are independent, by clearing denominators and reducing modulo each form, even over the rational function field in $y$. Applying the same argument to $y$ proves the assertion. Proportionality on rank-one matrices is ordinary proportionality of the linear functions $w_i$, since the rank-one matrices span the matrix space.

Thus each grouped coefficient vanishes, and $K\subset D_C\,\mathrm{im}(L)$ holds for every $C$ with all weights nonzero. The compression would have rank exactly $2N-2R=2d$ even for a generic $C$ of rank at least two. The actual Hessian has larger rank. This rules out equality.

**Second bound.** For $d=2$ and both outer dimensions at least two,
\[
 r\ \ge\ mn+\max(m,n)+1 .
\]
It suffices to prove the statement with $n$ in the maximum and then transpose. Suppose $r\le mn+n$. Write $W$ for the space spanned by the products and set $A=u a^T$, where $u$ is an $m$-vector of independent parameters and $a$ a two-vector of input variables. Work over the rational function field in $u$. This restriction loses at least $(m-1)n$ dimensions in the output subspace since $AB=u(a^T B)$. Its image $W'$ has dimension at most $2n$.

Choose a split basis of $W'$ from restricted gates, and express the $n$ row outputs in that basis. Let $b$ denote the $2n$ coordinates of $B$. The map sending $b$ to all the $B$-parts of the linear factors is injective, since otherwise some nonzero $B$ direction would be invisible in $a^T B$. Discard basis gates unused for these outputs temporarily. For a generic output combination with all its gate weights nonzero, the image of $b$ is totally isotropic for the nondegenerate hyperbolic form with one weighted plane per gate: the output has zero pure $B$ part. A totally isotropic space has dimension at most half the ambient dimension. Thus there are at least $2n$ used gates. All the basis gates are used, there are exactly $2n$ of them, and the image $U$ of $b$ equals its own orthogonal complement for every generic choice of weights.

Partition those planes by proportional output coefficient vectors $v_i\in K^n$, where $K$ is the parameter field. For two generic output combinations, the ratio of the corresponding form matrices preserves $U$, by the orthogonality just proved. It is diagonal by planes with distinct eigenvalues on different groups: distinct projective coefficient vectors can be separated by ratios of two generic linear functionals. Polynomial spectral projections split $U$ into subspaces for the individual groups. Pulling back gives a direct sum decomposition of the original $B$ space into blocks $E_J$. A group of $g$ gates has $\dim E_J=g$, since the isotropic dimensions are individually at most $g$ and sum to the total number of gates. Each factor's $B$ part is supported on its own block. For $B\in E_J$ the $B$-dependent part of $a^TB$ lies along the common output line $v_J$. Hence every such $B$ is of the form $p v_J^T$ for a two-vector $p$. This proves $g\le2$.

We claim that no original product can have two nonzero $B$ factors. Here the $B$ factors are the restrictions of its linear factors to the $B$ variables. Call a basis group mixed in this paragraph if at least one of its basis products has nonzero pure $B$ quadratic. Such a group must have size two, since the weighted pure parts cancel within its block. Both pure parts are nonzero and proportional. Their common split quadric has two independent factors: otherwise the factor map on this two-dimensional block would have rank at most one. The unique combination of its two basis products that kills the pure $B$ part, up to scaling, has mixed $a,B$ matrix of rank two. Indeed it must produce the component of $a^TB$ on $E_J$, and $p$ ranges over the full two-space. Its Hessian on $a,E_J$ therefore has rank four, regardless of its pure $a$ part. It follows that the four factors of the two basis products are independent and every combination using both products has Hessian rank four. Only the two basis lines are split in this pencil.

In each group the map from its basis span to its $B$-dependent terms is injective. In a mixed group this follows from the preceding calculation. In any other group there is one nonzero $B$ factor per gate, since $g$ gates have to detect $g$ independent $B$ directions and each has at most one such factor. Those $B$ factors are independent and the opposite pure $a$ factors are nonzero.

Now examine any original gate after the row restriction. Its pure $B$ part is a combination of the independent rank-two pure quadrics on the disjoint mixed blocks. If nonzero it can involve only one block, since a split quadric has Hessian rank at most two. Both $B$ factors are supported on this block. By the preceding injectivity no other group's basis gate occurs in its expansion. By the pencil calculation it is therefore proportional to one of the two basis products there. This proportionality holds already before restriction: unique factorization pairs the linear factors after restriction, and their fixed nonzero $B$ parts make the proportionality scalars constant in $u$. Equality of the remaining linear forms on $A=u a^T$ gives equality on the full matrix space. If instead the original gate has zero pure $B$ part, its mixed matrix has rank at most one after restriction. It cannot use the pure-$B$-free combination of a mixed block, whose mixed matrix on that block has rank two. Its $B$ factor therefore vanishes on that block if present. Here a nonzero pure $A$ linear factor remains nonzero on a generic $u a^T$.

It follows that on each mixed block only its two original basis products can contribute $B$-dependent terms, since the original product list was chosen independent. Their nonzero proportional pure $B$ terms must cancel. At most one independent $B$-dependent quadratic is then available there. But with unrestricted $A$ and $B=p v_J^T$ in this block the outputs contain $m$ independent dot products, one for each row of $A$. This contradicts $m\ge2$. If there is no mixed basis group then the pure $B$ projection of the entire span is zero from the outset. In either case every original product has a pure $A$ factor.

Discard the pure $A$ terms, keeping only the bilinear parts of the original identities. After generic row restriction the selected $2n$ basis products have mixed parts $\alpha_i(a)b_i(B)$, with $b_i$ a constant basis of the $B$ dual space. The mixed part of every other restricted gate is in their span. Let $B_i$ be the constant dual matrices to $b_i$. Evaluation of $a^T B$ on $B_i$ shows that $B_i=p_i v_i^T$ is a rank-one matrix, and $\alpha_i$ is proportional to $a^T p_i$ with fixed projective direction $p_i$. A gate $\alpha(a)b(B)$ in this span can use only $b_i$ with the same direction $p_i$, by comparing coefficients in the $b_i$ basis. This conclusion about its $B$ factor holds before row restriction since $b$ is constant and a nonzero linear $A$ factor survives generically.

Group the $B_i$ according to $p_i$. A class with $q$ members consists of matrices $p v_i^T$ with $q$ independent right vectors. On their span the unrestricted map is $(Ap)v^T$, with $Ap$ an arbitrary $m$-vector and $v$ an arbitrary vector in a $q$-space. Its outputs span $mq$ independent bilinear forms. Only gates in that class can contribute, so at least $mq$ gates are required there. Summing over classes gives $2mn$ gates, whereas $mn+n<2mn$. This proves the strict improvement at the matrix-vector restriction threshold.

## Applying the bounds and constructing the integer program

For $h=3$ we have $r=mn+d+2$. If $d\ge3$, restrict the outer dimensions to two. The output subspace loses $mn-4$ dimensions, so the restricted split span has dimension at most $d+6$. The first bound requires strictly more than $3d$ for this smaller product. Since $d+6\le3d$, every such tuple fails the real test. For $d=2$ the cap is $mn+4$ and the second bound forces $m,n\le3$.

At $(m,d,n)=(3,2,2)$ use Rosowski's division-free construction with a register order that keeps only one shared correction. Write $(a,b)$ for the current row of $A$ and $(e,f),(g,h)$ for the rows of $B$. Keep $Q=h(e+f)$ in register 0 throughout. Using registers 1 and 2 form $M=(a+h)(b+e+f)$ in register 1. In register 2 form $P=a(e+b)$, using the read-only entry $a$ as an operand. Emit $M-P-Q=af+bh$ from register 1. Reuse that register for $b(g-a)+P=ae+bg$, emit, and repeat for the other rows. This costs one initial product and three per row. Transposition gives an identical cap for $2$ by $2$ times $2$ by $3$. The preceding bounds give a matching product lower bound of ten. [Rosowski, *Fast Commutative Matrix Algorithm*, Theorem 2](https://arxiv.org/pdf/1904.07683#page=5)

The preceding census at $H=2$ contributes eight tuples. On the new layer the $2$ by $2$ square has $r=8$ and a classical two-register integer program at widths 2 through 11. In the two rectangular orientations $r=10$ and widths 3 through 13 contribute eleven apiece. Widths zero and one cannot compute a length-two dot product over the reals (proof in the appendix). The only unresolved rectangular width is two. The $3$ by $2$ times $2$ by $3$ case has $r=13$ and widths 2 through 16. Thus the cumulative total has forty certified entries, with two transpose-related and fifteen further decisions outstanding. The bounds apply to each of the two coefficient domains individually. No strict gap is certified.

The new lower bounds are written mathematical proofs. Lean checks the ten paid instructions, the three-register type and the six output identities over every commutative ring in the instruction list below. The appendix gives the preceding census result used in the cumulative count.

```lean
import Mathlib.Tactic.Ring

namespace MatrixH3Witness

inductive Source where
  | input (i : Fin 10)
  | reg (i : Fin 3)

inductive Cmd where
  | add (i : Fin 3) (x y : Source)
  | sub (i : Fin 3) (x y : Source)
  | mul (i : Fin 3) (x y : Source)
  | emit (i : Fin 3)

open Source Cmd

def program : List Cmd := [
  add 0 (input 6) (input 7),
  mul 0 (reg 0) (input 9),
  add 1 (input 0) (input 9),
  add 2 (input 6) (input 7),
  add 2 (reg 2) (input 1),
  mul 1 (reg 1) (reg 2),
  add 2 (input 6) (input 1),
  mul 2 (reg 2) (input 0),
  sub 1 (reg 1) (reg 2),
  sub 1 (reg 1) (reg 0),
  emit 1,
  sub 1 (input 8) (input 0),
  mul 1 (reg 1) (input 1),
  add 1 (reg 1) (reg 2),
  emit 1,
  add 1 (input 2) (input 9),
  add 2 (input 6) (input 7),
  add 2 (reg 2) (input 3),
  mul 1 (reg 1) (reg 2),
  add 2 (input 6) (input 3),
  mul 2 (reg 2) (input 2),
  sub 1 (reg 1) (reg 2),
  sub 1 (reg 1) (reg 0),
  emit 1,
  sub 1 (input 8) (input 2),
  mul 1 (reg 1) (input 3),
  add 1 (reg 1) (reg 2),
  emit 1,
  add 1 (input 4) (input 9),
  add 2 (input 6) (input 7),
  add 2 (reg 2) (input 5),
  mul 1 (reg 1) (reg 2),
  add 2 (input 6) (input 5),
  mul 2 (reg 2) (input 4),
  sub 1 (reg 1) (reg 2),
  sub 1 (reg 1) (reg 0),
  emit 1,
  sub 1 (input 8) (input 4),
  mul 1 (reg 1) (input 5),
  add 1 (reg 1) (reg 2),
  emit 1]

def readSrc {R : Type*} (z : Fin 10 → R) (v : Fin 3 → R) : Source → R
  | .reg i => v i
  | .input i => z i

def step {R : Type*} [CommRing R] (z : Fin 10 → R)
    (st : (Fin 3 → R) × List R) (cmd : Cmd) : (Fin 3 → R) × List R :=
  let get := readSrc z st.1
  let put := fun (i : Fin 3) (x : R) => (fun j => if j = i then x else st.1 j, st.2)
  match cmd with
  | .add i x y => put i (get x + get y)
  | .sub i x y => put i (get x - get y)
  | .mul i x y => put i (get x * get y)
  | .emit i => (st.1, st.1 i :: st.2)

def isMul : Cmd → Bool
  | .mul _ _ _ => true
  | _ => false

theorem ten_three_registers :
    (program.filter isMul).length = 10 ∧
    ∀ {R : Type} [CommRing R] (z : Fin 10 → R),
      (program.foldl (step z) (fun _ => 0, [])).2 =
        [z 4 * z 6 + z 5 * z 8, z 4 * z 7 + z 5 * z 9,
         z 2 * z 6 + z 3 * z 8, z 2 * z 7 + z 3 * z 9,
         z 0 * z 6 + z 1 * z 8, z 0 * z 7 + z 1 * z 9] := by
  constructor
  · decide
  · intro R _ z
    dsimp [program, step, readSrc, List.foldl]
    simp only [List.cons.injEq, and_true]
    repeat' apply And.intro
    all_goals ring

end MatrixH3Witness
```

# Appendix. The census through excess two

Inputs are read-only matrix entries. An instruction writes one scalar register, and an output copies a register to a write-only location. Additions and constant scalings are free. Count nonscalar binary products and temporary scalar registers. All programs are exact division-free straight-line programs for ordinary matrix multiplication. Write $(m,d,n,r,s)$ for the two input shapes $m\times d,d\times n$ and the two caps.

**Theorems.** For $2\times2$ square multiplication over the reals, rationals or integers, the two minimal feasible budget pairs $(r,s)$ are $(7,3)$ and $(8,2)$. Also, over characteristic-zero fields, every program with $m,d,n\ge2$ and $\max(m,n)\ge3$ needs at least $mn+4$ products. These are statements about all programs. They give $u_D(2)=c_D(2)=8$ for $D=\mathbb Z,\mathbb Q$ in the cumulative excess table specified below. They leave the unrestricted local-to-global question open.

The lower bounds use Winograd's seven-product lower bound and Theorem 1.6 of Spiizer's November 2026 preprint. The latter classifies all division-free seven-product square circuits over an algebraically closed field of characteristic zero, including circuits that mix entries of the two inputs. In particular both inputs of every paid gate in an optimal square circuit are affine. Field extension preserves polynomial identities. A real solution of the coefficient equations therefore suffices for applying these lower bounds to the local tests. [Winograd, *On multiplication of 2 × 2 matrices*](https://doi.org/10.1016/0024-3795(71)90009-7) · [Spiizer, Theorems 1.6 and G.4](https://arxiv.org/html/2611.23622v1)

## The register bound

Write $P_i$ for the product of the homogeneous linear parts of the factors at gate $i$. The seven quadratics are independent. Otherwise a basis of at most six of them could be evaluated and every output obtained by linear recombination. Let $c_i$ be the column of the four coefficients with which $P_i$ contributes to the outputs. These columns are unique. The changes of coordinates and permutations in the classification preserve all linear dependences among columns, up to nonzero individual rescaling and relabeling.

Call a gate one that *requires both registers for its inputs* if its two linear factors are independent and neither is proportional to a raw input entry. Both actual affine operands must then occupy different temporary registers. Immediately before the product neither register carries an earlier quadratic. Any previously emitted output has its coefficient vector supported on earlier gates. Every output emitted thereafter is a linear combination, in degree two, of the quadratics of the current and later gates. This follows by induction using the affine-input theorem at paid gates. Only the last copy to each output matters. Independence of the seven quadratics now puts the earlier columns and the later columns into complementary coordinate spaces indexed by the two sets of outputs.

A minimally dependent set of columns cannot cross such a cut. Its dependence, split between the two spaces, would give a dependence on a proper subset. Consequently if the minimal dependences connect all seven columns, only the first gate can require both registers for its inputs. The following checks cover the four normal forms. In the lists of columns $e_1,\ldots,e_4$ denote the standard output coordinates in row order.

* **Strassen.** Use the usual order with output rows $P_1+P_4-P_5+P_7$, $P_3+P_5$, $P_2+P_4$, $P_1-P_2+P_3+P_6$. The triples $\{1,2,4\},\{1,3,5\},\{1,6,7\}$ are minimally dependent and connect all columns. Both operands of $P_1$ have coefficient matrix of rank two and therefore cannot become raw entries. At least one more gate requires both registers. For the other six products the four labels of the left row line, left inner line, right inner line and right column line are
\[
(1,2,0,0),\ (0,0,2,1),\ (1,1,2,0),\ (0,2,1,1),\ (2,0,0,2),\ (2,1,1,2).
\]
Here labels 0 and 1 mean the two original axes, while 2 is the difference line for the first and third slots and the sum line for the second and fourth. These follow from the factor pairs $(a_{21}+a_{22},b_{11})$, $(a_{11},b_{12}-b_{22})$, $(a_{22},b_{21}-b_{11})$, $(a_{11}+a_{12},b_{22})$, $(a_{21}-a_{11},b_{11}+b_{12})$, $(a_{12}-a_{22},b_{21}+b_{22})$. After arbitrary invertible changes, at least one of the three distinct lines is off-axis in each slot. Allow arbitrary independent choices of an excluded label in each slot. A raw factor requires that both labels on at least one side avoid exclusion. Among the 81 choices, 18 cover three pairs, 33 cover four and 30 cover five. None covers six. The Lean proof checks the bound. [Strassen, *Gaussian Elimination is not Optimal*](https://doi.org/10.1007/BF02165411)
* **The mixed form $\mathcal M$.** In the order of Theorem 1.6 the output columns, obtained by expanding the seven products, are $e_4,-e_3-e_4,-e_1-e_3,e_1,e_2,e_1+e_2+e_3+e_4,e_3$. Minimal dependences on $\{1,2,7\}$, $\{3,4,7\}$ and $\{1,4,5,6,7\}$ connect them. Both factors of gate 7 are mixed. If gates 1 through 4 all had raw operands, their unique pure factors would have to be raw. The first two force the left row axes to be the lines of $e_2$ and $e_1-e_2$ in the two-dimensional row space of the normal form. The next two force the right column axes to be the lines of $e_2-e_1$ and $e_1$. Gate 5 is $a_{11}b_{12}$, whose left row line $e_1$ and right column line $e_2$ are both excluded. Thus at least two gates require both registers. These statements are unchanged upon transposing and exchanging the two inputs.
* **The family $R_t$, $t\ne0$.** From Theorem G.4 the columns are $e_2,-e_1,t^{-1}e_4,-e_3,e_1-e_2+te_3-e_4,e_1-e_2,e_3-t^{-1}e_4$. The triples $\{1,2,6\},\{3,4,7\},\{5,6,7\}$ connect them by minimal dependences. Both factors of gates 6 and 7 are mixed, with independent linear parts.
* **Waksman type.** Both factors of every gate are mixed and independent. Hence two registers lose all quadratic information before gate 2. No output can have been emitted by then, because each dot-product output has Hessian of rank four while a single split quadratic has Hessian of rank at most two. This would make gate 1 unnecessary, contrary to the seven-product lower bound.

This proves the impossibility of seven products at width two. For completeness, one register cannot produce even one length-two dot product, at any cap. Track the full polynomial in the only register. At degree two its quadratic part is always a scalar multiple of a product of linear forms. A nonconstant multiplication giving degree two must multiply degree-one polynomials. An affine operation on the register and raw inputs either scales the existing quadratic part or erases it, and cannot lower a higher degree to two. Multiplication by a scalar has the same property. Thus the rank-four Hessian is impossible. Two registers suffice at eight products by computing the four dot products serially.

For seven products at width three use the following explicit integer schedule, with $a,b,c,d$ and $e,f,g,h$ the entries in row order. Compute $P_5=(a+b)h$, $P_3=a(f-h)$, emit $P_5+P_3$ and retain $P_3$. Form $P_1=(a+d)(e-f+h)$ in the free registers, then retain $T=P_1+P_3$. Form $P_7=(b-d)g$ and $P_6=(c-a)e$ in the free registers. Replace these by $X=T+P_7$ and $Y=T+P_6$, freeing the register holding $T$. Form $P_4=d(f-e+g-h)$ there. Emit $X+P_4$ and $Y+P_4$, keeping $Y$. Finally form $P_2=(c+d)(e-f)$ and emit $Y-P_2$. The output order is $12,11,21,22$. The included three-register instruction list checks this identity over every commutative ring.

## At most eight split quadratics in an optimal square span

Work over an algebraically closed characteristic-zero field. A split quadric is a nonzero product of two linear forms, counted up to nonzero scalar. If a seven-dimensional subspace is generated by seven split quadrics and contains the four square outputs, it contains at most eight projectively distinct split quadrics. Indeed, its basis gives an optimal seven-product square algorithm, so the four normal forms apply.

In Strassen's case all basis products split with one factor in the four left variables, the other in the four right variables. In $\mathcal M$ and $R_t$ use the two groups $(a_{11},a_{21},b_{21},b_{22})$ and $(a_{12},a_{22},b_{11},b_{12})$. The products are again bilinear in these two groups. Any split quadric in this span has one factor in each group, since both pure parts vanish and polynomial rings are domains. For the seven coefficient outer products $l_i r_i^T$, consider a rank-one combination $\sum z_i l_i r_i^T$. Its $2$ by $2$ minors give
\[
\sum_{i<j} z_i z_j (l_i\wedge l_j)\otimes(r_i\wedge r_j)=0.
\]
In each of these three normal forms the 21 columns in this equation are independent. The exact calculation below gives selected square minors equal to $1,1,t^7$, respectively. Consequently at most one $z_i$ is nonzero, and the only split quadrics are the seven basis points.

In the Waksman normal form the independent linear coordinates split into two four-vectors $n_1,n_2$, as in Theorem G.3. All products correspond to symmetric matrices $ww^T$ in $n_1^T(ww^T)n_2$, with $w=(x,y)$ and $x,y$ two-vectors. Every split quadric in the span is represented projectively by a symmetric rank-one matrix of this form. In these coordinates the outputs span the four-dimensional subspace of symmetric matrices with zero diagonal two-by-two blocks and arbitrary off-diagonal block. This follows by expanding $x^TAB y$ in the coordinates $n_1=(Ae_1,B^T e_2)$ and $n_2=(Ae_2,B^T e_1)$ after the inner change of basis. Thus the image $V$ of the seven-space under projection to its two diagonal blocks has dimension three, and its projection onto the off-diagonal block spans all four dimensions. A candidate $w$ must have $(xx^T,yy^T)\in V$.

If the first diagonal projection has dimension three, $V$ is the graph of a linear map $L$ from symmetric two-by-two matrices to symmetric two-by-two matrices. Any nonzero $w$ has $x\ne0$. The projective direction of $x$ solves the binary quartic $\det L(xx^T)=0$. This quartic is nonzero as a polynomial. Indeed, if $L$ has rank two then its projective image is a line, which meets the nonsingular conic of rank-one matrices in at most two points. The image of the conic away from the kernel is irreducible and spans that line, so cannot be contained in these points. If $L$ has rank three and the quartic vanishes identically, $L$ preserves the rank-one conic. Its automorphism on that conic is induced by some $T\in GL_2$ because the conic is a projective line under the quadratic Veronese map. Projective linear maps agreeing on the conic agree everywhere (four points of the conic give a projective frame). It follows that $L(xx^T)=c(Tx)(Tx)^T$ for a fixed $c\ne0$. The possible off-diagonal blocks $xy^T$ would all lie in the three-dimensional space of symmetric matrices times $T^T$, contradicting the four output dimensions. The Waksman case has both diagonal projections of dimension at least two, so this covers the alternatives. A nonzero quartic gives at most four directions of $x$. Once a representative is chosen, $yy^T=L(xx^T)$ determines at most two vectors $y$. The same proof applies if only the second projection has dimension three.

If both projections have dimension two, each of their projective lines meets the rank-one conic in at most two directions. There must be two on each side, since off-diagonal blocks span dimension four. Write them as $x_1,x_2$ and $y_1,y_2$. Inside the direct sum of the two planes $V$ is a hyperplane, with coefficients $a_1,a_2,b_1,b_2$ in the bases of their outer squares. Each pairing $(i,j)$ must occur with both components nonzero, since the four matrices $x_i y_j^T$ are a basis and the split generators span all off-diagonal blocks. Therefore $a_i\alpha^2+b_j\beta^2=0$ is soluble with $\alpha\beta\ne0$ for each pairing. If one coefficient vanished, all four would vanish, contradicting the hyperplane condition. There are no pure points and at most two projective ratios per pairing. This finishes the bound of eight.

## Restricting larger ordinary matrices

For any original program all output quadratics belong to the space $W$ spanned by at most $r$ products of linear forms. This holds even with higher-degree intermediates, by taking the degree-two part of each gate using $(uv)_2=u_0v_2+v_0u_2+u_1v_1$. The output space $Y$ has dimension $mn$. Choose a split basis for $W$ from the gates themselves. Restrict to square two-by-two multiplication by choosing invertible changes of basis on the row, inner and column spaces and using only the first two directions in each. Use inverse inner changes on the two inputs so the restricted outputs are injective linear embeddings, on both sides, of the ordinary square product. Thus the restricted output space has dimension four and the restriction kernel on $W$ has dimension at least $mn-4$.

The changes can be chosen so that all split basis points remain nonzero and pairwise projectively distinct. To see this, take the finitely many distinct projective linear factors of the basis. Two independent factors have a nonzero two-coordinate minor. The corresponding two raw entries use at most two row labels of the first input, two column labels of the second input, and at most two inner labels in total. Coordinate selection can retain those entries simultaneously, so independence on restriction is a nonempty open condition on the three invertible changes. Nonvanishing of one factor is shown in the same way. The product of general linear groups is irreducible, so all these open conditions hold simultaneously. Unique factorization now gives the assertion for products.

If $r\le mn+3$, the restricted $W$ has dimension at most seven. It has dimension at least seven since a smaller split basis spanning the ordinary square outputs would contradict Winograd. It follows that $\dim W=mn+3$ and the restricted square span contains $mn+3$ projectively distinct split quadrics. If either outer dimension is at least three, then $mn+3\ge9$. This contradicts the bound of eight and proves the rectangular theorem.

## The cumulative count at excess two

Here $h=r-mn-d+1$. The table at $H=2$ uses $m,n\ge2$, $2\le d\le3$, $0\le h\le2$, $k=h+d-1$, $\min(m,n)\le k/(d-1)$, $\max(m,n)\le 2dk$, and $0\le s\le r+3$. Count tuples once, and require that the same event pattern has real and finite-place solutions for a local pass. For $d=2$ we have $r\le mn+3$, so the rectangular theorem leaves only $m=n=2$. The square theorem leaves exactly $r=7$ and $3\le s\le10$.

For $d=3$ the cap is $r\le mn+4$. Restrict outer row and column dimensions to two while retaining all three inner coordinates. The output kernel on $W$ has dimension at least $mn-4$, so the smaller product would admit a split span of dimension at most eight. The following argument excludes that possibility, including over the reals.

Denote a combination of the four outputs by $Y_C$, with two-by-two coefficient matrix $C$. Its Hessian has rank $6\,\mathrm{rank}(C)$, from three copies of the symmetric off-diagonal block with blocks $C,C^T$. Choose split basis elements $E_1,\ldots,E_j$ modulo the output space, $j\le4$, and extend to a basis using four further split quadrics $P_i$. Write $Y_{C_i}=P_i+\sum_t a_{it}E_t$. The $C_i$ form a basis and all have rank one, since each right side has Hessian rank at most ten. For each $C_i=u_iv_i^T$, some $C_l$ has both a different left line and a different right line. Otherwise all basis matrices would lie in the dimension-three space of matrices with left line $u_i$ or right line $v_i$, or their sums.

Every linear combination of this pair with both coefficients nonzero has matrix rank two and therefore needs six split quadrics. Thus $j=4$, and every linear combination with both coefficients nonzero must use all four $E_t$. For each $t$ exactly one of $a_{it},a_{lt}$ is nonzero, since two nonzero entries could cancel. Each individual $Y_{C_i}$ has Hessian rank six and therefore uses at least two $E_t$. It uses exactly two, by the pairwise disjointness. Equality of ranks forces the Hessian images of all three summands to lie in the six-dimensional image of $H(Y_{C_i})$. Every summand has a nonzero projection on both the left-input and right-input variables. In coordinates adapted to $u_i,v_i$, subtracting a pure-side summand from the nondegenerate dot product on these six variables leaves an invertible Hessian, because the off-diagonal block is invertible and the opposite diagonal block is zero. The other two summands would have rank at most four. Since the two projections consist of three slots in the respective lines of $u_i$ and $v_i$, a shared $E_t$ fixes both lines and makes its two basis matrices proportional. This is impossible. Four basis matrices would need eight distinct $E_t$, exceeding four.

Every surviving tuple has the displayed integer program. All other tuples fail already over the reals. Thus the exact count is eight over both coefficient domains, for both local and global tests. The classification-based lower bounds and the geometric argument have written proofs. Lean checks the finite factor bound and the upper-bound instruction list. The determinant check below is independent exact integer arithmetic.

## Exact determinant certificates

Use the factor vectors in the following code, in the stated grouped coordinate orders. The wedge coordinates and the 21 columns use lexicographic orders of unordered pairs. Rows start at zero. Each entry of the parameter matrix has degree at most four, so a selected determinant has degree at most 84. Agreement at the 85 distinct integers from 0 through 84 proves the polynomial identity in characteristic zero.

```python
from itertools import combinations

pairs4 = list(combinations(range(4), 2))
pairs7 = list(combinations(range(7), 2))

S = [
    ((1,0,0,1),(1,0,0,1)), ((0,0,1,1),(1,0,0,0)),
    ((1,0,0,0),(0,1,0,-1)), ((0,0,0,1),(-1,0,1,0)),
    ((1,1,0,0),(0,0,0,1)), ((-1,0,1,0),(1,1,0,0)),
    ((0,1,0,-1),(0,0,1,1))]
M = [
    ((0,1,0,0),(1,-1,0,1)), ((0,1,0,1),(1,-1,0,0)),
    ((0,0,-1,1),(1,0,1,0)), ((1,0,-1,1),(0,0,1,0)),
    ((1,0,0,0),(0,0,0,1)), ((0,0,0,1),(1,0,0,0)),
    ((0,1,-1,1),(1,-1,1,0))]

def R(t):
    return [
        ((1,0,0,0),(1,0,1,1)), ((1,0,-1,-1),(1,0,0,0)),
        ((0,1,0,0),(0,1,1,t)), ((0,1,-1,-t),(0,1,0,0)),
        ((0,0,0,1),(0,0,1,0)), ((1,0,0,-1),(1,0,1,0)),
        ((0,1,0,-t),(0,1,1,0))]

def wedge(x, y):
    return [x[i]*y[j]-x[j]*y[i] for i,j in pairs4]

def minor(factors, rows):
    columns = []
    for i,j in pairs7:
        left = wedge(factors[i][0], factors[j][0])
        right = wedge(factors[i][1], factors[j][1])
        columns.append([a*b for a in left for b in right])
    return [[col[r] for col in columns] for r in rows]

def determinant(matrix):
    a = [row[:] for row in matrix]
    sign = previous = 1
    n = len(a)
    for k in range(n-1):
        pivot = next((i for i in range(k,n) if a[i][k]), None)
        if pivot is None:
            return 0
        if pivot != k:
            a[k], a[pivot] = a[pivot], a[k]
            sign = -sign
        for i in range(k+1,n):
            for j in range(k+1,n):
                value = a[i][j]*a[k][k] - a[i][k]*a[k][j]
                q, rem = divmod(value, previous)
                assert rem == 0
                a[i][j] = q
        previous = a[k][k]
    return sign*a[-1][-1]

rowS = [1,2,3,4,5,6,8,10,12,13,14,15,16,19,20,21,25,30,31,32,34]
rowM = [1,2,5,7,8,9,10,11,13,14,16,18,19,20,21,22,24,25,26,28,31]
rowR = [0,1,2,3,4,5,7,8,9,10,13,14,16,17,21,22,27,28,29,31,33]
assert determinant(minor(S,rowS)) == 1
assert determinant(minor(M,rowM)) == 1
for t in range(85):
    assert determinant(minor(R(t),rowR)) == t**7
print("Verified both unit minors and all 85 values determining the parameter polynomial.")
```

## Lean proofs of the finite count and the three-register program


```lean
import Mathlib.Data.Fintype.Basic
import Mathlib.Data.Fintype.Pi
import Mathlib.Data.Fin.Basic

namespace MatrixTwoRegisters

abbrev Label := Fin 3
abbrev Signature := Label × Label × Label × Label

def factors : List Signature :=
  [(1,2,0,0), (0,0,2,1), (1,1,2,0),
   (0,2,1,1), (2,0,0,2), (2,1,1,2)]

def mayUseRaw (r s t u : Label) (x : Signature) : Bool :=
  (x.1 != r && x.2.1 != s) || (x.2.2.1 != t && x.2.2.2 != u)

theorem at_most_five_raw :
    ∀ r s t u : Label, (factors.filter (mayUseRaw r s t u)).length ≤ 5 := by
  decide

end MatrixTwoRegisters
```


```lean
import Mathlib.Tactic.Ring

namespace MatrixCensusOnset

inductive Source where
  | input (i : Fin 8)
  | reg (i : Fin 3)

inductive Cmd where
  | add (i : Fin 3) (x y : Source)
  | sub (i : Fin 3) (x y : Source)
  | mul (i : Fin 3) (x y : Source)
  | emit (i : Fin 3)

open Source Cmd

def program : List Cmd := [
  add 0 (input 0) (input 1), mul 0 (reg 0) (input 7),
  sub 1 (input 5) (input 7), mul 1 (input 0) (reg 1),
  add 0 (reg 0) (reg 1), emit 0,
  add 0 (input 0) (input 3), sub 2 (input 4) (input 5),
  add 2 (reg 2) (input 7), mul 0 (reg 0) (reg 2), add 0 (reg 0) (reg 1),
  sub 1 (input 1) (input 3), mul 1 (reg 1) (input 6),
  sub 2 (input 2) (input 0), mul 2 (reg 2) (input 4),
  add 1 (reg 1) (reg 0), add 2 (reg 2) (reg 0),
  sub 0 (input 5) (input 4), add 0 (reg 0) (input 6),
  sub 0 (reg 0) (input 7), mul 0 (input 3) (reg 0),
  add 1 (reg 1) (reg 0), emit 1, add 0 (reg 0) (reg 2), emit 0,
  add 0 (input 2) (input 3), sub 1 (input 4) (input 5),
  mul 0 (reg 0) (reg 1), sub 2 (reg 2) (reg 0), emit 2]

def readSrc {R : Type*} (z : Fin 8 → R) (v : Fin 3 → R) : Source → R
  | .reg i => v i
  | .input i => z i

def step {R : Type*} [CommRing R] (z : Fin 8 → R)
    (st : (Fin 3 → R) × List R) (cmd : Cmd) : (Fin 3 → R) × List R :=
  let get := readSrc z st.1
  let put := fun (i : Fin 3) (x : R) => (fun j => if j = i then x else st.1 j, st.2)
  match cmd with
  | .add i x y => put i (get x + get y)
  | .sub i x y => put i (get x - get y)
  | .mul i x y => put i (get x * get y)
  | .emit i => (st.1, st.1 i :: st.2)

def isMul : Cmd → Bool
  | .mul _ _ _ => true
  | _ => false

theorem seven_three_registers :
    (program.filter isMul).length = 7 ∧
    ∀ {R : Type} [CommRing R] (z : Fin 8 → R),
      (program.foldl (step z) (fun _ => 0, [])).2 =
        [z 2 * z 5 + z 3 * z 7, z 2 * z 4 + z 3 * z 6,
         z 0 * z 4 + z 1 * z 6, z 0 * z 5 + z 1 * z 7] := by
  constructor
  · decide
  · intro R _ z
    dsimp [program, step, readSrc, List.foldl]
    simp only [List.cons.injEq, and_true, and_self]
    repeat' apply And.intro
    all_goals ring

end MatrixCensusOnset
```

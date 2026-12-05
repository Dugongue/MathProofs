# Uniform enumeration at bounded excess in ordinary matrix multiplication

Fix $D=\mathbb Z$ or $\mathbb Q$. A tuple $(m,d,n,r,s)$ consists of positive matrix dimensions and nonnegative caps on nonscalar multiplications and temporary registers. Programs are division-free straight-line programs with read-only inputs, write-only output copies, free additions and constant scalings, and unrestricted length. Correctness holds on every input. The height of a primitive integral multiplication trace is the largest absolute entry in its effective affine rows before paid products, including the constant column. Count zero rows as allowed. Write
$$h=r-mn-d+1,\qquad k=r-mn.$$

**Uniform finite table.** For every integer $H\ge0$, an explicit algorithm lists a set of at most
$$N(H)=32H^3(H+1)(16H^2+2H+4)$$
candidate tuples that suffices for all cases with $h\le H$ after direct tests. There is a single computable increasing-in-stage enumeration of the feasible entries. From the *exact number* $c_D(H)$ of feasible entries one can compute a sufficient primitive height for every feasible tuple in this range. In particular $\lceil\log_2(N(H)+1)\rceil$ bits of advice suffice. A total computable function $H\mapsto c_D(H)$ exists exactly when the full decision problem is decidable, equivalently when a total computable height bound exists. Here the count is defined without any oracle. Its computability is unresolved by the argument.

**Restriction on halting encodings.** Use an optimal universal machine for plain binary programs, returning one finite binary string when it halts. Suppose a total computable many-one reduction sends its halting problem to ordinary multiplication feasibility over the fixed $D$. For every sufficiently large $L$, some halting program of length at most $L$ must map to a feasible tuple having all dimensions at least two and
$$h\ \ge\ 2^{\,L/6-O(\log(L+2))}.$$
This remains true among yes-images for which every primitive integer trace exceeds any preselected total computable proposed height bound $b$ evaluated on that tuple. The hidden constant may depend on the reduction, the machine and $b$. Exponential *numerical* excess can still have linear binary length.

## Matrix structure and table size

If a dimension is one, feasibility is decidable with unit-height witnesses whenever feasible. For $d=1$ the independent $mn$ output monomials need at least $mn$ products, and one register suffices. For an outer dimension of one, Winograd's matrix-vector bound gives $mdn$ products and dot-product accumulation achieves it in two registers when $d\ge2$. A single register cannot form a length-two dot product: whenever its value has degree exactly two, its quadratic part is a scalar multiple of one product of linear forms. A free addition of a raw affine value preserves this property, a self-addition scales or cancels, and a nonzero degree-two multiplication has factor degrees $1,1$ or $0,2$ up to order. Thus the Hessian has rank at most two, against rank four for the dot product. Specialization supplies the same obstruction for longer inner dimensions. [Winograd, *The Algebraic Complexity of Functions*, Corollary 2](https://www.mathunion.org/fileadmin/ICM/Proceedings/ICM1970.3/ICM1970.3.ocr.pdf#page=292)

For the other shapes we use three inequalities. Put $p=\min(m,n)$ and $q=\max(m,n)$. Feasibility implies
$$p(d-1)\le k,\qquad q\le2dk,\qquad s\text{ can be replaced by }\min(s,r+3).$$
Here is a derivation. Work over $\mathbb Q$ for the lower bounds, extending polynomial identities from the integer grid when needed. Taking the quadratic part at each paid product $uv$ introduces only the new product $u_1v_1$ of the linear parts, in addition to scalar multiples of the old quadratic parts. Thus the $mn$-dimensional space of output combinations $Y_C=\sum C_{ab}(AB)_{ab}$ lies in the span of at most $r$ products of linear forms. It has dimension $mn$ by the private monomials $A_{a1}B_{1b}$. Select $j\le k$ gate products $E_t$ whose cosets form a basis modulo the output space. Complete these to a basis of the gate space by $mn$ gate products $P_i$. Subtracting combinations of the $E_t$ from the $P_i$ gives an output basis $Y_{C_i}$.

The mixed coefficient matrix of $Y_C$ has $d$ diagonal copies of $C$, so its Hessian has rank $2d\,\mathrm{rank}(C)$. Some $p$ by $p$ minor of $\sum_i \lambda_i C_i$ is a nonzero polynomial of degree $p$ because the $C_i$ span all matrices. Retain only the variables of a monomial with nonzero coefficient. A rational assignment to these at most $p$ variables then gives a matrix of rank $p$. Its output uses at most $p+j$ gate quadratics, each of Hessian rank at most two, proving $p(d-1)\le j$.

To bound $m$, collect the columns of the $m\times d$ coefficient matrices of the $A$ parts of both linear factors of each $E_t$. If $m>2dj$, some nonzero $u$ is orthogonal to all columns. On substituting $A=ux^\mathsf{T}$, every $E_t$ becomes a polynomial solely in $B$. For some $i$, $C_i^\mathsf{T}u\ne0$, so the mixed coefficient rank of $Y_{C_i}=x^\mathsf{T}B C_i^\mathsf{T}u$ is $d$. Yet the specialized $P_i$ has zero pure $x$ quadratic part. One of its factors must have zero $x$ part, so its mixed rank is at most one. Subtracting the $B$-only terms preserves that rank. This contradicts $d\ge2$. Transposition gives the same bound for $n$. Finally, if width exceeds $r+3$, keep the at most $r$ products permanently. The two operands of each new product are affine forms in raw inputs and earlier products. Two operand registers and a third scratch register for scaled summands suffice to calculate them and all output forms.

For $m,d,n\ge2$, $p\ge2$ gives $0\le d-1\le h$. Hence $2\le d\le H+1$ and $k=d-1+h\le2H$. For each $d$ and $0\le h\le H$, list positive $m,n\ge2$ with $p\le k/(d-1)$ and $q\le2dk$. There are at most $4dk^2/(d-1)\le8k^2\le32H^2$ ordered pairs. Also $mn\le2dk^2/(d-1)\le16H^2$, so $r=mn+k\le16H^2+2H$. List the $r+4$ possible normalized widths from zero through $r+3$. Multiplying the four bounds for $d,h,(m,n),s$ gives $N(H)$. The table is empty for $H=0$. These reductions always permit a witness within the original caps.

## Computing the approximation

For each candidate and trial height $t$, enumerate sequences of at most $r$ product events and the bounded integral affine blocks preceding those products. Require each row to be zero or to have coordinate gcd one, and each absolute entry to be at most $t$. All discrete register labels and row entries then have finite ranges. Evaluate the register polynomials symbolically. At each cut, immediately after a product or before the first, test membership of each output in the $D$-span of the current registers, the raw inputs and $1$. Gaussian elimination over $\mathbb Q$ or Smith normal form over $\mathbb Z$ decides these tests.

For completeness of the test, delete writes from any program, combining free operations into affine blocks. Represent an old register $v_i$ by $c_iw_i$ with nonzero scale $c_i$. Substitute these representations in each row, clear rational denominators when present and divide by the content to obtain a primitive integer row with the residual scale recorded outside the program. Multiply the scales when two operands are multiplied, keeping all other scales. Over the integers the old registers stay integral multiples of the new ones. A simultaneous integral affine transformation is executable at the same width by Smith normal form, elementary in-place row operations, diagonal constant scaling and addition of the raw affine terms. Each output originally written belongs to the span at its preceding cut. Conversely any such output expression can be read reversibly: its private monomial of coefficient one ensures that its integral coefficient row on the registers is primitive and extends to a unimodular matrix. Over the rationals a nonzero row extends to an invertible matrix. Apply the change of coordinates, add the raw affine offset, write, and undo. Thus independent cut tests suffice even at full width.

Let $A_D(H,t)$ be the table entries passing at height $t$, for $t\ge1$. Its cardinality increases at most $N(H)$ times and eventually equals $c_D(H)$. If that final count is supplied, stop at the first equality. Every feasible entry then has a trace within the searched height, and padding with unused registers covers the original widths. Conversely a total computable bound on original tuples decides the finite table by bounded searches and yields its count. A uniform decider also yields a total height bound: return one on no-instances and search heights on yes-instances. A bound on the number of changes alone gives no stopping time. Even a one-entry abstract table could change its answer just when a specified machine halts.

## How large a halting reduction must be

Fix a purported reduction $F$ and a total computable function $b$ of the five original inputs. For a given $L$, compute $F$ on every program of length at most $L$. Decide the thin cases and reject cases excluded by the structural or syntactic tests. Accept any other image admitting a trace of height at most $b$ at its *original* caps by the finite height test. For the remaining images, replace $s$ by $\min(s,r+3)$ and identify duplicates. Let $Q_L$ be the number of distinct feasible normalized tuples among these remaining candidates.

The two integers $L,Q_L$ suffice to recover all halting answers up to length $L$. Enumerate verified witnesses for the finite remaining list until exactly $Q_L$ distinct entries have been found. If $Q_L=0$, stop immediately. Correctness of the reduction now classifies the original programs. Run the halting ones and form the first binary string of length $L+1$ that none of them returns. Such a string exists because there are only $2^{L+1}-1$ programs of length at most $L$. Its plain description length is greater than $L$.

On the other hand the reconstruction algorithm is fixed. Encode $L$ in $O(\log(L+2))$ bits, encode the bit length of $Q_L$ in $O(\log(L+2))$ bits, and give $Q_L$ in binary. This is possible because $Q_L\le 2^{L+1}-1$. Optimality of the universal machine now implies
$$\log_2(Q_L+1)\ \ge\ L-O(\log(L+2)).$$
In particular there are exponentially many distinct normalized feasible images left after the candidate bound is tried. If $H_L$ is their largest excess, each occurs in the table for $H_L$, so $Q_L\le N(H_L)$. Since $N(H)\le C(H+1)^6$ for an absolute constant $C$, this proves the stated exponent $1/6$. The conclusion holds on yes-images and places no assumption on the excess of no-images.

Neither the table size nor the amount of required advice gives the value of $c_D(H)$. No realization of the reduction $F$ by ordinary matrix multiplication is obtained here. General tensor universality allows the tensor entries to encode an input system. The entries of the ordinary multiplication tensor are prescribed by its dimensions. [Shitov, *How hard is the tensor rank?*](https://arxiv.org/abs/1611.01559)

The accompanying Lean theorem verifies the finite-enumeration stopping rule. The table-size bound, the correspondence with program traces, and the lower bound on the numerical excess of a halting reduction have written proofs above.

## Finite census in Lean

```lean
import Mathlib.Data.Finset.Card
import Mathlib.Order.Monotone.Basic

namespace MatrixExcessCensus

theorem census_stopping {ι : Type*} (A : ℕ → Finset ι) (T : Finset ι)
    (grow : Monotone A) (sound : ∀ t, A t ⊆ T)
    (complete : ∀ x ∈ T, ∃ t, x ∈ A t) :
    (∃ t, (A t).card = T.card) ∧
      ∀ t, (A t).card = T.card → ∀ u, t ≤ u → A u = T := by
  classical
  have cover (S : Finset ι) (h : S ⊆ T) : ∃ t, S ⊆ A t := by
    induction S using Finset.induction_on with
    | empty => exact ⟨0, Finset.empty_subset _⟩
    | @insert x S hx ih =>
      obtain ⟨v, hv⟩ := ih (fun y hy => h (Finset.mem_insert_of_mem hy))
      obtain ⟨w, hw⟩ := complete x (h (Finset.mem_insert_self x S))
      refine ⟨max v w, ?_⟩
      intro y hy
      rcases Finset.mem_insert.mp hy with rfl | hmem
      · exact grow (le_max_right v w) hw
      · exact grow (le_max_left v w) (hv hmem)
  obtain ⟨t, ht⟩ := cover T (fun _ h => h)
  refine ⟨⟨t, congrArg Finset.card (Finset.Subset.antisymm (sound t) ht)⟩, ?_⟩
  intro v hcard u hvu
  have done : A v = T := Finset.eq_of_subset_of_card_le (sound v) hcard.ge
  exact Finset.Subset.antisymm (sound u) (done ▸ grow hvu)

end MatrixExcessCensus
```

# Relation degrees that force vanishing of negative derivations

Let \(k\) be a field, let \(P=k[x_1,\ldots,x_n]\) have positive integral variable weights, and let \(A=P/(f_1,\ldots,f_m)\) be Artinian. The relations are nonzero homogeneous elements of positive weights. A derivation of weight \(-s\) sends \(A_j\) to \(A_{j-s}\), where \(s\) is a positive integer. We ask what can be decided from the relation weights and an upper bound \(W\) on the variable weights, allowing the number and weights of the variables to vary. The term *profile* denotes the multiset of the \(m\) relation weights, including multiplicities.

## An exact test from the relation degrees

**Theorem 1.** Fix a profile of minimum degree at least \(W\). Write its distinct elements in decreasing order as \(D_0>\cdots>D_t>0\). Suppose that the characteristic of \(k\) is zero or is a prime \(p>D_0\). There exists a quotient as above, of this profile and with all variable weights at most \(W\), admitting a nonzero negative derivation if and only if there are integers \(2\le q\le W\) and \(0\le j\le t\) such that
\[
 q\mid D_j,\qquad
 \sum_{i=j}^{t-1}\left\lceil\frac{D_i-D_{i+1}}q\right\rceil\ \ge\ \frac{D_j}{q}. \tag{1}
\]
If (1) fails, every quotient of the specified profile is rigid in negative degrees. If (1) holds, a monomial quotient realizes the profile with a **minimal** generating set and a derivation of weight \(-1\). The two variables on which the construction depends have weights \(q,1\). Additional weight-one variables can carry unused relations. Existence for a prescribed *list* of variable weights is a finer question. For a prescribed list, the necessity proof below further restricts the test to denominators dividing at least one variable weight. If all those pairs fail, every quotient with the prescribed variable weights has vanishing in negative degrees.

Equivalently, beginning at any degree divisible by \(q\), round each subsequent gap up to the next multiple of \(q\), allowing an exact multiple to stay fixed. The sum of the amounts added must reach \(D_t\). This equivalence follows by telescoping the unrounded gaps. Repeated degrees offer no additional steps. The necessity of (1) holds even when \(D_t<W\).

### From a derivation to (1)

Lift the values of a nonzero homogeneous derivation on the residue classes of the variables to polynomials \(p_j\) of weights \(w_j-s\). The operator \(D=\sum p_j\partial_{x_j}\) on \(P\) preserves the relation ideal \(I\) and lowers weight by \(s\). Negative weight spaces are zero. Allow a constant lift when \(w_j=s\).

In characteristic zero put \(\Phi(x_j)=\sum_{\ell\ge0}D^\ell(x_j)t^\ell/\ell!\) and extend by polynomial substitution. In characteristic \(p\) this definition works for the present proof whenever \(ps>D_0\). Indeed each \(w_j\le D_0\), since otherwise every relation vanishes on the \(x_j\)-axis and the quotient maps onto a polynomial ring in one variable. For every homogeneous polynomial \(g\) of degree at most \(D_0\), its exponential expansion has order at most \(\lfloor\deg(g)/s\rfloor<p\). The iterated Leibniz formula on monomials therefore gives precisely \(\Phi(g)\) through the last possible term, and \(\partial_t\Phi(g)=\Phi(Dg)\). For higher-degree inputs we use only the substitution homomorphism and the domain property of \(P[t]\). These assertions in characteristic zero follow from the same argument without truncation.

Set \(b_j=\deg_t\Phi(x_j)\) and \(\lambda=\max_j b_j/w_j=b/q\) in lowest terms. It is positive, since the lift moves a variable. We have \(q\le W\) because \(q\) divides a maximizing variable weight. The constant term in \(t\) of \(\Phi(g)\) is \(g\), and every homogeneous \(g\ne0\) satisfies
\[
 \deg_t\Phi(g)\le (b/q)\deg(g).
\]
Put \(a_i=\deg_t\Phi(f_i)\). For some relation \(i\) this bound is an equality. Indeed, for a maximizing variable \(x_j\), Artinianness and positive grading give \(x_j^N\in I\) for some \(N\). Write it as a homogeneous sum \(\sum h_i f_i\). The substituted left side has \(t\)-degree \(Nb_j\). If all relations had strict inequality, the degree of every nonzero summand on the right would be strictly smaller. Thus we may start at a relation of degree \(d\) for which \(a=bd/q\), so \(q\mid d\).

When \(a_i>0\), the derivative \(\partial_t\Phi(f_i)\) has degree \(a_i-1\). In positive characteristic the strict bound \(a_i<p\) ensures its leading coefficient survives. Write \(Df_i=\sum h_{ij}f_j\) homogeneously. For at least one nonzero summand of relation degree \(e<d=\deg f_i\) we obtain
\[
 a_i\le a_j+1+\left\lfloor b(d-s-e)/q\right\rfloor .
\]
Write \(d-e-1=qk+r\), with \(0\le r<q\). Since \(s\ge1\), the increment on the right is at most \(bk+b\). Hence
\[
 \lfloor a_i/b\rfloor\le \lfloor a_j/b\rfloor+\lceil(d-e)/q\rceil.
\]
Relation degrees decrease strictly. At the initial relation the integer on the left is \(d/q\); at the terminal relation it is zero because \(a=0\). Summing yields the required capacity along this path. Inserting any intermediate distinct degrees only increases or preserves the sum of ceilings, and continuing down to the smallest degree also preserves the inequality. If \(q=1\), the sum telescopes to \(d-D_t<d\), which is impossible. This proves necessity.

### Constructing a quotient from (1)

Start at \(d=D_j\) with the monomial \(x^u y^v=x^{d/q}\) of weighted degree \(d\), giving \(x,y\) weights \(q,1\). At a step from \(d\) to \(e\), write \(c=\lceil(d-e)/q\rceil\) and set
\[
 u'=\max(0,u-c),\qquad v'=e-qu'.
\]
The new exponents are nonnegative. If \(u'>0\), then \(v'=v+qc-(d-e)\), which lies between \(v\) and \(v+q-1\). If \(u'=0\), then \(v'=e\le v+q-1\), since \(u\le c\). In either case \(u'\le u-1\) while \(u>0\). Thus the new monomial divides \(x^{u-1}y^{v+q-1}\), the monomial part of the image of \(x^u y^v\) under \(D=y^{q-1}\partial_x\).

Stop on reaching \(u'=0\), which (1) guarantees. The monomials generate a \(D\)-stable Artinian ideal because the first and last are pure powers of \(x\) and \(y\), respectively. Moreover \(D(x)=y^{q-1}\) survives. Every generator has weight at least \(D_t\ge W\ge q\). Delete redundant generators without changing the ideal. For each remaining unused occurrence of a profile degree \(e\), adjoin a new variable \(z_e\) of weight one and the equation \(z_e^e=0\), using distinct variables for repeated occurrences. These equations extend \(D\) by zero and give exactly the requested minimal profile. Specialization of the new variables to zero still detects \(D(x)\). Alternatively all unused relations may be included as pure \(y\)-powers in the original two variables if minimality is unnecessary. This proves sufficiency.

## Classification at and immediately below the sharp bound

**Theorem 2.** Suppose \(m\ge3,\ W\ge2\), and
\[
 d_{\min}=(m-1)(W-1)-h,\qquad 0\le h<\min(m-1,W-1).
\]
There exists a quotient with **maximum** variable weight \(W\), the specified profile, and a negative derivation exactly when the degrees are distinct and their decreasing ordering \(d_0>\cdots>d_{m-1}\) satisfies
\[
 W\mid d_0,\qquad
 \sum_{i=0}^{m-2}\big((d_i-d_{i+1}-1)\bmod W\big)=h. \tag{2}
\]
All other profiles in this band force vanishing, even with additional restrictions on the variable weights or number of variables. Every permitted profile has a two-variable realization with all \(m\) relations minimal. The characteristic hypotheses of Theorem 1 apply.

**Proof.** In the rounding formulation of (1), each step contributes at most \(q-1\). Here \(d_{\min}>(m-1)(W-2)\) and \(d_{\min}>(m-2)(W-1)\). These inequalities force \(q=W\) and all \(m-1\) steps. Also \(d_{\min}\ge W\), so Theorem 1 applies in both directions. Put \(r_i=(d_i-d_{i+1}-1)\bmod W\). The rounding gain of step \(i\) is \(W-1-r_i\), whence \(\sum r_i\le h\). Because \(W\mid d_0\), the sum of gains minus \(d_{\min}\) is a multiple of \(W\). It equals \(h-\sum r_i\) and lies in \([0,W)\). Hence it is zero, proving (2) in both directions.

In the realization, the total of all the positive capacities is exactly \(d_0/W\), so the \(x\)-exponent first reaches zero at the last step and never gets truncated prematurely. Each \(y\)-exponent increases by \(W-1-r_i>0\) since \(r_i\le h<W-1\). All the monomials are therefore minimal. At the boundary \(h=0\) this gives an especially simple description. The top degree is divisible by \(W\), and every consecutive drop is \(1\) modulo \(W\). The drops themselves can be arbitrarily large.

**Counting the exceptional profiles.** Fix \(m,W,h\) in this band and fix the top relation degree. A nonrigid example can occur only at a top degree \(WT\) with \(T\ge m-1\). For that top degree the exact number of decreasing profiles which admit such an example is
\[
 \binom{h+m-2}{m-2}\binom{T-1}{m-2}.
\]
Indeed each gap is uniquely \(1+r_i+Wk_i\), and (2) says the \(m-1\) nonnegative \(r_i\) sum to \(h\). Since \(h<W-1\) the residue upper bound is automatic. Telescoping to \(d_{\min}\) says the \(m-1\) nonnegative \(k_i\) sum to \(T-(m-1)\). The two compositions can be chosen independently and determine the profile. For \(W=5,m=4,h=1\) and top degree 20 this gives 9 of the 28 strictly decreasing profiles with endpoints 20 and 11.


The same calculation recovers the strict original bound in every characteristic \(p>d_{\max}\) and in characteristic zero, since the total rounding gain is at most \((m-1)(W-1)\). More precisely, the necessity proof excludes the component of degree \(-s\) in characteristic \(p\) whenever \(ps>d_{\max}\) and (1) fails for all \(q,j\). The strict characteristic inequality matters. In \(k[x]/(x^p)\), \(\mathrm{wt}(x)=s\), the derivation \(\partial_x\) descends and \(d_{\max}=ps\). This example also violates the unrestricted positive-characteristic version of the original bound.

## Two profiles and two applications

Take \(W=5,\ m=4,\ h=1\). The profile \((20,17,14,11)\) has residues \(2,2,2\), whose sum is 6. Every quotient with these relation weights and variable weights at most 5 has zero negative derivations in characteristic zero or characteristic greater than 20. For \((20,14,13,11)\) the residues are \(0,0,1\). A witness is
\[
 k[x,y]/(x^4,x^2y^4,xy^8,y^{11}),\qquad D(x)=y^4,\quad D(y)=0 .
\]
Thus the number of relations, minimum, maximum and spread all agree for two profiles with different conclusions.

**Rational fibrations.** Let \(F\) be positively elliptic with rational cohomology presented by even generators of degrees \(2w_i\) and homogeneous relations of degrees \(2d_i\). Use the half-degrees in Theorem 1. If (1) fails for every pair, all negative cohomological derivations vanish. An odd-degree derivation vanishes because cohomology is even, and an even-degree derivation is covered by the weight calculation. By Meier's criterion every fibration with fibre \(F\) over a simply connected base of finite type has rational Serre spectral sequence collapsing at \(E_2\). For simply connected spaces of finite type, Amann and Kapovitch's Corollary B gives formality of the total space exactly when the base is formal. When both are formal the projection is a formal map. This applies to every regular sequence of half-degrees \((20,17,14,11)\) with maximum variable half-weight at most 5. For example the degree type is realized by \(x^4,u^{17},v^{14},z^{11}\) of variable half-weights \(5,1,1,1\). The two-variable witness for the other profile is a non-complete-intersection quotient. [Meier, Theorem A](https://doi.org/10.1007/BF01450686) · [Amann and Kapovitch, Theorem A](https://arxiv.org/abs/1112.3556)

**Filtered local algebras.** Let \(B\) have a finite descending multiplicative filtration \(F^0B=B\), and suppose its associated graded algebra has a profile for which (1) fails under the hypotheses of Theorem 1. Every derivation of \(B\) preserves each \(F^iB\). Indeed, extend the filtration constantly below zero and by zero above its last degree. A non-preserving derivation has a least positive \(s\) with \(D(F^i)\subset F^{i-s}\) for every \(i\). Its leading map on the associated graded is well defined on \(F^i/F^{i+1}\) with target \(F^{i-s}/F^{i-s+1}\). It is nonzero by minimality and is a degree \(-s\) derivation by the Leibniz rule. This contradicts graded vanishing. In characteristic zero this also forces every algebraic additive one-parameter action by algebra automorphisms on a finite-dimensional \(B\) to preserve the filtration: differentiating its polynomial matrix gives a nilpotent derivation, and its exponential gives the action.

## Sources and verification

Chen and Yau posed the sharp degree threshold and supplied a boundary family. Chen, Yau and Zuo proved earlier large-degree vanishing results. The arguments above include the orbit-degree descent needed here and give both directions of the discrete profile test. [Chen and Yau, Conjecture 1.7 and Example 1.8](https://www.mathnet.ru/eng/sm10201) · [Chen, Yau and Zuo](https://doi.org/10.1090/tran/7628)

The algebraic theorems and their applications have written mathematical proofs. The Lean proof below verifies the capacity criterion, the greedy endpoint, and the arithmetic telescoping step for paths with any number of edges, including the exact residue sum when the deficit is smaller than the modulus. For the step from (2), the local update records any lost whole multiples of the modulus in the variable \(l\).


~~~lean
import Lean

namespace HalperinResidues

def DefectPath (w : Nat) : List Nat → Nat → Nat → Prop
  | [], b, e => b = e
  | g :: gs, b, e => ∃ c l : Nat,
      c + g % w + w * l = b + (w - 1) ∧ DefectPath w gs c e

theorem path_total (w : Nat) (gs : List Nat) (b e : Nat)
    (hp : DefectPath w gs b e) :
    ∃ l : Nat, e + (gs.map (· % w)).sum + w * l = b + gs.length * (w - 1) := by
  induction gs generalizing b with
  | nil =>
    change b = e at hp
    exact ⟨0, by simp [hp]⟩
  | cons g gs ih =>
    obtain ⟨c, l, hc, ht⟩ := hp
    obtain ⟨k, hk⟩ := ih c ht
    refine ⟨l + k, ?_⟩
    simp only [List.map_cons, List.sum_cons, Nat.mul_add, List.length_cons, Nat.succ_mul]
    omega

theorem exact_residue_budget (w h e : Nat) (gs : List Nat)
    (hp : DefectPath w gs 0 e) (hh : h < w)
    (he : e + h = gs.length * (w - 1)) :
    (gs.map (· % w)).sum = h := by
  obtain ⟨l, hl⟩ := path_total w gs 0 e hp
  cases l with
  | zero => simp at hl; omega
  | succ l => rw [Nat.mul_succ] at hl; omega

def CapacityPath : List Nat → Nat → Prop
  | [], u => u = 0
  | c :: cs, u => ∃ v : Nat, u ≤ c + v ∧ CapacityPath cs v

theorem capacity_iff (cs : List Nat) (u : Nat) :
    CapacityPath cs u ↔ u ≤ cs.sum := by
  induction cs generalizing u with
  | nil => simp [CapacityPath]
  | cons c cs ih =>
    change (∃ v, u ≤ c + v ∧ CapacityPath cs v) ↔ u ≤ c + cs.sum
    constructor
    · rintro ⟨v, hv, hp⟩
      have := (ih v).1 hp
      omega
    · intro h
      exact ⟨u - c, by omega, (ih _).2 (by omega)⟩

theorem greedy_endpoint (cs : List Nat) (u : Nat) :
    cs.foldl (fun v c => v - c) u = u - cs.sum := by
  induction cs generalizing u with
  | nil => simp
  | cons c cs ih =>
    simp only [List.foldl_cons, List.sum_cons, ih, Nat.sub_sub]


end HalperinResidues

~~~

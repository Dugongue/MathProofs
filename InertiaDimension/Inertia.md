# One inertia dimension detects weight–monodromy

**Scope.** ProofAtlas v36, status 12, problem 58. The dimension criterion, its integral refinement and the moment criterion below are unconditional. The final application in mixed characteristic is an implication from a precisely identified claim of the GLn release. The deep geometric claim is not reproved here.

Let $K$ be a nonarchimedean local field with residue field of size $q$ and characteristic $p$. Fix $\ell\ne p$, a proper smooth $X/K$ and $V=H^i_{\mathrm{et}}(X_{\bar K},\overline{\mathbf Q}_\ell)$. Write $F$ for any lift of geometric Frobenius. For each integer $j$, let $h_j$ be the multiplicity of eigenvalues of $F$ of weight $i+j$. Weight $a$ means that the eigenvalue is algebraic and has modulus $q^{a/2}$ in every complex embedding. The existence of integral weights here is classical even before identifying the monodromy filtration. See [K. Ito, Proposition 4.9 and Remark 4.10](https://arxiv.org/pdf/2008.11905).

Choose an open subgroup $I_0$ of inertia on which the action is unipotent and has the form $\exp(t_\ell(\sigma)N)$ after fixing coordinates on the Tate twist. Put

$$
 s_j=h_j+h_{-j},\qquad
 C=\dim\operatorname{End}(V)^{I_0}.
$$

## Theorem 1. A single sharp bound

One has

$$
 4C\ \ge\ \sum_{j\in\mathbf Z}(s_j^2+s_js_{j+1}).
 \tag{1}
$$

Equality holds exactly when the monodromy filtration centered at zero has pure graded pieces of weights $i+j$ in degree $j$. A single lift suffices. The dimensions $h_j$ and $C$ are unchanged upon passage to any finite extension, with the residue cardinality adjusted. The inequality also holds for an abstract graded vector space with a degree $-2$ nilpotent, with $C$ the dimension of its centralizer. It requires neither a polarization nor symmetry of the $h_j$.

**Proof.** First work over a field with an integer grading $V=\bigoplus_j V_j$, dimensions $h_j$, and $N V_j\subset V_{j-2}$. Choose homogeneous Jordan strings. One elementary construction chooses a homogeneous vector $v$ of maximal string length $d$ and a homogeneous functional $\lambda$ supported in the degree of $N^{d-1}v$, taking value one there on $N^{d-1}v$. The map

$$
 x\longmapsto\sum_{r=0}^{d-1}\lambda(N^{d-1-r}x)N^rv
$$

is a degree-zero projection onto this string commuting with $N$. Proceed in its kernel. A length $d$ string has degrees $c+d-1,c+d-3,\ldots,c-d+1$ for an integer center $c$. Assigning degrees $d-1,d-3,\ldots,1-d$ instead on each string gives the monodromy filtration by summing degrees at most the index. It satisfies the two defining axioms, hence is the unique such filtration.

Double $V$ to $E=V\oplus V^\vee$ with the dual grading reversed and operator $N_E=N\oplus(-N^\vee)$. Each string now has a mirror of the same length and opposite center. The graded dimensions of $E$ are $s_j$. Write $T_j$ for the degree $j$ part of $\operatorname{End}(E)$, $u_j=\dim T_j$, and $k_j$ for the kernel dimension of

$$
 D_j=[N_E,-]\colon T_j\longrightarrow T_{j-2}.
$$

Since the trace pairing identifies $T_j^\vee$ with $T_{-j}$ and transposes $D_j$ to $-D_{2-j}$, we have $u_j=u_{-j}$ and $\operatorname{rank}D_j=\operatorname{rank}D_{2-j}$. Summation over $j\le0$ gives

$$
 \sum_{j\le0}k_j=u_0+u_1+\sum_{j\ge2}k_j.
$$

The two blocks of $N_E$ have the same ungraded Jordan type. Each of the four Hom blocks therefore contributes $C$ to the total centralizer dimension. Also $u_0=\sum s_j^2$ and $u_1=\sum s_js_{j+1}$. The exact excess in (1) is

$$
 k_1+2\sum_{j\ge2}k_j. \tag{2}
$$

If all strings have center zero, a map commuting with $N_E$ between strings of lengths $a,b$ is determined by the image of the initial vector. Its image lies in $\ker N_E^a$ in the target. Its largest possible degree shift is $b-a-2\max(0,b-a)=-|a-b|$. Hence there are no positive shifts. Conversely each original string with $c\ne0$ gives a map from the negative-center member of its mirror pair to the positive-center member, preserving positions. Composing with the first $\min(d,|c|)$ powers of $N_E$ starting at power zero gives independent commuting maps of positive even degrees. Distinct pairs occupy disjoint blocks. Thus the excess is at least

$$
 2\sum_{\text{original strings}}\min(d,|c|).
$$

This proves the equality criterion for graded spaces. Equivalently the maps $N^a:V_a\to V_{-a}$ are isomorphisms for all $a\ge0$. Indeed these isomorphisms identify the grading filtration with the monodromy filtration by uniqueness, and in the string basis this requires all centers to vanish.

For cohomology take $V_j$ to be the sum of generalized eigenspaces of weight $i+j$. The geometric Frobenius relation $NF=qFN$ lowers degree by two. The logarithm of any nontrivial unipotent inertia element in the chosen line recovers $N$ up to nonzero scalar, so its centralizer has dimension $C$. For trivial unipotent inertia the logarithm and $N$ both vanish. Since the string description splits the monodromy filtration degree by degree, $\operatorname{gr}^M_j$ has the desired weight precisely when every string is centered.

For lift independence, pass to a normal open subgroup of inertia acting by exponentials of multiples of $N$. It acts trivially on every $\operatorname{gr}^M_j$. Two lifts have equal positive powers modulo this subgroup, since conjugation by one lift has finite order on the remaining finite inertia group and a further power kills any discrepancy there. Thus the Frobenius eigenvalues on each graded piece have the same powers as multisets, and the weights agree. Passage to a field extension of residue degree $f$ replaces a lift up to inertia by $F^f$ and $q$ by $q^f$. The inertia logarithm line and filtration are unchanged. This proves the assertions including descent. $\square$

In conductor language, over any finite extension where inertia acts unipotently, the Artin conductor exponent of $\operatorname{End}(V)$ equals $(\dim V)^2-C$. Wild inertia acts trivially there. Hence equality in the corresponding upper bound for this one conductor detects purity over the original field.

## Theorem 2. A single integral obstruction for all powers

Let $L$ be a finite free module over a discrete valuation ring, $T$ a nilpotent endomorphism, and $b_m$ the number of length $m$ Jordan blocks over the fraction field. Let $t_m$ be the minimum number of generators of the torsion submodule of $\operatorname{coker} T^m$, and $t_0=0$. Use $t_{\mathrm{ad}}$ for the analogous number for $[T,-]$ on $\operatorname{End}(L)$. Then

$$
 t_{\mathrm{ad}}=\sum_{m\ge1}(t_m-t_{m-1})^2+2\sum_{m\ge1}b_m t_m. \tag{3}
$$

In particular this one cokernel is torsion-free exactly when every power has torsion-free cokernel.

**Proof.** For a matrix over the ring the increase in kernel dimension from the fraction field to the residue field counts the nonzero nonunit Smith factors. For a nilpotent with column lengths $a_m$ of its Jordan partition, $\dim\ker T^m=\sum_{r\le m}a_r$. Thus the residue column lengths are $a_m+t_m-t_{m-1}$ if $a_m$ denotes the generic ones. The centralizer dimension is $\sum a_m^2$, since a map between strings of lengths $r,s$ has $\min(r,s)$ parameters and we sum over ordered pairs. Subtract the generic dimension from the residue dimension, expand, and sum by parts using $a_m-a_{m+1}=b_m$. This gives (3). $\square$

**Integral consequence.** Suppose $L$ has a finite exhaustive separated increasing filtration $W$ by saturated submodules, with $TW_j\subset W_{j-2}$ and with $T^m\colon\operatorname{gr}^W_m\to\operatorname{gr}^W_{-m}$ invertible over the fraction field for all $m\ge0$. All these maps are integral isomorphisms exactly when $t_{\mathrm{ad}}=0$. This does not require an integral splitting respecting $T$.

To see this, over either field write $d_j=\dim\operatorname{gr}^W_j$ and $A_m=\sum_{-m<j\le m}d_j$. Saturation keeps these dimensions fixed. Since $T^m W_m\subset W_{-m}$, the kernel dimension on the whole space is at least $A_m$. Over the fraction field it equals $A_m$ by the monodromy string formula. If (3) vanishes the residue kernel also has dimension $A_m$. Hence $T^m W_m=W_{-m}$ over the residue field. As $T^m W_{m-1}\subset W_{-m-1}$, the graded map is surjective and the dimensions agree. Nakayama gives the assertion. Conversely, if all graded maps are integral isomorphisms the residue filtration satisfies the monodromy axioms too, so its kernel dimensions are $A_m$ and (3) vanishes.

For a stable lattice with the shifted weight filtration obtained by intersection, take $T=\rho(\tau)-1$ for a unipotent inertia element whose logarithm spans the monodromy line whenever that line is nonzero. This operator lowers the filtration by at least two and on the associated graded induces its leading logarithm term. Rational purity is the hypothesis for the integral consequence in this application. No assertion of uniform torsion-freeness as $\ell$ varies follows from rational purity alone.

## Theorem 3. A second-moment criterion with a common auxiliary distribution

Let $x$ list the weight offsets of $V$ with multiplicities $h_j$ and $y$ list the monodromy indices with multiplicities $\dim\operatorname{gr}^M_j$. Both have length $r=\dim V$, assumed positive. These multisets forget which weights lie on which strings. Nevertheless

$$
 \sum_a x_a^2-\sum_a y_a^2=\sum_{\text{strings}}d\,c^2.
 \tag{4}
$$

On a string the entries for $x$ are precisely those for $y$ shifted by $c$, and the latter sum to zero there. This proves (4), including that vanishing detects purity. In particular the entire distribution of $y$ may be replaced by the scalar $2\sum_{m\ge1}m\,\operatorname{rank} N^m$, which equals $\sum_a y_a^2$ by summing $2\sum_{m=1}^{d-1} m(d-m)=d(d^2-1)/3$ on each string.

Use a common auxiliary distribution to compare the two lists. Choose an integer $B$ with $B+x_a,B+y_a\ge0$ for every $a$. For $x$ place $2^{B+x_a}$ copies of the mass $1/(r2^{B+x_a})$ in a probability list $P_x$ for each $a$, and likewise form $P_y$. For each integer $R\ge2$ let $A_R$ be the supremum over probability lists $z$ of length at most $R$ of the affinity

$$
 \sum_b \sqrt{(P_x\otimes z)^\downarrow_b (P_y\otimes z)^\downarrow_b},
$$

where the lists are sorted and padded with zeros. Then purity is equivalent to

$$
 \liminf_{R\to\infty}(\log R)^4(1-A_R)=0. \tag{5}
$$

**Proof.** Purity makes the lists equal. For the reverse direction we give a short proof of just the lower bound needed from the information moment method. For each finite probability list $P$ write $\phi_P(t)=\sum_{p>0}p^{1+it}$, summing over entries. The law of $-\log p$ when the entry is sampled with its own mass in $P_x$ is the uniform law of $\log r+(B+x_a)\log 2$. If purity fails, the first moments differ, or the first moments agree and the second moments differ by (4). Thus $|\phi_{P_x}(t)-\phi_{P_y}(t)|\ge c_0 t^2$ for all sufficiently small positive $t$ and some $c_0>0$, by Taylor expansion.

For $t=1/(2\log R)$ one has $|1-\phi_z(t)|\le t H(z)\le1/2$, where $H(z)$ is Shannon entropy in natural units. Characteristic functions multiply under products. For $0<t\le1$ the map $u\mapsto u^{1+it}$ on $[0,1]$, extended by zero at the origin, is $\sqrt{2}$-Lipschitz by integrating its derivative. Hence the difference of the two product characteristic functions is at most $\sqrt{2}$ times the $\ell^1$ distance of the sorted products. For probability lists of affinity $A$ this distance is at most $2\sqrt{2(1-A)}$ by factoring differences of squares and applying Cauchy–Schwarz. Consequently $c_0t^2/2\le4\sqrt{1-A}$ uniformly in the common $z$. This excludes (5). $\square$

The exponent four arises because the first unequal information moment cannot be later than the second for these two lists. The same auxiliary list on both sides is essential for the lower bound.

## Exact application to the GLn release

The three criteria above do not assume the release. The following deduction specifies the additional input that would settle [ProofAtlas 58](https://www.proofatlas.ai/data/open-problems/top500-v36-status-12.json). We use the version indexed by [A. V. Sutherland](https://math.mit.edu/~drew/gln/), commit `2e2c0bfdd88ec0fd0bc137d3b503558aeb2d7474`. Verification of formal expressions and identification with the intended mathematics are separate issues.

* The original [WeightMonodromySummands](https://github.com/constantterm/gln/blob/2e2c0bfdd88ec0fd0bc137d3b503558aeb2d7474/Results/Clauses/EtaleCohomology/SmoothProper/WeightMonodromySummands.lean) uses `commute_of_commute_exp` and `away`. In characteristic zero a projector commuting with $\exp N$ commutes with $N$ by the finite logarithm polynomial. An equivariant splitting therefore restricts the same monodromy operator to the summand. The [PurePairs](https://github.com/constantterm/gln/blob/2e2c0bfdd88ec0fd0bc137d3b503558aeb2d7474/Reciprocity/AllWeights/GaloisRepresentations/WeightMonodromy/PurePairs.lean) lemma `IsPure.of_retract` follows since generalized eigenspaces split across the projector and an isomorphism commuting with a projector restricts to an isomorphism of images. These arguments explain why the centralizer, including off-diagonal Hom spaces, is useful in (1). The release's [overPAdic](https://github.com/constantterm/gln/blob/2e2c0bfdd88ec0fd0bc137d3b503558aeb2d7474/Results/Clauses/EtaleCohomology/SmoothProper/LocalWeightMonodromy.lean) passes from projective objects to proper smooth ones using these steps.
* The additional geometric input is `Proper.WeightMonodromyOverPadicFields` in `Results.weight_monodromy_theorem`. See the [statement file](https://math.mit.edu/~drew/gln/challenge/Challenge.lean), lines 26088–26092 and 37681–37682. The cohomology model at lines 7267–7274, 7488–7515 and 9685–9689 uses constant-sheaf Ext on the small étale site, inverse limits under reduction and scalar extension to $\mathbf Q_\ell$, with Galois action by pullback. This is the ordinary rational étale cohomology convention. The quantifier over finite subextensions of $\overline{\mathbf Q}_p/\mathbf Q_p$ covers every mixed-characteristic local field up to isomorphism. Smooth proper schemes of varying relative dimension split into finitely many open and closed pure-dimensional parts, and the argument applies to their direct sum.
* In lines 9644 and 9665–9669 the degree test on $F^{-1}$ is the $p^f$-power map on residues when $q=p^f$. Take the parameter there to be $f$, retaining $K$. The nilpotent $N'$ in that claim has $\exp N'$ in the actual inertia image and an open subgroup of inertia acts through exponentials of multiples of $N'$. A power of the witnessing element lies in $I_0$, so the logarithm puts $N'$ in the ordinary monodromy line. The open-subgroup condition gives the other inclusion, including the zero case.
* Lines 8365–8369 require the generalized weight spaces to span and the opposite-weight maps to be bijections. The universal absolute-value test there implies algebraicity even in isolation. A transcendental element of $\overline{\mathbf Q}_\ell$ can be included in a transcendence basis and mapped to complex transcendental numbers of different moduli. The embeddings extend because the source has cardinality at most the continuum and $\mathbf C$ has transcendence degree the continuum. Likewise every embedding of the algebraic field generated by an eigenvalue extends. Since $q>1$, the weight spaces have disjoint spectra. The asserted maps are exactly the graded isomorphisms in Theorem 1.

Thus the indicated mixed-characteristic claim implies (1) with equality and the full target there. For equal characteristic the target is already [T. Ito, Proposition 7.1](https://arxiv.org/pdf/math/0308141). This reduction uses neither a generic Frobenius hypothesis nor any restriction to semistable or projective varieties. It does not independently certify the geometric input of the mixed-characteristic implication.


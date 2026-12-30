# Recovering prime shifts from rational links

AI-assisted informal proofs. This gives a deterministic polynomial test on a subclass of [prime-shift exclusion](../PrimeShiftCertificates/Shift.md). The general exclusion problem remains unresolved here.

Let the phase classes of a graph be indexed by $\mathbb F_p$, with $p$ an odd prime and common class size $m<p$. A shift adds one to every phase. If any shift exists there is one of order $p$. Indeed the phase-preserving kernel in the group of translations embeds in $S_m^p$ and has order prime to $p$. Apply Cauchy's theorem and take a power. We need no generators for the kernel.

Write $V_i$ for the rational coordinate space of phase $i$, and $W_i$ for its zero-sum subspace. The action on the constant lines is already known. Write $W=\bigoplus_i W_i$. An operator has degree $a$ if it maps phase $i$ into phase $i+a$. Use polynomially many rational operators on $W$ of polynomial bit length which commute with every shift automorphism. Examples are the adjacency blocks at a fixed phase difference taken together, projected at both ends onto the zero-sum spaces. Transposes and products are allowed.

## Recovery criterion

For a degree-one operator $R$ of this kind take its stable image $U=\operatorname{im}R^{pm}$. It is graded by phases, invariant under every shift, and $R$ restricts to a bijection on it. For any order-$p$ shift $g$, the restriction of $R^{-1}g$ to $U$ preserves phases and has $p$th power $R^{-p}$ there. Every phase dimension is at most $m-1<p-1$. The [rational root lemma](Roots.md) thus forces the entire action of $g$ on $U$, or proves impossibility. A nonzero degree $a$ works as well by replacing $R$ by the power with exponent representing $a^{-1}$ modulo $p$.

Combine these actions on the sum $S$ of the stable images and the constant lines. Reject any inconsistency by linear algebra. For each vertex $v$ the functional of coordinate evaluation on $S$ is known. Its image $w$ in the next phase must satisfy

$$
(gx)_w=x_v\qquad(x\in S).
$$

If the functionals within each phase are distinct, the resulting forced map can be checked directly for bijectivity, order and adjacency. This decides both sides in deterministic polynomial time. In particular invertible projected links between consecutive phases suffice, even at $m=p-1$. All powers, image bases and restrictions use rational linear algebra of polynomial bit complexity.

Even without separation one can use the forced functional matches as colors on the two copies in an ordinary isomorphism test requiring the designated phase translation. A successful match need not have order $p$, since any shift suffices. The order-$p$ witness guarantees completeness.

## Extracting links from a graded algebra

Generate a unital rational algebra $\mathcal A$ on $W$ by homogeneous operators as above and their adjoints for the usual inner product. The algebra is graded because different degrees occupy disjoint blocks. Compute a basis by closing a span under generator multiplication, retaining actual words of length at most $(pm)^2$. Compute a rational basis for the degree-one part of the center by linear equations. Every basis operator is normal because its adjoint is central. Hence its image is stable and the recovery criterion applies to their sum.

The following description identifies exactly what those central links see. Over the complex numbers put $D|_{W_i}=\zeta^i I$ for a primitive $p$th root $\zeta$. Conjugation by $D$ acts on degree $a$ by $\zeta^a$. The complexified algebra is a finite-dimensional adjoint-closed matrix algebra, hence a sum of full matrix algebras acting with multiplicities. Indeed invariant subspaces have invariant orthogonal complements, so the faithful module is semisimple, and the description follows by Artin–Wedderburn.

Conjugation permutes the primitive central projections in cycles of length one or $p$. On each long cycle $E_j=D^j E_0 D^{-j}$ the central element

$$
\sum_{j=0}^{p-1}\zeta^{-j}E_j
$$

has degree one and is invertible on the sum of those summands. Fixed projections contribute nothing to degree one. The rational linear equations defining the center and the degree condition commute with scalar extension. Thus the recovered central image after complexification is exactly the sum of the long cycles.

On a fixed summand write the algebra as $M_d(\mathbb C)\otimes I_b$. Here $D=B\otimes C$ because every automorphism of a full matrix algebra is inner and its commutant acts on the multiplicity space. A shift commuting with the algebra acts as $I_d\otimes T$. The identity $Dg=\zeta gD$ gives $CT=\zeta TC$, so determinants force $p\mid b$. In particular a fixed summand of multiplicity prime to $p$ excludes a shift. Divisibility alone supplies no permutation on the unresolved summands.

For example, if the only nonzero generators on $W$ are of degree zero, the center supplies no degree-one link at all. This can happen when cross-phase adjacency blocks are constant and arbitrary graphs sit inside phases. The method makes no claim of a universal separation property.

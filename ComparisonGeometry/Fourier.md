# What comparisons forget about mutually unbiased bases

Two orthonormal bases of $\mathbb C^N$ are mutually unbiased if every cross inner product has modulus $1/\sqrt N$. We consider families of at least two such bases, $N>1$. Vectors stand for rays. **Equivalence** means one complex unitary carrying the entire ray set onto the other. The bases can be recovered as the connected components of the orthogonality graph, but none is required to be fixed.

We first recover what comparison data can see. Then we give a criterion for equivalence of arbitrary finite abelian Fourier phase families, including the bent-function families discussed in [W. M. Kantor, MUBs from bent functions, §4](https://arxiv.org/pdf/2605.17594). The criterion applies to partial families too. It does not require that arbitrary families of mutually unbiased bases have such a presentation.

## Theorem 1. Loss and recovery

Represent a unit vector $y$ by the Hermitian projector $P_y=yy^*$ in the real trace inner product space. For given $N$ and number of bases, **all** such families have the same complete comparison answers under any matching of bases and their rays. Yet for real families with $N>2$, adding $N-1$ prescribed projectors permits finite individual questions to recover the family in a chosen frame. For complex families, $2(N-1)$ prescribed projectors and complete answers suffice. If the normalized phases belong to a known finite alphabet, finitely many comparisons suffice.

### Proof

The identity

$$
 \|P_y-P_z\|^2=2-2|\langle y,z\rangle|^2
$$

fixes every pair distance from the basis partition. By [Gram rigidity](README.md) even every nested midpoint comparison agrees.

Choose one ordered basis $e_0,\ldots,e_{N-1}$ and a ray $u$ from another. Choose phases so $u=N^{-1/2}\sum e_i$. Normalize each outside column $y$ by $y_0=N^{-1/2}$, and put $z_i=\sqrt N\, y_i$ in this frame. The only common phase freedom cancels. Add projectors for

$$
 s_i=(e_0+e_i)/\sqrt2,\qquad t_i=(e_0+\mathrm i e_i)/\sqrt2,\qquad i>0.
$$

Their squared overlaps with $y$ are $(1+\Re z_i)/N$ and $(1+\Im z_i)/N$. For real columns, comparing $P_{s_i}$ with $P_{e_0}$ at subject $P_y$ reads the sign $z_i=\pm1$. For $N>2$ the probes are all distinct from original rays by support. For complex columns normalize distances by the known distance between two orthogonal projectors. Complete answers recover the overlaps, and for a finite alphabet rational thresholds separating distinct possible distance ratios suffice by the change test. At $N=2$ reuse existing projectors if a probe coincides, retaining the identification and using zero for a coincident distance. The real two-dimensional case has just the coordinate and diagonal bases up to equivalence.

One outside column per basis may be omitted since its ray is the orthogonal complement of the others in that basis. For $b$ real bases with $N>2$, keeping $u$ among the retained columns gives at most $(N-1)((b-1)(N-1)-1)$ individual questions since $u$ is known. The probes are prescribed using the original vector space structure. Bare comparison answers do not specify these extra positions.

## Fourier phase families

Write a finite abelian group $A$ and its dual $\widehat A$ additively, with $\chi_s(x)$ the value of character $s$ at $x$. Put $N=|A|$ and

$$
 \widehat f(s)=N^{-1/2}\sum_{x\in A} f(x)\overline{\chi_s(x)}.
$$

Consider functions $f$ with $|f|=1$, identified up to a constant phase times a character, writing $[f]$ for a class. A nonempty finite set $\mathcal F$ of these classes specifies the coordinate basis and the bases

$$
 B_f=\{N^{-1/2}f\chi_s:s\in\widehat A\}
$$

as rays. The bases are mutually unbiased exactly when $\widehat{f/g}$ has modulus one everywhere for every distinct pair of classes. This follows by taking inner products. We assume this condition. Centering at $f_0$ replaces the set by $\mathcal F/f_0=\{[f/f_0]\}$ via a diagonal unitary. The class $[1]$ gives the ordinary character basis.

Call a phase $q$ quadratic when

$$
 q(x+a)/q(x)=c_a\chi_{L(a)}(x)
$$

for all $a$, with $c_a$ constant in $x$. Its polar map $L:A\to\widehat A$ is additive by composing translations and symmetric by commuting them. Two phases with equal polar differ by a character times a constant, since all translation ratios of their quotient are constant. Translation of a quadratic phase preserves its class.

## Theorem 2. Equivalence with no distinguished bases

Let the second presentation be $(D,\mathcal G)$. Equivalence holds exactly when one of the following alternatives holds for some centers $f_0,g_0$.

1. **Coordinate basis preserved.** There is an affine group isomorphism $\phi:A\to D$ such that $\mathcal F/f_0$ equals the pullback of $\mathcal G/g_0$ by $\phi$ as sets of classes.
2. **Coordinate basis moved.** Every centered phase on both sides is quadratic. For the polar sets $\mathcal L,\mathcal M$ of the centered families there is a group isomorphism $J : \widehat A\to D$ with

$$
 \{0\}\cup\{-L^{-1}:0\ne L\in\mathcal L\}
   =\{J^* M J:M\in\mathcal M\}.
$$

Here $J^*$ is the dual map and the double dual is identified by evaluation. All indicated inverses exist. Each alternative characterizes exactly the specified type of equivalence.

### Two observations

A unitary matching coordinate bases is monomial. If it also matches ordinary character bases, the image of the constant column makes the diagonal phase a scalar times a character. Ratios of columns show that every character pulled back along the coordinate bijection is a scalar times a character. Subtract the image of zero from that bijection. All pulled-back characters are now characters, so the bijection is additive because characters separate points. Conversely such affine relabelings carry character bases to character bases.

For a quadratic phase $q$ with flat transform, Fourier translation gives

$$
 \widehat q(s+L(a))=c_a\overline{\chi_{s+L(a)}(a)}\,\widehat q(s).
$$

If $L(a)=0$, flatness forces $\chi_s(a)$ constant in $s$, hence $a=0$. Thus $L$ is invertible and the transform is quadratic with polar $-L^{-1}$. Conversely if $\widehat q$ is a quadratic phase and $q$ is a phase, apply the same argument to $\widehat q$ using Fourier inversion, since the double transform is reflection. This argument needs no assumption on the alphabet of the transformed phases.

### Proof of the criterion

If the coordinate basis is preserved, center at any matched pair of other bases. The first observation gives the affine correspondence. Two modulated character bases on the same coordinates agree precisely when their phases have the same class, as seen from any one matching column. This proves both directions of the first case.

If the coordinate basis moves, center the source at the preimage of the target coordinate basis and the target at the image of the source coordinate basis. Apply the Fourier transform to the centered source. The ordinary character basis becomes coordinate, and the old coordinate basis becomes the character basis on $\widehat A$. The remaining unitary to the target therefore matches these two bases individually and has the form in the first observation.

For any other centered source phase $q$ its transformed columns have entries $N^{-1/2}\widehat q(s-a)$ indexed by $a\in\widehat A$. In the target, ratios of columns in any noncoordinate basis are characters up to scalar. Pulling back by the affine relabeling gives that same property for these translates. Hence every translation ratio of $\widehat q$ is a character up to scalar. Thus $\widehat q$ and $q$ are quadratic by the second observation. As the polar is invertible, the translates run through all character multiples modulo scalars. This transformed basis is exactly $B_{\widehat q}$.

It follows that every target phase after centering is quadratic as well. The affine relabeling acts on polars by its linear part, giving precisely the second formula. Conversely the formula matches all transformed classes by equality of polars. Fourier transformation followed by relabeling and undoing the centerings supplies the required unitary.

For the prime and fourth-root phase constructions the probe statement is finite. With the coordinate frame and a chosen outside column, dephasing takes products and quotients of roots of unity in the same finite group. Thus the criterion can be applied to the data recovered from enriched comparisons with the group coordinates supplied.

## Theorem 3. Additive families, and when the bases are doubly transitive

Suppose both sets of phase classes are subgroups under multiplication. Equivalence then holds exactly when the first case of Theorem 2 holds. For one such family its unitary automorphisms act doubly transitively on the bases exactly when its phases are quadratic and its set of inverse nonzero polars together with zero is additive. Otherwise every automorphism fixes the coordinate basis.

### Proof

Centering leaves each subgroup unchanged. In the moving case its polar set $\mathcal L$ is additive, and the inverse set $\mathcal T=\{0\}\cup\{L^{-1}:0\ne L\in\mathcal L\}$ is additive by the congruence of Theorem 2. The following form of Hua's identity removes the inverse operation. Fix nonzero $P\in\mathcal L$. For $Q\ne0,P$ in $\mathcal L$,

$$
 (P^{-1}+(Q-P)^{-1})^{-1}=P-PQ^{-1}P.
$$

Indeed the sum inside is $P^{-1}Q(Q-P)^{-1}$. It is invertible and belongs to $\mathcal T$, so its inverse belongs to $\mathcal L$. This proves $PQ^{-1}P\in\mathcal L$, also immediate for $Q=P$. Since $P$ is symmetric and the sets have equal size, $P^*\mathcal T P=\mathcal L$. Additivity absorbs the minus sign. Composing $J$ with $P$ in the second case gives the first case by equality of polars.

For a single quadratic family with $\mathcal T$ additive, the same identity gives the second case with $J=P^{-1}$. Thus some automorphism moves the coordinate basis. Multiplication by the phases fixes that basis and acts transitively on the others. Together these actions imply double transitivity. The converse follows from the necessary moving criterion.

## Corollary 4. Vectorial bent maps with both anchors removed

Let $V,W$ be finite-dimensional spaces over $\mathbb F_p$ of positive dimensions. Suppose every nonzero component $vF$ of $F:V\to W$, $v\in W^*$, is bent, meaning the normalized Fourier transform of $\exp(2\pi\mathrm i\, vF/p)$ has constant modulus one. Use all component phases including zero. For two such maps $F,G$, their families are equivalent under a common complex unitary exactly when

$$
 G(\phi(x))=D F(x)+b(x)
$$

for an affine bijection $\phi$ of $V$, an invertible linear $D$ on $W$ and an affine $b:V\to W$. This is extended-affine equivalence.

Indeed the component classes form a subgroup. In the vector space of scalar functions modulo affine functions the map $v\mapsto[vF]$ is linear and injective since an affine phase has Fourier support of size one. Equality of phase classes is precisely equality modulo affine functions, by evaluating the scalar factor at zero. By Theorem 3 the two images agree after an affine change of input. The resulting invertible change of component coordinates is dual to some $D$, and the remaining components are affine. Conversely the displayed identity identifies the phase sets up to that relabeling.

For $p=2$ with coordinates named and $|V|>2$, take $u$ constant and use just the columns for a basis of $W^*$ with character index zero. The real probes of Theorem 1 read $F(x)-F(0)$ for all $x\ne0$ in $(|V|-1)\dim W$ questions. The equivalence conclusion itself fixes neither the coordinate nor the ordinary Walsh basis.

**An explicit separation.** On $V=\mathbb F_2^h\times\mathbb F_2^h$, $h\ge3$, compare the scalar maps

$$
 x\cdot y,\qquad x\cdot y+y_1y_2y_3.
$$

Both are bent. Summing over $x$ against the character indexed by $(a,b)$ leaves just $y=a$ with factor $2^h$, giving modulus one after normalization. Their degrees are two and three in squarefree Boolean normal form. This form is unique by induction splitting on the last bit. Invertible affine substitution preserves degree by substitution in both directions, and addition of affine terms preserves degrees above one. Thus no unitary matches the families, although every original projector comparison agrees. In fact the first family acts doubly transitively on bases through its automorphisms by Theorem 3, whereas in the second the coordinate basis is fixed. The cubic phase fails the quadratic ratio test by translation in $y_1$.


# Two triangular transversals for tensor comparison

**Theorem.** Fix a finite field $k=\mathbb F_q$. With the algebra and parameters of [the dimension estimate](Geometry.md), ordinary and special-linear three-tensor comparison have a polynomial-time verifier with at most
$$
                         q^{2h}\le q^{4z}
$$
accepting words on positives, and zero on negatives. Smoothness, complete reducibility, supplied generators and bounds on the dimensions of the modes are unnecessary. One can enumerate the candidate words with polynomial delay. Thus polylogarithmic $z$ gives quasipolynomial ambiguity, and $z=O(\log N)$ gives deterministic polynomial time on that domain. In fact the entire search runs in $q^{2h}\operatorname{poly}(N)$ deterministic time, including on negatives that pass the reference-map test.

We use the [basic label algebra theorem](../TensorDeterminantsBeyondTriangularLabels/Basic.md) as a research input, only over its stated **fixed field**. It decides comparison for labels in a fixed translate of $\Lambda^\times$ if $\Lambda$ is a unital matrix algebra commutative modulo its radical, including any specified determinant triple. We use only decisions. An unused dimension allows arbitrary extension determinant on that site, so passage to concise supports costs no choices. Take the full matrix algebra or the two-object construction with reference $f_0$ in the dimension estimate. Algebra operations over fixed finite fields use [Ivanyos and Qiao, Theorem 18](https://arxiv.org/abs/1708.03495).

## 1. Three factors with no permutation choices

Put $J=\operatorname{rad} R$ and write
$$
                 R/J=\prod_i M_{m_i}(\mathbb F_{q^{d_i}}).
$$
Let $I_+, I_-$ be the preimages in $R$ of the strictly upper and strictly lower triangular algebras respectively. They are nilpotent since $J$ and the respective images are nilpotent. Put $U_\pm=1+I_\pm$. Let $\Lambda$ be the preimage of all upper triangular matrices and $B=\Lambda^\times$. Its quotient by its radical is a product of fields.

We have
$$
                     R^\times = B U_- U_+ .
$$
To see this, in a single matrix factor apply upper unitriangular row additions to make all leading principal minors nonzero. At step $j$ the first $j-1$ rows are independent in the first $j$ columns by the preceding minor. If row $j$ does not complete their rank, a later row does, since the first $j$ columns are independent. Add that row to row $j$. Earlier minors are undisturbed. The resulting matrix admits elimination without pivoting and hence is lower unitriangular times upper triangular. This proves $U_+ U_- B$ in the quotient. Invert to obtain the displayed order, and lift across $1+J\subset B$. This elementary factorization works in small characteristic. Compare the related [unitriangular factorizations of Vavilov, Smolensky and Sury](https://arxiv.org/abs/1107.5414).

## 2. The price of a unipotent factor

Let $L$ be the actual rational ordinary label stabilizer of the source. Let $I$ be either of the nilpotent algebras above and $U=1+I$. For **every** $v\in R^\times$,
$$
                    [U:U\cap vLv^{-1}]\le q^h .
$$
Indeed $(U\cap vPv^{-1})_{\rm red}^{\circ}$ has dimension at least $\dim U-h$ by intersection dimension at the identity in the smooth open set $R^\times$, where $P$ is the geometric projected identity component in [the dimension estimate](Geometry.md). The intersection here is taken algebraically. Its reduced identity component is a connected unipotent group defined over the perfect field $k$, hence split, with exactly $q^{\dim}$ rational points. See [Milne, Algebraic Groups](https://www.jmilne.org/math/Books/iAG2022.pdf). Every rational point of $P$ lifts to a rational source stabilizer by [Lang's theorem](https://wstein.org/papers/bib/Lang-Algebraic_Groups_Over_Finite_Fields.pdf), since the fixed-label kernel is the smooth connected group $E^\times$. This proves the inequality.

Every unipotent label in $L$ also has a lift with **all three determinants one**. Given a lift in the finite stabilizer, raise it to an exponent that is one modulo the $p$-part of its order and zero modulo its prime-to-$p$ part. This preserves the label of $p$-power order and kills all determinants. Only existence is needed.

## 3. Computing one representative per coset

We need representatives for $U/(U\cap vLv^{-1})$, with subgroup multiplication on the right. Refine the powers of $I$ to a flag $I=I_1>\cdots>I_{l+1}=0$ with one-dimensional steps and $I I_j+I_j I\subseteq I_{j+1}$. Choose complements $k b_j$. Let $H_j\subseteq (k,+)$ be the image of $vLv^{-1}\cap(1+I_j)$ in $(1+I_j)/(1+I_{j+1})$. Determine membership of every $\alpha\in k$ by the basic test on the source against itself with
$$
           \text{shift }v^{-1}(1+\alpha b_j)v,\qquad
           \text{algebra }v^{-1}(k\,1+I_{j+1})v .
$$
The extra scalar allowed by this algebra is immaterial because dividing the label by a nonzero scalar and rescaling the output preserves the ordinary equation. The resulting shifted unipotent set is exactly the fiber of the given leading coordinate, by $I I_j\subseteq I_{j+1}$.

Fix one representative per additive coset of $H_j$. The matrices
$$
                       1+\sum_j\alpha_j b_j
$$
with each $\alpha_j$ in its representative list form the desired transversal. Multiplication on the right by an element of $1+I_j$ preserves earlier coordinates and translates coordinate $j$ by its leading coefficient. This permits successive reduction, and the first differing coordinate proves uniqueness. All the coordinate lists are computed in polynomial time. Their Cartesian product need never be stored.

## 4. Verification and deterministic search

1. Select $v$ from the transversal for $U_+$ with conjugating element one.
2. **After** this selection, compute the transversal for $U_-$ with conjugating element $v$ and select $u$ from it.
3. Use the basic theorem with shift $f_0 u v$ and algebra $(uv)^{-1}\Lambda (uv)$, retaining the required determinants on the actual maps. Its label domain is precisely $f_0 B u v$.

Every accepted word gives a solution. To see exhaustiveness, write a successful label as $f_0 b u_- u_+$. Reduce $u_+$ to $v$ by right multiplication by an element of $L\cap U_+$. Now write $u_-=u t$ with $t\in U_-\cap vLv^{-1}$. Since $tv=v(v^{-1}tv)$, the last factor is removable on the right by a source stabilizer. Both corrections are unipotent on labels and can preserve all determinants by Section 2. The label left over passes Step 3.

Each transversal has size at most $q^h$, including the second one for **every** first choice. Nonredundant indices give the word bound. Exhaustively traversing these two lists gives the deterministic time bound. There is no assumption of uniqueness of the original three-factor decomposition.

A separate bound comes from full flags in the semisimple quotient. Enumerate representatives for $R^\times/B$ by echelon bases of full flags in the matrix factors, lift them and use the translated basic test. The number of choices is
$$
        \prod_i\prod_{j=1}^{m_i}\frac{q^{d_i j}-1}{q^{d_i}-1},
$$
by the general linear group order. Either full flag enumeration or the two adaptive transversals can be used. The latter can be much smaller when the projected group is large.

## 5. Two examples

For $r\ge3$ take $X(v,u,w)=w(v\wedge u)$ on $k^r,k^r,(\bigwedge^2 k^r)^*$. Every label lifts by acting on both vectors and contragrediently on the exterior square, so $h=z=0$ even for $R=M_r(k)$. All three pair adjoints are scalar. For the first pair, $(av)\wedge u=v\wedge(bu)$ forces $av$ to lie in every plane spanned by $v$ and an independent $u$, by wedging with $v$. Thus $a$ and then $b$ are scalar. For either other pair, setting the two vectors equal forces the same result by alternation. Hence the earlier parameter $t$ of [the two-matrix section](../TensorWitnessesAndEntropy/Slice.md) grows as $r^2-1$ with the first label, while the new codimension vanishes. This holds also in characteristic two.

Conversely on $\sum_{i=1}^r x_i y_i z_i$ the first projected geometric group is exactly the monomial group: the rank-one slices are precisely the coordinate lines, and all monomial label maps lift. Over the algebraic closure the span of these maps is the full matrix algebra, by varying the diagonal entries and permuting. Hence every allowed $R$ has $h=r^2-r$. This family is easy to compare in its displayed form, but the codimension estimate alone does not give a universal small bound.

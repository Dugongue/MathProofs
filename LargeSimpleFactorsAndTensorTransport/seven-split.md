# Determinant transport through large nonsplit simple factors

Let $k=\mathbb F_3$. Write a concise trilinear form as contractions $B_z:U\to Y=V^*$ indexed by $z\in L$. Concise means zero kernel in each mode. In the general case first divide by those kernels. Each positive-dimensional kernel contributes a free sign, since arbitrary invertible maps on it lift independently. Record basis changes throughout.

Use the weighted flags of *Recovering transporter characters inside large canonical flag jumps*. At each jump take successive socles in the category of tight subquotients described below. In each socle keep each isotypic summand together, including all multiplicities. Let $E$ be the center of its algebra of endomorphism pairs intertwining every label. It is a field. Let $a,b$ be the maximum dimensions over these respective fields on the source and target sides.

**Theorem.** The full determinant image of the transporter is recoverable using polynomially many ordinary tensor isomorphism queries over $k$, with query size and additional deterministic work bounded by $2^{O(ab)}\operatorname{poly}(N)$ for table length $N$. In particular $ab=O(\log N)$ suffices. Any ordered pair can be used. An incompatible target profile gives rejection. Empty concise tables are immediate.

## Intrinsic layers

For $P\le U$ set $Y_P=\sum_z B_z P$. Take the largest maximizer of $t\dim P-\dim Y_P$ at each nonnegative rational weight. The sum and intersection inequality for image dimensions gives closure of maximizers under sums and intersections. Applying the inequality to maximizers at increasing weights, comparing their intersection at the lower weight and sum at the higher, gives nesting. Jumps are ties of integer affine functions with slopes and intercepts bounded by the two dimensions. The flag runs from zero to full by conciseness.

At $t=h/l$ use independent blocks from the contraction space with $Ml$ rows and $Mh+1$ columns of blocks, $M>\dim U$ of polynomial size. For any subspace the sum $P$ of its coordinate projections determines its entire image span, the product of $Ml$ copies of $Y_P$. Enlarging to the full product of copies of $P$ maximizes deficiency for this projection sum. The objective is then $M(h\dim P-l\dim Y_P)+\dim P$. Use maximum shrunk subspaces, padding by zero rows or columns as needed and removing added kernel coordinates. For this and full rank blow-ups use [Ivanyos, Qiao and Subrahmanyam, Corollary 1.7](https://arxiv.org/pdf/1512.03531).

For successive steps at a jump let $X,Z$ be the source and target quotients. Both endpoints maximize at the tie. Thus $l\dim Z=h\dim X$ and $l\dim B(R)\ge h\dim R$ for every $R\le X$ by testing the preimage, where $B(R)$ denotes the joint image in $Z$. Call equality tight. The same inequality holds on tight subquotients. Independent blocks with $l$ rows and $h$ columns have no positive deficiency by the projection argument. Obtain an invertible blow-up $D$ with $ld$ rows and $hd$ columns of blocks.

Generate the algebra of all $D^{-1}C$ where $C$ ranges over the same independent block space as $D$. Its invariant subspaces are exactly $R^{\oplus hd}$ for tight $R$. Indeed for an invariant $S$ with projection sum $R$,
$$
hd\dim R\ge\dim S=\dim DS\ge ld\dim B(R)\ge hd\dim R.
$$
Conversely $D$ maps each such product onto the corresponding target product. This description persists on quotients. Moreover any module map $F$ between two such subquotients gives $G=D_2 F D_1^{-1}$ with $GC_1=C_2F$ for every matching block choice. Single-block choices force both matrices block diagonal by spanning images and zero common kernel. Each row and column pair then intertwines the labeled tuples. Subtraction and the same spanning and kernel conditions make all diagonal blocks on each side identical. Conversely every tuple map gives a module map by repetition.

Thus the sum of simple subobjects and its grouping by simple type are intrinsic, independent of the blow-up and transported under any relabeling. Compute this socle as the annihilator in the module of the algebra radical, separate isotypic summands by central primitive idempotents of the semisimple quotient and repeat on the quotient module. Use [Ivanyos and Qiao, Theorem 19](https://opus.lib.uts.edu.au/bitstream/10453/130877/1/main_arxiv_v2.pdf). Schur's lemma and the finite division ring theorem give a matrix algebra over a finite field for each isotypic endomorphism algebra. Its center is accessible by linear equations.

## Recovering just a permutation

Over a splitting field each such summand gives paired blocks indexed by embeddings of $E$, the simultaneous eigenspaces for its action. Their dimensions are the dimensions over $E$. A transporter permutes these blocks compatibly with Frobenius. Use both the rational summand and the embedding as part of each point's index.

A prescribed point image is testable along with the original tensors. Mark the relevant subquotients by inclusions and quotient arrows. For an extension $K/k$ force the scalar extension of a map by arrows $v\mapsto v\otimes c$ for a basis of constants $c$ of $K$. Mark the indicated eigenspaces by inclusions. These tests impose exactly the requested images. For points of degree $e$ use a common field model of degree $e$. Later pairs of degrees $e,f$ need only degree $\operatorname{lcm}(e,f)\le ef$. Compatible models can be made by choosing for each prime one field of the largest required prime-power degree, taking its smaller prime-power subfields by Frobenius fixed spaces, and tensoring across coprime degrees only as needed. Use [Shoup's construction](https://www.shoup.net/papers/detirred.pdf) and factoring over finite fields of fixed characteristic to identify the centers. No global compositum is required.

Find one attainable permutation by pinning points successively and retaining feasible images. For source automorphisms with each successive prefix fixed, complete every attainable next image to a permutation by the same procedure. These transversals generate the projected group by the stabilizer chain. There are polynomially many points and tests.

## Signs above a fixed permutation

Order the rational summands within each layer on the source and use matched order on the target. This gives rational flags on $U,Y$ and by duality on $V$. For the third mode intersect $L\hookrightarrow U^*\otimes Y$ with the product flag, first filtering by $U^*$ and then refining each quotient by the flag of $Y$. Each resulting rational label quotient embeds in the product of two rational steps. This works for an arbitrary embedded label space by intersection and projection.

Extend each such quotient separately to the pair field above. Intersect its image with successive partial sums of the split tensor blocks in any source order and matched target order. Each new quotient embeds into a single block of dimension at most $ab$. On the other modes simply refine each rational step by the split blocks of dimension at most $a$ or $b$. All these flags are respected by every lift of the permutation.

For each split quotient $W$ force the induced action on its top line by the exterior multiplication maps $W\times\bigwedge^i W\to\bigwedge^{i+1}W$ starting at degree one. Their images span. In dimension one use the original line, and omit zero steps. Work throughout on underlying ternary spaces, requiring extension linearity by multiplication operators for a field basis. In chosen coordinates each top map is a scalar on $K$. Multiply these scalars by successive bilinear field multiplications on separate ports. If the split adapted frames have matrices $P,P'$ in rational frames, multiply also by $\det(P')/\det(P)$ using a line map pinned to that scalar by the image of one. The result is precisely the determinant of the rational step in its original frames, hence belongs to $k$. Link to a ternary line by the inclusion $k\to K$. Multiply the rational step signs with the analogous flag basis correction over $k$ and pin the desired total signs.

All diagrams use only a fixed number of tensor types. To pack a variable list, use fresh spaces per port linked to originals by identity arrows. Take their direct sum with the action of the coordinate algebra by projections onto individual spaces, fixing the coordinate algebra pointwise by its first basis vector and a shift. Sum the disjoint arrows or bilinear maps of each type, extending by zero. Ordered vector pins use a column map from another fixed space. Duality uses evaluation. This fixed signature reduces by [Chen, Grochow, Qiao, Tang and Zhang, Theorem 4.1](https://arxiv.org/pdf/2306.03135) to ordinary tensor isomorphism. Exterior spaces cost at most $2^{ab}$ each over their fields, giving the asserted bound.

Test all eight signs above the identity, the projected generators and one projected transporter. The identity fiber gives the kernel image. Together with one lift sign per generator it generates the source sign subgroup. Translate by one transporter sign to finish.

## A nonsplit family

For $K=\mathbb F_{3^n}$, $n\ge3$, take
$$
\operatorname{Tr}_{K/k}\big(y(zx+z^9u^3)+vzu\big)
$$
on $(x,u),(y,v),z$. Every nonzero $z$ acts invertibly under trace duality. This is a tight extension of two field multiplication tuples, simple with endomorphism field $K$ since commuting with every multiplication forces multiplication by a constant. There is no labeled complement. Graph maps $P,Q$ would give $zP(u)+z^9u^3=Q(zu)$, impossible by writing linear maps as linearized polynomials and comparing the mixed powers of degrees below $3^n$ in each variable. Thus even the two socle layers separately have split dimensions one.

With $z$ as source any nonzero subspace has full joint image by invertibility, giving a simple slope-two tuple. The transpose is simple too by taking annihilators of a hypothetical tight pair. Hence the rational simple dimensions grow in every ordering, while the theorem applies at constant split dimension. Absolutely simple factors of unbounded dimensions remain outside this guarantee.

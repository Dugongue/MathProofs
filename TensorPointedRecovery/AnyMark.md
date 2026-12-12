# Exact square-root mean time with a marked subspace

**Research draft.** Fix $k=\mathbb F_q$. Treat ordinary three-tensors with three distinguished modes of dimension $n$. A transporter is an invertible triple carrying one tensor to the other. Write the slices as $T(x)$ for labels $x$ in one of the three label spaces.

**Theorem.** Supply a subspace of the label space on each side of dimension $1\le s\le\lceil n/2\rceil$. A uniform deterministic classical algorithm lists all transporters carrying the specified source subspace to the specified target subspace, once each, on every pair. It uses polynomial working space and has mean bit cost
$$
                         q^{n/2}\operatorname{poly}_q(n).
$$
The mean is over a uniform source after maximizing over target, presentations, choice of mode and both marks, which may depend on the source. The time includes preparation and streamed output. Obtaining a mark from an unmarked tensor is a separate question.

## 1. Polynomial recovery at invertible points

At a projective label $[x]$ with invertible slice use
$$
 S=T(k^n)T(x)^{-1},\qquad H=S\cap S^\perp,\quad h=\dim H
$$
with the trace pairing. These spaces are independent of the representative and transform by conjugation. Decline on a noninjective pencil. We claim that except with probability $q^{-n+O_q(\sqrt n)}$, **every** invertible point with $I\notin H$ admits deterministic polynomial-time complete pointed records. This means that a chosen successful source occurrence can be matched against the target list to recover all pointed transporters by polynomial work. In particular an empty target list gives no matches. All caps apply on arbitrary targets.

Fix the label and condition on the invertible slice, so that in an adapted basis the remaining normalized matrices are independent uniform draws. Noninjectivity costs at most $q^{n-n^2}$. With $I\notin H$, the probability of $h>2\sqrt n$ is at most $q^{-2n+O_q(\sqrt n)}$. Use the argument of [joint traces, §3](ShortTraces.md) with a candidate $\lfloor2\sqrt n\rfloor$-space contained in the radical. Its containment alone imposes all the constraints used there.

Take $\epsilon$ from [the rational pencil theorem](../TensorGeometricComparison/Parameter.md), decreasing it to at most one if needed. Take $K$ at least the thresholds there and in [bivector recovery](Wedge.md), with linear probability exponents at least four.

* For $h<K$ use [the invertible point construction, §2](../TensorAllPoints/Operators.md). For a given starting matrix $C$ keep just one eligible triple of polynomials whenever any exists. In the ordered coefficient space through degree $\lceil2\sqrt n\rceil+4$, solve the orthogonality conditions by elimination and take the first three echelon basis vectors giving independent images modulo $B_0$, skipping dependent images. This choice commutes with conjugation. The cited estimates sum over all choices of a bad triple, bounding either projected rank below two or the failure of an independent projected pair to generate together with $C$. They apply to this selection, with the same $q^{-2n+O_q(\sqrt n)}$ failure including the small minimal polynomial event. The scalar radical exception is excluded. Starting choices and projection fibers have bounded size.
* For $K\le h<\epsilon\sqrt n$ apply the rational pencil theorem directly.
* For $\epsilon\sqrt n\le h\le2\sqrt n$ take the forms of [joint traces, §4](ShortTraces.md) on $X=H$. Use [odd characteristic](QuarticOdd.md) or [characteristic two](QuarticEven.md) with $D>16/\epsilon^2$. Since $\binom h2\ge\epsilon^2 n/4$ for large $n$, §3 of the joint trace estimate gives failure at most $4q^{-4n}+q^{-\Omega_q(n^2)}$ per dimension in the original model. Apply bivector recovery to the list. Its own exception is already bounded in the original model and its separation test holds for every nonzero bivector at once.

In each case require verified generation as in the cited constructions. All records include the normalized space and ordered generator data needed for recovery. Summing over dimensions, points and modes proves the claim. The success event is invariant in every presentation.

## 2. Finding a usable point in a large mark

Let $r=\lfloor n/8\rfloor$. Except with probability $q^{-3n+O_q(1)}$ every $r$-space contains an invertible label. For clarity, in [the simultaneous scan argument, §1](../TensorSingerSearch/Singer.md) use $r$ instead of half dimension. All nonzero slices have corank at most $\lceil2\sqrt n\rceil$ except with the stated probability. In any fixed $r$-space expose the first $l=\lceil12\log_2(n+1)\rceil$ basis slices. If their combinations have the requisite pairwise rank distances, [simultaneous shifts, §1](../ExactAverageTensorSearch/Blocking.md) bound the probability all shifts of each further basis slice are singular by $q^{-n+o(n)}$. Use independence conditional only on the first $l$ slices. The union over $r$-spaces costs at most
$$
                4q^{r(n-r)+(-n+o(n))(r-l)}=q^{-\Omega(n^2)}.
$$
On this event an $s$-space with $s\ge r$ contains at least $(q^s-1)/(q^r-1)$ invertible projective labels by averaging over its $r$-spaces.

Let $J$ count invertible projective labels with $I\in H$, setting $J=0$ for a noninjective pencil. Then $\mathbb E[J(J-1)]=O_q(1)$. For two distinct points expose their slices first. On the event counted they are invertible and linearly independent, so their inverses are linearly independent too. Each of the other $n-2$ basis slices must pair to zero with both inverses. These independent conditions cost $q^{-2(n-2)}$ and there are fewer than $q^{2n}$ ordered pairs.

Consequently for fixed $C$ the probability that any mark of dimension $s\ge n/2-C\sqrt n$ lacks a successful point from §1 is at most
$$
                     q^{-3n/4+O_{q,C}(\sqrt n)} .
$$
Indeed outside the earlier exceptions it would require $J\ge q^{3n/8-C\sqrt n}$, and the factorial moment applies simultaneously to all marks. The three modes cost only a constant factor.

## 3. Search and completion

In this large range scan the source mark for one successful point and fix one successful occurrence. Scan every point of the target mark for matching occurrences. Recover the maps, verify them on the full input, and filter by the subspace constraint. Every solution sends the chosen source occurrence to a tried occurrence. Remove duplicates locally at each target point, since a given map fixes the image of the chosen source point. The cost is at most $q^s\operatorname{poly}_q(n)$.

For $s<n/2-C\sqrt n$ use the [simultaneous all-point records](../TensorAllPoints/ScalarHull.md). Choose one point of the source mark, allowing singular slices, and compare one successful occurrence against the target mark as above. Use local rescans for duplicate removal. The cost is $q^{s+O_q(\sqrt n)}$ in polynomial workspace, so fix $C$ large enough to absorb the entire overhead. The probability of lacking a source occurrence is at most $q^{-n+O_q(\sqrt n)}$ simultaneously for all such marks.

If the source procedure fails before output, use [deterministic completion, §4](../TensorSpaceAndWidth/LowSpaceSearch.md) and filter its stream. Its full scan costs $q^{n+o(n)}$ only on this exceptional event, giving mean contribution at most $q^{n/4+o(n)}$. Its final simultaneous endomorphism stage has negligible unconditional mean by the cited argument. These bounds include the maximum over targets. Bounded small dimensions can use exhaustive search. This proves the theorem. $\square$

**Consequence for an operator constraint.** Suppose the label map must intertwine supplied operators $A,A'$. If the minimal polynomial of $A$ is reducible, choose a proper nonconstant monic divisor $f$. Then $f(A)$ is nonzero and singular, since the complementary factor also acts nontrivially and their product vanishes. Use the smaller of kernel and image as the mark, checking the corresponding target dimension and filtering the output for intertwining. The choice is polynomial-time over fixed $k$ by finite-field factorization, or one may enumerate monic factors through half the degree within the stated time and space. A single irreducible minimal polynomial can act with large multiplicity and this argument supplies no mark there.

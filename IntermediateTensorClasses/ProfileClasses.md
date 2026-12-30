# Comparing prescribed determinant profiles

Fix a finite field $F$ and a prime $p\mid |F^\times|$. Take determinant values in its cyclic quotient $k=\mathbf F_p$, written additively. For $F=\mathbf F_3$ these are signs. Use the problems of [Subspace coverage in determinant profiles](../TensorDeterminantComparisons/CoveragePlanes.md).

* $A_{r,c}$ asks whether a source automorphism image $L\le V=k^r$ contains a prescribed $c$-space $C$.
* $W_{r,c}$ asks whether the relative profile of two inputs contains $C$. A nonempty profile is $x+L$, so the requirements are $C\le L$ and $x\in L$.

The coordinates are determinant characters on a common comparison of a named bounded-order tensor system. Different demanded values may have different witnesses. A list of relative values of affine dimension $c$ is equivalent to asking for the entire affine span, with translation to the origin. An automorphism list uses its linear span. Take $r,s\ge1$, $1\le c\le r$ for $A_{r,c}$, and allow $c=0$ for $W_{r,c}$. Thus $W_{r,0}=P_r$ tests zero in a relative profile. Target parameters are $s,h$ and the target space and demand are $B=k^s$ and $H\le B$.

**Results.** Sections 1–2 give a finite linear-algebra criterion for all affine reductions among these problems, allowing finite disjunctions. Each positive criterion gives a deterministic polynomial-time many-one reduction on tensor inputs over the same field, with one branch. In particular for $h\ge1$ the exact criterion for

$$
             A_{r,1}\ \longrightarrow\ A_{s,h}
             \quad\text{or}\quad
             A_{r,1}\ \longrightarrow\ W_{s,h}
$$

is

$$
                      h\ \ge\ p^{r-1}-p^{s-h}+1 .
$$

Requiring one prescribed nonzero value on $r$ coordinates can therefore be replaced by requiring full automorphism image on $p^{r-1}$ coordinates. This count is best possible for the stated method. Section 4 gives additional sharp ranges for higher-dimensional demands.

The converses are information restrictions. They use only determinant profiles and do not separate unrestricted many-one degrees.

## 1. A finite criterion

In one affine branch the target direction is

$$
               L'=U+\sum_i A_i L,\qquad A_i:V\longrightarrow B,
$$

with fixed slack $U\le B$. A relative target also has offset $b+fx$ for fixed $b\in B$ and $f$ in the span of the $A_i$. This follows by adding independent linear images of relative and source direction copies, with arbitrary translations and free subspaces. Conversely a relative copy for $f$ can always be added as its direction is already included. For an automorphism source take $x=0,f=0$. An automorphism target has no offset and uses only directions. Relative-to-relative constructions retain an original comparison even if its coefficients are zero, so empty inputs fail.

Relative-to-automorphism processing using just the direction is impossible. At $L=C$ membership changes with the translate when $c<r$. When $c=r$ one must distinguish an empty profile from a nonempty one with the same source. If nonemptiness is promised in this last case simply use $A_{r,r}$ as source. Without the promise $W_{r,r}$ is equivalent to $A_{r,r}$ together with an independent ordinary comparison, by testing nonemptiness separately and conversely adding that independent pair with zero coefficients.

For the remaining three directions put $E=k^s$. Choose a subspace $\Gamma\le V^*\otimes E$ and write

$$
    R\colon\Gamma\to C^*\otimes E,\qquad
    \Gamma_\lambda=\{a\in E\mid\lambda\otimes a\in\Gamma\}
     \quad(0\ne\lambda\in V^*),
$$

where $R$ restricts the first factor. Choose linear maps

$$
       T:C^*\otimes E\to H^*,\qquad
       u:C^*\otimes E\to k,\qquad w:E\to k .
$$

Use $u=0$ for an automorphism target and $w=0$ unless both ends are relative. Require the following conditions.

1. $\dim\ker(TR)\le s-h$.
2. For each $\lambda$ nonzero on $C$ there is $a\in\Gamma_\lambda$ such that, with $z=\lambda\otimes a$, either
   $$
      TRz\ne0\qquad\text{or}\qquad uRz\ne0\ \text{ and }\ w(a)=0 .
   $$
3. For a relative source and each nonzero $\lambda$ vanishing on $C$ there is $a\in\Gamma_\lambda$ with $w(a)\ne0$.

**Theorem 1.** An affine arrow exists exactly when these data exist. The criterion needs no supplied bound on copies, free variables or branches. All its ambient dimensions are bounded in terms of the two problems.

## 2. Proof of the criterion

Take any branch accepting $L=C,x=0$. It must reject every negative input. It also accepts every positive one since increasing $L$ preserves acceptance at zero and $f(L)\subseteq L'$. Write $f=\sum_i w_i A_i$ and, for $\gamma\in U^\circ\subseteq B^*$, form the array

$$
                    z(\gamma)=(\gamma A_i)_i .
$$

Initially take the second factor to have one coordinate per map. Acceptance at $C$ means $H$ and $b$ lie in $U+\sum_i A_i C$, taking $b=0$ at an automorphism target. Thus $\gamma|_H$ and $\gamma(b)$ are linear functions of $Rz(\gamma)$. Call the functions $T,u$ and extend them linearly. On the array space the kernel of $TR$ has dimension at most $s-h$, since its elements come from forms vanishing on $H$.

For $L=\ker\lambda$ the annihilator of $L'$ consists of the $\gamma\in U^\circ$ whose arrays equal $\lambda\otimes a$ for some $a$. On such a form the tested offset has value

$$
                  uR(\lambda\otimes a)+\lambda(x)w(a).
$$

When $\lambda|_C\ne0$ this hyperplane must fail for every offset. If one such $\gamma$ is nonzero on $H$, condition 2 holds. Otherwise the offset must be detected for every $\lambda(x)$, so $uR(\lambda\otimes -)$ cannot be a multiple of $w$ on the space of possible $a$. It is therefore nonzero somewhere on the kernel of $w$. For an automorphism source this just says it is nonzero somewhere, since $w=0$ and $x=0$. When $\lambda|_C=0$ and the source is relative, $R$ kills every such array. An offset outside the hyperplane must still fail, giving condition 3.

Shrink the array space to the span of one witnessing tensor per required projective direction. Its dimension is at most $s$. Choose a basis from the witnesses. All their second factors, including those of the remaining witnesses, lie in the span of the second factors of this basis, by contracting in the first slot. Embed this span in $k^s$ and extend the linear functions as necessary.

Conversely embed $\Gamma$ into $B^*$ so that restriction to $H$ is $TR$. Choose the remaining coordinates injective on $\ker(TR)$, possible by condition 1. Put $U$ equal to the annihilator of the embedded space. Prescribe $\gamma(b)=uRz$ there, with $z$ the array represented by $\gamma$. Extend the coordinate maps $\gamma\mapsto z_i\in V^*$ to all of $B^*$ and dualize to get $A_i$. Take $f=\sum_i w_i A_i$.

This branch accepts $C$ at zero since annihilating $U+\sum_i A_i C$ forces $Rz=0$. For $L$ missing part of $C$ choose $\lambda$ killing $L$ and nonzero on $C$. Condition 2 detects failure on $H$ or on the offset independently of $x$. For a relative input with $C\le L$ and $x\notin L$, take $\lambda$ killing $L$ but not $x$. Condition 3 detects that offset.

Use independent self-comparisons for the $A_i$, one relative comparison for $f$ when needed, freely scaling lines for $U$ and lines with prescribed matches for $b$. A determinant combination can be represented on a named direct sum by repeating spaces with multiplicities modulo $p$ and marking their inclusions. Use [three-character packing](../DeterminantCharacterReductions/ThreeCharacters.md) for at most three coordinates if ordinary three-tensor format is desired. Above three coordinates the systems retain named roles. The criterion is a finite choice independent of input length, with no claim of efficient search in variable parameters.

## 3. One prescribed automorphism value

We first prove a rank estimate for the tensors in Theorem 1.

**Lemma.** Let $y$ range over $k^d$, and take arbitrary nonzero vectors $a_y$ in a common space. Write $q$ for their span dimension and $q+t$ for the span dimension of

$$
                              (1,y)\otimes a_y .
$$

Then $p^d\le q+p^t-1$.

**Proof.** Split a finite nonempty family of nonzero simple tensors into parts with spans in direct sum until no part can be split further. In an indecomposable part the span dimension is at least the sum of the two factor span dimensions minus one.

To see this, use induction from a singleton. Remove one tensor $v\otimes a$ and decompose the others into $l$ parts. The removed tensor is in their span and its expression as a sum over the parts uses a nonzero matrix $M_j$ from each part, since otherwise the original family splits. In particular the two factor spans do not shrink upon removal. Let $V_j,E_j$ be the factor spans within the parts. Let $d_V,d_E$ be the kernel dimensions of the maps summing $\bigoplus V_j$ and $\bigoplus E_j$ into the respective total spans. The block diagonal tensor with blocks $M_j$ has matrix rank at least $l$. Applying the two sum maps gives the removed tensor of rank one, and decreases the rank by at most $d_V+d_E$. Thus $d_V+d_E\ge l-1$. Summing the inductive bounds $\dim V_j+\dim E_j-1$ proves the assertion.

Apply this to the displayed tensors. For each part let $d_j$ be the affine dimension of its set of $y$'s and $q_j$ the span dimension of its $a_y$'s. Its first factor rank is $1+d_j$. With $l$ parts and $D=\sum d_j$ we get

$$
                 q+t\ge D+\sum q_j,\qquad D\le t,\qquad l\le q+t-D .
$$

The second inequality uses $\sum q_j\ge q$, without assuming independence across parts. Counting points gives

$$
 p^d\le\sum_j p^{d_j}\le l+p^D-1
       \le q+t-D+p^D-1\le q+p^t-1.
$$

The middle estimate follows by combining two exponents at a time using $(p^a-1)(p^b-1)\ge0$. The last uses monotonicity of $p^D-D$. $\square$

**Theorem 2.** For $h\ge1$, a prescribed automorphism line in dimension $r$ reduces in the affine model to either target with parameters $s,h$ exactly when

$$
                         p^{r-1}\le h+p^{s-h}-1 .
$$

**Proof.** Normalize the forms nonzero on the given line as $\lambda=(1,y)$ with $y\in k^{r-1}$. Take one witness from Theorem 1 per form. In their span the projection $R$ has rank $q$ and kernel dimension $t$ in the notation of the lemma, so $q+t\le s$ and $t\le s-h$. The lemma gives

$$
             p^{r-1}\le q+p^t-1\le s-t+p^t-1\le h+p^{s-h}-1 .
$$

For sufficiency put $a=\min(s-h,r-1)$. Take an affine $a$-plane of $y$'s and put the same second factor on all its points. Assign each remaining point its own separate basis vector, using $p^{r-1}-p^a+1\le h$ basis vectors altogether. Their tensor span projects under $R$ with kernel dimension exactly $a$. Take $T$ injective on the projection and $u=w=0$. This gives the criterion. Equivalently one tests the prescribed value projected onto the $a+1$ coordinates dual to the span of the plane's forms, and uses one scalar motion test per remaining form. Fill unused coordinates by free lines. $\square$

When $h=0$ the relative target is just $P_s$. One needs and suffices to have $s\ge r$, by [the one-probe bound](../TensorDeterminantComparisons/CoveragePlanes.md) or Theorem 1. For $s=h=r\ge2$, Theorem 2 gives only the binary plane exception $p=r=2$. For $p=2,r=3$ a target with $s=4$ works at $h=1,2,3,4$, whereas at $s=3$ only $h=1$ works.

## 4. Higher-dimensional demands

Put $d=r-c$ and $a=s-h$. Assume $c>0$.

**Theorem 3.** For an automorphism source and either target, if $0\le a\le d$ it is necessary that

$$
                     h\ge c(p^d-p^a+1).
$$

It is also sufficient when $a=d$, or when $a<d$ and every positive number among $a,d-a$ is at least $c$. For $a=0$ and $0<d<c$ equality is impossible.

**Proof.** Split $V^*=C^*\oplus k^d$ using an extension of a basis. For each basis vector $e_i$ of $C^*$ take the witnesses of Theorem 1 for $(e_i,y)$ with all $y\in k^d$. Write $q_i,t_i$ for the projection rank and kernel dimension of their span under $R$. The lemma gives $q_i\ge p^d-p^{t_i}+1$. The $c$ projected spans form a direct sum. With $t=\max t_i\le a$ the total dimension therefore satisfies

$$
        s\ge\sum_i q_i+t\ge c(p^d-p^t+1)+t\ge c(p^d-p^a+1)+a .
$$

For sufficiency take one block $C^*\oplus k^a$ in $V^*$, with the last $a$ coordinates of the complement chosen as the $k^a$ part. Give every form there nonzero on $C$ a common second factor. The span of these witnesses projects with kernel dimension $a$. This handles all forms when $a=d$.

Otherwise split $k^d=k^{d-a}\oplus k^a$. Identify each nonzero-dimensional summand with a field over $k$, and choose linear injections $j_1,j_2$ of $C^*$ into the respective fields, omitting the second for $a=0$. Add graph subspaces

$$
       \{(x,z_1j_1(x),z_2j_2(x)):x\in C^*\}
$$

for each $z_1\ne0$ in the first field and every $z_2$ in the second, with the same omission. These $p^d-p^a$ graphs cover every remaining form since multiplication by a nonzero field element is bijective. Assign a new independent second factor per graph. On each graph $R$ is injective, so its total rank is $c(p^d-p^a+1)$. Choose $T$ injective there and $u=w=0$. This proves sufficiency without changing the tensor field.

For the strict assertion suppose $a=0$, $s=h=cp^d$ and $0<d<c$. Now $R$ is injective and each projected span used above has rank exactly $p^d$. Write its second factor span as $E_i$. We have

$$
                        R\Gamma=\bigoplus_i e_i\otimes E_i .
$$

Using the forms $(e_i+e_j,y)$ and the lemma with kernel zero shows that $E_i\cap E_j$ has dimension at least $p^d$. Thus all $E_i$ equal one space $E_0$ of dimension $p^d$. The inverse to $R$ on $C^*\otimes E_0$ has last $d$ coordinates giving operators $M_j(x)$ on $E_0$, linear in $x\in C^*$. Indeed their values on $v$ are the last coordinates of $R^{-1}(x\otimes v)$. They lie in $E_0$ because the original basis-direction witnesses span $\Gamma$ and all have second factors in $E_0$.

For each $x\ne0$ the witnesses for $(x,y)$ supply a nonzero common eigenvector of these operators for each eigenvalue list $y\in k^d$. They are independent by the lemma at kernel zero, hence a basis. The polynomial

$$
                   \operatorname{tr}\prod_{j=1}^d M_j(x)^{p-1}
$$

has degree at most $d(p-1)$, is zero at zero, and equals $(p-1)^d\ne0$ in $k$ at every other point. This is impossible. A nonzero constant times the indicator of $x\ne0$ has unique reduced polynomial that constant times $1-\prod_{i=1}^c(1-x_i^{p-1})$, of degree $c(p-1)$. Uniqueness follows by univariate interpolation successively in the variables, and reduction modulo $x_i^p-x_i$ never increases degree. $\square$

**First strict example.** Over binary signs $A_{3,2}$ reduces to $A_{5,5}$ but no smaller full-image test by this method. Necessity follows from Theorem 3. To see sufficiency take $C^*=k^2$ and independent second factors $u,v,w$. For the three nonzero $x=e_1,e_2,e_1+e_2$ take $v_x=v,w,v+w$ respectively. Use

$$
            (x,0)\otimes(u+v_x),\qquad (x,1)\otimes v_x .
$$

Their projections span the five dimensions generated by $e_i\otimes u$ and $x\otimes v_x$ for these three $x$. The sole projected relation, summing all six tensors, lifts because $\sum_x v_x=0$. This gives injective $R$, as required. The same construction works for $W_{5,5}$ as target.

**A contrast for relative profiles.** For any relative-to-relative reduction $s-h\ge r-c$. Indeed the branch accepting $C$ must require $b+fx\in L'$ exactly for $x\in C$ at that direction. Thus $V/C$ injects into $B/L'$ and $H\le L'$. For $h\ge c$ this bound suffices by appending $h-c$ free coordinates to the demand and setting all remaining coordinates to zero. For $c=1,h=0$, the exact threshold is instead $s=2r-1$ by the one-probe coverage theorem. Consequently the relative line source also has a complete explicit order to all relative targets.

## 5. Adaptive decision by small probes

Here a probe tests one zero-value condition with $b$ output coordinates, allowing a finite disjunction of affine branches within it. The procedure may select later probes from earlier answers, and make any Boolean decision on the transcript. It sees no other information. Use the convention of [Affine determinant probes](../TensorDeterminantComparisons/AffineProbes.md) that a relative probe retains nonemptiness. The following exact deterministic worst-case costs hold.

| Source test | Probe width | Number of probes |
|---|---:|---:|
| $A_{r,c}$ | $1$ | $(p^r-p^{r-c})/(p-1)$ |
| $W_{r,c}$ | $1$ | $(p^r-1)/(p-1)$ |
| $A_{r,c}$ | $1\le b\le r-c+1$ | $(p^r-p^{r-c})/((p-1)p^{b-1})$ |
| $W_{r,0}$ | $1\le b\le r$ | $\lceil (p^r-1)/(p^b-1)\rceil$ |

All upper bounds are nonadaptive conjunctions. They yield many-one reductions to the indicated number of independent instances. A direction-only probe targeting a prescribed single nonzero vector can also use $A_{b,1}$ in place of a shifted $P_b$.

**Upper bounds.** For each projective form $\lambda$ nonzero on $C$, ask that $\lambda(L)$ contain one. These tests together are equivalent to $C\le L$ by hyperplane separation. For relative coverage also require that $\lambda(x+L)$ contain zero for every nonzero projective form vanishing on $C$. Once $C\le L$, these forms include all obstructions to $x\in L$. Retain a relative copy with coefficient zero in motion tests to reject empty inputs.

For wider automorphism tests choose one representative $\theta$ of each projective form on $C$. Its extensions form an affine space of dimension $r-c$. Partition it into parallel affine $(b-1)$-planes. For each part project $L$ to the $b$ coordinates given by a basis of the span of that part. Demand the projection of a vector $v\in C$ with $\theta(v)=1$. This is equivalent to all motion tests in the part since normalizing the forms in its span nonzero at $v$ recovers exactly that part.

For $W_{r,0}$ cover $V^*$ by $b$-spaces and test zero in each projection. The case $r=b$ uses one space. For $d=r-b\ge b$ split off the first $b$ coordinates and identify the last $d$ with $\mathbf F_{p^d}$. Choose a linear injection $j$ from the first space into this field. The $p^d$ graphs of $x\mapsto z j(x)$ cover all points with $x\ne0$. Recurse on the last $d$ coordinates, using
$$
              (p^r-1)/(p^b-1)=p^d+(p^d-1)/(p^b-1).
$$
For $0<d<b$ quotient by a $(b-d)$-space. In the $2d$-dimensional quotient the lines over $\mathbf F_{p^d}$ cover, and their preimages give the required $p^d+1$ spaces.

**Lower bounds.** Follow the path of the full profile $V$. For every projective $\lambda$ nonzero on $C$ use the negative input $\ker\lambda$. For relative coverage also use, for each projective $\lambda$ vanishing on $C$, one nonzero translate of $\ker\lambda$. Every such input must differ from $V$ on some probe along the path.

A probe rejecting $V$ cannot distinguish any of these inputs. Otherwise fix one branch accepting $V$ and quotient out its free slack. Write its linear maps as $A_i:V\to k^b$ in output coordinates, with fewer coordinates allowed after quotienting. If the probe distinguishes the chosen input for $\lambda$, this branch fails there. Hence

$$
                        \sum_i A_i(\ker\lambda)\ne\sum_i A_i(V).
$$

Indeed its offset at zero already belongs to the larger sum, and any extra relative offset is also in that sum. Some output form kills the smaller sum but not the larger. Its array on the $A_i$ is therefore $\lambda\otimes a$ with $a\ne0$. These arrays lie in a space of dimension at most $b$. Arrays with independent first factors are independent, so all forms distinguished by the probe lie in one $b$-space. At width one this gives one projective form at most. For relative zero all projective forms must be covered. For automorphism inputs the separating output form can always be chosen to take value one on the fixed branch offset, since that offset lies outside the smaller sum on failure. There are at most $p^{b-1}$ such forms, each determining at most one projective $\lambda$ by its array. This proves the table, even with disjunction and adaptivity.

These are probe counts. The individual affirmative constructions use determinant data on actual systems. No lower bound here applies to a reduction that uses other information from tensor entries.

## 6. Asking for independent values without specifying them

Consider a different direction problem $R_{r,c}$, with $1\le c\le r$. Ask whether there are $c$ automorphisms whose $r$-coordinate determinant vectors are linearly independent. Equivalently $\dim L\ge c$. On a pair of objects the version asking for $c+1$ affinely independent comparison values is equivalent to $R_{r,c}$ together with an independent ordinary comparison. Indeed, test the direction and nonemptiness. Conversely add the independent comparison with zero weights to the self-comparison.

**Theorem 4.** There are deterministic many-one reductions

$$
 A_{c,c}\ \le\ R_{r,c}\ \le\ A_{r(c-1)+1,1},
 \qquad
 R_{r,c}\ \le\ A_{\binom r{c-1},\binom r{c-1}} .
$$

In particular $R_{r,1}$ is equivalent to the single motion test $A_{1,1}$. For $c=2$ the two displayed upper dimensions $r+1$ and $r$ are both optimal for one affine branch to the respective types of target. In contrast, with finite affine disjunctions $R_{r,c}$ and $A_{c,c}$ simulate each other. The disjunction statement concerns that model alone.

**Proof.** Padding by zeros gives the lower arrow. Identify $V$ with $E=\mathbf F_{p^r}$ over $k$. Use the space of linearized polynomials

$$
 \mathcal G=\left\{\,z\longmapsto
           b z^{p^{c-1}}+\sum_{i=0}^{c-2}a_i z^{p^i}:
            a_i\in E,\ b\in k\,\right\}.
$$

Its dimension is $r(c-1)+1$ by the root bound. On independent self-copies use the linear maps $v\mapsto [g\mapsto\ell(g(v))]$ to $\mathcal G^*$ for a basis of $\ell\in E^*$. The annihilator of the resulting image consists exactly of the maps $g$ killing $L$. Demand the single nonzero functional reading $b$. If $\dim L\ge c$ no nonzero $g$ kills $L$ by its degree. If $\dim L<c$, extend $L$ to a $(c-1)$-space and kill its basis with $b=1$. The square linear system over $E$ for the $a_i$ is invertible because a nonzero homogeneous solution would have at least $p^{c-1}$ roots and degree at most $p^{c-2}$. For $c=1$ just take $g(z)=z$. This proves the first upper bound. In fact on positive instances the image is full, so one can demand any subspace containing the functional reading $b$. The extension field occurs only in specifying fixed linear maps on the character coordinates.

For the full-image test use the output $\bigwedge^{r-c+1}V$ with copies mapped by $v\mapsto v\wedge u$ for a basis of $u\in\bigwedge^{r-c}V$. The quotient by the resulting image is $\bigwedge^{r-c+1}(V/L)$ by a basis adapted to $L$. This vanishes precisely at the required rank.

For a single affine branch to $A_{s,1}$ write the test as $z\in U+\sum_i A_i L$ with $z\ne0$. For every $(c-1)$-space $D$ there must be a form $\gamma$ killing $U+\sum_i A_iD$ with $\gamma(z)=1$. The common kernel of the $\gamma A_i$ must equal $D$, since otherwise some $c$-space fails. Different $D$ therefore need different forms, giving

$$
                    p^{s-1}\ \ge\ {r\brack c-1}_p ,
$$

where the right side counts these subspaces. More generally, count projective forms nonzero on the whole demand, meaning those not annihilating it. For $A_{s,h}$ this gives

$$
                  \frac{p^s-p^{s-h}}{p-1}\ \ge\ {r\brack c-1}_p.
$$

For $W_{s,h}$ use $\min(s,h+1)$ in place of $h$ since the demand is enlarged by at most the one offset vector. When $c=2$ the right side is $(p^r-1)/(p-1)$. Thus in one branch exactly the following possibilities occur.

* $s=r$ and $h=r$ for an automorphism target, or $s=r$ and $h\ge r-1$ for a relative target. Use the exterior construction, adjoining an offset outside the demanded hyperplane when $h=r-1$.
* $s\ge r+1$ with any allowed $h$. Use the linearized polynomial construction and free padding. For $h=0$ take the prescribed functional as the offset.

Finally a rank of at least $c$ is equivalent to some projection onto $c$ coordinates being onto. A disjunction over these projections uses only $A_{c,c}$. For example $R_{r,2}$ fits $A_{3,1}$ in this model by the triangular full-plane test, while for $r>2$ it needs more coordinates in one branch. Conversely a coverage problem reducing to $R_{r,c}$ by affine disjunction already reduces to $A_{c,c}$ by one affine branch. Take a branch passing at the minimal demanded subspace and a coordinate projection witnessing its rank there. The projected branch still rejects every negative input and by monotonicity accepts every positive one. This last assertion uses an automorphism source, or a promised nonempty relative source with the same direction-only predicate. $\square$

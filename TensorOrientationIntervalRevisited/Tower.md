# Semilinear determinant comparison over extension towers

## The degree-set theorem

Fix a finite field $F=\mathbb F_q$ and put $K_s=\mathbb F_{q^s}$, $\sigma(a)=a^q$. Use one explicit dense trilinear form on three independent spaces on each side. A comparison consists of $g_i=A_i\sigma^k$ with the **same** exponent in all three slots and

$$
 S(g_1x,g_2y,g_3z)=\sigma^k(T(x,y,z)).
$$

Test the first $j$ determinants of the underlying $F$-linear maps for equality to one, $0\le j\le3$. Denote this problem at degree $s$ by $N_j(s)$. We may require concise inputs with local centroid of residue $K_s$, as in the [original norm questions](../TensorIsomorphismInterval/TraceNorms.md). The reductions below in fact accept unrestricted source forms and produce concise scalar-centroid targets. In the restricted language check the original family before applying the reductions. For concise tensors the centroid is commutative, and the dimension of the $q^s$-power fixed algebra counts its residue factors. In the one-factor case the stable image of iterated $q^s$-power maps has dimension the residue degree, since these powers eventually kill the nilpotent radical and act bijectively on the quotient. This gives polynomial recognition. Conciseness itself is a flattening rank test.

Degrees may vary over any fixed nonempty set $D$ recognizable in polynomial time on unary inputs. Input field data are explicit over the fixed base, with size at least the extension degree and a common presentation on the two sides. In the ternary case put $a=\min_{s\in D}v_2(s)$. Then under deterministic polynomial-time many-one reductions

$$
                    N_j(D)\equiv_m N_j(2^a).
$$

In particular the triples with all three tests give the following consequences.

* Any set containing an odd degree gives exactly ternary special-linear comparison $P_3$.
* All even degrees together give precisely candidate 19, $N_3(2)$. Even a set containing no degree two, such as degrees congruent to six modulo eight, gives that degree if its minimum valuation is one.
* $N_j(2^{a+1})\le_m N_j(2^a)$. No strict descent or stabilization of this chain is asserted.

These are comparisons of problems **over a fixed base with different coefficient extensions**. They are not claims of linear descent over an unchanged coefficient extension. Nor do they identify multiple unrelated Frobenius choices on an unbounded list of blocks.

## A sign correction on a line

We first explain how to use [the six-cycle construction](../TensorDeterminantsOnCubes/Cycles.md) for a system of named spaces and maps over a fixed $K_r$ with a common semilinear exponent. It is defined by base-field coefficients apart from the actual supplied terms and commutes with Frobenius. For each proposed $k$ it therefore compiles the linear comparisons from the conjugated source to the target. Its output slot maps have linear-part determinants

$$
              t_i^N\prod_b(\det A_b)^{w_{ib}},\qquad \prod_i t_i=1,
$$

where the $w_{ib}$ are assigned integer weights on names and $N$ is the cube side. Every named comparison extends with all $t_i=1$. Take $q-1\mid N$, and $N$ even. The scalar term disappears under the norm to $F$.

On a space of dimension $d$ over $K_r$, the underlying determinant of $A\sigma^k$ is

$$
      \operatorname{Norm}_{K_r/F}(\det A)\,(-1)^{(r-1)kd}.
$$

This follows by restriction of scalars and the cyclic permutation of a normal basis. The Frobenius term is trivial on the even output sides. It may be nontrivial on the input. When $q$ is odd and $r$ even, choose a fixed nonsquare $\omega\in K_r$ and name a line carrying the bilinear form $\omega xy$ into the based scalar field. In the semilinear convention the based line with its unit uses $\sigma^k$. The change $h\sigma^k$ on the extra line must satisfy

$$
             h^2=\omega^{q^k-1}.
$$

Both choices of $h$ have norm $(-1)^k$. Indeed one choice is $\omega^{(q^k-1)/2}$, the norm of a nonsquare is a nonsquare in $F$, and $\operatorname{Norm}(-1)=1$ for even $r$. Hence putting weight $d$ on that linear-part determinant restores precisely the missing sign. In other cases no correction is necessary. All coefficient choices here are over a fixed field.

Consequently one can encode up to three simultaneous monomials of underlying determinants of a named system in one ordinary-format semilinear cube with the corresponding first slots tested. For fixed fields reduce weights modulo $q-1$. The cube has scalar pair adjoints and singular contractions in all three directions. Choosing the output sides even is harmless even at $q=2$.

## Descent to any fixed divisor

Let $r\mid s$ with $r$ fixed. Work over $K_r$ and name $K_s$ as a unital algebra, its three modules $K_s^{n_i}$ with their scalar actions, and the tensor as a $K_s$-valued multilinear map. Take restrictions of scalars on source and target in identical bases. The named maps have orders bounded by four. Tensor-product spaces with their canonical bilinear maps reduce this to terms of order at most three, uniquely forcing the induced maps on products. Assign auxiliary roles weight zero.

Every common $K_r$-semilinear comparison acts on the algebra by a field automorphism fixing $F$, hence by some $\sigma^k$ on $K_s$. On all modules the action equations impose semilinearity for this very exponent. The tensor equation is the desired one. Conversely each permitted comparison on the original data gives such a diagram comparison by restriction. The three module maps are unchanged as $F$-linear maps, so their required determinants are unchanged. Compile them using the line correction above. In particular no assumption that a traced tensor still has residue $K_r$ is needed.

To choose the fixed subfield inside the input field, solve the $F$-linear equation $x^{q^r}=x$ and enumerate its constant-size solution space to identify a copy of the fixed presentation of $K_r$. An extension basis follows by linear independence over that subfield. Tables and all dimensions remain polynomial in dense input length. Thus $N_j(s)\le_m N_j(r)$ uniformly for all multiples of fixed $r$.

## Ascent of coprime multiplicity

Now fix $r\mid s$ with $b=s/r$ coprime to $q-1$. Extend the coefficients of a $K_r$ instance to $K_s$ and require the **linear parts** of the three original maps to have entries in $K_r$. This does not fix the semilinear exponent. Here is an explicit way to impose it.

For each role $V$ introduce the forced action on $\operatorname{Sym}^q V$, using the standard quotient of a tensor power and a projection. Products are constructed by bilinear maps and the quotient by its linear arrow. The based inclusion of a new copy into that quotient sends basis vector $e_i$ to $e_i^q$. In the symmetric algebra these are independent, and $(\sum a_i e_i)^q=\sum a_i^q e_i^q$. Thus if the original matrix is $A$, the new linear part is $A^{[q]}$ entrywise. All linking coefficients are in $F$, so the same statement holds with a common $\sigma^k$. Repeat on copies of the original dimension $r$ times and identify the last copy with the first by a based identity arrow. This imposes exactly $A^{[q^r]}=A$. These powers are of fixed order, without division by factorials.

The exponent on $K_s$ restricts to an arbitrary exponent on $K_r$, and each allowed exponent downstairs extends. The new underlying determinant equals the old determinant raised to $b$. Indeed the norm on a subfield element is raised to $b$, and the Frobenius signs agree because $(s-1)-b(r-1)=b-1$ is even in odd characteristic, while signs vanish in characteristic two. The power is an automorphism of $F^\times$. The corrected compiler on $K_s$ now gives $N_j(r)\le_m N_j(s)$.

## Arbitrary fixed base

Take the vector $(v_\ell(s))_{\ell\mid q-1}$ for each $s\in D$, with prime indices. There are finitely many coordinatewise minimal vectors by Dickson's lemma. For each minimal vector $u$ put $r(u)=\prod_{\ell\mid q-1}\ell^{u_\ell}$. The problem is equivalent to the **tagged union** of the $N_j(r(u))$. For descent choose a minimal vector dominated by the input vector and use its fixed divisor. In the other direction fix one witness $s_u\in D$ for each minimum. The ratio $s_u/r(u)$ is coprime to $q-1$, so ascent applies. These are reductions for each fixed set $D$, with its finite minima and witnesses hardwired. No algorithm to extract those constants from an arbitrary set recognizer is claimed. For $q=3$ there is one minimum, proving the stated formula.

## A refinement by parity over the ternary base

Fix $s$ and consider $N_3(s)$ restricted to an ordered parity vector $e=(n_1,n_2,n_3)\bmod2$. Then it is many-one equivalent to $N_j(s)$ on unrestricted formats, where

| Number of odd dimensions | $j$ |
|---|---:|
| 0 | 3 |
| 1 | 2 |
| 2 or 3 | 1 |

In fact scalar changes with product one add precisely

$$
 V_e=\{\operatorname{diag}(e)u \mid u_1+u_2+u_3=0\}\subseteq\mathbb F_2^3
$$

to the sign triple, by surjectivity of the norm. For the reverse inclusion in this description, lift the first two signs arbitrarily to field scalars and take the third scalar to be the inverse product. Thus it suffices to impose a matrix $C$ of independent rows with kernel $V_e$. Its rank is the displayed $j$. The corrected compiler gives the forward reduction.

For the reverse reduction choose a right inverse $J$ of $C$ and encode the $j$ input signs $v$ as the three linear-part norm signs $Jv$, including the correction for input Frobenius. Use a rectangular variant of the compiler with side parities $e$. For even $s$ also add the correcting line's linear-part weight $e_i$ in row $i$ to cancel the **output** Frobenius signs. For odd $s$ no such term occurs. The output sign set at each comparison is exactly $Jv+V_e$, meeting zero exactly for $v=0$.

For precision, in the six-cycle proof let the center and leaf totals $d_i$ vary by slot. Add scalar-name leaves independently to prescribe each $d_i$ modulo two. The scalar name has fixed linear part. Equalize the label counts to the same odd $k$ as before. The sides are $d_i+k+2\sum h_j$. For the rank bounds use $d=\max d_i$ in place of the common total, with the cycle separation parameter chosen using $d$. A contraction on the nonlabel part has rank at most $3d+2k$, single-label ranks on restriction differ from the cycle ranks by at most $3d$, and multiple active labels still contribute at least $4H$ in the notation of that proof. Every subsequent recovery uses the same edge pairings, duplicate leaves and incidence pattern. The extra leaves have duplicate labels too. The determinant calculation simply replaces $t_i^N$ by $t_i^{n'_i}$ with the new side $n'_i$. For three odd sides one may equalize all $d_i$ to an even number, giving cubes. This proves the variant without assuming a parity change on a fixed input.

It follows that unrestricted candidate 19 is equivalent under a constant conjunction to its restriction to **odd-sided cubes**. Test each of the seven products for an attainable positive sign by one $N_1(2)$ instance, then apply the all-odd construction. The converse is inclusion. This does not replace the conjunction by a single odd cube.

## Other joint tests at the ternary base

For a fixed binary matrix of rank $j$ acting on the three **underlying** determinant signs, requiring its output to vanish has exactly the same degree as $N_j(s)$ at each fixed $s$. Keep independent rows and compile them, using the line correction when necessary. For the reverse reduction let $C$ consist of the independent rows and encode the old $j$ signs into the three output signs by an arbitrary binary right inverse of $C$. Choose even output sides. Applying $C$ now recovers the desired signs exactly. Combined with descent and ascent this also proves the degree-set theorem for these joint tests. On descent use the rows on the restricted module determinants, and on ascent encode the inverse rows in the target. In particular the six proper subgroup types in the original catalogue have analogues at every extension degree, with only the one-sign and two-sign representatives needed at that degree.

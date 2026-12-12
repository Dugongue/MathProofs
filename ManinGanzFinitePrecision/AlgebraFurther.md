# Universal conjugacy in a finitely generated projective automorphism group

*Research draft. The group argument includes a new proof of the substitution step in the [ordinary isomorphism papers](https://github.com/Dugongue/MathProofs/tree/659e5895540e3c3554dcaa75651b3bc9cb47f9f4/ManinGanzOrdinaryIsomorphism). The geometric conclusions depend on the K3 stabilizer and product construction there. No conjectural arithmetic is used.*

**Proposed theorem.** There is a fixed smooth projective geometrically integral variety $W/\mathbb Q$, simply connected over $\mathbb C$ and of Kodaira dimension zero, with the following properties.

* The full geometric automorphism group $H$ is finitely generated. Every element is defined over $\mathbb Q$. It embeds undistorted in a finite product of rank-two free groups with decidable membership. The word problem takes linear time on words in fixed finite generators.
* A computable sequence of words in those generators defines infinite-order automorphisms $\alpha_i$. Conjugacy among them realizes a universal computably enumerable equivalence relation and comparison with $\alpha_0$ is c.e.-complete. The same holds for conjugacy of their cyclic subgroups. All answers agree over every characteristic-zero field.
* All the $\alpha_i$ are birationally conjugate over $\mathbb Q$. **They are conjugate in every finite quotient of $H$**, hence also in its profinite completion. Universal complexity persists within one profinite conjugacy class.

The group is residually finite but not finitely presented. Finite generation comes from freeing both endpoints of a sequence of quotient relations and using two auxiliary automorphisms to detect the pair of endpoints.

## 1. Elementary paired substitution

This proof replaces the small cancellation step of [the main argument, §3](https://github.com/Dugongue/MathProofs/blob/659e5895540e3c3554dcaa75651b3bc9cb47f9f4/ManinGanzOrdinaryIsomorphism/Ordinary.md). In $F=F(x,z)$ put $X=x^{-1}$, $Y=z^{-1}Xz$, $B=XY$ and $b_j=X^j B X^{-j}$. The involution $\psi(x)=z^{-1}x^{-1}z$, $\psi(z)=z^{-1}$ has $\psi(X)=B^{-1}X$ and $\psi(B)=B^{-1}$. Expanding $(B^{-1}X)^j$ for $j\ge0$ gives
$$
 \psi(b_j)=P_j b_j^{-1}P_j^{-1},\qquad
 P_j=b_0^{-1}b_1^{-1}\cdots b_{j-1}^{-1}.
$$
Both $b_j$ and $\psi(b_j)$ lie in the kernel of the homomorphism $\chi$ on the free subgroup $\langle X,Y\rangle$ taking $X,Y$ to $1,-1$.

**Lemma.** For any finite paired alphabet $\mathcal A$ on letters $p_i,p_i'$ there exist explicit words $W_i\in\ker\chi$ such that $p_i\mapsto W_i$, $p_i'\mapsto\psi(W_i)$ induces an embedding
$$
 \langle\mathcal A\mid \mathcal R\rangle\longrightarrow
 \langle x,z\mid \mathcal R(W)\rangle
$$
for every list of relations $\mathcal R$ on the letters.

**Proof.** Allocate four successive powers of two to each pair of letters, all allocations disjoint and ordered increasingly. In each allocation write $r,s$ for its second and fourth powers and take $W_i=[b_r,b_s]$, where $[U,V]=UVU^{-1}V^{-1}$.

Write $D=\langle\mathcal A\mid\mathcal R\rangle$. Let $\Omega$ be countably many disjoint copies of the regular $D$-set. Each element of $D$ acts as a commutator of two involutions each having infinitely many fixed points and infinitely many transpositions. Indeed all its cycles have the same length $m$, finite or infinite, with infinitely many cycles. Pair them and label each pair by $\mathbb Z/(2m)$ or $\mathbb Z$ so that the permutation acts by $k\mapsto k+2$. Use the two reflections
$$
 U(k)=a-k,\qquad V(k)=a-1-k .
$$
Their product is translation by one, so their commutator is translation by two. Alternate $a=0,1$ across the pairs, giving both involutions the asserted cycle type even for $m=1$. Any two involutions of this type are conjugate in the symmetric group of $\Omega$ by matching their cycles.

Choose permutations $f_j$ of $\Omega$, equal to the identity outside the allocated powers. On $\Omega\times\mathbb Z$ take
$$
 X(v,n)=(v,n+1),\qquad B(v,n)=(f_{-n}(v),n),\qquad Y=X^{-1}B .
$$
Then $b_j$ acts on level $n$ by $f_{j-n}$. At every level $n\ne0$, at least one of $f_{r-n},f_{s-n}$ is the identity. In fact a positive difference of powers of two determines the smaller exponent by its two-adic valuation and then determines the larger exponent. Thus $s-n,r-n$ cannot both be allocated powers. The commutator and its partner both act trivially there, since conjugation within each level preserves the identity.

At level zero use for $f_r,f_s$ the involutions giving $p_i$. Choose two involutions of the same type giving $p_i'$. We want the latter as $P_r f_r^{-1}P_r^{-1}$ and $P_s f_s^{-1}P_s^{-1}$ on that level. Prescribe $P_r$ to be any desired conjugator by choosing the permutation at the first power in the allocation, because its inverse occurs exactly once after all earlier choices. Likewise prescribe $P_s$ by choosing the permutation at the third power, without changing $P_r$. Process the allocations in increasing order. All letters and partners now act as desired at level zero.

Finally $Y$ moves down one level at each step, so it is conjugate to $X$. Choose $z$ taking $Y^n(v,0)$ to $X^n(v,0)$ for every integer $n$ and $v\in\Omega$. Then $Y=z^{-1}Xz$. With $x=X^{-1}$ this is a representation of the two-generator group with the substituted relations, since those relations hold at every level. The substituted letters act faithfully as $D$ at level zero, proving injectivity. Only the finite word substitution needs to be effective.

## 2. Universal parameters indistinguishable in finite quotients

Choose a universal computably enumerable equivalence relation $E$ with the class of $0$ c.e.-complete. Take a disjoint union of a universal relation and one having a complete c.e. set as the class of a distinguished point and all other classes singletons, numbering the distinguished point zero. By [Miller's theorem as stated by Nies and Sorbi, Theorem 2.5](https://arxiv.org/pdf/1609.03371#page=4), there is a finitely presented group $G_0$ with computable words $h_i$ for which equality is exactly $E$.

Replace $G_0$ by a finitely presented overgroup $G$ with no nontrivial finite quotient. Take the free product with an infinite cyclic group on $t$. For $t$ and every $ts$ with $s$ a generator of $G_0$, successively amalgamate a fresh copy of [Higman's group](https://research.dial.uclouvain.be/server/api/core/bitstreams/4076568b-a521-413b-b008-e9ff52bc355f/content#page=4) identifying that word with one of its standard generators. These words have infinite order by their $t$ exponent.

For completeness use Higman's relations $a^{-1}ba=b^2$ cyclically on $a,b,c,d$. In the two consecutive relations on $a,b,c$ the group is an amalgam of two Baumslag–Solitar groups over $\langle b\rangle$. Both standard generators have infinite order in each such factor, seen using a translation and dilation on the line. No nonzero power of either outside letter lies in the amalgamated cyclic group, by the same affine actions. Thus $a,c$ freely generate by normal form. The opposite two relations give the same conclusion, so the full group is an amalgam over this free subgroup and all four generators have infinite order. In a nontrivial finite image take the smallest prime $p$ dividing any generator order. All orders are odd by conjugacy to the square. For a generator of order divisible by $p$, the multiplicative order of two modulo $p$ is greater than one, divides $p-1$, and divides the order of the conjugating generator. This contradicts minimality. Hence each amalgamation embeds the previous group, and every finite image of the final group kills all the added groups, $t$, and each $ts$.

Write $G=\langle s_1,\ldots,s_d\mid R_j\rangle$. Recall the paired presentation from [the main argument, §4](https://github.com/Dugongue/MathProofs/blob/659e5895540e3c3554dcaa75651b3bc9cb47f9f4/ManinGanzOrdinaryIsomorphism/Ordinary.md). Take pairs on $a_i$ for $1\le i\le d$, $b_j$ for $0\le j\le d$, and $v$, using primes for partners and $\iota$ for interchange. These $b_j$ are abstract letters independent of the words of §1. For $c_j=b_j'b_j^{-1}$ impose $w=\iota(w)$ for $w$ among $a_i,c_j,b_j^{-1}a_i b_j$. Eliminating partners gives $a_i'=a_i$, $c_j^2=1$ and $[a_i,c_j]=1$, leaving the unprimed $b_j$ free. The resulting factor
$$
 D_0=F(a_i)\times\big(\mathop{\ast}_{j=0}^d C_2(c_j)\big)
$$
is fixed pointwise by $\iota$. In its second factor the words $c_0c_i$ freely generate the even subgroup by free-product normal form.

Let $J$ be generated by $a_i c_0c_i$ and the $R_j(a)$. In the product of the two free groups this is the fibre product over $G$, since it contains the diagonal and its conjugates of all first-factor relators. In particular $J\cap F(a_i)$ is the kernel of $F(a_i)\to G$. Impose $w=\iota(w)$ also for $w=v^{-1}m v$ for every listed generator $m$ of $J$. Writing $\tau=v'v^{-1}$ gives exactly the HNN extension centralizing $J$ in $D_0$, apart from free factors. By Britton's lemma the centralizer of $\tau$ in $D_0$ is precisely $J$. Consequently
$$
 t_i=h_i(a)\tau h_i(a)^{-1}
$$
are equal precisely according to $E$. In any finite image, however, the first-factor kernel maps onto the entire image of $F(a_i)$ because $G$ has no nontrivial finite image. Hence $\tau$ centralizes that image and **all the $t_i$ coincide**.

Apply §1 to this finite paired presentation. The resulting group is
$$
 Q=F(x,z)/\langle\!\langle\psi(B_j)^{-1}B_j\mid 1\le j\le r\rangle\!\rangle,\qquad B_j\in\ker\chi ,
$$
where the $B_j$ are substituted left sides of the relations. Denote the substituted words for $t_i t_0^{-1}$ by $v_i$ and take $v_0=1$. They still realize $E$ in $Q$, and each maps to the identity in every finite quotient of $Q$ by restriction to the embedded group. The use of $G$ with no finite quotients leaves $Q$ itself free to have nontrivial finite quotients.

## 3. A finitely generated full automorphism group

We specify precisely which inputs from the earlier constructions are needed. In [the two-vertex realization, §§2–3](https://github.com/Dugongue/MathProofs/blob/5beae12eb59103a5403d653d1a71af0588a0e282/ManinGanzPointOrbits/RefGroups.md) use
$$
 \Gamma=\langle a,b\rangle,\quad a(t)=t+2,\quad b(t)=t/(1-2t),\quad
 L=\langle x=b,y=aba^{-1},z=a^2\rangle ,
$$
$$
 K=\langle d,d'\rangle,\quad d(t)=t+4,\quad d'(t)=t/(1-4t).
$$
These are free groups on the indicated bases. The available epimorphisms to $K$ are
$$
 q_0(x,y,z)=(d,d',1),\qquad q(x,y,z)=(d'd,1,d).
$$
Here the tuple denotes the images in order. Let $\theta\colon F(x,z)\to K$ take $x,z$ to $d'd,d$ and let $N$ be the kernel of $K\xrightarrow{\theta^{-1}} F(x,z)\to Q$. Put $u_i=\theta(v_i)$. We have
$$
 u_0=1,\qquad u_j u_i^{-1}\in N\iff i\,E\,j,\qquad
 \rho(u_i)\in\rho(N)\quad\text{for every finite image }\rho\text{ of }K.
$$
For the last assertion quotient $\rho(K)$ by $\rho(N)$ and apply §2.

Use the shifts $M_j$ of [the group construction, §§2–5](https://github.com/Dugongue/MathProofs/blob/659e5895540e3c3554dcaa75651b3bc9cb47f9f4/ManinGanzOrdinaryIsomorphism/OrbitGroups.md) for the $B_j$ of §2. Each is an automorphism of $L$ fixing $x,z$, and the image of $(q,qM_j)$ is generated by the diagonal and $(1,\theta(\psi(B_j)^{-1}B_j))$. Indeed in the basis $x,z,t=zx^{-1}yz$, the shift sends $t$ to $D(B_j)^{-1}tB_j$ where $D$ is conjugation of $\psi$ by $zx^{-1}z$ on $F(x,z)$. Taking the third basis element instead to be $(zx^{-1}z)^{-1}t$ gives the displayed pair. This operation is available for every $B_j$ here, since the Schreier generators $b_i$ of §1 lie in the allowed shift subgroup.

Leave $k_0$ free in $K$. For $1\le j\le r$ introduce $\ell_j\in L$ with
$$
 q(\ell_j)=k_{j-1},\qquad k_j=qM_j(\ell_j).
$$
Introduce **two** more inputs $\ell_-,\ell_+\in L$ with
$$
 q_0(\ell_-)=k_0,\qquad q_0(\ell_+)=k_r.
$$
Let $H$ be this group of solutions with componentwise multiplication. Its image on $(k_0,k_r)$ is exactly
$$
 K\times_{K/N}K=\{(u,v)\in K^2\mid vu^{-1}\in N\}.
$$
Each step permits precisely multiplication by elements of the normal closure of its relator. The product of finitely many normal subgroups is their normal join. Moreover every lift of either endpoint to the corresponding extra input is allowed independently.

**Geometric realization.** Use the [simply connected product and levels, §2](https://github.com/Dugongue/MathProofs/blob/659e5895540e3c3554dcaa75651b3bc9cb47f9f4/ManinGanzOrdinaryIsomorphism/SimplyConnected.md) with the two types of paired K3 surface from the two-vertex realization. Omit the pin and take a fresh vertex of type $\phi$ at each endpoint. Its output in $K$ forces the input into $L$ by parity, giving $q_0$. Use fresh vertices for intermediate operations and the same domain tests as in that realization. The curve marks at individual levels distinguish the surface copies, the small diagonals force simultaneous actions, the two-form quadrics force even words, and graphs impose the label comparisons. The product recovery there gives all automorphisms. Every even word is determined by its first-curve action, since the two generating products act there as the free basis of $\Gamma$. All auxiliary inputs are uniquely determined once the $\ell$ variables are chosen, including the reversed steps along a graph of an automorphism. Thus $H$ identifies with the full automorphism group of this $W$, over every characteristic-zero field. Each element is a rational deck solution lifted through the blowups, which preserve simple connectivity and Kodaira dimension zero. The solution-group argument also applies to any replacement geometric construction with this same exact label test and uniqueness of lifts.

**Finite generation and comparison of word lengths.** Begin with $K$ and append the $\ell_j$ in order, then the two additional inputs. Each step has the form
$$
 H'=\{(h,l)\in H_{\rm old}\times L\mid f(h)=q_*(l)\},
$$
where $f$ is a current endpoint and $q_*$ is $q$ or $q_0$. There is a simultaneous section of every endpoint from $K$, obtained by taking $\ell_j$ in $\langle x,z\rangle$ via $\theta^{-1}$, and each extra input via the section $\sigma$ of $q_0$ on $\langle x,y\rangle$. Write $\delta$ for this section into $H_{\rm old}$. Let $s$ denote the indicated section of $q_*$ and $e$ the one killed generator. Then
$$
 H_{\rm old}\longrightarrow H',\quad h\longmapsto (h,s f(h)),
 \qquad
 L\longrightarrow H',\quad l\longmapsto(\delta q_*(l),l)
$$
are homomorphisms. Their images generate since $(h,l)$ is the first lift of $h$ times the second lift of $s f(h)^{-1}l$. As $L$ is generated by $s(K)$ and $e$, each step needs just one new generator $(1,e)$ besides the lifted old generators. In total $r+4$ generators suffice.

The same factorization bounds word length in $H'$ by a fixed constant times $|h|+|l|$, in the old and free group metrics respectively. Indeed both lifting homomorphisms have fixed words for generator images, and $|s f(h)|$ is bounded linearly in $|h|$. Induction gives undistortion in the product of the free groups of the original variables. The group $L$ has index two in $\Gamma$, and the coordinate $k_0$ can be recovered from the first input by a homomorphism. Thus the embedding in a product of copies of $\Gamma$ also has this property. Membership is decided by testing the displayed equations. The factorization gives an effective conversion of admissible tuples to generator words. Conversely a word in the fixed generators can be tested for identity in linear time by free reduction in each of the finitely many coordinates.

## 4. Universal conjugacy inside one profinite class

For $u\in K$ let $\alpha(u)$ have all $\ell_j$ trivial for $1\le j\le r$ and the two extra inputs
$$
 (\ell_-,\ell_+)=(z,\sigma(u)z\sigma(u)^{-1}).
$$
These are allowed since $q_0(z)=1$. They have infinite order. They are conjugate on the product before blowup by acting only at the last triple of K3 surfaces, and so are birationally conjugate over $\mathbb Q$ on $W$.

For an ordinary conjugacy from $\alpha(u)$ to $\alpha(v)$, the conjugator's inputs must satisfy
$$
 \ell_-\in C_L(z)=\langle z\rangle,\qquad
 \sigma(v)^{-1}\ell_+\sigma(u)\in\langle z\rangle .
$$
The centralizer equality follows from free-product normal form. Applying $q_0$ forces the endpoint pair $(1,vu^{-1})$. Conversely when $vu^{-1}\in N$, any completion with $\ell_-=1$ and $\ell_+=\sigma(vu^{-1})$ is a conjugator. Thus actual conjugacy is exactly equality modulo $N$. A conjugacy between the cyclic subgroups cannot reverse their generators since $z$ and $z^{-1}$ are distinguished in the abelianization of $L$. Taking $\alpha_i=\alpha(u_i)$ now gives the claimed complexity, including on words in the fixed finite generators by §3. The c.e. upper bound follows by enumeration of conjugators and the word test.

Write $\Delta\colon K\to H$ for the simultaneous section of both endpoints with the two extra lifts given by $\sigma$. Let $\beta,\gamma$ have the single nontrivial input $z$ at the first and second extra vertex respectively. Then
$$
 \alpha(u)=\beta\Delta(u)\gamma\Delta(u)^{-1}.
$$
Given a finite quotient $\pi$ of $H$, take $\rho=\pi\Delta$. By §3 there exists $n\in N$ with $\rho(u_i)=\rho(n)$. Thus $\pi(\alpha_i)=\pi(\alpha(n))$, and $\alpha(n)$ is conjugate to $\alpha_0$ in $H$. This works in every finite quotient, without any hypothesis that finite quotients extend to the ambient product of free groups. Compactness gives a conjugator in the profinite completion, since simultaneous conjugacy conditions for a finite list of quotients can be met in their joint finite image.

Finally $H$ is residually finite by its embedding in a product of free groups. The [Bridson–Miller conjugacy theorem, Theorem 5.4](https://people.maths.ox.ac.uk/~bridson/papers/BMiller07/BMiller08.pdf#page=21) gives a solvable conjugacy problem for every finitely presented subgroup of such a product. Thus $H$ cannot be finitely presented. This also explains a limitation of this particular geometric method if finite presentation is sought.

No recursive function bounds the shortest conjugator length in the positive instances as a function of input word length. Such a bound and the word test would decide the complete comparison with $\alpha_0$ by finite search. The obstruction persists despite the linear word test and the fact that all finite quotients give positive answers.

# Overlapping primes and an abelian Hall subgroup of the radical

**Theorem.** In [Theorem B](top.md) there is a further uniform $\mathrm{SPP}$ case. Choose a common polynomial cutoff $c\ge b^2+1$ where $b\ge2$ bounds the padded encoding lengths of both groups. Assume a Hall subgroup on primes greater than $c$ in each **solvable radical** is abelian. There is no prime restriction on the quotient and no assumption of coprime or split action on this Hall subgroup. In particular the conclusion holds for an arbitrary abelian radical. More generally all radical Sylow subgroups above the cutoff may be taken cyclic of mutually coprime orders provided they commute in a common Hall subgroup, or the radical can be nilpotent with abelian Sylow groups above the cutoff.

The abelianness condition itself is testable in the signed frames. We give the proof for any fixed comparison $\gamma:J\to J'$ of the radical-free quotients in the model of Theorem A. It determines whether this particular comparison lifts. The permutation projection of Section 3 there then proves the stated result.

## 1. Two groups to compare and their intersection

Write $R$ for the radical of $G$. Put
$$
 N=O_{\le c}(R),\qquad L\in\operatorname{Hall}_{>c}(R),
 \qquad E=N_G(L),\qquad C=C_N(L),\qquad B=E/L .
$$
Use primes on the target data. The solvable cutoff lemma and the Hall selection procedure apply in $R$. They give $NL$ characteristic in $R$ and $L$ a complement to $N$ in $NL$. It follows that $G=NE$ by conjugacy of those complements. Moreover $N\cap E=C$ since the commutators of $N\cap E$ with $L$ lie in $N\cap L=1$. Thus $C$ is identified with a subgroup of $B$ as well. The radical of $B$ is $(E\cap R)/L$ since this subgroup is solvable with radical-free quotient $J$. Its primes are at most $c$.

Obtain generators of $E\cap R$ by the normalizer test in the solvable coordinates. Lift each top generator to $E$ by multiplying a given lift on the left by an element of $N$ using the transporter test there. The preceding factorization ensures success. Thus $E,B$ have known solvable kernels over $J$, with generators, short presentations and section operations by the extension construction. Products and relations in $B$ use the quotient of $E\cap R$ by $L$ for the solvable coordinates.

A comparison inducing $\gamma$ can be adjusted by inner conjugation from $N'$ to carry $L$ to $L'$, hence $E$ to $E'$. For an adjusted comparison we seek
$$
 f:N\to N',\qquad d:B\to B'\ \text{ above }\gamma,
 \qquad h:E\to E'\ \text{ above }d
$$
all isomorphisms, with $h(L)=L'$. Require that $f,d$ carry the two copies of $C$ to their target copies with identical restrictions, and require
$$
 f(e n e^{-1})=h(e)f(n)h(e)^{-1}\quad(e\in E,\ n\in N).
 \tag{1}
$$
These requirements suffice. For $u\in C$, $h(u)$ and $f(u)$ agree modulo $L'$. Since $f(u)$ centralizes $L'$ and the order of $h(u)$ is supported at small primes, the difference is trivial by coprimality. Thus the maps agree on the intersection. The rule $ne\mapsto f(n)h(e)$ is well-defined, multiplicative by (1) and bijective by the inverse rule. Necessity is immediate from restriction.

## 2. A fixed pair of small comparisons

Fix $f,d$ as above. Check the intersection restriction first. Take a presentation
$$
 B=\langle y_1,\ldots,y_s\mid r_1,\ldots,r_m\rangle
$$
with straight-line words. Choose lifts $u_i\in E$ and lifts $u'_i\in E'$ over $d(y_i)$. Test equality of the images of $L,L'$ in $\operatorname{Aut}(N')$, transporting the former by $f$. These are generated abelian groups, so mutual membership on the generators is available. Use the common image $W$ with the two surjections
$$
 j:L\to W,\qquad j':L'\to W .
$$
For each $i$ require that the action of $u_i$ transported by $f$, composed with the inverse action of $u'_i$, belong to $W$. Choose $x_i\in L'$ mapping to this difference and replace $u'_i$ by $x_i u'_i$. This makes the actions agree. These choices are available using the solvable selector. Failures of any of the tests rule out (1).

It remains to find an isomorphism $\alpha:L\to L'$ intertwining the specified conjugations by $u_i,u'_i$, satisfying $j'\alpha=j$, and allowing corrections to the lifts $u'_i$ by elements of $K'=\ker j'$. Conjugation on $L'$ is unaffected by any such correction because $L'$ is abelian. Define
$$
 v=(r_l(u))_{l=1}^m\in L^m,\qquad v'=(r_l(u'))_{l=1}^m\in (L')^m .
$$
Let $D:L^s\to L^m$ be the additive change of these values under left corrections to $u_i$. Define $D'$ likewise. The product rule for a left displacement of a word is addition of the first displacement to the second translated by the action of the first word. Inversion negates and translates by the inverse. This computes the two maps by short word evaluation in additive coordinates. In particular every intertwining $\alpha$ satisfies
$$
 \alpha^m D=D'\alpha^s
$$
where superscripts denote direct powers. Put $K=\ker j$. The necessary and sufficient additional condition is
$$
              \alpha^m v-v'\in D'((K')^s).
 \tag{2}
$$
In fact the correction can then be chosen in $(K')^s$, retaining the matched actions on $N'$. Sending $L$ by $\alpha$ and the $u_i$ to the corrected lifts respects the conjugation and relator equations. These present $E$ together with the presentation of $L$, by the order bound $|L||B|$. The induced map is an isomorphism by its two endpoint maps. Conversely (1) forces any actual corrections after our initial alignment to be in $K'$, proving (2).

## 3. Removing the large-prime variables by an additive diagram

Use the following named finite abelian groups with arrows and marks.

* Use $L$ with the conjugation endomorphisms of the $u_i$, and the arrow $j$ to $W$, marking a generating list of $W$ pointwise.
* Use $L^m$ with the $m$ separate injections from $L$, the quotient arrow to $L^m/D(K^s)$, and the image of $v$ as a marked element there.

Use the matched target data. Injections force the direct power map. Intertwining and the $W$ arrow force it to carry $D(K^s)$ onto $D'((K')^s)$, so the quotient comparison exists uniquely and its mark imposes exactly (2). Construct kernels and quotients by integer congruences and Smith coordinates. The uniform additive diagram theorem in *Exact signed counts for tensors over finite rings and for groups of class two*, Theorem 1(1), applies with no bound on these primes. This gives a signed bit for existence of $h$ at fixed $f,d$. Only homomorphisms and marked elements were needed.

## 4. Order of the tests

The pairs $f,d$ admitting such an $h$ are the restriction and quotient images of the actual comparisons carrying $L$ to $L'$ above $\gamma$. If nonempty they form a coset by inverse and composition. At fixed $d$ test the coset of $f$ in the small-prime solvable comparison problem for $N,N'$. The remaining predicate on $d$ above $\gamma$ again describes a coset, and the small-prime radical lifting theorem with top fixed applies to $B,B'$. The signed predicate at its terminal fibre only calls the preceding fixed procedure. The two uses of the small-prime theorem are at fixed nesting depth. The inner alignment in Section 1 leaves the top comparison unchanged. This completes the proof.

The use of abelianness is precise. It makes the possible changes of the relator vector an additive image independent of the chosen lifts. A nonabelian Hall subgroup need not have that property. In particular this argument covers nonsplit extensions with overlapping primes without inferring the same result for every nonabelian large Hall subgroup.

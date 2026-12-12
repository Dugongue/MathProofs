# When adaptive use of a bilinear oracle adds nothing

This sequel to [Which primes can Manin’s bilinear equations see?](Arithmetic.md) classifies **uniform Turing** reductions over the entire family of rings of $S$-integers of a fixed number field. There is a finite subgroup test. If it fails, the obstruction is unconditional and already occurs for two finite sets of primes. If it passes, under the arithmetic hypothesis below, boundedly many parallel yes-or-no queries suffice. This test is strictly weaker than the one for uniform many-one reduction.

## 1. The subgroup test

Use the notation and proved lemmas of [the first part](Arithmetic.md). Thus $\mathcal H(R_S)$ denotes solvability of integer polynomial systems and $\mathcal B(R_S)$ denotes solvability of literal systems for a fixed nonzero integral bilinear map $B$. Let $M_i$ be the residue fields of its rational centroid after scalar extension to $K$. Place them in a common finite Galois extension $P/\mathbb Q$, respecting the displayed copies of $K$. Put

$$
G=\operatorname{Gal}(P/\mathbb Q),\qquad
H=\operatorname{Gal}(P/K),\qquad
E_i=\{g\in G:gK\subseteq M_i\}.
$$

Test the following condition on this finite group.

> **(T)** For every subgroup $U\ge H$ and every $a\in G$ with $aUa^{-1}\ge H$, if both $aU$ and $Ua^{-1}$ meet every $E_i$, then $aU$ meets $N_G(H)$.

**Theorem 4.**

* If (T) fails there are finite $S,T$ with $\mathcal B(R_S)=\mathcal B(R_T)$ and $\mathcal H(R_S)\ne\mathcal H(R_T)$. No single Turing reduction from the polynomial oracle problem to the bilinear oracle problem works for all $S$.
* Suppose (T) passes and $\mathbb Z$ is Diophantine in each $M_i$. There is a bounded truth-table reduction from $\mathcal H(R_S)$ to $\mathcal B(R_S)$ independent of $S$. It works even when $S$ is noncomputable and includes no prescribed primes. The query bound depends only on the fixed finite group data.

Here a single procedure gets an input system and access to the bilinear oracle for the same $S$. It receives no other information about $S$. A bounded truth-table reduction computes all its queries before seeing any answers and uses a fixed finite Boolean decision rule. By [Bhargava–Burungale, Theorem A and Corollary 1.4](https://arxiv.org/abs/2612.08971), the positive implication applies to totally real $M_i$ and follows in general from abc over the $M_i$. Use of the announced number-field abc result of Alpöge and collaborator is conditional.

**Failure of (T).** As in Section 3 of the first part, label a completely split fibre of $P$ away from the integer $N$ of Theorem 1 by $G$. Take $U,aU$ for the two lifted sets of primes on that fibre. They descend to $K$ by the subgroup containments. Add all primes above $N$ to both sets. For each $i$, elements of $E_i$ in the two indicated cosets carry the first lifted set to the second and conversely. Theorem 1 and its formula (3) give equality of bilinear solvability sets. No automorphism of $K$ takes the first set into the second, as this would require an element of $N_G(H)$ in $aU$. The primitive-element and denominator test of Section 2 of the first part separates their polynomial solvability sets. This proves the negative assertion.

## 2. What one query can test

Identify $S$ with its lift to the primes of $P$ when writing group actions. Such lifts are precisely the left $H$-invariant sets. For $g\in G$ define $A_g S$ by

$$
\widetilde{A_g S}=\{x:gHx\subseteq\widetilde S\}.
$$

In words, a prime of $K$ belongs to $A_g S$ precisely when all its lifts are taken into $\widetilde S$ by $g$. In particular $A_h$ is the identity for $h\in H$, $A_g$ is transport by the inverse automorphism for $g\in N_G(H)$, and

$$
A_g A_h S\subseteq A_{hg}S
\qquad (g,h\in G).
\tag{6}
$$

Call a predicate $Q$ on sets of primes *effectively open and increasing* if it says that some finite set from a computably enumerable list is contained in its argument. These predicates are closed effectively under finite unions, finite intersections, and precomposition with $A_g$, since one prime test after precomposition requires finitely many computable prime tests before it.

**Query lemma.** Under the arithmetic hypothesis of the positive assertion, given any such $Q$, we can compute a single bilinear system whose answer on $R_S$ is

$$
\bigwedge_i\ \bigvee_{g\in E_i} Q(A_g S).
\tag{7}
$$

*Proof.* Write $C$ for the rational centroid. The lifting of its reduced algebra in Section 2 of the first part embeds $\prod_i M_i$ into $C\otimes K$ as a unital $K$-algebra. Choose an integer $d>0$ making the two input matrices of every element of $d\prod_i\mathcal O_{M_i}$ integral over $\mathcal O_K$ in the sense of having entries in that ring. Such a $d$ comes from clearing the finitely many denominators of an integral basis. Localizing shows that $d\prod_i\mathcal O_{M_i,S_i}$ likewise has matrix entries in $R_S$, for every $S$.

For any integer equation system $E$, substitute $X'/d$ for **every** variable, clear denominators in each equation and compile by Section 1 of the first part. This gives two useful implications.

1. If $E$ has a solution over each $\mathcal O_{M_i,S_i}$, the compiled system has a solution over $R_S$. Combine solutions in the product and use their images multiplied by $d$ for the primed variables. The lifted elements satisfy the cleared equations since the embedding is unital. The standard frame and their integral input matrices implement the centroid gates. Every intermediate sum and product has integral entries as well.
2. If the compiled system is solvable over $R_S$, then in each $M_i$ the system $E$ has a solution all of whose entries belong to $d^{-1}\mathcal O_{M_i,S_i}$. This follows by projecting the primed variables and dividing by $d$.

To construct $E$, take an integral primitive element $\alpha$ of $K$ and require $f(t)=0$ for its minimal polynomial. For each finite $F$ in the list defining $Q$, form $u_F$ with principal ideal supported exactly on $F$, using exponents larger than all valuations of $d$ in $K$. Use the representation

$$
u_F=b^{-1}\sum_j a_j\alpha^j,\qquad b>0.
$$

As in Section 4 of the first part, use the Davis–Putnam–Robinson–Matiyasevich theorem to require that the coefficient tuple comes from some $F$ on this list. Impose the conjunction of the integer constraints $I_{M_i}$ from Section 3 there on all integer variables of the representation. Each true integer has integer witnesses for all the constraints, and in any one $M_i$ at least its own constraint is sound. Add

$$
y\sum_j a_jt^j=b.
$$

If (7) holds, choose for each $i$ an appropriate $g$ and $F\subseteq A_g S$. Use $t=g\alpha$ and $y=1/g(u_F)$. These are integral outside $S_i$ by the definition of $A_g$, giving the first implication above. Conversely the second implication yields, independently in each $M_i$, an embedding specified by $t$ and extending to some $g\in E_i$, together with a genuine tuple for a listed $F$. Since $d/g(u_F)$ is integral outside $S_i$, the choice of exponents prevents any cancellation of a required pole by $d$. Hence $g\widetilde F\subseteq\widetilde S$ and $Q(A_g S)$ holds. This proves the lemma.

## 3. Finite reconstruction

For an input polynomial system, let $Q(S)$ mean that it is solvable over $R_S$. This is effectively open and increasing by enumerating solutions over $K$ together with their finite pole sets. It is invariant under $N_G(H)$, since every coefficient is rational.

We specify a finite monoid of operators on lifted sets. For each nonempty subset $D\subseteq G$ stable under right multiplication by $H$, use

$$
L_D X=\{x:Dx\subseteq X\}.
$$

The result is left $H$-invariant. On $H$-invariant arguments $L_H$ acts as identity and $L_{gH}=A_g$. Compositions satisfy $L_D L_E=L_{ED}$, so all products are among the indicated operators. Distinct indices can represent identical functions, which causes no difficulty. Use the profile

$$
v_D(S)=Q(L_D\widetilde S)
$$

where an invariant set is read downstairs when fed to $Q$. Define linear coordinate selection on Boolean vectors by $(T_g v)_D=v_{gHD}$. Thus $T_g v(S)=v(A_g S)$. Every actual profile satisfies

$$
D\subseteq E\ \Longrightarrow\ v_E\le v_D,\qquad
T_hv=v\ (h\in H),\qquad
(T_nv)_H=v_H\ (n\in N_G(H)).
\tag{8}
$$

Call all Boolean vectors satisfying (8) admissible. Each $T_g$ is order preserving, and for every admissible vector

$$
T_gT_h v\le T_{hg}v,
\tag{9}
$$

because $hgHD\subseteq hHgHD$. We use only these finite constraints, with no need to decide which vectors arise from actual sets of primes.

For each Boolean vector $z$ use the increasing Boolean function $F_z(x)=[z\le x]$ and issue the query from (7) with predicate $F_z(v(S))$. Its effective description comes from intersecting the predicates for the coordinates set to one in $z$. There are $2^{[G:H]}-1$ nonempty unions of right-$H$-stable blocks $gH$, so at most $2^{2^{[G:H]}-1}$ queries. For $F=F_z$ the answer is

$$
b_F(v)=\bigwedge_i\ \bigvee_{g\in E_i} F(T_gv).
$$

We show that under (T) the complete answer pattern determines $v_H$ among admissible vectors. Let $v,w$ be admissible with the same answers. For each $i$ we have

$$
\exists g\in E_i: \ v\le T_gw,\qquad
\exists h\in E_i: \ w\le T_hv.
\tag{10}
$$

Indeed the increasing function $F(z)=[v\le z]$ gives answer one at $v$ by taking the identity in each $E_i$, hence also at $w$. Reverse the roles for the second statement.

For any choices $g,h$ satisfying the respective inequalities in (10), even with different indices, (9) gives $v\le T_{hg}v$. More generally if $v\le T_kv$ then $v=T_kv$, because iteration and (9) give

$$
v\le T_kv\le\cdots\le T_k^{\,r}v\le T_{k^r}v=v
$$

for $r$ the order of $k$. The penultimate inequality follows by induction using monotonicity and (9) on $v$. Consequently $U=\{k:v=T_kv\}$ is a subgroup containing $H$. Indeed two such elements give $v\le T_{k\ell}v$ by (9), and a multiplicatively closed subset containing the identity in a finite group is a subgroup.

Fix one valid $g=a$ and one valid $h=b$. Then $ba\in U$. Every valid $g$ belongs to $b^{-1}U=aU$, and every valid $h$ belongs to $Ua^{-1}$. These cosets meet every $E_i$. Also $aUa^{-1}\ge H$. Indeed $w_D=w_{HD}$ follows from $T_1w=w$. For $s\in H$ we have $HsaHD=HaHD$, so $T_{sa}w=T_aw$ and $v\le T_{sa}w$. Hence $bsa\in U$ and $a^{-1}sa\in U$.

By (T) take $n=au\in N_G(H)$ with $u\in U$. Then

$$
v=T_uv\le T_uT_aw\le T_{au}w.
$$

Taking coordinate $H$ and using (8) yields $v_H\le w_H$. Interchanging $v,w$ gives equality. Thus one may enumerate all admissible vectors with the observed pattern and return their common $H$-coordinate. At least the actual profile occurs. All Boolean functions, constraints and the final decision table are finite and depend only on the fixed group data. This proves Theorem 4.

## 4. A strict separation with totally real fields

Let $K$ be generated by a root of $x^3-4x+1$. The polynomial has no rational root, and its discriminant $229$ is positive and nonsquare. Its splitting field $P$ is totally real with group $S_3$. Take $B$ to be multiplication on $\mathcal O_P$ in an integral basis. As in Section 5 of the first part every $M_i$ can be identified with $P$ over $K$. In particular each $E_i=G$, and none of the fields is good in the sense of Theorem 2, since $K$ is nonnormal.

Now $H$ has order two and is maximal in $S_3$. For $U=H$, the containment $aUa^{-1}\ge H$ forces $a\in N_G(H)$. For $U=G$, the coset contains the identity. Thus (T) passes. The totally real case of Bhargava–Burungale supplies each $D(M_i)$ without abc. This gives a single bounded truth-table reduction over **all** $S$, while Theorem 2 excludes a single many-one reduction even over finite $S$. The separation is about using the same procedure for an entire family. At every fixed $S$ the individual problems remain many-one equivalent by Theorem 3.

**In this example exactly three parallel queries or exactly two adaptive queries are needed in the worst case.** Put $D=G\setminus H$, the other double coset. Write $p=v_H$, $q=v_D$ and $r=v_G$ so $r\le p,q$. Since $E_i=G$ for all $i$, (7) takes the disjunction over all translates. For $g\in H$ the pair of coordinates $(p,q)$ of $T_gv$ is unchanged. For $g\notin H$ it is $(q,r)$ because $HgH=D$ and $HgD=G$. The latter equality follows since $gD$ is the complement of $gH$ and its two left $H$-translates omit disjoint cosets. The three query predicates $p$, $q$ and $p\wedge q$ therefore return

$$
p\vee q,\qquad q,\qquad p\wedge q .
$$

If the middle answer is zero, output the first. If it is one, output the third. One can make the middle query first and request only the needed other answer.

For the matching lower bound, use four finite sets with all primes over $N$ in common. At one additional completely split rational prime take the lifted patterns

$$
\varnothing,\qquad H,\qquad D,\qquad G
$$

in this order, with no other primes. The bilinear solvability sets form an increasing chain by Theorem 1, since a translate of $H$ fits inside $D$. Fix the polynomial system specifying a primitive root of $K$ and the inverse of a generator of a principal power of the prime corresponding to $H$. As in Section 2 of the first part this uses only integer coefficients. Since $\operatorname{Aut}(K)=1$ the root has only one choice in $K$, so the answers are $0,1,0,1$. For this fixed input each fixed bilinear query changes value at most once along the chain. A Boolean function of two parallel answers can therefore change at most twice. This proves the three-query lower bound, and also excludes one adaptive query.

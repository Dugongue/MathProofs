# Linearly equivalent curves with different conductors

Let $k=\mathbb F_4$, $U=\mathbb G_m$ and $K=k(t)$. The same parameter surface and the same rational cubic below work for all the bounds.

**Theorem.** On a fixed smooth rational surface embedded in the plane scheme of a fixed smooth rational cubic there are linear systems containing arbitrarily many smooth rational curves with these properties.

1. Their schemes of one-step plane extensions give geometrically irreducible rank-three augmentation systems on $U$ of monodromy $A_4$. The systems are ramified exactly at $0$ and $\infty$.
2. The Swan conductors at infinity are pairwise different. The number of different conductors within a single linear system can grow linearly in the common Plücker degree.
3. For any given $R$ the paths can be made to agree at every point of $U$ of degree at most $R$, even to any fixed finite jet order there. For ordinary point agreement the common Plücker degree can be taken of order $4^R$ while the number of different conductors is also of order $4^R$.
4. Within one of these linear systems one can instead keep the conductor fixed and obtain exponentially many different systems, still agreeing through the prescribed degree.
5. The good eigenvalues give inequivalent cuspidal $\mathrm{GL}_3$ systems by [Laurent Lafforgue](https://doi.org/10.1007/s002220100174). Conditional on [Liu, Theorem 11.1](https://jihaoliu.org/abs/2612.0205/), they also give inequivalent cuspidal $G_2$ systems with prescribed excursion parameters and hyperspecial vectors throughout $U$.

The curves are lower-plane parameter paths. The rank-three systems are obtained from the degree-four fibers above them.

## 1. A single surface and a single quartic family

Blow up $(\infty,\infty)$ on $\mathbb P^1_t\times\mathbb P^1_s$ to obtain $B$. The rational map $[t:1:s]$ to $\mathbb P^2_{[A:B':C]}$ extends over this blowup since at the center it is given in reciprocal coordinates by $[v:uv:u]$. Take the relative divisor in $\mathbb P^1_{[X:Z]}$
$$
                     A X^4-B' X Z^3-C Z^4=0 .
$$
Its coefficient triple never vanishes, hence it is a finite flat degree-four cover of the surface. Use [the fixed cubic construction](Geometry.md) over the prime field for this projective family, and then extend constants to $k$.

Fix a nonzero monic polynomial $V(t)$ of degree $b$ and set $M=4^a$, $k_0=(M-1)/3$. For each $i\ge1$ with $2i+2b<k_0$ use the strict transform of the graph
$$
                   s=P_i(t)=t^{k_0}+1+t^{2i}V(t)^2 .
$$
Each graph is a copy of the projective line meeting the center with multiplicity one. Its strict transform is still a smooth projective line. The class is $k_0 H_t+H_s-E$, where $H_t,H_s$ are the two hyperplane pullbacks and $E$ is exceptional. Hence for fixed $a$ all curves are linearly equivalent on $B$. Their common Plücker degree is $\alpha k_0+\beta$ with $\alpha>0$ independent of the choices, by intersection with the fixed ample restriction.

On $U$ the covering equation is $t x^4-x=P_i(t)$, finite étale by its derivative. At zero one sees a simple point and a triple point at infinity. At infinity the resolved parameter is $[0:0:1]$ for $k_0>1$, giving one point of multiplicity four. The calculation below concerns the local system on $U$.

## 2. Monodromy and ramification

Adjoin $w^3=t$ and put $z=wx$. Then
$$
               z^4-z=w^M+w+w^{6i+1}V(w^3)^2 .
$$
Subtract $w+w^4+\cdots+w^{4^{a-1}}$ from $z$. The difference of the fourth power of this sum and itself is $w^M-w$, and the substitution is equivariant for multiplication by $\mathbb F_4^\times$. Thus the new coordinate $z'$ satisfies
$$
                    (z')^4-z'=w^{6i+1}V(w^3)^2 .
$$
The right side has degree $m_i=6i+1+6b$, odd and prime to three. At infinity over $k(w)$ the equation forces $4\,v(z')=-e\,m_i$ with $e$ the ramification index. Hence $4\mid e$, proving irreducibility and total ramification, also geometrically. Translations of $z'$ by $\mathbb F_4$ and simultaneous scalings of $w,z'$ by $\lambda\in\mathbb F_4^\times$ give the group $\mathbb F_4\rtimes\mathbb F_4^\times\simeq A_4$ over $K$. Its degree-four action is the action on the roots $x$. At zero the additive cover is étale with four rational points above $w=0$, so inertia is the tame subgroup of order three.

At infinity take a uniformizer $w^a(z')^c$ with $4a+m_i c=-1$, reusing $a$ here just as a Bézout coefficient. Then $c$ is odd and $v(z')=-m_i$. For a nonidentity translation by $h$ the relative difference $(1+h/z')^c-1$ has valuation $m_i$. A nonidentity scaling acts on the uniformizer by $\lambda^{a+c}=\lambda^{-1}$. Thus inertia is the whole group, its lower groups from $1$ through $m_i$ are the translations and the next is trivial.

The four-point action is doubly transitive, so its augmentation representation $\rho_i$ is irreducible in characteristic zero and has determinant one. The translations are transitive and fix no vector on the augmentation. The Swan formula gives $m_i\cdot(4/12)\cdot3=m_i$ at infinity. The Artin exponents at infinity and zero are respectively $m_i+3$ and $2$, since the inertia at zero has one invariant on the augmentation. The good Euler polynomial has degree $m_i$ by the Euler characteristic formula on $U$, with no geometric invariants or coinvariants. The complete Artin polynomial has degree $m_i-1$ after restoring the one-dimensional local factor at zero. The two degrees should be distinguished.

## 3. Hidden variation at places of bounded degree

Take $V$ to be the product of the distinct monic irreducibles over $k$ of degrees at most $R$. Then $b\le\sum_{j\le R}4^j$. At every such finite point the $P_i$ coincide modulo the square of its ideal. To obtain agreement modulo any fixed higher power take a sufficiently high power of this same product for $V$. Take $M$ to be the first power of four at least $60\cdot4^R$ in the ordinary case. The number of positive integers $i$ with $2i+2b<k_0$ is bounded above and below by positive constant multiples of $4^R$. The same holds for the Plücker degree. For the higher jet statement enlarge the constant with the requested jet order.

At a good closed point $v$ the normalized rank-three polynomial is
$$
 P_{i,v}(T)=\det(1-T\operatorname{Frob}_v\mid\rho_i)
       =\frac{\prod_{O}(1-T^{|O|})}{1-T},
$$
with $O$ the Frobenius orbits of the four geometric extensions. These polynomials, equivalently the local point counts over every extension, coincide throughout the specified range. They cannot coincide outside a finite exceptional set for two different $i$. Chebotarev would give equality of semisimple systems, contradicting their distinct Swan conductors. Thus a determination cutoff using only the initial places must reach at least $\log_4(\deg_{\rm Pl})-O(1)$ along these examples.

## 4. Exponentially many at the same conductor

Keep $V,M,k_0$ fixed. Now choose any monic polynomial $H\in k[t]$ of fixed degree $h\ge1$ with $2+2b+2h<k_0$. Use
$
                P_H=t^{k_0}+1+t^2 V(t)^2H(t)^2 .
$
The graph class, agreement modulo $V^2$ and good open are unchanged. After the same equivariant substitution the additive equation is
$
        (z')^4-z'=F_H(w)=w^7 V(w^3)^2H(w^3)^2 .
$
The ramification proof now gives a common Swan conductor $m=7+6b+6h$ at infinity. The $4^h$ resulting augmentation systems are pairwise nonisomorphic even geometrically. Over the cubic base change to $w$, the augmentation splits as the three nontrivial additive characters. These are the Artin–Schreier signs of $c F_H$, $c\in\mathbb F_4^\times$, as follows by applying $z'\mapsto c z'+(c z')^2$. Every monomial of $F_H$ has positive odd degree. A difference $cF_H-c'F_{H'}$ is either zero or has odd positive degree and cannot be $g^2-g$ over $\bar k(w)$. Equality forces $c=c'$ by monicity and then $H=H'$. The three-character lists are therefore disjoint for different choices, proving the claim.

With $V$ the squarefree product of Section 3 and the same choice of $M$, one can take $h=\lfloor k_0/4\rfloor$. Both $h$ and $m$ are of order $4^R$. This gives exponentially many systems in the common conductor and in the common Plücker degree, with identical incidence fibers through degree $R$. Taking higher powers of $V$ gives the analogous fixed jet condition.

## 5. The exceptional transfer

The rank-three systems have finite determinant and finite image. Laurent Lafforgue's correspondence gives the cuspidal general linear assertion, with trivial central character. Compose their parameters with the long-root $\mathrm{SL}_3$ in the dual $G_2$. The seven-dimensional representation restricts as $\mathbf1\oplus\mathbf3\oplus\mathbf3^*$ and the adjoint as $\mathfrak{sl}_3\oplus\mathbf3\oplus\mathbf3^*$. These follow from the two hexagons of roots, the long roots defining type $A_2$ and the six short weights splitting into the two triples. For the subgroup see also the [split octonion description](https://msp.org/ant/2024/18-12/ant-v18-n12-p02-s.pdf#page=3). The adjoint has no invariant by Schur's lemma and irreducibility, so the centralizer is finite. The neutral monodromy group is trivial. The arithmetic assertion of Liu's Theorem 11.1 in characteristic two allows wild ramification at the omitted points. This gives the stated conditional cuspidal realization. A mere map of Satake classes would give less.

The good seven-dimensional polynomial is $(1-T)P_{i,v}(T)^2$ since the augmentation is self-dual. Use the same formula for $H$ in Section 4. These polynomials distinguish the different systems somewhere outside every fixed finite set. No conductor comparison at bad places is required for this conclusion.

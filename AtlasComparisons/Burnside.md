# Two pentagon orders in an exponent-five group

ProofAtlas 443 asks whether the free two-generator group of exponent five is finite. See the [combinatorial group theory problem list](https://shpilrain.ccny.cuny.edu/problems2.pdf). The [restricted Burnside theorem for these parameters](https://staff.itee.uq.edu.au/havas/1974hww.pdf) controls finite quotients. Here the main bound is proved directly without assuming finiteness or using a finite quotient computation.

**Theorem.** Let $G=\langle x,y\rangle$ have exponent dividing five. Suppose both

$$
\langle x,yxy^{-1}\rangle,\qquad \langle x,y^2xy^{-2}\rangle
$$

are nilpotent of class at most two. Then the normal closure $H$ of $x$ has class at most three, with cyclic third lower central subgroup central in $G$, and $|G|\le 5^{10}$.

The hypotheses concern a single marked generating pair. They require no class bound for triples of conjugates. The key is to compare the edge and diagonal commutators of the same pentagon.

## Two orders

Use $[a,b]=aba^{-1}b^{-1}$ and write $x_i=y^ixy^{-i}$ with indices modulo five. For $d\ne0$ modulo five and every integer $k$ we have

$$
\prod_{j=0}^4 x_{i+jd}^k=1
$$

in the indicated order by expanding $(x_i^k y^d)^5$. Write $A,B,C,D,E$ for the five terms of this product. Comparing $ABCDE=1$ with $ACEBD=1$ gives

$$
[A^{-1},D]=[A^{-1},B^{-1}][C,D].
$$

Indeed substituting $E=D^{-1}C^{-1}B^{-1}A^{-1}$ in the second product gives $[C,D]=B^{-1}A^{-1}BDA D^{-1}$. This identity holds without the extra hypotheses.

Under the hypotheses every pair of distinct $x_i$ generates a group of class at most two by cyclic shift and interchange. Write

$$
T_i=[x_i,x_{i+1}],\qquad U_i=[x_i,x_{i+2}].
$$

With $d=1$ the identity becomes $U_{i-2}^{k^2}=T_i^{k^2}T_{i+2}^{k^2}$, by taking commutator powers inside the respective two-generator groups. Taking $k=1,2$ and using $4\equiv-1\bmod 5$ shows that $T_i,T_{i+2}$ commute. Taking $d=2$ in the same argument gives the second line below.

$$
\begin{aligned}
U_{i-2}&=T_i T_{i+2}, & [T_i,T_{i+2}]&=1,\\
T_i^{-1}&=U_i U_{i+4}, & [U_i,U_{i+4}]&=1 .
\end{aligned}
$$

Set $(a,b,c,d,e)=(T_0,T_2,T_4,T_1,T_3)$. Cyclic neighbors commute and $abcde=1$ by the formula for $T_0^{-1}$. Also $ab=U_3$ commutes with $cd=U_2$. Thus $ab$ commutes with $e$, and $a$ commutes with $e$, so $b$ commutes with $e$. Cyclic shifts give every missing commutation. The group $L=\langle T_i\rangle$ is therefore elementary abelian of rank at most four and contains every pair commutator.

## The third layer

Each $T_i$ commutes with $x_i,x_{i+1},x_{i-2}$. For the last assertion use $T_i T_{i+2}=U_{i-2}$, where both $U_{i-2}$ and $T_{i+2}$ commute with $x_{i-2}$. Consequently $x_i$ centralizes $T_i,T_{i-1},T_{i+2}$ and the product $T_{i+1}T_{i-2}$ since the product of all five is one. In particular $[x_i,x_{i+2}]=T_{i+2}T_{i+4}$ commutes with $x_{i+1}$ too.

Fix $A=x_0,B=x_1,C=x_2$ and put $P=T_0,Q=T_1,M=[A,C]$. As $B$ commutes with $M$, conjugating $AC=MCA$ by $B$ gives

$$
P^{-1} A Q C = M Q C P^{-1} A.
$$

Using $M\in L$ and $ACA^{-1}=MC$ gives $AQA^{-1}=Q[P,C]$. Since $Q$ commutes with $P,C$, we obtain

$$
z=[A,Q]=[P,C].
$$

The first expression shows $z$ commutes with every member of $L$ centralizing $A$, including $P$. The second shows it commutes with $Q$. Since $A$ also centralizes $QT_3$, these observations give $[z,L]=1$.

For any $x_j$ centralizing $Q$, conjugation replaces $A$ by $lA$ with $l\in L$ and therefore preserves $[A,Q]$. Likewise any $x_j$ centralizing $P$ preserves $[P,C]$. The two lists together contain all five generators of $H$. Thus $z$ is central in $H$.

Cyclically write $z_i=[x_i,T_{i+1}]=[T_i,x_{i+2}]$. Each is central in $H$, and $x_i$ centralizes $T_{i+1}T_{i-2}$. Hence $z_i=z_{i-2}$, so all are equal and $y$ fixes their common value. Thus $[H,L]\le\langle z\rangle$ and $L\langle z\rangle$ is normal in $H$ with abelian quotient. Conversely every $T_i$ and $z$ belongs to $H'$. This proves $H'=L\langle z\rangle$ and $[H,H']=\langle z\rangle$. The abelianization of $H$ has rank at most four by the ordered product relation. Together with the cyclic quotient $G/H$ this proves the bound.

## Consequences and limitations

Even without the class hypotheses, if $x$ commutes with $yxy^{-1}$ then all adjacent pairs commute and the first identity forces diagonal commutation. Thus $H$ is abelian and $|G|\le5^5$.

### Assuming only the adjacent class bound

Even if only $\langle x_0,x_1\rangle$ has class at most two, **every diagonal pair generates a group of order at most $5^5$**. Moreover $T_i,T_{i+2}$ generate a subgroup of class at most two.

Indeed put $a=x_i^{-1}$, $d=x_{i+3}$, $p=ad$, $T=T_i$, $W=T_{i+2}$. The two-order identity still gives

$$
[a^k,d^k]=T^{k^2}W^{k^2}.
$$

For $k=1,-1$ the left sides are conjugate by $p$ and equal, so $c=[a,d]=TW$ commutes with $p$. Since $a^{-1}pa=da=c^{-1}p$, the consecutive conjugates of $p$ by $a$ commute. The preceding abelian normal closure argument for the generating pair $p,a$ gives the order bound for $\langle a,d\rangle$. More precisely the conjugates generate an elementary abelian group $V$ on which conjugation by $a$ acts as $S$ with $(S-1)^4=0$, because the five consecutive conjugates multiply to one and the characteristic is five.

Now $T$ commutes with $a$ and $W$ commutes with $d$. From $W=T^{-1}c$ we get $dTd^{-1}=(dcd^{-1})c^{-1}T$, hence $pTp^{-1}=c(aca^{-1})^{-1}T$. Thus $T$ preserves $V$ since it sends $p$ into $V$ and commutes with the shift. In additive notation $c=(1-S^{-1})p$ and $T$ acts on $p$ by sending it to $p+(S-1)c$. Its action on $V$ is therefore $1+D$ with $D=(S-1)(1-S^{-1})$. As $D^2=0$, the commutator $[T,W]=[T,c]=Dc$ is fixed by $T$ and by $V$, hence by $W$. It is also fixed by $a,d$ because $(S-1)Dc=0$. This proves the second assertion. Finiteness of each diagonal pair by itself does not imply finiteness of their joint group.

### Simple quotient actions

For a separate structural restriction, assume $B=B(2,5)$ is infinite and let $K$ be the intersection of all its finite-index normal subgroups. By the restricted Burnside theorem $K$ has finite index, hence is finitely generated. It has no proper finite-index subgroup since the core of such a subgroup in $B$ would be finite-index normal in $B$ and strictly smaller than $K$. In particular $K$ is perfect since its finitely generated abelianization has exponent dividing five.

Every maximal proper normal subgroup $N$ of $K$ is normal in $B$. Such subgroups exist by finite generation and the chain argument. The quotient $K/N$ is infinite nonabelian simple. If conjugation by $g\in B$ moved $N$, its five conjugates $N_i=g^iNg^{-i}$ would be distinct. The intersection of $N_1,\ldots,N_4$ maps onto $K/N$ since each maps onto that simple group and their iterated commutator subgroup lies in the intersection and still maps onto by perfectness. Choose $u$ there with nontrivial image. But $(ug)^5=1$ gives the product of the five conjugates of $u$ equal to one, and every factor except the first lies in $N$. This is impossible.

It follows that for every such $N$, the conjugation image of $B$ on $K/N$ is an infinite two-generator group of exponent five between the inner and full automorphism groups, with the inner group of finite index. For every generating pair in that image at least one of the two pair subgroups in the theorem must fail class two. This combines a simple quotient constraint with a local commutator obstruction. We have no argument excluding all such images or forcing the two class bounds. The unrestricted finiteness question remains open here.

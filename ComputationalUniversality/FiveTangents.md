# Five variables and odd degrees at least nine

**Theorem.** In dimension $n=5$ the small tangent space conclusion of [the star configuration argument](StarTangents.md) holds for all odd degrees $2s-1\ge9$ in all characteristics.

The proof keeps §§1–2 and 4–5 of that argument and supplies the rank lemma of §3. Recall that $m=s+3\ge8$. We use complements in $[m]$, writing $\bar Z$ for a complement. Write
$$
 R_U=r_{\bar U}\quad (|U|=4),\qquad C_{i,T}=c_{\overline{T\cup\{i\}},i}
 \quad(|T|=3,\ i\notin T).
$$
Thus the target is $R_U=0$ and $C_{i,T}$ constant in $T$ for each $i$.

## 1. Local equations

Allow perturbations $G$ which are sums, over pairs $E$ of indices, of functionals supported on the three-dimensional space where $l_i=0$ for $i\in E$. Concretely they are linear combinations of evaluations on these spaces. Every product with more than $s+1=m-2$ different indices has zero value. For support exactly $\bar E$ write
$$
 G(l_{\bar E} f)=h_E(f).
$$
The $h_E$ can be arbitrary independent functionals in degree $s-2$ on the corresponding three-dimensional spaces. Indeed multiplication by the nonzero restriction of $l_{\bar E}$ is injective, so its dual is surjective, and over an infinite field evaluations span the dual. The restrictions of any three forms outside $E$ are independent.

We work on eight indices at a time. Absorb the product of the $m-8$ outside forms into every $h_E$ for a pair inside the eight. Again this leaves arbitrary independent functionals, now on cubics. For $i,j$ distinct within the eight and a triple $D$ disjoint from them, write
$$
 h_{ij}(D)=h_{\{i,j\}}(l_D)
$$
in this reduced notation. Below, set differences and complements in the arguments of these functionals always use the selected eight indices.

There are two systems of equations. The first, obtained from two triples outside a common $(s-3)$-set exactly as in §3.1 of the star argument, has no derivative terms. For each six-set $Q$, with complementary pair $I$, the sum
$$
 \sum_{x\in X,\ y\in Y}
 R_{(X\setminus x)\cup(Y\setminus y)}
 h_{Y\setminus y}(I\cup\{x\})\,h_{X\setminus x}(I\cup\{y\})
 \tag{1}
$$
is independent of the split $Q=X\sqcup Y$ into triples. Here $X\setminus x$ denotes deletion of $x$ and is a pair. In fact the original index $D$ of $r_D$ consists of the common indices and $x,y$, and each factor in its coefficient has one extra repetition, respectively $x$ and $y$.

After $R=0$, the second system follows from §3.2 of the star argument. For every five-set $Z$ and distinguished $e\in Z$, the expression
$$
 \sum_{i\in Z\setminus e} h_{ei}(\bar Z)\,
 C_{i,Z\setminus\{i,j(i)\}}
 \tag{2}
$$
is independent of the pairing of $Z\setminus e$ with mate map $j$. Indeed the four paired indices occur singly and those outside $Z$ twice. Removing a single index $i$ gives support missing exactly $e,i$.

We prove generic injectivity of (1) and generic determination up to row constants in (2) separately. The two open conditions hold simultaneously. The arguments use parameters over rational function fields to exhibit nonzero minors. When passing to a limit in such a rank test we may normalize a hypothetical Laurent series solution to have nonzero constant term by scaling. If some known constant solutions persist we normalize in a fixed linear complement to them.

## 2. Derivative coordinates

Split the eight indices into $A,B$ of four each. Initially use only cross pairs $ab$, $a\in A,b\in B$, with general $h_{ab}$. In this calculation write $i,j,k$ for distinct indices in $B$ and $a,b,c,d$ for indices in $A$.

With $Z=A\cup\{i\}$ and distinguished $a\in A$, only $i$ contributes in (2). Varying the pairing and $a$ shows that $C_{i,T}$ for $T\subset A$ is constant. Subtract the corresponding row constant. We show that every entry with $T$ meeting $A$ now vanishes.

Fix $i,j\in B$. Put $y^i_{ab}=C_{i,\{j,a,b\}}$ and $y^j_{ab}=C_{j,\{i,a,b\}}$. On $Z=\{a,b,c,i,j\}$ with distinguished $a$, comparing with the pairing joining $i$ to $j$ gives
$$
 y^i_{ab}=-\lambda_{a;bc}y^j_{ac},\qquad
 y^i_{ac}=-\lambda_{a;bc}y^j_{ab},\qquad
 \lambda_{a;bc}=h_{aj}(\bar Z)/h_{ai}(\bar Z).
 \tag{3}
$$
For each $a$ the three parameters for unordered pairs from $A\setminus a$ are independent generic nonzero scalars. Indeed each denominator evaluates the same functional on the product of the two fixed forms from $B\setminus\{i,j\}$ and one of the other three forms of $A$. The latter are independent on the three-space, and multiplication by a fixed nonzero product is injective. The numerators and the choices for different $a$ use separate functionals.

For fixed $a$ the equations imply either all six incident entries vanish or all are nonzero, since the bipartite graph on the two triples of entries, with matching edges omitted, is connected. The latter alternative propagates to every $a$ by the shared entries. But for distinct $a,b,c,d$ the ratios
$$
 y^i_{ab}/y^i_{ac}=\lambda_{a;bd}/\lambda_{a;cd}
$$
would then multiply to one around the triangle $a,b,c$ by symmetry in the subscripts. The three right sides involve independent parameters, a contradiction for general choices.

Next take $Z=\{a,b,i,j,k\}$ with distinguished $a$. Only the index paired with $b$ can contribute, by the previous vanishings. Hence
$$
 h_{ai}(\bar Z) C_{i,\{a,j,k\}}
 =h_{aj}(\bar Z) C_{j,\{a,i,k\}}
 =h_{ak}(\bar Z) C_{k,\{a,i,j\}}.
$$
Varying $b$ gives independent ratios since the complementary triples are distinct products of nonproportional linear forms on the relevant three-spaces. Thus all entries here vanish. Interchanging $A,B$ leaves only the eight possible entries $T_i=C_{i,B\setminus i}$ for $i\in B$ and their counterparts for $A$.

To kill these last entries add internal pairs in a perfect matching of each class with general functionals multiplied by a parameter $z$. Consider a normalized solution modulo row constants at $z=0$. Its only possible constant terms are the $T_i$ just described. Take $Z=A\cup\{b\}$ with $b\in B$ and distinguished $a\in A$. Denote by $a'$ the matched vertex of $a$ and put $u_i$ equal to the first-order coefficient of $C_{b,A\setminus i}$ for $i\in A$. At order one, when $i$ is paired with $b$ in (2), the expression
$$
 h_{ab}(\bar Z) u_i+
 {\bf1}_{i=a'} h_{aa'}(\bar Z) T_{a'}
$$
must be independent of $i\in A\setminus a$. The matching coefficient is written without its factor $z$. In particular $u$ is constant on each matched pair. Comparing the equations distinguished by $a$ and $a'$ gives
$$
 T_{a'}h_{a'b}(\bar Z)=T_a h_{ab}(\bar Z).
$$
For two distinct $b$ the ratios differ generically since the cross pairs differ. This forces both entries to vanish. Apply the argument to all pairs on both sides. This contradicts a nonzero normalized reduction and proves the required rank of (2).

## 3. Value coordinates

Again take two classes $A,B$ of size four. This time start with general internal pairs only. For a six-set $Q$ containing three members of each class, write $X_0=Q\cap A$, $Y_0=Q\cap B$ and $I=\bar Q$. Every mixed split consists of an internal pair from $X_0$ and an index $b\in Y_0$, against an internal pair from $Y_0$ and an index $a\in X_0$. Put $E=X_0\setminus a$, $F=Y_0\setminus b$. Only one term survives in (1). Thus
$$
 R_{E\cup F}\,h_F(I\cup\{b\})\,h_E(I\cup\{a\})=\theta_Q
$$
for all nine choices. Comparing with the pure split $X_0,Y_0$ forces $\theta_Q=0$ unless
$$
 1=\sum_{a\in X_0,\ b\in Y_0}
 \frac{h_F(I\cup\{a\})}{h_F(I\cup\{b\})}
 \frac{h_E(I\cup\{b\})}{h_E(I\cup\{a\})}.
 \tag{4}
$$
This is not an identity. Fix $b$ and vary $h_F$ after multiplication by $l_I$. Its three values on the forms from $X_0$ can be prescribed freely. The denominator at $b$ is a fixed nonzero linear function of these. The coefficients of the three numerator values in the sum can vary independently since they are ratios for three different $E$, each using nonproportional forms. Generically the numerator linear function is not proportional to the denominator, so the sum varies. All $R$ indexed by two members of each class therefore vanish.

For $Q=A\cup\{b,c\}$, $b,c\in B$, use the six splits $X=\{i,j,b\}$, $Y=\{k,l,c\}$, with $\{i,j,k,l\}=A$. At the internal specialization the value is
$$
 R_A h_{kl}(I\cup\{b\}) h_{ij}(I\cup\{c\}).
$$
Two different unordered partitions of $A$ give generically different coefficients. Hence $R_A=0$, and likewise $R_B=0$.

Add general cross functionals multiplied by $z$. In a normalized series solution the only potentially nonzero reductions are the coordinates of type three plus one. Put $v_{b,j}$ equal to the reduction of $R_{(A\setminus j)\cup\{b\}}$, and $R$ equal to the coefficient of $z$ in $R_A$. Write $P_{ib}=h_{ib}(B\setminus b)$ for the cross functional without its factor $z$. These 16 parameters are independent. For the six splits above the order-one expression that must be constant is
$$
 \begin{aligned}
 &R\, h_{kl}(I\cup\{b\}) h_{ij}(I\cup\{c\})\\
 &\quad+h_{kl}(I\cup\{j\})P_{ib}v_{b,j}
       +h_{kl}(I\cup\{i\})P_{jb}v_{b,i}\\
 &\quad+h_{ij}(I\cup\{l\})P_{kc}v_{c,l}
       +h_{ij}(I\cup\{k\})P_{lc}v_{c,k}.
 \end{aligned}
 \tag{5}
$$
The notation $l$ in the index set here is a fourth vertex of $A$. The two cross functionals together would have order at least two, so (5) includes every term at this order.

We show that (5) has full column rank in $R,v$ after taking differences of splits. Label $A=\{1,2,3,4\}$ and give two vertices of $B$ root $1$ and the other two root $2$, denoted $r(b)$. For a separate rank test set $P_{r(b),b}=1$ and $P_{ib}=u$ otherwise. Substitute $v_{b,r(b)}=\widetilde v_{b,r(b)}/u$, leaving the other coordinates unchanged. Every entry of the transformed matrix is regular at $u=0$ because the coefficient of this coordinate contains a nonroot parameter. Work at zero, writing $v$ also for the transformed coordinates.

In this limit a side $\{i,j,b\}$ contributes its two $v$ terms only if $\{i,j\}$ contains the root of $b$. If $i=r(b)$ its contribution is
$$
 h_{kl}(I\cup\{j\})v_{b,j}+h_{kl}(I\cup\{i\})v_{b,i}.
$$
Take $r(b)=1,r(c)=2$. The two choices $\{i,j\}=\{2,3\},\{2,4\}$ miss both roots on their respective sides. The coefficients of $R$ are generically distinct, using disjoint pairs of functionals. Thus $R=0$ and the common value is zero. Taking $\{i,j\}=\{1,2\}$ gives
$$
 h_{34}(I\cup\{2\})v_{b,2}+h_{34}(I\cup\{1\})v_{b,1}=0.
$$
Vary $c$ over the two vertices rooted at $2$. The two coefficient rows are generically independent. Indeed the two complementary pairs $I$ share one fixed index. After multiplying by its form, $h_{34}$ gives an arbitrary symmetric bilinear form on the restricted linear forms in three dimensions. The two varying indices give an independent pair, as do $1,2$. There exists a symmetric form pairing the two planes nonsingularly. For distinct planes take a common basis vector of the intersection with self-pairing one and pair the two remaining basis vectors by the swap matrix, with all other entries zero. Equal planes are even simpler. This works in characteristic two as well.

Consequently $v_{b,1}=v_{b,2}=0$ for all $b$, using both orientations. Now take $b,c$ with the same root. Exactly one side contains that root. Pairing the root with the other index of $\{1,2\}$ on that side gives common value zero. Pairing it instead with $3$ or $4$ kills the corresponding remaining coordinate, since its coefficient is generically nonzero. This proves full column rank at $u=0$, hence for generic parameters before the change of variables.

Apply the same rank conclusion with $A,B$ reversed. The required open conditions on the original functionals are nonempty separately, so they hold simultaneously even though the two calculations use some of the same functionals. There is no nonzero normalized reduction for $R_U$. Thus (1) has full column rank for general choices.

## 4. Returning to all indices

Apply the two rank conclusions on every eight-set. The finitely many open conditions intersect by the surjectivity in §1 and irreducibility. Every four-set is covered, and for fixed $i$ any two triples avoiding it occur with $i$ in some eight-set. This proves the rank lemma on the special space of perturbations and hence for general $G$ by minors. The remaining steps of the star argument apply unchanged. In particular there are $n+1=6$ forms available in each linear relation used there, more than the five distinct indices needed for the auxiliary product. This proves the theorem. $\square$


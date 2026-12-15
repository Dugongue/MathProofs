# One certificate per integer in numerical set formulas

A numerical set formula starts from singletons in $\mathbb N=\{0,1,\ldots\}$ and uses union, intersection, complement in $\mathbb N$, setwise addition and setwise multiplication. Write numbers for singletons in such formulas. Let $W_e$ be the domain of program $e$ in a standard effective enumeration.

**Theorem 1.** There are fixed formula templates $C_e,D_e$ and a fixed integer $M\ge 3$ with the following properties.

* Every element $w$ of $C_e$ exceeds 1. The map $w\mapsto (v_2(w-1)-1)/M$ is a bijection from $C_e$ onto $W_e$. All the $w$ have the same fixed binary Hamming weight.
* $D_e$ has natural density
$$
 d_e=\frac14\sum_{x\in W_e}2^{-Mx}.
$$
  In particular the density has precisely the Turing degree of $W_e$.
* The only varying constant is $2^{Me+\tau}$ for a fixed tag $\tau$. It may occur repeatedly in a formula and can be shared in a circuit. Membership in both output sets is uniformly decidable given $e$ and the proposed member.

There is no finiteness assumption on the number of Diophantine witnesses for an accepted input. A tagged computation can have infinitely many certificates for one input. We select a single certificate by recognizing when the **difference** between two encoded computations preserves the input.

## 1. A tagged representation with three reserved bits

We give details of the arithmetic input from Lance Fortnow, *The membership problem for circuits over sets of natural numbers is undecidable* (December 2026), particularly the multiplication construction and the tagged systems in Sections 2–5. The other number-theoretic inputs are the Davis–Putnam–Robinson–Matiyasevich theorem and R. Ayoub, *On Rademacher's extension of the Goldbach–Vinogradoff theorem*, Trans. Amer. Math. Soc. 74 (1953), 482–491. These are mathematical arguments. No formal verification of the results here is claimed.

Choose $L$ a sufficiently large power of two, at least 8, and $M=16L$. For modulus $m\ge2$ and $0\le j<m$ write $P^{(m)}_j=\{2^{mn+j}:n\ge0\}$ and abbreviate $P^{(M)}_j=P_j$. All are definable. Indeed the whole universe is the complement of $0\cap1$. The positive numbers with no odd factor greater than one are the powers of two, and intersection with $2^j+(2^m-1)\times\mathbb N$ selects the desired progression of exponents. All the modular calculations below have fixed moduli.

**Tagged representation.** There is a formula $F_e$ consisting of numbers
$$
 f=\sum_{j\in J}2^{Mn_j+j}
$$
for a fixed $J\subseteq\{0,\ldots,M-2\}$ containing $0,2,3,\tau$, where $n_0=n_2=0$, $n_\tau=e$ and the possible values of $n_3$ are exactly $W_e$. Here $\tau$ is distinct from the three reserved tags.

To see this, start with a fixed Diophantine system for the universal relation $x\in W_e$, keeping $x,e$ as variables. Splitting positive and negative terms and introducing intermediate values gives equations for addition, multiplication and constants over the naturals.

First replace multiplication by multiplication of primes $a=16u+5$, $b=16v+7$ with output $ab=16z+3$. Every natural $n$ has $16n=p_1+p_2+p_3-p_4-p_5-p_6$ with all primes $p_i\equiv r\bmod16$, for either $r=5$ or $7$. Indeed apply Ayoub's three-primes theorem in progressions to a sufficiently large $N\equiv3r\bmod16$ and to $N+16n$. For $h=nm$, represent $n,m$ in the two respective classes and form all 36 cross products. Equate $256h$ to their signed sum with signs from the expansion. After moving negative terms across, everything except the prime product constraints uses just sums and constants. This preserves exactly the original projected solutions.

Here are details ensuring that these prime constraints can be tested on bits. Write $D(t)=2^{Lt}+1$, $q=D(1)$. The set of all $D(t)$ is $1+P^{(L)}_0$. For positive $s,t$, $D(s)\mid D(t)$ precisely for $t$ an odd multiple of $s$, by reduction modulo $D(s)$ using $2^{Ls}\equiv-1$. Thus the odd indices $t\ge3$ are selected by divisibility by $q$ and the lower bound $D(3)$. From this set, deleting multiples with cofactor at least two of $D(s)$ for $s\ge2$ gives exactly the prime indices. Deleting instead such multiples only for nonprime $s\ge2$ gives the odd indices $t\ge3$ with every proper divisor greater than one a prime. Denote this latter set of numbers $D(t)$ by $H$. Each deletion uses set product with $2+\mathbb N$ and complement. The prime sets $E_5,E_7$ are obtained by filtering prime indices with $1+P_{5L}$ and $1+P_{7L}$.

In $E_r\times E_r$ the equal-factor products are picked out by $1+P+P$ where $P$ is all powers of two. For unequal factors, subtracting one from the product leaves three distinct bits. For equal factors it gives a sum of two powers. Form $E_5\times E_7\times H$, require divisibility by some equal-factor product from each class and exclude divisibility by every unequal-factor product within either class. Divisibility by some element of a positive set is tested on positive targets by multiplying the set by $1+\mathbb N$.

The result consists exactly of $D(a)D(b)D(ab)$. For clarity, every prime divisor of $q$ is $1\bmod 2L$ by the order of 2, since $L$ is a power of two. Such a divisor is $1\bmod16$, outside both prime classes. Hence for a prime $u$ in either class, $N_u=D(u)/q>1$ satisfies $N_u\equiv u\bmod q$ by the geometric sum and is coprime to $q$. For any prime $\ell\mid N_u$, the order of $2^L$ modulo $\ell$ is $2u$, since order two would imply $\ell\mid q$. Thus $\ell\mid D(t)$ implies $u\mid t$. For the proposed product this rules out all extraneous prime indices in either class, and the square tests hold by odd divisibility. Conversely write an accepted product as $D(a)D(b)D(c)$. If $D(u)^2$ divides it for a class-5 prime $u\ne a$, then $N_u$ is coprime to $D(a)$ and divides $D(b)D(c)$. So does $q$, hence so does $D(u)$, contradicting the exclusion for $D(a)D(u)$. Thus $D(a)^2$ divides the product and a prime factor of $N_a$ must divide $D(c)$, giving $a\mid c$. Likewise $b\mid c$. Membership of $D(c)$ in $H$ forces $c=ab$.

Use one distinct tag per variable and fresh copies for each constraint. A collection of tags $I$ with unrestricted values is represented by the set sum of the $P_j$ for $j\in I$. To enforce a pattern on just some tags, add the unrestricted sum on the others and intersect with the full set. Distinct tags prevent carries, so these tests refer to the same tuple. Equality on tags $i<j$ is $P_i\times(1+2^{j-i})$. A constant $k$ at tag $i$ uses $2^{Mk+i}$. Addition on four fresh consecutive tags starting at $i$ uses
$$
 2^i\times(1+P_1)\times(1+P_2)
$$
for values $0,u,v,u+v$. For a prime constraint multiply the tested triple product above by $2^\theta$ for a fresh column $\theta<L$. The subset sums of $a,b,ab$ have distinct residues $0,5,7,12,3,8,10,15$ modulo 16. In particular the tags $\theta+5L,\theta+7L,\theta+3L$ hold $u,v,z$. The remaining tags are auxiliary. Choose disjoint columns for these products and place all other tags in disjoint columns in the first row, reserving $0,2,3$ as specified, and leaving column $L-1$ unused. This is possible by choosing $L$ after counting the fixed number of constraints. Pin $e$ just once at tag $\tau$ and use equality for its copies. This proves the representation.

## 2. Making the input visible to subtraction

Start with $1+P_1\times F_e$. Its members have form
$$
 w=1+2^{Mt+1}f.
$$
The reserved bits now occupy positions $0,Mt+1,Mt+3,M(t+n_3)+4$. To enforce $t=n_3$, intersect with the pattern
$$
 (1+P_1)\times(1+P_3)
 \quad+\quad\sum_{j\in J\setminus\{0,2,3\}}P_{j+1}.
$$
Indeed the first factor pair gives bits at $0,Mu+1,Mv+3,M(u+v)+4$ with no collisions. Distinct tags force $u=v=t$ and $t+n_3=2t$. Denote the resulting set by $S$. Its members have the fixed weight $1+|J|$, and their labels $t$ range exactly over $W_e$.

Let
$$
 R=\bigcup_{0\le j<M,\ j\ne1}P_j\times(1+2\times\mathbb N).
$$
These are the positive integers whose 2-adic valuation is different from 1 modulo $M$. For $a<b$ in $S$ we have
$$
 b-a\in R\quad\Longleftrightarrow\quad
 a,b\text{ have the same label}.
$$
The valuation of the difference is the first position where bits differ, reading from the low end. Different labels differ first at the smaller marker $Mt+1$. Equal labels agree at every position of residue 1 and hence first differ elsewhere. Consequently
$$
 C_e=S\setminus(S+R)
$$
retains the least word of each nonempty fibre and deletes every other one. This construction uses only forward addition and Boolean operations.

All tests are uniformly computable. Membership in a positive target of a product uses finitely many divisors. In the tagged construction every product has positive factors or has a constant positive multiplier and the known set $\mathbb N$ as its other factor. Thus its zero membership is known. Sums have finitely many splittings, and complements and intersections test only the given target.

## 3. Turning existence into density

Put $V=1+P_1\times(1+2\times\mathbb N)$ and iterate the operation
$$
 T(A)=V\cap\bigl(A\cup(A+R)\bigr),\qquad D_e=T(T(C_e)).
$$
Within $V$ an increment in $R$ cannot change the label, by the difference argument for distinct valuations of $a-1,b-1$. In a layer $v_2(w-1)=k=Mx+1$, the spacing is $2^{k+1}$. Every positive multiple of this spacing either belongs to $R$ or splits into two members of $R$. In the second case its valuation is $1\bmod M$ and greater than $k+1$, so subtracting one spacing leaves a positive number of valuation $k+1$. The intermediate point remains in the layer.

Each represented layer therefore contains its entire tail from the least certificate onward, while every other layer stays empty. A single layer has density $2^{-Mx-2}$. All layers with $x\ge n$ lie in one progression modulo $2^{Mn+1}$, giving a vanishing uniform tail bound. This proves the density formula. Given $W_e$ the series is effectively summable. Conversely the remaining terms after each digit have total size at most $1/(2^M-1)$ times its weight, so sufficiently accurate rational approximations recover the digits in order. This proves Theorem 1.

## 4. Decision consequences

**Theorem 2.** For numerical set formulas and circuits, infinitude is $\Pi^0_2$-complete, and both finiteness and ultimate periodicity are $\Sigma^0_2$-complete under computable many-one reductions. In the fixed family $D_e$, rationality of the density is $\Sigma^0_3$-complete as a property of $e$.

For the upper bounds on arbitrary expressions, membership is uniformly decidable with a halting oracle. Process gates in order. Given the zero flags at earlier gates, ordinary recursion using bounded sums and positive divisor tests decides their membership at every input. Thus nonemptiness of an earlier gate can be queried from the halting oracle, supplying the zero flag for a product. More precisely, existential questions about membership or disagreement also take only that oracle after these finitely many flags are filled in. One can search for a bound beyond which there are no members, or for a bound and positive period beyond which there is no disagreement. Both searches are enumerable relative to the halting oracle, hence $\Sigma^0_2$.

The sets $C_e$ have cardinality $|W_e|$ and density zero, since below $2^n$ they have at most $n$ possible marker positions. An infinite ultimately periodic set has positive density. Finiteness and ultimate periodicity therefore both detect finiteness of $W_e$. For any decidable predicate $Q$, enumerate at stage $s$ the least $i\le s$ satisfying $Q(i,j)$ for all $j\le s$, or $s+1$ if absent. The range is finite precisely when $\exists i\,\forall j\,Q(i,j)$. This proves the lower bounds.

The base-$2^M$ digits of $4d_e$ from the units position down are exactly the characteristic sequence of $W_e$. Rationality is equivalent to eventual periodicity of those digits by long division. For a given period and bound, agreement of two c.e. membership tests beyond that bound is $\Pi^0_2$, by requiring every positive enumeration on either side eventually to appear on the other. Thus rationality is $\Sigma^0_3$.

For hardness start with any $\exists i\,\forall j\,\exists t\,Q(i,j,t)$ with $Q$ decidable, suppressing the input parameter. At stage $s$ let $\ell_i(s)$ be the longest prefix of length at most $s$ for which all $j$ in the prefix have a witness $t\le s$. Keep a distinct reserved power of two for each $n\le s$. Whenever $\ell_i$ increases for some $i\le n$, release the old reservation for $n$ into the enumerated set and replace it by a fresh power of two larger than $s$ and all previous reservations. Give newly introduced indices fresh reservations too. Enumerate all unreserved numbers up to $s$. If some $i$ works, every $n\ge i$ moves infinitely often, leaving only finitely many omissions. Otherwise every index eventually keeps its reservation, leaving infinitely many omissions, all powers of two. Such an infinite complement has unbounded gaps, impossible for eventual periodicity. This finishes the reduction.

## 5. Integral equations with the same finite-ring observations

We combine the finite-ring charts of *What local solutions forget, over the integers and beyond* with the bilinear arithmetic problem of Manin’s Conjecture 7.2. We use explicit coordinate wiring in Section 6. The labels can be parameters admitting integral points, even with complete finite-ring point data independent of both the program and the label. The following supplies the local and global arguments.

Take an integral polynomial $F(e,x,z)$ with $x\in W_e$ exactly when $F(e,x,z)=0$ for some integral tuple $z$. Use the universal Diophantine representation and write natural variables as sums of four squares. One may equally use the sum of squares of residuals of a system of integral bilinear equations with linear terms, by introducing intermediate products. More generally the same transfer works for any specified computable family of integer systems built from linear combinations of values of a fixed integral bilinear map, by enumerating integral witnesses and using the resulting program index.

Set $c=6F$, $d=2y+c$. Over $(e,x,z)$ impose
$$
 u,y,u+d\text{ units},\qquad A(u-c)+Bd=1.
$$
Inverses can be added as unique coordinates. Over the integers the three units are signs, giving $|c|\le4$, hence $F=0$. Conversely choose $(u,y,A,B)=(1,-1,1,0)$ when $F=0$. Thus $C_e$ gives exactly one integer per soluble nonnegative parameter $x$ of this family.

To see what all finite rings observe, first work over a nonzero local ring. Choose $y$ a unit and $h$ arbitrary. If 2 is a nonunit take $r$ any unit, otherwise require both $r,1-r$ units. The following rules recover the other coordinates bijectively.

| Case | $u$ | Free coordinate | Solved coordinate |
|---|---|---|---|
| 2 a nonunit | $r$ | $B=h$ | $A=(1-hd)/(u-c)$ |
| 2 and $d$ units | $-dr$ | $A=h$ | $B=(1-h(u-c))/d$ |
| 2 a unit and $d$ a nonunit | $cr$ | $B=h$ | $A=(1-hd)/(u-c)$ |

In the first case $c,d$ belong to the maximal ideal. In the second the two unit conditions on $u,u+d$ give precisely the stated restrictions on $r$. In the last, $c=d-2y$ is a unit, $u+d$ is a unit exactly when $u$ is, and the equation forces $u-c$ to be a unit. These observations also invert each rule. The data $(z,y,r,h)$ are independent of $e,x$ and the charts respect local homomorphisms. Every finite commutative ring is a product of local ones. A unital map to a local factor selects one source factor by idempotents and is local there since nonunits in finite local rings are nilpotent. Taking products therefore gives natural isomorphisms for **all** finite-ring maps, with the zero ring contributing a singleton. The full functor on finite rings is constant up to natural isomorphism across the parameters, although the density encoding their integral solvability can have any computably enumerable Turing degree.

## 6. A fixed bilinear operation, including at primes of bad reduction

**Theorem 3.** Fix any nonzero integral bilinear map
$$
 B_0\colon\mathbb Z^a\times\mathbb Z^b\longrightarrow\mathbb Z^s.
$$
There is one system of affine linear equations and evaluations of $B_0$ with fixed coordinate wiring, with two integer inputs $e,x$, whose integral feasibility for nonnegative inputs is $x\in W_e$. Its solution functors on finite commutative rings are naturally isomorphic for all input pairs, including at primes where $B_0$ reduces to zero. The formulas of Theorem 1 thus select and measure its feasible labels. Here coordinate wiring allows feeding scalar variables into chosen slots with other slots zero and reading output coordinates. This specifies the model explicitly, since unrestricted vector unknowns with only whole-vector equations pose a different problem.

**Proof.** Choose a nonzero structure coefficient $b_0$ of $B_0$ and set $g=6|b_0|$. We have the scalar operation $(s,t)\mapsto gst$ by wiring and linear scaling. Each auxiliary gate has a uniquely determined value over every ring. If $m\ge1$ bounds the total degree of $F$, then $C=g^{m-1}F(e,x,z)$ can be computed with these operations. Indeed a monomial of degree $j\ge1$ acquires a factor $g^{j-1}$ using $j-1$ products, and the remaining factor comes from linear scaling.

In the equations of Section 5 put
$$
 c=gC,\qquad u=1+gU,\qquad y=-1+gV,\qquad W=U+2V+C.
$$
Then $u+d=-1+gW$. For each $(T,\epsilon)$ in $(U,1),(V,-1),(W,-1)$ impose, with a separate variable $T'$,
$$
 T+T'+\epsilon gTT'=0.
$$
Finally impose
$$
 A+gA(U-C)-2B+gB(2V+C)=1.
$$
All products are permitted. The first equations imply $(\epsilon+gT)(\epsilon+gT')=1$ by expansion, and the last is exactly the previous linear combination. Over the integers, the sign argument forces $c=0$ and hence $F=0$. Conversely take $U,V,W$ and their primed variables zero, $A=1$, $B=0$ at any zero of $F$.

Over a local ring where $g$ is a unit the change of coordinates is invertible, and the first equations are equivalent to the three ordinary inverse equations. Section 5 applies with the new $c$, still a multiple of 6. Where $g$ is a nonunit, $U,V,B$ are completely free over $z$. Each $T'$ is uniquely $-T/(1+\epsilon gT)$, and the coefficient $1+g(U-C)$ of $A$ is a unit, so $A$ is uniquely determined as well. This gives the required natural charts on both branches. Local maps preserve the branch, and the product argument again covers all finite-ring maps.

Simply multiplying equations by a structure coefficient could introduce spurious solutions over rings with zero divisors. Here the freely parametrized branch accounts for those primes directly. $\square$

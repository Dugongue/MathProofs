# The Boolean-natural semiring: hardness, and the linear fragment

Let $\mathbb{B}[\mathbb{N}]$ be the semiring of finite subsets of $\mathbb{N}$, with union as addition and Minkowski sum $XY=\{x+y:x\in X,y\in Y\}$ as multiplication. Its zero is $\emptyset$ and its unit is $1=\{0\}$; put $t=\{1\}$ and $I_n=\{0,1,\dots,n\}$. Every finite set is available as a constant. A *system* is a finite set of equations between polynomials in unknowns $X_1,\dots,X_n$, and $X\subseteq Y$ is expressed by the equation $X\cup Y=Y$. Whether the positive-existential theory of $\mathbb{B}[\mathbb{N}]$ is decidable is asked in *The decidability frontier of Diophantine problems* (Hexagon 2612.00860), Question J:q:semi(2). That question remains open; here we prove a hardness result and settle the fragment without products of unknowns.

## 1. Intervals and Presburger arithmetic

**Lemma 1.1.** $Y=I_n$ for some $n$ iff $\{0\}\subseteq Y$ and $Y\subseteq\{0\}\cup tY$.

*Proof.* The second condition says that every $y\in Y$ with $y\ge1$ has $y-1\in Y$. Together with $0\in Y$ and finiteness this gives $Y=I_{\max Y}$. The converse is clear. ∎

**Proposition 1.2.** Positive-existential Presburger arithmetic (atoms $x+y=z$, $x\le y$ and $x=k$ for constants $k$, combined with $\wedge,\vee,\exists$) is interpretable in the positive-existential theory of $\mathbb{B}[\mathbb{N}]$. Solvability of systems over $\mathbb{B}[\mathbb{N}]$ is NP-hard, and the set of solvable systems is recursively enumerable.

*Proof.* Represent $n\in\mathbb{N}$ by $I_n$, and relativise every unknown with Lemma 1.1. Then $I_aI_b=I_{a+b}$, $I_a\subseteq I_b$ iff $a\le b$, and the constant $k$ is the constant set $I_k$.

For NP-hardness use exact cover: given sets $T_1,\dots,T_k$ over a universe $U$, take unknowns $X_i$ with $\{0\}\subseteq X_i\subseteq I_1$, so that $X_i\in\{I_0,I_1\}$, and impose $\prod_{i:\,s\in T_i}X_i=I_1$ for every $s\in U$. A product of sets from $\{I_0,I_1\}$ equals $I_j$, where $j$ is the number of factors equal to $I_1$. So the solutions correspond to exact covers.

Recursive enumerability is clear, since candidate solutions are tuples of finite sets. ∎

## 2. Linear systems

Call a polynomial *linear* if each of its monomials contains at most one unknown, to the first power. So it is a union of terms $CX_i$ and constants $D$, with $C,D$ finite sets. A system is linear if all its polynomials are.

**Proposition 2.1.** The solution set of a linear system is closed under componentwise union. Consequently, no positive-existential formula all of whose systems (after bringing it to disjunctive normal form) are linear defines the set of singletons $\{\{n\}:n\in\mathbb{N}\}$, even with auxiliary unknowns.

*Proof.* A linear polynomial $f$ satisfies $f(\bar X\cup\bar X')=f(\bar X)\cup f(\bar X')$, because Minkowski multiplication by a constant distributes over union. So if $\bar X,\bar X'$ solve $f=g$, then $f(\bar X\cup\bar X')=g(\bar X\cup\bar X')$. Projections of union-closed sets are union-closed. A formula as in the statement defines a finite union of union-closed sets. A union-closed set that contains two distinct singletons also contains their union, which is not a singleton. So each of the finitely many pieces contains at most one singleton, and the formula cannot define the infinite set of all singletons. ∎

In the same way no such formula defines any relation that contains infinitely many tuples, no two of which have their union in the relation.

**Proposition 2.2.** Solvability of linear systems over $\mathbb{B}[\mathbb{N}]$ is decidable.

*Proof.* Let $c$ be the largest element of all constant sets occurring in the system ($c=0$ if there is none). Encode $\bar X$ by its columns $\chi(z)=([z\in X_1],\dots,[z\in X_n])\in\{0,1\}^n$, $z\in\mathbb{N}$, with $\chi(z)=0$ for $z<0$; only finitely many columns are nonzero. For a term $CX_i$ we have $z\in CX_i$ iff $\chi_i(z-\gamma)=1$ for some $\gamma\in C$. So whether every equation of the system holds *at $z$* (that is, $z$ lies in both sides or in neither) is determined by $j=\min(z,c+1)$ and the window $(\chi(z-c),\dots,\chi(z))$: for $z\ge c+1$ every $\gamma\le c$ satisfies $\gamma\le z$, and $z$ lies in no constant set. Call this condition $\mathcal{Q}(j,\text{window})$; it is computable. $\bar X$ is a solution iff $\mathcal{Q}$ holds at every $z\in\mathbb{N}$. If $z\ge c+1$ and the window at $z$ is zero, then $z$ lies in neither side of any equation, so $\mathcal{Q}$ holds.

Now form the finite directed graph whose states are pairs $(j,w)$ with $j\in\{0,\dots,c+1\}$ and $w\in(\{0,1\}^n)^c$ (the last $c$ columns). There is an edge labelled by a column $\chi$ from $(j,w)$ to $(\min(j+1,c+1),w')$, where $w'$ consists of the last $c$ columns of $w\chi$, whenever $\mathcal{Q}(j,w\chi)$ holds. By the previous paragraph, the system is solvable iff from the state $(0,0)$ one can reach, along some path, a state from which $c+1$ consecutive zero columns can be read. Indeed, after those zero columns the window is zero and $j=c+1$, so all later positions satisfy $\mathcal{Q}$; conversely a solution with $\chi(z)=0$ for $z>L$ yields such a path of length $L+1$. Reachability in a finite graph is decidable. ∎

Proposition 2.1 shows that any proof of undecidability of $\mathbb{B}[\mathbb{N}]$ by defining singletons must use products of unknowns; Proposition 2.2 shows that without such products the problem is decidable.

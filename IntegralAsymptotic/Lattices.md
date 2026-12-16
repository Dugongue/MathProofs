# Lattice tests for the asymptotic rank of an integer tensor

Use tensors in fixed order $k\ge 2$ over free integer modules of finite positive dimensions. Write $b$ for the product of the dimensions in a fixed format. The grouped power $T^{[n]}$ combines corresponding modes, retaining order $k$. Write $R$ for the least number of simple terms with integer vector factors. Submultiplicativity gives

$$
\rho(T)=\lim_n R(T^{[n]})^{1/n}=\inf_{n\ge 1}R(T^{[n]})^{1/n}.
$$

Every nonzero tensor has rate at least one. Put $T^{[0]}=1$. Our starting point is the polynomial span argument for fields in [Christandl, Hoeberechts, Nieuwboer, Vrana and Zuiddam](https://arxiv.org/abs/2411.15789). Over the integers a spanning family need not contain a lattice basis. We use several determinants to control the exponential cost.

## 1. The lattice bound

For a set $S$ of tensors of the given format with $\rho(U)\le q$ for $U\in S$, where $q\ge1$, set

$$
L_n(S)=\sum_{U\in S}\mathbb Z U^{[n]},\qquad
d_n=\binom{n+b-1}{b-1}.
$$

**Theorem.** For $n\ge1$ let $h$ be the rank of $L_n(S)$. Then $h\le d_n$, and

$$
T^{[n]}\in L_n(S)\quad\Longrightarrow\quad \rho(T)\le h^{1/n}q.
$$

Moreover, for each $u>h^{1/n}q$, there are constants $N_0,C$ independent of $T$ such that for every such $T$ and $N\ge N_0$ there is an integer decomposition of $T^{[N]}$ of length at most $u^N$ with every vector entry bounded in absolute value by

$$
(C\max(1,\|T\|_\infty))^N.
$$

**Proof.** The coordinates of a power repeat monomials of degree $n$ in $b$ entries, giving the dimension bound. Rank zero forces $T=0$. Otherwise take a finite list $U_1,\ldots,U_m$ from $S$ whose powers generate the lattice. This exists by finite generation of subgroups of a finite free abelian group. In a lattice basis the columns of these powers form an $h$ by $m$ integer matrix surjecting onto $\mathbb Z^h$. Its nonzero maximal determinants $g_J$ have gcd one, since reduction modulo each prime still has full row rank.

For each such column set $J$, the adjugate identity gives

$$
g_J T^{[n]}=\sum_{j\in J} a_{Jj}(T) U_j^{[n]}.
$$

The coefficients are integers bounded by $C_0 H^n$ where $H=\max(1,\|T\|_\infty)$. Indeed lattice coordinates are given on the rational span by a fixed rational left inverse, and there are finitely many adjugates.

Choose $v>q$ with $h^{1/n}v<u$. For all $j$ and $\ell\ge0$ use decompositions of $U_j^{[\ell]}$ of length at most $K v^\ell$ and vector entries at most $B^\ell$ in absolute value. For each $j$ repeat a fixed positive block attaining rate below $v$ and handle the bounded remainders by coordinate decompositions. Finitely many constants suffice.

Raise the displayed relation to grouped power $a\ge1$. For each of the $h^a$ words, group equal indices by permuting tensor factors within each mode. A letter of multiplicity $t$ uses the estimate for $\ell=nt$. This bounds the length for $g_J^a T^{[na]}$ by

$$
K^h h^a v^{na}.
$$

Absorb each word's scalar into one vector. The entry bound is then $(C_0 H^n)^a B^{na}$, increasing constants to at least one as needed.

The gcd of all $g_J^a$ is one. An integer combination giving one may be chosen with coefficients bounded by $C_1^a$ for fixed $C_1$. Indeed start with any such combination and reduce all coefficients except the first modulo the absolute first powered determinant. Solving for the first coefficient gives the bound by the triangle inequality. Combining all these expressions costs a fixed number of lists independent of $a$. For $N=na+t$, $0\le t<n$, append a coordinate decomposition of the remaining power with length at most $b^t$ and entries bounded by $H^t$. This proves both the stated height bound and the length bound for large $N$, since $h^{1/n}v<u$. Let $u$ decrease to $h^{1/n}q$ to conclude.

## 2. Exact sublevels and fixed gaps

Take $S_q=\{T\mid\rho(T)\le q\}$. Then

$$
S_q=\bigcap_{n\ge1}\{T:T^{[n]}\in L_n(S_q)\}.
$$

One inclusion is automatic. The other follows from the theorem since $d_n^{1/n}\to1$. A point outside $S_q$ therefore fails one lattice test. In Smith normal form a failure is a nonzero coordinate required to vanish, or a divisibility failure. Either persists modulo some prime power, so the entire residue class of the point at that prime power is outside $S_q$. In particular $S_q$ is closed in the profinite topology on integer coordinates. Levels below one are immediate.

**Exact obstruction for polynomial inputs.** For an integer polynomial family $T(e)$ in one variable, if even one integer has rate above $q$, an entire arithmetic progression does. Thus a weak sublevel cannot encode all the nonnegative integers alone, or any proper subset meeting every residue class. For instance the computably enumerable complete set containing all nonnegative integers and containing $-1-i$ precisely when program $i$ halts on $i$ is excluded in this direct parametrization. The statement concerns the specified parametrization. Closedness alone gives no general decision algorithm.

**Gap obstruction for arbitrary computable inputs.** Fix $1\le q<u$. Choose $n$ with $d_n^{1/n}q<u$. A single test of membership in $L_n(S_q)$ accepts every input of rate at most $q$ and rejects every input of rate at least $u$. A finite integer basis can be built into a decision program. This is an existence proof for each fixed gap and format. It supplies no algorithm for finding the basis from these data.

For fixed order the dimensions may even vary. The largest rational mode flattening rank $f$ is a lower bound by multiplicativity of matrix rank under powers. Reject if $f>\lfloor q\rfloor$. Otherwise compress each mode to its rational support intersected with the integer lattice. This intersection is saturated and hence a direct summand. Adapted unimodular bases are computable by Smith normal form. In these bases entries off the support vanish. Projection and inclusion preserve all power ranks in both directions, as does padding to a cube of side $\lfloor q\rfloor$. Handle zero separately. This reduces all remaining inputs to one format.

Consequently no total computable map from program indices to fully specified integer tensors of fixed order can put halting and nonhalting on opposite sides of such a fixed gap, in either orientation. Composing it with the existing decision program would decide halting. This also rules out any decoding of halting from a finite list of possible numerical rates by separating successive values with finitely many fixed gaps.

## 3. Precision and height

With a fixed upper bound on $f$ and fixed order, every fixed positive relative tolerance admits an approximation algorithm. After compression, nonzero rates lie in $[1,b]$. Use a finite rational geometric grid beginning at one and covering this interval with ratio $\lambda>1$. At each grid point $q$ use the preceding test with $u=\lambda q$. The first accepting point satisfies $\rho(T)<\lambda q$ and $q\le\lambda\rho(T)$. Choose $\lambda$ within the tolerance. This argument is nonuniform in precision and in the support bound.

In a fixed format the same grid and Section 1 give, for each $\epsilon>0$, constants $N_0,C$ for which every $T$ and every $N\ge N_0$ admit length at most $((1+\epsilon)\rho(T))^N$ with entries at most $(C\max(1,\|T\|_\infty))^N$. Use $\lambda^2<1+\epsilon$ and take maxima over the grid. A zero tensor uses the empty sum. This bound concerns approximate exponential cost. It gives no height bound for a shortest decomposition at a specified power.

[Overview and companion proofs](README.md)

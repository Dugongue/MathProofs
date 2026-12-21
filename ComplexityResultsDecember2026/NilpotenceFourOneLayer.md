# Polynomial ideal counts at nilpotence four with a one-dimensional middle layer

**Status:** Informal, for review; proved from the exact submodule count. This is a nontrivial tractable subclass of radical nilpotence four; no originality claim is made.

Let $F$ be a finite local Gorenstein algebra over $\mathbb F_q$ with $\mathfrak m^4=0$ and $\mathfrak m^3\ne0$. Put $S=\operatorname{Soc}(F)=\mathfrak m^3$. Assume $\dim(\mathfrak m^2/S)=1$. Let $V=\mathfrak m/\mathfrak m^2$, $v=\dim V$, and let $B:V\times V\to\mathfrak m^2/S$ be multiplication modulo $S$. Here $\dim F=v+3$.

**Theorem.** For every $1\le d<\dim F$, the number of $d$-dimensional ideals is
\[
I_d(F)=\binom{v}{d-2}_q+q^{d-1}\binom{v-1}{d-1}_q,
\]
with out-of-range Gaussian coefficients interpreted as zero. Also $I_0=I_{v+3}=1$. Thus all ideal counts, and all corresponding optimal zero-rectangle counts for the Frobenius multiplication tensor, are computable in polynomial time from the dimension alone.

**Proof.** Every nonzero proper ideal contains $S$. Set $R=\mathfrak m/S$ and choose a vector-space splitting $R=V\oplus W$, where $W=\mathfrak m^2/S$ is one-dimensional. Any submodule $D\le R$ projects to $U\le V$ and meets $W$ in either $0$ or $W$.

If $D\cap W=W$, then $D=U\oplus W$ for a unique $U\le V$, and it is automatically invariant under multiplication by $\mathfrak m$ because $\mathfrak m V\subseteq W$ and $\mathfrak m W=0$ in $R$. To make $\dim D=d-1$ we need $\dim U=d-2$, giving $\binom v{d-2}_q$ choices.

If $D\cap W=0$, then $D$ is the graph of a linear map $f:U\to W$ for a subspace $U\le V$ of dimension $d-1$. Stability requires $B(V,U)=0$, hence $U\le\operatorname{rad}(B)$. To compute its dimension, choose a generator $w$ of $W$ and write $uw=\ell(u)s$ for a nonzero linear form $\ell:V\to k$; it is nonzero because $\mathfrak m^3\ne0$. Write $uv=B(u,v)w$ modulo $S$, identifying $B$ with a scalar symmetric form. Associativity gives
\[
B(u,v)\ell(t)=B(v,t)\ell(u)
\]
for all $u,v,t\in V$. Choosing $t$ with $\ell(t)=1$ shows $B(u,v)=c\ell(u)\ell(v)$ by symmetry, for some scalar $c$. Since $W=\mathfrak m^2/S\ne0$, $B\ne0$, so $c\ne0$. Thus $\operatorname{rad}(B)=\ker\ell$ has dimension $v-1$. There are $\binom{v-1}{d-1}_q$ choices for $U$ and $q^{d-1}$ choices for $f$. Summing the two disjoint cases gives the formula. The quotient correspondence between ideals and submodules and the tensor correspondence follow from the socle and unit-contraction arguments. ∎

**Remaining case.** The unrestricted problem at $\mathfrak m^4=0$ has $\dim(\mathfrak m^2/S)$ unbounded. Its exact count involves a family of symmetric bilinear maps into that middle layer, so this one-layer formula does not settle the general threshold.

**Sanity check.** For $F=\mathbb F_q[t]/(t^4)$, one has $v=1$, so the formula gives exactly one ideal in each dimension $d=1,2,3$, namely $(t^{4-d})$.

For a family with unbounded dimension, take generators $x,y_1,\ldots,y_{v-1}$ with $x^4=0$, $xy_i=0$, $y_i y_j=0$ for $i\ne j$, and $y_i^2=x^3$. Its socle is $kx^3$ and its middle layer is $kx^2$ modulo the socle. The theorem gives the same formula for every choice of $v$; in particular $I_2=1+q\binom{v-1}{1}_q$.

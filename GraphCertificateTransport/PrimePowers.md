# An affine formula at every prime-power index

Let $\nu_n(W)$ count **normal** subgroups of index $n$ of the group given by a finite presentation. The group presented need not be finite. Throughout, indices and moduli are constants. A Gaussian coefficient $\displaystyle {b\brack j}_p$ counts codimension-$j$ subspaces in dimension $b$ over $\mathbb F_p$. It is zero for $j>b$.

**Theorem 1.** Let $p$ be prime, $a\ge3$, $R=\lfloor(a-1)/2\rfloor$. For a Boolean circuit with $c$ accepting inputs, one can construct in polynomial time a presentation of a **finite** group $W$ of class at most two and $p$-power order, with

$$
 \boxed{\displaystyle
 \nu_{p^a}(W)={b\brack a}_p+
 p^{b-a+1}{b-2R\brack a-1-2R}_p\,c .}
$$

Here $b$ can be any sufficiently large polynomially bounded integer. The lower bound is linear in the number of wires for fixed $a$. The first term counts abelian quotients by kernel. Every kernel in the second term determines an accepting input in polynomial time from a quotient table and generator images. The exponent of $W$ divides $p$ for odd $p$ and divides four for $p=2$.

The slack $a-1-2R$ is zero or one. In particular for odd $a$ the multiplier is just $p^{b-a+1}$. For **any** fixed $m\ge2$ coprime to $p$ we can choose $b$ so that

$$
                  \nu_{p^a}(W)\equiv c\pmod m .
$$

The same construction gives this formula for index $p^a s$ with $(s,p)=1$ by adjoining a direct cyclic factor of order $s$. Every subgroup of the direct product splits over the coprime factors by taking suitable powers. The only possible kernel on the cyclic factor is trivial.

## 1. Amplifying rank in the commutator

Use AND, NOT and a true output. On a space $U$ with basis indexed by a constant coordinate $0$ and the wires take the symmetric matrices $\mathcal M$ defined over $\mathbb F_p$ by
$$
 M_{ii}=M_{0i},\quad
 M_{ij}=M_{0k}\ (k=i\wedge j),\quad
 M_{0i}+M_{0k}=M_{00}\ (k=\neg i),\quad M_{0o}=M_{00}.
$$
Here $i$ runs over wires in the first equation and $o$ denotes the output. A nonzero symmetric rank-one matrix has the form $\alpha f f^t$. If $f_0=0$, the diagonal equations give $f=0$. Normalize $f_0=1$, absorbing the square into $\alpha$. Now $f_i^2=f_i$, so rank-one lines correspond bijectively to accepting inputs, with all gates forced.

Put $Z=\mathcal M^*$ and $V=U^R\oplus U^R\oplus\mathbb F_p^t$, with $t\ge0$ chosen so $b=\dim V\ge a$. For $v=(x,y,z)$ and $v'=(x',y',z')$ set
$$
 C(v,v')(M)=\sum_{i=1}^R x_i^t M y'_i .
$$
Use the law $(v,h)(v',h')=(v+v',h+h'+C(v,v'))$ on $W=V\times Z$. Bilinearity gives associativity, identity $(0,0)$ and inverse $(-v,-h+C(v,v))$. The $k$th power adds $\binom k2 C(v,v)$ to $kh$ in the last coordinate, giving the exponent bound. Commutators span $Z$, since any functional annihilating all of them corresponds to a matrix with every entry zero. Thus $W'=Z$.

Take basis generators of $Z$ and the standard lifts of the basis of $V$. Present $Z$ as central elementary abelian, give the basis lifts order $p$, and prescribe their pairwise commutators by the displayed law. Collection gives at most $p^{b+\dim Z}$ elements, achieved by the coordinate model. This is an exact polynomial-length presentation, including when $\mathcal M=0$.

## 2. Counting the kernels

Let $N$ be a normal subgroup of index $p^a$, $H=N\cap Z$, $L=H^\perp\subseteq Z^*=\mathcal M$ and $r=\dim L$. Its projection $D$ to $V$ has codimension $a-r$. If $r=0$ we get precisely the abelian contribution in Theorem 1.

For $r>0$ and $0\ne M\in L$, normality places $D$ in the radical of the alternating form
$$
             (v,v')\longmapsto (C(v,v')-C(v',v))(M).
$$
This form has rank $2R\operatorname{rank} M$, by its off-diagonal block description. Consequently
$$
        2R\operatorname{rank} M\le a-r\le a-1<4R .
$$
Thus every nonzero member of $L$ has rank one. In fact $r=1$. Two independent rank-one symmetric matrices have independent defining vectors $f,g$, and their sum has rank two by factoring it as $[f\ g]$ times a nonsingular diagonal matrix times $[f\ g]^t$. This works in characteristic two as well. There are exactly $c$ choices for $L$. Reading the kernel of the restriction to $Z$ recovers its line, and dividing row zero by $M_{00}$ recovers the assignment. A quotient table of constant size suffices to find that restriction kernel by linear algebra on the elementary abelian image.

For each such $L$ there are ${b-2R\brack a-1-2R}_p$ choices of $D$ of dimension $b-a+1$ in the radical. On this radical all $x_i,y_i$ are in the kernel of $M$, so even the unsymmetrized $C$ vanishes modulo $H$ when either argument lies there. In $W/H$ the inverse image of $D$ is therefore a central vector group $D\times(Z/H)$. The possible $N/H$ are exactly the graphs of the $p^{b-a+1}$ linear maps $D\to Z/H$. This proves the formula.

For the residue assertion, consider the column with entries ${d\brack j}_p$ for $0\le j\le a$. Increasing $d$ by one applies a fixed lower triangular matrix with diagonal $p^j$ and subdiagonal one, by the Gaussian recurrence. This matrix is invertible modulo $m$ and hence has finite order. Choose $b$ congruent to $a-1$ modulo a common multiple of that order and the order of $p$ modulo $m$. The first coefficient becomes zero, the second one, by comparison with $b=a-1$ in the formula. This comparison is only of residues. The actual presentation uses $b$ large enough to hold all coordinates. $\square$

**Central restrictions.** If we kill any specified subspace of $Z$, the same formula holds with $c$ replaced by the number of accepting inputs whose matrix annihilates that subspace. Indeed these are exactly the surviving lines, and no abelian kernel is lost. For $p=2$ the functional $M\mapsto M_{0i}$ on $\mathcal M$ is an element of $Z$ reading wire $i$ on normalized lines. Products of these elements read parity.

## 3. Computing residues in the defining characteristic

**Theorem 2.** For fixed $p,a$ and any finite presentation of length $N$, one can compute $\nu_{p^a}$ modulo $p^e$ in time $p^{O_a(e+1)}N^{O(1)}$, for $e\ge1$. Thus even $O(\log(N+2))$ low base-$p$ digits cost polynomial time.

Let $d=\dim\operatorname{Hom}(W,C_p)$, computed from exponent sums. For each isomorphism type $Q$ of order $p^a$, the number of kernels is the number of epimorphisms divided by $|\operatorname{Aut}(Q)|$. For elementary abelian $Q$ the answer is $\displaystyle {d\brack a}_p$, computed by the Gaussian recurrence. For every other type the Frattini subgroup $\Phi(Q)=Q^p[Q,Q]$ is nontrivial. It contains a central subgroup $C$ of order $p$, by the conjugation orbit count on $\Phi(Q)$. Twisting a surjection by any map to $C$ again gives a surjection, since its image still generates modulo $\Phi(Q)$, and the twisting action is free. Thus the number of kernels of this type is divisible by
$$
              p^{\max(0,d-v_p(|\operatorname{Aut}(Q)|))}.
$$
If $d$ exceeds a constant depending on $p,a$ plus $e$, only the elementary answer remains modulo $p^e$.

Otherwise enumerate maps up a central series of each target with factors of order $p$. For a given map to the preceding quotient, lift each generator arbitrarily. Correct its lift by a central power. Each relator then imposes one affine equation on the correction exponents, with the usual exponent-sum coefficients. The system is inconsistent or has exactly $p^d$ solutions. Enumerate them and finally test generation. At most $p^{ad}$ tuples occur at the last level, and the same upper bound works at each earlier level. Division by automorphism orders is performed on exact counts in this case. Since $v_p(|\operatorname{Aut}(Q)|)\le a^2$ by the bound of $a$ on the generator number and the permutation of generating tuples, this proves the time bound. $\square$

The two elementary facts used about Frattini subgroups follow because maximal subgroups of finite $p$-groups are normal of index $p$, and the maximal subspaces of an elementary abelian quotient intersect trivially. In particular, for $d\ge a$ the elementary contribution is one modulo $p$. For fixed $p,a$, deciding **nonzero** modulo any fixed multiple of $p$ at index $p^a$ is consequently in P. Large $d$ gives a yes answer and bounded $d$ gives the exact count. This statement concerns the nonzero test, even when computing the complete remainder has hard components.

## 4. A consequence for comparisons

For any fixed even prime-power index $2^a$ with $a\ge3$, the number of nonabelian kernels in Theorem 1 is a known positive multiple of the number of isomorphisms of two graphs. Use a circuit checking the permutation array and every adjacency. A quotient with nonabelian image gives an actual isomorphism, and all isomorphisms give the same number of kernels. The same argument applies to explicit polynomial-time transport predicates, including dense finite-field tensor isomorphism with or without determinant conditions. A test for the existence of an arbitrary kernel would lose the distinction because of the abelian term.

# Recovering abelian extensions from absolute Stark values at one complex place

**Scope.** This is a conditional result for [ProofAtlas, version 36, status 12](https://www.proofatlas.ai/data/open-problems/top500-v36-status-12.json), problem 15. It treats every base field with exactly one complex place and at least one real place. It assumes the rank-one abelian Stark statement in [the rank-one deduction](Stark.md), with the same unverified external inputs. The construction uses partial zeta derivatives, algebraic conjugates, finite group operations and square roots. In particular, the individual real exponential values need not belong to the desired extension. No general solution of Hilbert's twelfth problem is claimed.

**Theorem.** Let $F$ have signature $(r_1,1)$ with $r_1>0$ and fix one of its two nonreal embeddings into $\mathbb C$. Given a finite ray class quotient of $F$, generators of the corresponding extension over $F$ can be obtained from the operations just listed. Write $c$ for complex conjugation. For a cyclic quotient of the type in Section 1, if $cF\ne F$ under ordinary complex conjugation, the character cutting out the extension can be read from the conjugate absolute values by a test on a finite group. If $cF=F$, the initial absolute values already generate the compositum of the desired cyclic field and its complex conjugate. One can separate the desired field by its specified Frobenius character.

## 1. The special values and their degree bounds

Write $c$ for ordinary complex conjugation. Start with a nontrivial finite order ray character $\chi$ which is odd at **every** real place and ramified at some finite place. Work with its primitive conductor. Write $G$ for the quotient of the ray class group by its kernel and regard $\chi$ as faithful on $G$. Let $S$ consist of the infinite places and the finite conductor primes. In particular $|S|\ge3$. Write $v$ for the complex place. For $g\in G$ put

$$
 Z_g(s)=\sum_{\substack{\mathfrak a\subseteq\mathcal O_F,\ \mathfrak a\ne0\\
    (\mathfrak a,S_{\rm fin})=1,\ [\mathfrak a]=g}}
       (N\mathfrak a)^{-s}
       \qquad(\Re s>1)
$$

and continue by the finite character decomposition into Hecke functions. The notation $[\mathfrak a]$ refers to the prescribed ray quotient, using arithmetic reciprocity. Set

$$
 m=[F: \mathbb Q]\,|G|,\qquad M=(2m^2)!,\qquad
 P_g=\exp(-M Z'_g(0)).
$$

These data use only $F$ and the ray character.

For the proof, let $K$ denote the class field of the quotient, embedded over the chosen embedding of $F$. Its existence and Artin action are the usual existence and reciprocity theorems of global class field theory. The place $v$ splits completely and one can take $w$ induced by the chosen embedding of $K$. Write $e=|\mu(K)|$. Since $\varphi(e)\le m$ and $\varphi(e)^2\ge e/2$, one has $e\mid M$. The latter inequality follows on taking the product of $\varphi(q^a)^2/q^a$ over prime powers exactly dividing $e$. All factors are at least one except possibly the factor for $2^1$, which is $1/2$.

By rank-one Stark and complex normalization $|x|_w=|x|^2$, there is an algebraic unit $b=u^{M/e}$ in $K$ with

$$
             P_g=(g b)\,c(g b)=|g b|^2 .
$$

Every embedding of $K$ over a real embedding of $F$ takes $b$ to a number of modulus one, since $|S|>2$. The same condition gives the unit property at every finite place. The normalization of the root of unity in $u$ has disappeared.

Each $P_g$ is an algebraic integer of degree at most $m^2$ over $\mathbb Q$. Each of its conjugates is a product of two conjugates of $b$, so has modulus at most $B=\max(1,\max_g P_g)$. Indeed the embeddings over the nonreal pair take $b$ to $g b$ and $c(g b)$, and all other embeddings have modulus one. Hence the absolute value of every coefficient of the monic minimal polynomial of $P_g$ is bounded by $(1+B)^{m^2}$ by elementary symmetric functions. This gives an intrinsic algebraic interpretation of the real values even without knowing the defining polynomial of $K$. For example, take any integer upper bound strictly exceeding $B$. The permitted polynomials then give a finite set of distinct real roots, within which sufficiently small intervals about the displayed special values distinguish the required numbers.

## 2. Why the absolute values retain the field

Put $L_g=\frac12\log P_g$. The sum

$$
 D=\sum_g\chi(g)L_g=-\frac{M}{2}L'_S(\chi,0)
$$

is nonzero. In fact the Artin order formula counts precisely one place on which $\chi$ is trivial on the decomposition group. It is nontrivial on every real decomposition group by oddness and on each finite conductor inertia group by primitivity. The complex place contributes one. See [Rubin, equation (6)](https://www.numdam.org/article/AIF_1996__46_1_33_0.pdf).

Let $H=\mathrm{Gal}(\overline{\mathbb Q}/F)$ with the algebraic closure inside $\mathbb C$, let $C=H\cap cHc$, and set $r(h)=\chi(h|_K)^{-1}$ on $H$. For $h\in H$ consider the scalar

$$
 A(h)=\frac{\sum_g\chi(g)\log|h(P_g)|}{D}.
$$

The embedding $hc$ on $F$ cannot be the given embedding, because $h$ fixes $F$ and $c$ is nontrivial on $F$. If $h\in C$ it is the conjugate embedding. Otherwise it is real, since there is only one complex pair. In the first case $hc=c(chc)$ with $chc\in H$. In the second case $|hc(g b)|=1$. Translating the two possible logarithm sums by the actions on $K$ gives

$$
 A(h)=
 \begin{cases}
 r(h)+r(chc),& h\in C,\\
 r(h),& h\notin C .
 \end{cases}                                                       \tag{2}
$$

If $h$ fixes every $P_g$, then $A(h)=2$. The sum of two complex numbers of modulus one can equal $2$ only when both equal $1$. Hence $r(h)=1$, and faithfulness gives $h|_K=1$. Galois correspondence proves

$$
                 K\subseteq F(P_g:g\in G).                       \tag{3}
$$

If $cF=F$, the field on the right is stable under $c$, since all $P_g$ are real. It thus contains $cK$ as well and equals $K\cdot cK$ by the product formula for $P_g$. Both factors are abelian over $F$.

## 3. Selecting the correct cyclic field

Let $N$ be the normal closure over $\mathbb Q$ of $F(P_g:g\in G)$. It is specified by the values in Section 1. By (3) it contains $K$. All the groups and functions in (2) now descend to the finite group $\mathrm{Gal}(N/\mathbb Q)$ with $H=\mathrm{Gal}(N/F)$, and $c$ restricted to $N$.

Suppose first that $cF\ne F$. Then $C$ is proper in $H$. In fact $C$ can be recognized even from the scalars alone. One has

$$
 h\notin C
 \quad\Longleftrightarrow\quad
 |A(h)|=1\quad\text{and}\quad A(h^2)\ne -A(h)^2.
$$

For $h\in C$, the two summands $z_1,z_2$ in (2) are roots of unity. If $|z_1+z_2|=1$, their ratio is a primitive cube root of unity. It follows that $z_1^2+z_2^2=-(z_1+z_2)^2$, giving the asserted exclusion. For $h\notin C$, $A(h^2)$ differs from $A(h)^2$ by zero or by a number of modulus one. Neither difference can be $-2A(h)^2$. All the tests concern a finite set of possible sums of roots of unity of order dividing $|G|$.

Choose $t\in H\setminus C$. Recover $r$ as $A$ on $H\setminus C$ and as $A(th)/A(t)$ for $h\in C$. The desired field is $N^{\ker r}$. Explicit generators are obtained by summing the conjugates of each member of an $F$-basis of $N$ over $\ker r$. These sums span the fixed field because averaging is a projection in characteristic zero.

If $cF=F$, the two terms of (2) need not distinguish the two characters on $H$. In this case put $E=F(P_g:g\in G)$, already shown to be abelian over $F$. Take unramified prime ideals of $F$ outside $S$ whose Frobenius elements generate $\mathrm{Gal}(E/F)$. Such a finite set exists by Chebotarev. Prescribe on those elements the values $\chi([\mathfrak p])$ from the given ray quotient. This determines a unique character of $\mathrm{Gal}(E/F)$, since restriction to $K$ followed by $\chi$ gives one by the compatibility of arithmetic Frobenius with restriction. The fixed field of its kernel is $K$. The same conjugate sums now over that kernel in $E$ give generators. This selection uses reciprocity in an extension already generated by the special values.

## 4. Removing the sign and ramification restrictions

Let $\psi$ be any finite order ray character. Choose a finite prime $\mathfrak q$ of odd residue characteristic away from its conductor. By weak approximation choose $a\in F^\times$ of valuation one at $\mathfrak q$, negative at precisely the real places where $\psi$ is even. The quadratic character $\eta$ of $F(\sqrt a)/F$ is ramified at $\mathfrak q$ and has the chosen signs at infinity. The primitive character underlying $\chi=\psi\eta$ therefore satisfies Section 1. Apply the construction to $\chi$.

In the compositum of the resulting cyclic field with $F(\sqrt a)$, the quotient of the two characters is $\psi$. The character for the first cyclic field is recovered by inverting $r$ in the first case of Section 3, or directly by the Frobenius prescription in the second. The quadratic character is read from the action on $\sqrt a$. Taking conjugate sums over the kernel of the quotient gives generators of the cyclic field prescribed by $\psi$.

Finally the characters of any finite abelian ray quotient separate its elements. The compositum of the cyclic fields just constructed is therefore exactly the requested class field. The proof used the single complex pair in (2). With several complex places, additional conjugate factors can carry nonzero logarithms and this argument does not establish the same conclusion.

## 5. The corresponding totally real construction

For comparison, the same rank-one hypothesis gives a shorter construction for every totally real $F$. Choose one real place $v$ and require a cyclic character to be even at $v$ and odd at every other real place. Require ramification at two distinct finite primes. These requirements can always be arranged by the quadratic twist of Section 4, prescribing valuation one at two odd primes outside the initial conductor and prescribing all signs. In particular the twisted character is nontrivial. Take $S$ as in Section 1. Again exactly one decomposition group is in the kernel and $|S|\ge3$.

Embed the cyclic field at the split real place. With the same $m,M,Z_g$ as above, now set

$$
 Q_g=\exp(-2M Z'_g(0))=(g u)^{2M/e}.
$$

Real normalization and evenness of the exponent give the equality, and $Q_g\in K$. If $\tau\in G$ fixes $Q_1$, it fixes every $Q_g$ by commutativity. Translating the nonzero Fourier coefficient $\sum_g\chi(g)\log Q_g=-2M L'_S(\chi,0)$ shows $\chi(\tau)=1$. Thus $K=F(Q_1)$. The action is explicitly $g(Q_1)=Q_g$. Untwisting and taking the character compositum as in Section 4 gives the desired generators.

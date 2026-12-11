# Realization rank is the obstruction rank of cuts: proofs

Setting and notation are those of GhostFramesFoundations. $A_0^\sharp$ carries the weak-* topology $\sigma(A_0^\sharp,A_0)$, whose continuous dual is $A_0$. The witness states are $S(C)$, $H(C)=\overline{\mathrm{conv}}\,S(C)$, and $\pi_0$ is restriction to $A_0$. Ghost sets decrease along levels: $K_\alpha\subseteq K_\beta$ for $\alpha<\beta$, so restriction maps $G_\beta$ into $G_\alpha$, and $\pi_0G_\beta\subseteq\pi_0G_\alpha$. Hence "$r\le\alpha$" and "$\rho\le\alpha$" are both upward closed in α.

For $a\in A_0$, every continuous linear functional on $A_0^\sharp$ attains the same infimum on a set and on its closed convex hull. So $\inf_{H(C)}a=\inf_{w\in C}\mathrm{ev}_w(a)=:\inf_Ca$, which is $+\infty$ when $C=\emptyset$.

## Lemma 0 (one level)

For every level α:
$$\pi_0G_\alpha\subseteq H(C)\iff G_\alpha(I[a,c];\mathfrak F[a,c])=\emptyset\ \text{ for every cut } (a,c).$$

*Proof.* (⇐) Suppose $E\in G_\alpha$ with $\pi_0E\notin H(C)$. By Hahn–Banach separation of a point from a closed convex set in the locally convex space $A_0^\sharp$, there are $a\in A_0$ and $t\in\mathbb R$ with $E(a)<t\le\inf_{H(C)}a=\inf_Ca$. When $C=\emptyset$, take $a=0$ and any $t>0$. Choose $c$ with $E(a)<c<t$. Then $(a,c)$ is a cut, and $E(c\mathbf 1-a)=c-E(a)>0$. So $E\ge0$ on $K_\alpha+\mathbb R_{\ge0}(c\mathbf 1-a)$ and $E\in G_\alpha(\text{cut})$.

(⇒) Suppose $E\in G_\alpha(\text{cut})$ for a cut $(a,c)$. Then $E\in G_\alpha$, and $E(c\mathbf 1-a)\ge0$ gives $E(a)\le c<\inf_Ca=\inf_{H(C)}a$. So $\pi_0E\notin H(C)$. ∎

## Theorem A (cut formula)

By Lemma 0 and monotonicity, $r\le\alpha$ iff $\rho(\text{cut})\le\alpha$ for every cut. For every α, "$r\le\alpha$" therefore coincides with "$\sup_{\rm cuts}\rho\le\alpha$". The least such α, or ∞ if there is none, is the same on both sides. If $C=\emptyset$, then $H=\emptyset$ and $r\le\alpha\iff G_\alpha=\emptyset$, so $r=\rho$. ∎

## Theorem B (proof form)

Assume (OU) at α and $C\neq\emptyset$. The cut cone $K_\alpha+\mathbb R_{\ge0}(c\mathbf 1-a)$ contains $K_\alpha$, so (OU) holds for it. By Thm 1(a) of the foundations package, the cut has no level-α ghost iff $-\mathbf 1=k+\lambda(c\mathbf 1-a)$ for some $k\in K_\alpha$ and $\lambda\ge0$. The case $\lambda=0$ would give $-\mathbf 1\in K_\alpha$, which is impossible because a witness supplies a ghost. So $\lambda>0$, and $a-(c+1/\lambda)\mathbf 1=k/\lambda\in K_\alpha$. Conversely, $a-c'\mathbf 1\in K_\alpha$ with $c'>c$ gives $-\mathbf 1=\frac{1}{c'-c}\big[(a-c'\mathbf 1)+(c\mathbf 1-a)\big]$, which lies in the cut cone. Hence:

> the cut $(a,c)$ has no level-α ghost ⟺ $a-c'\mathbf 1\in K_\alpha$ for some $c'>c$.

Since $\mathbf 1\in K_\alpha$, "for every $c<\inf_Ca$ there is $c'>c$ with $a-c'\mathbf 1\in K_\alpha$" is equivalent to "for every $c<\inf_Ca$, $a-c\mathbf 1\in K_\alpha$". For one direction, pick $c'\in(c,\inf_Ca)$ in the right-hand statement. For the other, $a-c\mathbf 1=(a-c'\mathbf 1)+(c'-c)\mathbf 1$. Combining with Lemma 0 gives the claim. The finite-dimensional version without (OU) uses Thm 1(b) of the foundations package in place of 1(a).

*Strictness is necessary.* Take $J=(x^2)\subseteq\mathbb R[x]$, $A_k=\mathbb R[x]_{\le2k}/J=\mathrm{span}\{1,x\}$, and $K_k=M_k(J)$. (OU) holds: $\lambda\pm x\equiv(\sqrt\lambda\pm x/(2\sqrt\lambda))^2$ mod $J$. A ghost has $E(1)=1$ and $E(x)=t$, with $E((p+qx)^2)=p^2+2pqt\ge0$ for all $p,q$, which forces $t=0$. So $\pi_0G_1=\{0\}=\mathrm{conv}\,V_{\mathbb R}(J)$ and $r\le1$. Yet $a=-x$ has $\inf_Ca=0$ and $-x\notin M_k(J)$ for every $k$. This is Gouveia–Parrilo–Thomas, Example 1.6. Only the weakenings $-x+\varepsilon$ are derivable. ∎

## Theorem C (exactness)

Uniform $r\le\alpha$ implies exactness. If $C(I)=\emptyset$, then $\rho(I)=r(I)\le\alpha$, so $G_\alpha=\emptyset$. If $C(I)\ne\emptyset$, a witness gives a ghost.

Conversely, let the class be cut-closed and the frame exact at α. Each cut of a member is a member with no witnesses, so exactness gives it no level-α ghost. By Lemma 0, $r\le\alpha$. ∎

## Theorem D

If $E\in G_\alpha$ and $\pi_0G_\alpha\subseteq H(C)$, then $H(C)\neq\emptyset$, so $C\neq\emptyset$. By Lemma 0, the hypothesis $r\le\alpha$ is the conjunction over all cuts of "$G_\alpha(\text{cut})=\emptyset$". ∎

## Theorem E (Choquet form)

Under (OU) at α, $G_\alpha$ is weak-* compact convex, so $P:=\pi_0G_\alpha$ is compact convex. Since $S(C)\subseteq P$, the set $Y:=\overline{S(C)}$ is compact. If $r\le\alpha$ then $H(C)\subseteq P\subseteq H(C)$, so $P=\overline{\mathrm{conv}}\,Y$ with $Y$ compact. Milman's converse to the Krein–Milman theorem then gives $\mathrm{ext}\,P\subseteq Y$. Conversely, if $\mathrm{ext}\,P\subseteq Y$, then Krein–Milman gives $P=\overline{\mathrm{conv}}\,\mathrm{ext}\,P\subseteq\overline{\mathrm{conv}}\,Y=H(C)$. ∎

## Theorem F (c.e. barrier)

Assume every member has $r(I)<\omega$. Then the following equivalence holds for rational data:
$$c<\inf_{C(I)}a\iff\exists n<\omega\ \exists c'\in\mathbb Q,\ c'>c:\ a-c'\mathbf 1\in K_n(I).$$
(⇒) If $C(I)=\emptyset$, then at $n=\rho(I)=r(I)$ we have $-\mathbf 1\in K_n$ by (OU) and Thm 1(a). Then $K_n=A_n$, since any $b$ equals $(\lambda\mathbf 1+b)+\lambda(-\mathbf 1)$. If $C(I)\neq\emptyset$, choose a rational $c'\in(c,\inf a)$ and apply Theorem B at $n=r(I)$. (⇐) Soundness gives $a\ge c'>c$ on $C$. The right-hand side is c.e. because the cones are uniformly c.e. So the set of strictly valid base inequalities would be c.e., contrary to hypothesis. ∎

## Theorem G (dictionary)

(i) In the frame $A_k=\mathbb R[x]_{\le2k}/J$, $K_k=M_k(J)$, $W=\mathbb R^n$, $C=V_{\mathbb R}(J)$, a level-$k$ ghost is a $y\in M_k(J)^*$ with $y(1)=1$. Its restriction to affine-linear classes is the point $(y(x_1),\dots,y(x_n))$. So $\pi_0G_k=Q_k(J)$ in the notation of GPT Definition 2.4, and $H(C)$ is $\overline{\mathrm{conv}}\,V_{\mathbb R}(J)$ (finite dimension, bipolar). Hence $r\le k\iff Q_k(J)\subseteq\overline{\mathrm{conv}}\,V_{\mathbb R}(J)\iff\overline{Q_k(J)}=\overline{\mathrm{conv}}\,V_{\mathbb R}(J)$, using GPT Lemma 2.5 for $\supseteq$. GPT Prop. 2.6 gives $\overline{Q_k}\subseteq\mathrm{TH}_k$, and Thm 2.8 gives equality when $M_k(J)$ is closed. The rest follows.

(ii) For a rational polytope $P=\{x:Mx\le b\}$, let $W=\mathbb Z^n$ and $C=P\cap\mathbb Z^n$. Let $A_0$ be the affine functions, and let $K_t$ be the cone of affine functions $\ge0$ on the $t$-th Chvátal closure $P^{(t)}$, restricted to $A_0$ ($A_t=A_0$). Then (OU) holds when $P$ is bounded, $\pi_0G_t=P^{(t)}$ (finite dimension, bipolar), $H(C)=P_I$, and $r$ is the least $t$ with $P^{(t)}=P_I$, which is the Chvátal rank. Theorem A expresses it as the supremum over valid inequalities of the least $t$ at which the inequality becomes valid for $P^{(t)}$. For polyhedra this identity is immediate (finitely many facets). Its proof-theoretic form, the rank of cutting-plane derivations, is treated by Chvátal–Cook–Hartmann (recalled, not reopened here).

(iii) The Sherali–Adams and Lovász–Schrijver cases are identical in form, with $P^{(t)}$ replaced by the $t$-th level projection. ∎

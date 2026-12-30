# Rational chains and all rationally parametrized families

Use [the fixed-plane construction](README.md) and any flag type $1\le k_1<\cdots<k_r=k\le n$. Write $X_{\mathbf k}$ for the corresponding scheme of flags of extensions. Let $Y_i$ denote the original label schemes before adjoining $Z$. Then
$$
 X_{\mathbf k}(\mathbb Q)/R
   \ \simeq\ \coprod_{i\ge k} Y_i(\mathbb Q)/R .
$$
Here direct relations use morphisms from the projective line at rational source points. More precisely, any map from an integral scheme with dense rational points to $X_{\mathbf k}$ factors uniquely through the closed union
$$
 \coprod_{i\ge k}Y_i\times\operatorname{Flag}(k_1,\ldots,k_r\mid i).
$$
This includes rational maps from projective spaces on their loci of definition.

Indeed place these products over the distinguished point $a_0$. On the $i$-th block the first $i$ columns vanish scheme-theoretically and the rest are independent by the disjoint supports and exclusion from the later blocks. Thus the kernel is the fixed coordinate $i$-space, giving precisely the claimed closed embeddings by the flag description. Every rational point belongs to this union since $Z$ has no rational point. Density and reducedness give factorization. Over a single block two rational flags are directly related whenever their projections are. Interpolate invertible matrices taking the standard flag to the desired flags by a matrix pencil, and extend the resulting rational map to the projective line by properness. Combine with the given direct relation on the label scheme after reparametrization. The converse follows by projection, and distinct blocks cannot be joined since the source is connected. This also preserves minimum chain lengths when projections differ within one block.

If the sets $S_i$ consist of ordinary integers, every rational curve parametrized over $\mathbb Q$ projects constantly to the parameter line. Indeed a nonconstant rational function takes nonintegral values on some rational inputs by continuity on a real interval where its derivative is nonzero. The labels thus separate rational chain classes and for a computably enumerable complete label set the existence of a class above a specified integer is undecidable.

One can also force every rational point to lie on a nonconstant parametrized rational curve. Replace each $Y_i$ at the outset by $Y_i\times\mathbb P^1$ over the same label space. The extra factor supplies the curves by the displayed product description without changing the label images or the chain quotient. For each integer label, deciding whether there exists even one such curve above it can therefore be undecidable on one smooth canonically polarized flag variety of extensions (take a single rank).

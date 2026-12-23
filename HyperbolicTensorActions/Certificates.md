# 6. Polynomial recovery and algebraic proofs

Over an arbitrary field, keep the mixed records and group conventions of §2. This section gives a polynomial choice on a fixed transporter scheme. The coefficients may depend on both records. It therefore concerns proof transfer for a given comparison.

**Theorem 6.1.** For every pair of records with matching support dimensions and pairing ranks there is a polynomial map from the padded transporter scheme to the ordinary transporter scheme, of degree at most three in the padded matrices and their inverses. It preserves the actual maps on primal and dual supports. Neither side needs to be concise. It need not recover the action of an original transporter outside these supports.

Let the maximum word length be $w\ge1$. Use variable matrices for the actions and inverses with both inverse equations. Impose the tensor equations and, on the padded side, preservation of the chosen forms, using coefficient equations for quadratic forms. Use inverse transposes for ordinary dual slots. Write $d_{\rm ord},d_{\rm pad}$ for minimal Polynomial Calculus refutation degrees, taking infinity for no refutation. There is an absolute $C$ such that

$$
d_{\rm ord}\ \le\ d_{\rm pad}\ \le\
\max\{3d_{\rm ord},C(w+1)\}.
$$

The upper bound assumes the same matching data as the polynomial map. The lower bound holds for every pair. They are degree statements for these encodings over the coefficient field, without extra field equations.

## 6.1 Support equations with bounded derivations

Write $M$ for a padded map and $N$ for its inverse. A flattening equation has the form $M T K^T=T'$ with $K$ the product action in the other slots. Multiply on the right by the transpose of the tensor product of their inverses. Cancel the paired factors one by one with the inverse equations. This yields $MT=T'K^{-T}$. Thus every functional killing the target support kills $M$ on the source support. Reverse the original tensor equation by applying the tuple of inverses to get the corresponding assertions for $N$. Summing supports and taking bases use only linear combinations. The same argument works when a name occurs several times.

For detail on degree, an entry of a product by $h$ variable matrices is a sum of monomial multiples of degree $h$. A multiple of a known equation is derived by successive variable multiplications and addition. In a cancellation of a product of tensor factors the difference is a sum with one factor $NM-I$ or $MN-I$ and all other factors either unchanged or already identity. The total degrees needed through reversal and single-slot recovery are at most $3w+2$.

Thus the restrictions $f:P\to P'$ and $h:Q\to Q'$ and the restrictions of $N$ back, denoted $f',h'$, are two-sided inverses on their respective spaces. These equations follow by inserting the support equations into the inverse equations. Preservation of the polarization pairing gives

$$
\langle fp,hq\rangle=\langle p,q\rangle .
$$

For quadratic groups use polarization, valid also in characteristic two. The reverse equality for $N$ follows by multiplying the pairing matrix identity on both sides by the appropriate inverse matrices. All are bounded-degree derivations after support recovery.

Over the ground field, mismatched dimensions or pairing ranks already rule out a transporter by these restrictions. The comparison of refutation degrees in the reverse direction below uses matching data. In particular, it does not infer a bounded-degree refutation of rectangular inverse equations from dimension alone.

## 6.2 An explicit cubic choice

Assume matching dimensions of $P,Q$ and equal ranks of their evaluation at the two ends. For each name normalize source and target coordinates independently as in §2.3, so

$$
V=U\oplus A\oplus B\oplus D,\qquad P=U\oplus A,\qquad Q=U^*\oplus B^*.
$$

The radical spaces $A$ and $B^*$ map to their counterparts. For example $fa$ pairs trivially with every $q'$ since $q'=hh'q'$ and $\langle fa,hh'q'\rangle=\langle a,h'q'\rangle=0$. Thus

$$
f=\begin{pmatrix}X&0\\Y&K\end{pmatrix},
\qquad
h=\begin{pmatrix}H&0\\J&N_0\end{pmatrix}.
$$

Here $H=X^{-T}$. The inverses of $K$ and $N_0$ are the corresponding diagonal blocks of $f',h'$. These and $X^{-1}=H^T$ are all linear representatives. Indeed use the radical argument also for the reverse maps, then multiply the triangular matrices. The pairing on $U$ gives $X^TH=I$, and the inverse of $X$ from $f'$ gives the other identity. These operations require only boundedly many additional variable multiplications.

Put $R=N_0^{-T}$ using that linear representative. In block notation let $E_{BA}$ denote a placement of a displayed map in row $B$, column $A$, with subscripts varied as needed. Choose

$$
g=(I+E_{AU}(YX^{-1}))\,
\operatorname{diag}(X,K,R,I_D)\,
(I-E_{UB}(J^TR)).
$$

The cross block simplifies to $-YJ^TR$ by $X^{-1}X=I$. The restriction to $P$ is $f$. To verify the dual action, the first factor inverse-transposed fixes vectors supported on $U^*\oplus B^*$, and the last factor inverse-transposed adds $R^TJ$ from $U^*$ into $B^*$. Applying the intervening inverse-transposed diagonal sends this added block to $J$. Thus $g^{-T}|_Q=h$.

More explicitly, the two matrices to substitute are

$$
g=\begin{pmatrix}
X&0&-XJ^TR&0\\
Y&K&-YJ^TR&0\\
0&0&R&0\\
0&0&0&I
\end{pmatrix},
\qquad
g^{-1}=\begin{pmatrix}
H^T&0&J^T&0\\
-K^{-1}YH^T&K^{-1}&0&0\\
0&0&N_0^T&0\\
0&0&0&I
\end{pmatrix}.
$$

Block multiplication gives both inverse identities. All entries have degree at most three. This proof works over every test algebra, so it gives the asserted scheme map, including on infinitesimal points.

To derive the substituted tensor equations, expand the source tensor in its support bases. On these columns the substituted entries agree with the padded ones in their respective halves. Replace the slots successively, using the difference of products identity. The resulting coordinates are the projected padded equations. The degree overhead is at most $3w$ beyond the support and block identities. A variable multiplication in an ordinary proof becomes multiplication by a polynomial of degree at most three. By distributing monomials, a proof of degree $d$ translates with bound $\max(3d,C(w+1))$, for instance $C=50$ suffices by the preceding derivations.

In the other direction substitute $\operatorname{diag}(g,g^{-T})$ and its inverse. The inverse equations and form equations become ordinary inverse equations, their transposes, linear combinations or zero. In the quadratic case expand the cross evaluation directly. Tensor equations either vanish or become the original equations. This substitution uses only variables, zeros and ones and never increases degree.

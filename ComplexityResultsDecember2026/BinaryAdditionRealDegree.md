# Real degree and top coefficient of modular binary addition

**Status:** Informal proof for review. No literature-priority claim is made.

For $n\ge1$, let $A_n(x,y,z)=[x+y\equiv z\pmod{2^n}]$ on three $n$-bit integers. Its unique real multilinear polynomial has degree exactly $3n$. The coefficient of the monomial containing all $3n$ bits is $(-1)^{3n}S_n$, where
\[
S_{2t+1}=4\cdot8^t,\qquad S_{2t+2}=8\cdot8^t\quad(t\ge0).
\]
Also $C_1(A_n)=D(A_n)=3n$.

**Proof.** The top coefficient is $(-1)^{3n}\sum_{x,y,z}(-1)^{\mathrm{wt}(x)+\mathrm{wt}(y)+\mathrm{wt}(z)}A_n(x,y,z)$. The predicate fixes $z=(x+y)\bmod2^n$. Let $c_i$ be the carry entering bit $i$, with $c_0=0$. The relation $x_i+y_i+c_i=z_i+2c_{i+1}$ implies $x_i+y_i+z_i\equiv c_i\pmod2$. Thus the signed sum is $S_n=\sum_{x,y}(-1)^{c_1+\cdots+c_{n-1}}$.

At each of the first $n-1$ positions, count the four choices of $(x_i,y_i)$ and weight an outgoing carry of one by $-1$. The transition matrix, indexed by entering and outgoing carry, is
\[
M=\begin{pmatrix}3&-1\\1&-3\end{pmatrix},\qquad M^2=8I.
\]
The last bit contributes four choices without a carry weight. Hence $S_n=4(1,0)M^{n-1}(1,1)^{\mathsf T}$, giving the two displayed positive formulas. The top coefficient is nonzero, so the degree is $3n$.

At a true input, changing any one $x_i$ or $y_i$ changes the sum modulo $2^n$ by $\pm2^i\ne0$; changing one $z_i$ also breaks the congruence. Every bit is sensitive, forcing a one-certificate and a decision tree to query all $3n$ bits. Reading all bits gives the upper bound. ∎

The real degree contrasts with the binary algebraic degree $2n-1$ in the companion addition note; the coefficient fields differ.

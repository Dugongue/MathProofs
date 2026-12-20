# Reading an encounter program from a launch

All numbered equations and appendix references in this chapter refer to Doron-Arad and Mossel, [The Three-Body Problem is Computationally Hard, v1](https://arxiv.org/pdf/2612.22767). We use their particular construction, including the quantitative Appendix A grid and the rounding in (108). Fix deterministic choices throughout. No change to the forces, auxiliary body, common translation carrying data, or supplied logical certificate is used.

**Claim.** On these launches, dimensionless state data determine the encounter word length and give polynomial-time random access to its bits. For the circuit use the following permissible wire numbering in Lemma A.9. Use fresh copies for the designated output bits as prescribed there. After the first $p+2$ specified wires put the remaining raw input bits in order of increasing significance. Number remaining outputs in gate order. Take the padding constant sufficiently large throughout. As in the reduction the conclusions are asymptotic existence results.

## 1. From two osculating orbits to the integer grid

Write $X_i=x_i-x_3$, $V_i=v_i-v_3$ at launch. Under spatial and time scale changes $a,b>0$ the relative vectors become $aX_i,abV_i$ and the masses become $a^3b^2 m_i$. The following normalization removes both factors:
$$
 K=2/|X_1|-|V_1|^2/m_3,\qquad
 q_i=KX_i,\quad w_i=V_i/\sqrt{Km_3}.
$$
Here $K>0$ on the chosen family. All subsequent measurements are unchanged by a common orthogonal transformation, translation or boost.

By [Appendix B.1](https://arxiv.org/pdf/2612.22767#page=36), $m_3/m_1=H^6$ with $H=2^{b s_b^2}$, where now $b=\lceil\log_2\alpha\rceil$ and $s_b$ counts iterations of ceiling binary logarithm down to one. Recover $b$ by integer search since $b s_b^2$ is strictly increasing for $b\ge2$. Put $\xi=2^{-b s_b}$. Use $P=H^{o(1)}$ as a varying upper factor below. Fixed powers of $\xi^{-1},2^b,\alpha,\gamma,\beta,m+1,2^n$ are bounded by such factors by (92)–(95) and Lemma A.3.

In the original unscaled units body 3 has mass one and is at rest at the origin initially. The first ideal conic has angular momentum $h>0$, semimajor axis one and eccentricity vector $(\sqrt{1-h^2},0)$ by the polar formula for $r_1$ and (106)–(109). Thus the unrounded $K$ is one. Both ideal speeds, inverse radii and radii at launch are bounded by $P$ by the energy and angular momentum estimates in Appendix B (the second angular momentum has magnitude comparable to $h$, as also seen from the modified state at (100), with $R\asymp h^2$, $R'=O(h^2)$ and speed comparable to $1/h$). Hence (108) and differentiation of the normalization give errors at most $PH^{-6}$ in the normalized states. For the derivative estimate used here, the two defining angular integrals in B.1 give $|\vartheta_+-\vartheta_-|\ge 4\pi\gamma/((H+1)P)$ since $r_2\le r_1\le2$ and $1/h\le P$. The correction in (100) therefore contributes at most $PH^{-2}$ to the derivative, while differentiating $r_2$ at $\pi/2$ gives magnitude at most $h^2$. The modified velocity formula immediately before (106) then gives the stated angular momentum comparison.

In particular $|q_1\times w_1|$ estimates $h$ to this accuracy.

Compute $d,W$ using (95b,c):
$$
 d=\frac{(1+H^{-1})^{2/3}-1}{2-h^2(1+H^{-1})^{2/3}},
 \qquad W=\frac{d}{18h^2}\left(\frac{2\pi}{2H+1}\right)^2 .
$$
The relative errors inherited from $h$ are at most $PH^{-6}$ since $h^{-1}\le\xi^{-2}$ and the numerator of $d$ is independent of $h$. Form
$$
 A=\frac{2h(2H+1)}{\pi dW}\frac{m_2}{m_3}.
$$
By (95d), (108), $d\asymp H^{-1}$ and $W\asymp H^{-3}h^{-2}$,
$$
 A=\alpha+\xi\omega+O(P/H).
$$
Here $0<\omega<2^{-14n}$. Round to $\alpha$, then estimate $\omega$ by $(A-\alpha)/\xi$ with error at most $P/H$. From (95a) estimate
$$
 \gamma=\frac{\xi^2}{9\alpha h^2\sqrt{2-h^2}}
$$
with error at most $PH^{-6}$.

For $\beta$, put $L_i=q_i\times w_i$, $e_i=-L_i w_i^\perp-q_i/|q_i|$ and $u=\operatorname{sgn}(L_1)e_1^\perp/|e_1|$. This chooses the transverse direction even after reflection. The second osculating conic at that direction has radius
$$
 R_*=\frac{L_2^2}{1+e_2\cdot u}.
$$
For the ideal launch it is exactly $R(\pi/2)$ by conservation of the eccentricity vector along the modified Kepler orbit, (109)–(111). The denominator stays bounded away from zero since $L_2^2\asymp h^2$ and $R(\pi/2)\asymp h^2$. Thus the measurement error is at most $PH^{-6}$. By (100)
$$
 (R_*-h^2)/W=\beta+O(\xi(1+\alpha))+O(PH^{-3}).
$$
Indeed $|\ell_0|<2\alpha$ and the interpolation fraction lies in $(0,1)$. Both errors vanish. Round to recover $\beta$.

These are fixed-depth algebraic expressions with $\pi$ and polynomial bit demands. For example in normalized units intermediate nonzero denominators above are bounded below by $H^{-O(1)}$. Before normalization the rational input of bit length $N$ has scales bounded by $2^{O(N)}$ and their reciprocals obey the same bound on the image by the mass and conic relations. Computing with $O(N^2)$ absolute guard bits suffices for all sufficiently large inputs by elementary interval arithmetic, using a converging arctangent series for $\pi$ with argument reduction. Reject invalid or unresolved operations outside the promised family.

## 2. Recovering the dimensions without reading an exponential list

Use [Appendix A.4, (68)–(81)](https://arxiv.org/pdf/2612.22767#page=30). Write $g$ for the number of NAND gates, $v$ for wires, $J=v+g+1$, $C=2^{p+1}$ and $F=4^g$. In (68) wire weights are nonnegative, slack weights negative, and the last weight negative. The positive high terms sum to $C(F+4(F-1)/3)$, the negative high magnitudes to $C(F+2(F-1)/3)$. The low bits add $C/2-1$ to the positive side and subtract $C/2$ from the last magnitude. Consequently
$$
 D=1+C+\sum_j|w_j^{\rm grid}|=C(4^{g+1}-1),
 \qquad \gamma=\frac{\alpha}{3(4^{g+1}-1)} .
$$
Here grid weights are distinct from the velocities above. Rounding $\alpha/(3\gamma)$ therefore determines $g$ exactly. Its error is at most $PH^{-6}$. Now $\gamma$ is exact.

The factors $Q_j$ are powers of the first $J$ consecutive primes above three, each present. Recover them by trial division in order, stopping at remainder one. This takes polynomial time since $J\le b$ and the first $b$ primes have polynomial magnitude. Let $\ell=J-2g-1$ be the number of raw inputs. It equals $\lceil\log_2(4m+2)\rceil$. The definition of $\omega$ at the start of B.1 gives
$$
 (m+1)2^{21n}=\frac{9\gamma^2\omega}{\alpha(\sqrt{1+\theta}+\sqrt{1+1/\theta})}.
$$
Round the right side, whose error is at most $P/H$. Test $n\le b$ to find $m$. The possible $m+1$ at fixed $\ell$ vary by a factor less than three, whereas successive exponents change the candidate by $2^{21}$. This determines both integers and hence $p=35n+\lceil\log_2(6(m+1))\rceil$ by (63).

## 3. Recovering the circuit

Let $z=\sqrt{\beta-2\alpha}$, an exact integer by (81). By (79) and the construction it is the absolute signed sum of the $c_j$ at the first encounter. Modulo $Q_j$ only the $j$th term survives. Let $r_j$ be the least residue of $z(\alpha/Q_j)^{-1}$ modulo $Q_j$. Thus it equals the selected multiplier of (77) up to sign modulo $Q_j$. The distance to the nearest multiple of $Q_j$ is 1-Lipschitz. A single wire has magnitude at most $C(F+2(F-1)/3)+C/2$ since its gate digit is at most two. The last magnitude is at most $C(F+(F-1)/3)$ and each slack is smaller. As $F\ge4$ these bounds give $2|w_j^{\rm grid}|<D$ for every $j$. Hence
$$
 \left|\frac{D}{Q_j}\min(r_j,Q_j-r_j)-|w_j^{\rm grid}|\right|\le 3D/Q_j.
$$
By (76) the sum of these bounds is less than one. At most one known index has bound at least one half. Round all others and obtain that last magnitude by subtraction from $D-1-C$. Restore the known signs.

For each wire divide its weight by $C$ discarding the low bits. Base-four digit $h-1$ records its multiplicity as an input of gate $h$ plus twice its multiplicity as output. There is no carry because the output is fresh and cannot be an input of that gate. The raw wires are known from the numbering. At each gate the unique fresh wire with digit two is its output, even if a previous wire is repeated as input. This recovers the circuit, with input order fixed as above.

On query $k$ run this circuit at $i=4k-3$. From the resulting integer $H_i$ compute
$$
 (m+1)(\sqrt{1+\theta}+\sqrt{1+1/\theta})2^{21n}
 \left(1-(H_i/2^p)^2\right).
$$
The floor error in (63) costs at most $2^{-14n}$. Subtract $(k-1)(\sqrt{1+\theta}+\sqrt{1+1/\theta})$. The two possibilities in Definition 5 are $1-1/\sqrt{1+\theta}$ and $1-1/\sqrt{1+1/\theta}$, separated by a fixed positive constant. This recovers $b_k$. Reverse indices as in Lemma A.3 to read the substituted word. All indices have polynomial bit length. This recovers instructions, without evaluating their exponentially long product.

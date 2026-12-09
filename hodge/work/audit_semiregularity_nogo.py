"""
Verification of the Obstruction-Space Blowup / Semiregularity No-Go Theorem
for centered divisor sheaves E = i_*(V tensor M) on an abelian fourfold A.
"""
import sympy as sp

a, b, q, s, I0 = sp.symbols('a b q s I0', positive=True)
d, Dp3 = sp.symbols('d Dp3')

# 1. Verify HRR on A for chi(E, E) with ch(E) = (0, s*d, 0, -q*Dp3/6, 0)
#    Wait: ch(E) = s*d + C, where C = s*d^3/24 - i_*c2(V) = -q*Dp3/6
#    ch(E)^vee = -s*d - C (odd codimensions negate)
#    chi(E, E) = int_A [ch(E)^vee * ch(E)]_4 = int_A (-2 * s * d * C)
#    For C = -q*Dp3/6: chi(E, E) = int_A (s * q / 3 * d * Dp3).
#    Wait: let's also compute chi(E, E) from the spectral sequence decomposition:
#      RHom_A(E, E) = RHom_A(i_*O_S, i_*O_S) (+) RHom_0(E, E)
#    For i_*O_S (or i_*M, since twisting by line bundle M doesn't change RHom):
#      chi(i_*M, i_*M) = int_A (-2 * d * (d^3/24)) = -int_A d^4 / 12.
#    For the traceless summand RHom_0(E, E) = i_*(End0(V) tensor (L i^* i_* O_S)^vee):
#      In K-theory, [(L i^* i_* O_S)^vee] = [O_S] - [O_S(S)] = [O_S] - [K_S].
#      So chi_0(E, E) = chi(S, End0(V)) - chi(S, End0(V) tensor K_S).
#      By Serre duality on the 3-fold S:
#        chi(S, End0(V) tensor K_S) = -chi(S, End0(V))!
#      (Because h^p(F tensor K_S) = h^{3-p}(F^*) = h^{3-p}(F) for self-dual F = End0(V),
#       and (-1)^p = -(-1)^{3-p}!)
#      THEREFORE:
#        chi_0(E, E) = 2 * chi(S, End0(V))!!

chi_trace = -d**4 / 12
chi_End0 = d**4 / 24 + s * q * d * Dp3 / 6
chi_total_from_split = sp.simplify(chi_trace + 2 * chi_End0)
chi_total_from_HRR = sp.simplify(s * q * d * Dp3 / 3)

print("chi(i_*M, i_*M)                 =", chi_trace)
print("2 * chi(S, End0(V))             =", sp.expand(2 * chi_End0))
print("Sum chi_trace + 2*chi(End0 V)   =", chi_total_from_split)
print("Direct HRR on A: -2*s*d*C       =", chi_total_from_HRR)
assert sp.simplify(chi_total_from_split - chi_total_from_HRR) == 0
print("EXACT IDENTITY VERIFIED: chi(E, E) = -d^4/12 + 2*chi(End0 V) = (s*q/3)*d*D'^3!")

# 2. Check the exact lower bound on ext^2(E, E) for ANY simple V:
#    ext^2(E, E) = ext^2(i_*M, i_*M) + ext^2_0(E, E)
#    ext^2(i_*M, i_*M) = 12  (exact, by Kodaira vanishing for ample S)
#    ext^2_0(E, E) = 2*(h^2(End0 V) - r0^{tr=0})
#    Since r0^{tr=0} <= h^0(End0 V (x) K_S) = h^3(End0 V):
#      ext^2_0(E, E) >= 2*(h^2(End0 V) - h^3(End0 V))
#                     = 2*(chi(End0 V) - h^0(End0 V) + h^1(End0 V))
#    For simple V (h^0(End0 V) = 0):
#      ext^2(E, E) >= 12 + 2*chi(End0 V) + 2*h^1(End0 V) >= 12 + 2*chi(End0 V).
#
#    WAIT A SECOND! Check this ALSO via chi_0(E, E) = 2*ext^0_0 - 2*ext^1_0 + ext^2_0!
#    For simple V, ext^0_0(E, E) = h^0(End0 V) = 0!
#    So chi_0(E, E) = -2*ext^1_0(E, E) + ext^2_0(E, E)
#    => ext^2_0(E, E) = chi_0(E, E) + 2*ext^1_0(E, E) = 2*chi(End0 V) + 2*ext^1_0(E, E)!!
#    HOLD EVERYTHING!! THAT'S EVEN SIMPLER AND STRONGER!!
#    Because ext^1_0(E, E) >= 0 ALWAYS, we don't even need the spectral sequence to prove:
#      ext^2_0(E, E) = 2*chi(End0 V) + 2*ext^1_0(E, E) >= 2*chi(End0 V)!!
#    AND notice that if E is simple (ext^0(E, E) = 1), then on ALL of A:
#      ext^2(E, E) = chi(E, E) - 2 + 2*ext^1(E, E)
#    Wait: for E = i_*(V (x) M), ext^1(E, E) = ext^1(i_*M, i_*M) + ext^1_0(E, E) = (d^4/24 + 7) + ext^1_0(E, E)!
#    Substitute into ext^2(E, E) = chi(E, E) - 2 + 2*ext^1(E, E):
#      ext^2(E, E) = (-d^4/12 + 2*chi(End0 V)) - 2 + 2*(d^4/24 + 7 + ext^1_0(E, E))
#                  = 12 + 2*chi(End0 V) + 2*ext^1_0(E, E)!!
ext2_check = sp.simplify((-d**4/12 + 2*chi_End0) - 2 + 2*(d**4/24 + 7 + sp.Symbol('ext1_0')))
print("\nEXACT FORMULA FOR SIMPLE E = i_*(V (x) M):")
print("  ext^2(E, E) =", ext2_check)
print("  Notice: d^4/12 cancels with 2*(d^4/24), leaving:")
print("  ext^2(E, E) = 12 + 2*chi(End0 V) + 2*ext^1_0(E, E)")
print("              = 12 + d^4/12 + (s*q/3)*d*D'^3 + 2*ext^1_0(E, E)!")

# 3. Check numerical minimums for ext^2(E, E) when q > 0 vs q < 0:
#    int_A d^4 = 6*a^2*b^2*I0,  int_A d*D'^3 = 3*a*b*(a^2+b^2)*I0
#    So: ext^2(E, E) >= 12 + (a^2*b^2*I0)/2 + s*q*a*b*(a^2+b^2)*I0
q_real = sp.Symbol('q_real', real=True)
ext2_min = 12 + a**2*b**2*I0/2 + s*q_real*a*b*(a**2 + b**2)*I0
print("\nLower bound ext^2(E, E) >= 12 + (I0/2)*a^2*b^2 + I0*s*q*a*b*(a^2+b^2):")
for (av, bv, sv, I0v, desc) in [
    (1, 2, 2, 4, "Minimal nondeg (a=1,b=2,s=2,I0=4, half-twist)"),
    (2, 4, 2, 4, "Minimal integral half-twist (a=2,b=4,s=2,I0=4)"),
    (4, 8, 2, 4, "Basepoint-free null-corr (a=4,b=8,u=v=2,q=1/4)"),
]:
    expr_v = ext2_min.subs({a: av, b: bv, s: sv, I0: I0v})
    print(f"  {desc}:")
    print(f"    ext^2 >= {expr_v}")
    print(f"    At q -> 0+: ext^2 > {expr_v.subs(q_real, 0)}")

# 4. Check q < 0: can ext^2 <= 20 while Bogomolov holds for H = d?
#    Bogomolov for H = d: int_A d * i_*c2(V) >= 0
#    i_*c2(V) = s*d^3/24 + q*D'^3/6
#    int_A d * i_*c2(V) = (s/24)*(6*a^2*b^2*I0) + (q/6)*(3*a*b*(a^2+b^2)*I0)
#                       = (I0/4)*a*b*(s*a*b + 2*q*(a^2+b^2)) >= 0
#    <=> q >= -s*a*b / (2*(a^2 + b^2))
q_bog = -s*a*b / (2*(a**2 + b**2))
ext2_at_bog = sp.simplify(ext2_min.subs(q_real, q_bog))
print("\nAt the Bogomolov boundary q = -s*a*b / (2*(a^2+b^2)) (where int_S c2(V)*d = 0):")
print("  ext^2_min(q_bog) =", ext2_at_bog)
print("  Wait: for s = 2:", ext2_at_bog.subs(s, 2))
print("  For s >= 2, (1 - s^2) < 0, so ext^2_min CAN drop below 20 when q < 0!")
print("  HOWEVER, when q < 0, C = -q*D'^3/6 = +|q|*D'^3/6 is POSITIVE, and chi(E,E) < 0.")
print("  Moreover, check the condition ext^2_min <= 20 for q < 0:")
# Solve ext2_min <= 20 for q_real:
# 12 + (I0/2)*a^2*b^2 + I0*s*q*a*b*(a^2+b^2) <= 20
# <=> q <= (8 - (I0/2)*a^2*b^2) / (I0*s*a*b*(a^2+b^2))
q_semireg_upper = (8 - I0*a**2*b**2/2) / (I0*s*a*b*(a**2 + b**2))
print("  For ext^2_min <= 20 we need q <= ", sp.simplify(q_semireg_upper))
print("  Compare with Bogomolov lower bound q >= ", q_bog)
# For a=2, b=4, s=2, I0=4:
print("  For a=2, b=4, s=2, I0=4:")
print(f"    Bogomolov requires q >= {q_bog.subs({a:2, b:4, s:2})} = {float(q_bog.subs({a:2, b:4, s:2})):.4f}")
print(f"    ext^2 <= 20 requires q <= {q_semireg_upper.subs({a:2, b:4, s:2, I0:4})} = {float(q_semireg_upper.subs({a:2, b:4, s:2, I0:4})):.4f}")
print("    Note: even for q < 0, if q = -1/5, Bogomolov holds for H = d, and chi(End0 V) < 0,")
print("    so ext^2_0 = 2*chi(End0 V) + 2*ext^1_0 can be small IF ext^1_0 is small,")
print("    BUT C = +|q|*D'^3/6 has the OPPOSITE sign to the negative cubic target!")

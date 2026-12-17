"""Exact finite checks for the counterexample. Run with python3 -I -B.

The algebraic checks use polarization, modular descent and rational arithmetic.
The infinite estimates and the trace theorem are addressed in the written proof.
"""
from fractions import Fraction as Q
from itertools import product, combinations


def require(condition, message):
    if not condition:
        raise ArithmeticError(message)


def mul(x, y):
    """Multiply in the integral basis 1, I, J, IJ."""
    a, b, c, d = x
    e, f, g, h = y
    return (a*e + 2*b*f + 3*c*g - 6*d*h,
            a*f + b*e - 3*c*h + 3*d*g,
            a*g + c*e + 2*b*h - 2*d*f,
            a*h + d*e + b*g - c*f)


def det(x):
    a, b, c, d = x
    return a*a - 2*b*b - 3*c*c + 6*d*d


def adj(x):
    a, b, c, d = x
    return (a, -b, -c, -d)


def residue(x, m):
    return tuple(a % m for a in x)


def check_order():
    basis = [tuple(int(i == j) for i in range(4)) for j in range(4)]
    one, i, j, ij = basis
    require(mul(i, i) == (2, 0, 0, 0) and mul(j, j) == (3, 0, 0, 0), "squares")
    require(mul(i, j) == ij and mul(j, i) == adj(ij), "anticommutation")
    for x, y, z in product(basis, repeat=3):
        require(mul(mul(x, y), z) == mul(x, mul(y, z)), "associativity")
    # A quadratic form is determined by its values on e_i and e_i + e_j.
    points = basis + [tuple(a+b for a, b in zip(x, y))
                      for x, y in combinations(basis, 2)]
    for x in points:
        require(mul(x, adj(x)) == (det(x), 0, 0, 0), "adjugate")
        for y in points:
            require(det(mul(x, y)) == det(x)*det(y), "norm composition")
    # Any zero of the determinant must be divisible by three, recursively.
    for z in product(range(9), repeat=4):
        if det(z) % 9 == 0:
            require(residue(z, 3) == (0, 0, 0, 0), "descent")
    require([t for t in range(-2, 3) if t % 5 == 2] == [2], "trace cut")

    # Two concrete classes with equal length. Conjugation by 1 + 5z
    # on elements 1 + 5w is trivial modulo 25. Even inversion is excluded.
    x = one
    for _ in range(6):
        x = mul(x, (3, 2, 0, 0))
    v = (2, 0, 1, 0)
    y = mul(mul(v, x), adj(v))
    require(det(x) == det(y) == 1, "unit norm")
    require(residue(x, 5) == residue(y, 5) == one, "level five")
    require(x[0] == y[0] and x[0] > 1, "common hyperbolic trace")
    require(residue(y, 25) not in {residue(x, 25), residue(adj(x), 25)},
            "distinct classes modulo inversion")
    return 2*x[0]


def check_estimates():
    # All exponents are in units of T, using the counting argument of §1.
    a, b = Q(3, 4), Q(7, 8)
    shorter, repeated = (a+b)/2, b-a/2
    require(max(shorter, repeated) < b, "subdominant counts")
    primitive = b - (b-a)/2
    amplitude = primitive - b/2
    diagonal = 2*amplitude - Q(1, 2)
    require(diagonal == Q(1, 4) and diagonal/2 > Q(1, 16), "growth")
    # Since pi > 3, an error of at most D/10 works for both averages.
    err = Q(1, 10)
    require(2*(1 - Q(4, 9)) - err > 1 and 2 + err < 3, "diagonals")
    require(1 - Q(3, 8) > Q(1, 2), "parameter selection")
    # Use pi < 4 and sqrt(8) < 3 for an explicit weakened probability.
    k = 1 + 2*4*3
    p = Q(1, 2*k*k)
    require(Q(1, 2) + k*k*p == 1 and p/2 == Q(1, 2500), "tail bound")


def check_sign_selection():
    # Exact finite model of §6 with adverse cancellation, arbitrary earlier
    # columns, and a geometric bound on every later column.
    stages, size = 32, 23
    signs, rows = [], []
    for n in range(1, stages+1):
        col = [[Q((u*j+n) % 9 - 4) if j < n else
                Q((2*n+4) * (1 if u % 2 else -1)) if j == n else
                Q((-1)**(u+j), 2**j)
                for j in range(1, stages+1)] for u in range(size)]
        rows.append(col)
        def hits(s):
            return sum(abs(sum(a*b for a, b in zip(row, signs+[s]))) > n+1
                       for row in col)
        sign = max((-1, 1), key=hits)
        require(2*hits(sign) >= size, "sign selection")
        signs.append(sign)
    for n, col in enumerate(rows, 1):
        count = sum(abs(sum(a*b for a, b in zip(row, signs))) > n for row in col)
        require(2*count >= size, "later perturbations")


if __name__ == "__main__":
    trace = check_order()
    check_estimates()
    check_sign_selection()
    print(f"PASS: order and descent, two classes at trace {trace}, "
          "exponents, probability margins, finite sign selection")

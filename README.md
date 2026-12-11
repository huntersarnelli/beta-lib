# beta.lib

A [Singular](https://www.singular.uni-kl.de) library for **Massey's β-invariant** of a hypersurface germ f : (ℂⁿ⁺¹, 0) → (ℂ, 0) whose critical locus Σf is one-dimensional.

Massey conjectured that β_f = 0 implies that Σf is smooth ([arXiv:1410.3316](https://arxiv.org/abs/1410.3316)). This library computes β_f and the data it is made of, exactly over ℚ:

- the Lê numbers λ⁰ and λ¹;
- the components of Σf, with their numbers of analytic branches at 0 and their transversal Milnor numbers;
- σ_f and β_f = λ⁰ − λ¹ + σ_f.

## Exactness

The only random choices are a linear form and some plane projections. Each one is accepted only after an exact test:

- f restricted to the hyperplane must have an isolated critical point, which is Massey's only requirement on the linear form;
- each plane projection must be injective on the branches of the curve.

So a result with status `ok` is exact. A bad random choice gives a `FAIL` status, never a wrong number. The note in [`note/`](note/) contains the algorithms and a proof of this.

## Quick start

```
LIB "beta.lib";
ring R = 0,(x,y,z),ds;                 // a LOCAL ordering is required
printBetaD(betaDirect(z^2+(y^2-x^3)^2));
//  beta_f = 4    status: ok   ...

// weighted homogeneous f on C^3, pairwise coprime weights: closed formula
betaQH(z^3+x*y^3-3*x^2*y*z+x^5, intvec(3,4,5));   // beta = 8
```

Copy `beta.lib` next to your script, or into a directory on Singular's library search path.

## Procedures

| Procedure | Purpose |
|---|---|
| `betaDirect(f[,B,P,K])` | the general method. Pass `K`, the list of prime components of Σf, if you know them: computing them can be slow |
| `betaQH(f,w)` | closed formula for weighted homogeneous f on ℂ³ with pairwise coprime weights. All hypotheses are checked; it says so if they do not hold |
| `betaSure(f[,B,K])` | `betaDirect` in two independent coordinate systems, with the results compared |
| `betaLI(f,D)` | independent check of a `betaDirect` result against the Lê–Iomdin formula |
| `printBetaD(D)` | print a `betaDirect` result |
| `muIso(f)`, `leIomdin(f)`, `betaM2(f)`, `betaCheck(f)` | older helpers (version 0.1.0); `betaM2` assumes one branch |

`help betaDirect;` and `example betaDirect;` give details.

## Tests

```
cd tests
Singular -q validate.sing    < /dev/null   # 19 cases from the literature and negative controls
Singular -q branch_test.sing < /dev/null   # two tangent branches, irreducible over Q
Singular -q qh_test.sing     < /dev/null   # betaQH against betaDirect
```

Each line ends in `PASS` or `FAIL`. All three pass with Singular 4.4.1. The benchmark script is in [`bench/`](bench/).

## Requirements

Singular 4.4 or later, with its standard libraries `primdec.lib`, `elim.lib`, `hnoether.lib` and `sing.lib`. Characteristic 0 only.

## Citing

H. Sarnelli, *beta.lib: exact computation of Massey's β-invariant in Singular* (the note in [`note/`](note/)).

The closed formula used by `betaQH` is Theorem C of H. Sarnelli, *Massey's β-invariant of weighted homogeneous functions on ℂ³*, preprint, [github.com/huntersarnelli/beta-qh](https://github.com/huntersarnelli/beta-qh).

## License

GNU General Public License, version 3 or (at your option) any later version (GPL-3.0-or-later). See [LICENSE](LICENSE).

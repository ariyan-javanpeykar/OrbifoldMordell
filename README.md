# Local indices and fibre multiplicities in Lean 4

A fibre can have **no component of multiplicity one** even when the gcd of its component multiplicities is one. For example, take the diagonal sextic

$$
x_0^6 + t x_1^6 + t^2 x_2^6 + t^3 x_3^6 + t^4 x_4^6 + t^5 x_5^6 = 0
$$

over $\mathbb C(t)$. On every regular projective model over $\mathbb P^1_{\mathbb C}$, the fibres at zero and infinity each have minimum multiplicity $2$ and a component of multiplicity $3$.

This repository formalizes the general result and its local ingredients from §2 of Ariyan Javanpeykar's *Calabi–Yau fibrations and orbifold Mordell*. The example takes $p=2$ and $q=3$ in Remark 2.3.

## Results

| Paper | Lean proof | Status |
| --- | --- | --- |
| Lemma 2.1, local index formula | [`localIndex`](OrbifoldMordell/LocalIndex.lean#L70) · [`localIndex_of_model`](OrbifoldMordell/LocalIndex.lean#L89) | Proved |
| Proposition 2.2(ii), local points at zero and infinity | [`diagonalFamily_localSpectrum`](OrbifoldMordell/DiagonalScheme.lean#L30) | Proved |
| Remark 2.3, both fibres of every regular projective model | [`primeFibres`](OrbifoldMordell/PrimeConclusion.lean#L96) · [`primeFibres_of_field`](OrbifoldMordell/PrimeConclusion.lean#L48) | Proved |

**Local index.** Let $k$ be algebraically closed of characteristic zero. For an integral regular proper flat model of a smooth proper variety $V/k((t))$, write the special fibre as $\sum a_j F_j$. Then

$$
\min_j a_j = \min\{e\ge 1 : V(k((t^{1/e})))\ne\varnothing\},
\qquad \gcd_j a_j = i(V).
$$

[Multiplicities](OrbifoldMordell/LocalModel.lean#L41) are lengths of local rings at generic points of the scheme-theoretic fibre. Lean expresses equality of gcds by equality of the sets of common divisors. The index $i(V)$ uses [closed-point degrees](OrbifoldMordell/LocalModel.lean#L30). The proof [realizes each multiplicity as a closed-point degree](OrbifoldMordell/Realization.lean#L214) and [expresses ramification degrees giving points as sums of multiplicities](OrbifoldMordell/Intersection.lean#L69).

**Diagonal hypersurfaces.** For $d\ge 4$, the [projective hypersurface](OrbifoldMordell/DiagonalScheme.lean#L11) defined by $\sum_{i=0}^{d-1} t^i x_i^d = 0$ has a $k((u))$-point under $t=u^e$ exactly when $\gcd(e,d)>1$. The same criterion holds under $t=u^{-e}$ for every $e\ge 1$.

**Prime products.** For $d=pq$ with primes $p<q$, the least multiplicity is $p$. Why must $q$ occur too? Write $q$ as a sum of multiplicities. Each summand is divisible by $p$ or $q$. Since $p$ does not divide the sum, a summand must equal $q$. See the [local argument](OrbifoldMordell/LocalIndex.lean#L39) and the [statement for projective models](OrbifoldMordell/PrimeFibres.lean#L26).

These proofs require no conjectural input. Shared modules include [statements of Theorems A and B](OrbifoldMordell/MainStatements.lean#L108) and a [proof of the implication B ⇒ A](OrbifoldMordell/Obstruction.lean#L83). The full Proposition 2.2(i) and Theorems A and B remain outside the scope of this release.

## Build and check

With [elan](https://github.com/leanprover/elan) installed, run the following in the repository root.

```sh
lake exe cache get
lake build
lake env lean Audit.lean
```

[Lean 4.19.0](lean-toolchain) and [Mathlib](lakefile.toml) are pinned. The first command downloads compiled dependencies. The [audit](Audit.lean) prints the axioms of the main results and fails if any safe declaration in the imported project modules depends on an axiom beyond `propext`, `Classical.choice` and `Quot.sound`. This includes checking for unfinished proofs that depend on `sorryAx`.

To inspect the statements in Lean, import [the library](OrbifoldMordell.lean) and open the definitions of the two named propositions.

```lean
import OrbifoldMordell
open OrbifoldMordell

#print LocalIndexStatement
#check diagonalFamily_localSpectrum
#print PrimeFibresStatement
```

The formalization was prepared with assistance from OpenAI Codex and uses [Mathlib](https://github.com/leanprover-community/mathlib4).

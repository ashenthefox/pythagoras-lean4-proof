# Pythagoras, proved in Lean 4

A coordinate proof of the Pythagorean theorem, not a wrapper around an existing theorem. The proof expands the squared lengths and uses perpendicularity to eliminate the cross term.

## Reproduce

- Lean: 4.19.0, pinned in `lean-toolchain`
- Mathlib: v4.19.0, pinned in `lakefile.toml`

With Git and [elan](https://github.com/leanprover/elan) installed:

```sh
lake update
lake exe cache get
lake build
lake env lean PythagorasProof.lean
```

The final command also prints the axioms used by the declarations. The project declares no additional axioms and has no incomplete proof placeholders. CI status: see the Actions tab; a run must actually succeed before claiming compilation.

## The geometry

Take points A = (ax, ay), B = (bx, by), and C = (cx, cy). Put u = A - B and v = C - B. The angle at B is a right angle when u and v are nonzero and their dot product is zero. The algebraic statement also works for zero vectors; it makes no claim that a degenerate triangle has a well-defined angle.

Squared distance in a Cartesian Euclidean plane is the sum of the squared coordinate differences. This is the standard coordinate model of Euclidean length, so we are proving the theorem within that model rather than assuming a geometric conclusion about AC.

The dot product expresses perpendicularity, and A - C equals u - v. Expanding gives:

||u - v||² = ||u||² + ||v||² - 2(u · v).

The last term vanishes for perpendicular vectors. Thus AC² = AB² + BC². Lengths are nonnegative, so these are precisely the squares appearing in the school theorem.

## Read the Lean proof line by line

1. `def normSq` names the expression x² + y². The type `ℝ` says each coordinate is a real number.
2. `theorem right_triangle` introduces six arbitrary real coordinates, and the hypothesis named `right`. Its proposition is an equality of squared lengths.
3. `:= by` begins tactic-mode proof construction. `unfold normSq` expands the definition on each side.
4. The first equality in `calc` explicitly expands the two squares, grouping the terms into the two leg lengths and the cross term. The `ring` tactic proves this polynomial identity using commutative ring laws. It does not assume perpendicularity.
5. The second equality uses `rw [right]` to replace the exact dot-product expression by zero, just as one substitutes a known value in algebra.
6. The third equality uses `ring` again to eliminate the zero term and match the desired sum.
7. The companion theorem `perpendicular_add` proves the corresponding vector addition identity. A numerical check computes 3² + 4² = 25 using `norm_num`. This is an illustration, not evidence in place of the general proof.

## How Lean works

A proof assistant is a system for expressing mathematics precisely and checking proofs. Lean is based on dependent type theory. A proposition has type `Prop`; a proof is a term inhabiting that proposition. A theorem is a definition whose value must have the stated proposition as its type. The type of a real number, by contrast, is `ℝ`, not a proposition about that number.

Tactics are programs that help build proof terms. For example, `ring` normalizes polynomial expressions and constructs evidence of equality. `rw` transports an equality through an expression. The small trusted kernel checks the resulting proof term. The tactics are helpers, not unchecked authorities. A tactic that produces an invalid proof term cannot make the kernel accept it. The kernel still relies on Lean's foundations and the declared axioms of imported libraries; formal verification is relative to those foundations and the accuracy of the specification.

[Mathlib](https://leanprover-community.github.io/) is a community library of formal mathematics. We import real numbers and standard algebraic tactics rather than redevelop the real number field from scratch. `#print axioms` reveals transitive foundational dependencies. Standard dependencies such as classical choice or quotient soundness, if present, are not new axioms introduced by this project.

## Beyond the right triangle

- Research mathematics: precise statements and checked chains of lemmas, including large collaborative formalization projects.
- Software: prove algorithm correctness and invariants against a specification; this does not automatically certify every deployed system.
- Hardware: model circuits and prove properties of the model, such as equivalence or safety invariants.
- Cryptography: establish algebraic identities and security arguments under explicitly stated assumptions.
- AI theorem proving: models propose proof steps, with Lean checking the resulting terms.
- Education: learners can see exactly which assumptions and algebraic steps are required, rather than relying on an answer alone.

Further reading: [Lean language reference](https://lean-lang.org/doc/reference/latest/), [Theorem Proving in Lean 4](https://lean-lang.org/theorem_proving_in_lean4/), [Mathematics in Lean](https://leanprover-community.github.io/mathematics_in_lean/).

Original AI-assisted deliverable prepared for the Taskmarket bounty. No claim of award or payment.

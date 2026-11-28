# Lean certificate

**Radius-two voter gadget**

For the five displayed ballot prefixes, Kendall distance at most two gives exactly the closed path neighborhoods. Lean also checks the three first-place vote lists of the neighborhoods containing the preferred voter.

The separation between components, score constraints, and matching reduction are proved in the paper.

The principal checked declaration is `PluralityPath.radius_two_path`. See [Rankings and registered scores](../paper/manuscript.tex#L31) in the manuscript. [Lean source](Q364.lean) · [Verification workflow](../.github/workflows/lean.yml)

Replay with Lean 4.30.0 and its standard library from the repository root.

```sh
lean -DwarningAsError=true formalization/Q364.lean
```

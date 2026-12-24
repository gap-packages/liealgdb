This file describes changes in the liealgdb package.

## 2.4.1 (2026-12-24)

  - Fix `LieAlgebraIdentification` over GF(2^k), k > 1: isomorphic Lie
    algebras of type `L3_4` or `L4_11` could get different names
  - Fix `AllNonSolvableLieAlgebras( F, 6 )` omitting a Lie algebra over
    GF(3^k), k divisible by 3, e.g. `[6,8,26]` over GF(27)
  - Fix `NonSolvableLieAlgebra( F, [6,8,k] )` in characteristic 3 never
    returning for some `k`; raise an error if there is no such Lie algebra
  - Fix broken links and add DOIs to the bibliography

## 2.4.0 (2026-12-21)

  - Require GAP 4.12 or newer
  - Fix several bugs in `LieAlgebraIdentification` for solvable Lie
    algebras, depending on the field and the basis: `L4_8` was identified
    as `L4_9`, and `L4_13` with parameter 0 as `L4_10`; the isomorphism for
    `L4_9` and `L4_11` could be `fail` or not a homomorphism; and errors
    were raised for some bases of `L4_8` and, since GAP 4.12, for some
    algebras over non-prime fields
  - Document that for solvable Lie algebras, the isomorphism returned by
    `LieAlgebraIdentification` goes from the Lie algebra in the
    classification to the input
  - Fix typos, grammar and outdated citations in the manual, and the
    description of a 6-dimensional non-solvable Lie algebra over fields
    of odd characteristic
  - Cite the corrigendum to the paper on 6-dimensional nilpotent Lie
    algebras in the manual

## 2.3.1 (2026-08-08)

  - Fix printing of Lie algebra collections in a GAP where GAPDoc is not
    loaded (e.g. one started with `gap --bare`)

## 2.3.0 (2025-09-24)

  - Fix incorrect ordering for `N6_26`, `N6_27`; that is, the order
    of `NilpotentLieAlgebra(F, [6,26])` and `NilpotentLieAlgebra(F, [6,27])`
    was swapped, and also their order in the output of `AllNilpotentLieAlgebras`;
    that manifested in the output of `LieAlgebraIdentification` not matching.
  - Stop using `DeclareAutoreadableVariables`
  - Various janitorial changes

## 2.2.1 (2019-10-07)

  - Minor janitorial changes

## 2.2 (2018-04-09)

  - Clarify that the package is licensed under GPL 2 or later
  - Move package to GitHub
  - Set the GAP team as new package maintainer
  - Use AutoDoc to build the manual
  - Other internal (technical) or administrative changes

## 2.1 (2010-03-28)

  - Add the classification of 6-dimensional nilpotent Lie algebras over
    fields of characteristic 2, contributed by Serena Cicalò; hence
    `AllNilpotentLieAlgebras`, `NrNilpotentLieAlgebras`,
    `NilpotentLieAlgebra` and `LieAlgebraIdentification` now cover
    dimension 6 over any field
  - Add Serena Cicalò as an author

## 2.0.2 (2007-08-28)

  - Add a `ViewObj` method for Lie algebra collections, and make `PrintObj`
    print a string that can be read back in
  - Fix printing of fields in Lie algebra names when GAP is started with `-A`

## 2.0.1 (2007-08-28)

  - Set `IsLieNilpotent` instead of the undocumented `IsLieNilpotentOverFp`
    on the algebras returned by the nilpotent database
  - Fix an unbound variable in `LieAlgebraIdentification`

## 2.0 (2007-08-06)

  - Rename the functions returning all algebras of a given type to
    `AllNilpotentLieAlgebras`, `AllSolvableLieAlgebras`,
    `AllNonSolvableLieAlgebras`, `AllSimpleLieAlgebras`, and rename
    `NumberOfNilpotentLieAlgebras` to `NrNilpotentLieAlgebras`
  - These functions now return a collection supporting `AsList`,
    `Enumerator` and `Iterator`, so that huge families -- such as the
    non-solvable algebras of dimension 6 -- can be traversed without
    constructing all of them
  - Document the simple Lie algebras of dimension 7 to 9 over `GF(2)`

## 1.0 (2006-10-20)

  - Initial release, providing the classifications of solvable Lie algebras
    of dimension at most 4; nilpotent Lie algebras of dimension at most 5,
    of dimension 6 in odd characteristic, of dimension at most 9 over
    `GF(2)` and of dimension at most 7 over `GF(3)` and `GF(5)`; and
    non-solvable Lie algebras of dimension at most 6 over finite fields

gap> START_TEST("misc.tst");

#
gap> F:=GF(2);;
gap> NrNilpotentLieAlgebras(F, 1) = Number(AllNilpotentLieAlgebras(F, 1));
true
gap> NrNilpotentLieAlgebras(F, 2) = Number(AllNilpotentLieAlgebras(F, 2));
true
gap> NrNilpotentLieAlgebras(F, 3) = Number(AllNilpotentLieAlgebras(F, 3));
true
gap> NrNilpotentLieAlgebras(F, 4) = Number(AllNilpotentLieAlgebras(F, 4));
true
gap> NrNilpotentLieAlgebras(F, 5) = Number(AllNilpotentLieAlgebras(F, 5));
true
gap> NrNilpotentLieAlgebras(F, 6) = Number(AllNilpotentLieAlgebras(F, 6));
true
gap> NrNilpotentLieAlgebras(F, 7) = Number(AllNilpotentLieAlgebras(F, 7));
true
gap> NrNilpotentLieAlgebras(F, 8) = Number(AllNilpotentLieAlgebras(F, 8));
true
gap> NrNilpotentLieAlgebras(F, 9) = Number(AllNilpotentLieAlgebras(F, 9));
true

#
gap> F:=GF(3);;
gap> NrNilpotentLieAlgebras(F, 1) = Number(AllNilpotentLieAlgebras(F, 1));
true
gap> NrNilpotentLieAlgebras(F, 2) = Number(AllNilpotentLieAlgebras(F, 2));
true
gap> NrNilpotentLieAlgebras(F, 3) = Number(AllNilpotentLieAlgebras(F, 3));
true
gap> NrNilpotentLieAlgebras(F, 4) = Number(AllNilpotentLieAlgebras(F, 4));
true
gap> NrNilpotentLieAlgebras(F, 5) = Number(AllNilpotentLieAlgebras(F, 5));
true
gap> NrNilpotentLieAlgebras(F, 6) = Number(AllNilpotentLieAlgebras(F, 6));
true
gap> NrNilpotentLieAlgebras(F, 7) = Number(AllNilpotentLieAlgebras(F, 7));
true

#
gap> F:=GF(5);;
gap> NrNilpotentLieAlgebras(F, 1) = Number(AllNilpotentLieAlgebras(F, 1));
true
gap> NrNilpotentLieAlgebras(F, 2) = Number(AllNilpotentLieAlgebras(F, 2));
true
gap> NrNilpotentLieAlgebras(F, 3) = Number(AllNilpotentLieAlgebras(F, 3));
true
gap> NrNilpotentLieAlgebras(F, 4) = Number(AllNilpotentLieAlgebras(F, 4));
true
gap> NrNilpotentLieAlgebras(F, 5) = Number(AllNilpotentLieAlgebras(F, 5));
true
gap> NrNilpotentLieAlgebras(F, 6) = Number(AllNilpotentLieAlgebras(F, 6));
true
gap> NrNilpotentLieAlgebras(F, 7) = Number(AllNilpotentLieAlgebras(F, 7));
true

#
gap> F:=GF(7);;
gap> NrNilpotentLieAlgebras(F, 1) = Number(AllNilpotentLieAlgebras(F, 1));
true
gap> NrNilpotentLieAlgebras(F, 2) = Number(AllNilpotentLieAlgebras(F, 2));
true
gap> NrNilpotentLieAlgebras(F, 3) = Number(AllNilpotentLieAlgebras(F, 3));
true
gap> NrNilpotentLieAlgebras(F, 4) = Number(AllNilpotentLieAlgebras(F, 4));
true
gap> NrNilpotentLieAlgebras(F, 5) = Number(AllNilpotentLieAlgebras(F, 5));
true
gap> NrNilpotentLieAlgebras(F, 6) = Number(AllNilpotentLieAlgebras(F, 6));
true

# [6,8,k] in characteristic 3 requires a root of T^3+T^2-Z(q)^k in GF(q)
gap> NonSolvableLieAlgebra( GF(27), [ 6, 8, 0 ] );
sl(2,27):V(2,Z(3^3)^25)
gap> NonSolvableLieAlgebra( GF(3), [ 6, 8, 0 ] );
Error, T^3+T^2-xi has no root in F for xi = Z(3)^0
gap> NonSolvableLieAlgebra( GF(9), [ 6, 8, 0 ] );
Error, T^3+T^2-xi has no root in F for xi = Z(3)^0
gap> NonSolvableLieAlgebra( GF(9), [ 6, 8, 2 ] );
Error, T^3+T^2-xi has no root in F for xi = Z(3^2)^2

# the list contains [6,8,k] for all k such that T^3+T^2-Z(q)^k has a root in GF(q)
gap> for q in [ 3, 9, 27 ] do
>      pars := List( AsList( AllNonSolvableLieAlgebras( GF(q), 6 ) ), L -> L!.arg );
>      Print( List( Filtered( pars, p -> p[2] = 8 ), p -> p[3] ), "\n" );
>    od;
[ -1, 1 ]
[ -1, 1, 3, 4, 5, 7 ]
[ -1, 1, 2, 3, 5, 6, 7, 9, 11, 13, 15, 17, 18, 19, 21, 23, 25, 26 ]

# polynomials that are irreducible over a subfield but split over the field
gap> L := SolvableLieAlgebra( GF(4), [ 4, 9, Z(2)^0 ] );;
gap> LieAlgebraIdentification( L ).name;
"L4_8( GF(2^2) )"
gap> L := SolvableLieAlgebra( GF(4), [ 4, 9, Z(4)^2 ] );;
gap> LieAlgebraIdentification( L ).name;
"L4_9( GF(2^2), Z(2^2) )"
gap> IsBijective( LieAlgebraIdentification( L ).isomorphism );
true
gap> L := SolvableLieAlgebra( GF(9), [ 4, 9, Z(3)^0 ] );;
gap> LieAlgebraIdentification( L ).name;
"L4_8( GF(3^2) )"
gap> L := SolvableLieAlgebra( CF(5), [ 4, 9, 1 ] );;
gap> LieAlgebraIdentification( L ).name;
"L4_8( CF(5) )"

# L4_11 with a multiple of the generator in the list
gap> T := EmptySCTable( 4, Zero(GF(4)), "antisymmetric" );;
gap> SetEntrySCTable( T, 1, 3, [ Z(2)^0, 2 ] );
gap> SetEntrySCTable( T, 2, 3, [ Z(2)^0, 1 ] );
gap> SetEntrySCTable( T, 2, 4, [ Z(4), 2 ] );
gap> SetEntrySCTable( T, 3, 4, [ Z(4), 3 ] );
gap> L := LieAlgebraByStructureConstants( GF(4), T );;
gap> LieAlgebraIdentification( L ).name;
"L4_11( GF(2^2), Z(2)^0, 0*Z(2) )"
gap> IsBijective( LieAlgebraIdentification( L ).isomorphism );
true

# a direct sum of two non-abelian ideals of dimension 2
gap> T := EmptySCTable( 4, Zero(GF(2)), "antisymmetric" );;
gap> SetEntrySCTable( T, 1, 2, [ Z(2)^0, 2 ] );
gap> SetEntrySCTable( T, 1, 4, [ Z(2)^0, 4 ] );
gap> SetEntrySCTable( T, 3, 4, [ Z(2)^0, 4 ] );
gap> L := LieAlgebraByStructureConstants( GF(2), T );;
gap> LieAlgebraIdentification( L ).name;
"L4_8( GF(2) )"

# L4_10 is isomorphic to L4_13 over finite fields of characteristic 2
gap> T := EmptySCTable( 4, Zero(GF(2)), "antisymmetric" );;
gap> SetEntrySCTable( T, 1, 3, [ Z(2)^0, 1 ] );
gap> SetEntrySCTable( T, 2, 3, [ Z(2)^0, 2 ] );
gap> SetEntrySCTable( T, 2, 4, [ Z(2)^0, 1 ] );
gap> L := LieAlgebraByStructureConstants( GF(2), T );;
gap> LieAlgebraIdentification( L ).name;
"L4_13( GF(2), 0*Z(2) )"

# structure constants outside the prime field
gap> T := EmptySCTable( 4, Zero(GF(4)), "antisymmetric" );;
gap> SetEntrySCTable( T, 1, 2, [ Z(4)^2, 1 ] );
gap> SetEntrySCTable( T, 3, 4, [ Z(2)^0, 4 ] );
gap> L := LieAlgebraByStructureConstants( GF(4), T );;
gap> LieAlgebraIdentification( L ).name;
"L4_8( GF(2^2) )"
gap> T := EmptySCTable( 4, Zero(GF(4)), "antisymmetric" );;
gap> SetEntrySCTable( T, 1, 3, [ Z(4), 1 ] );
gap> SetEntrySCTable( T, 2, 3, [ Z(4), 2 ] );
gap> L := LieAlgebraByStructureConstants( GF(4), T );;
gap> LieAlgebraIdentification( L ).name;
"L4_3( GF(2^2), 0*Z(2) )"

# over finite fields of characteristic 2, these algebras are isomorphic for all a <> 0
gap> for a in [ Z(2)^0, Z(4), Z(4)^2 ] do
>      for pars in [ [ 3, 4, a ], [ 4, 11, a, 0*a ] ] do
>        Print( LieAlgebraIdentification( SolvableLieAlgebra( GF(4), pars ) ).name, "\n" );
>      od;
>    od;
L3_4( GF(2^2), Z(2)^0 )
L4_11( GF(2^2), Z(2)^0, 0*Z(2) )
L3_4( GF(2^2), Z(2)^0 )
L4_11( GF(2^2), Z(2)^0, 0*Z(2) )
L3_4( GF(2^2), Z(2)^0 )
L4_11( GF(2^2), Z(2)^0, 0*Z(2) )

# over finite fields, the name and the parameters do not depend on the basis
gap> RandomCopy := function( K )
>      local F, n, B, T, i, j, c;
>      F := LeftActingDomain( K );
>      n := Dimension( K );
>      B := Basis( K, List( RandomInvertibleMat( n, F ),
>                           row -> LinearCombination( Basis( K ), row ) ) );
>      T := EmptySCTable( n, Zero( F ), "antisymmetric" );
>      for i in [ 1 .. n ] do
>        for j in [ i + 1 .. n ] do
>          c := Coefficients( B, B[i] * B[j] );
>          SetEntrySCTable( T, i, j, Concatenation( TransposedMat( [ c, [ 1 .. n ] ] ) ) );
>        od;
>      od;
>      return LieAlgebraByStructureConstants( F, T );
>    end;;
gap> CheckIdentification := function( K )
>      local pars, name, L, id, f, B;
>      pars := K!.arg{[ 3 .. Length( K!.arg ) ]};
>      name := Concatenation( "L", String( K!.arg[1] ), "_", String( K!.arg[2] ), "( ",
>                  JoinStringsWithSeparator( Concatenation(
>                      [ LieAlgDBField2String( LeftActingDomain( K ) ) ], pars ), ", " ),
>                  " )" );
>      L := RandomCopy( K );
>      id := LieAlgebraIdentification( L );
>      f := id.isomorphism;
>      B := Basis( Source( f ) );
>      return id.name = name
>             and id.parameters = pars
>             and StructureConstantsTable( B ) = StructureConstantsTable( Basis( K ) )
>             and IsIdenticalObj( Range( f ), L )
>             and IsBijective( f )
>             and ForAll( B, x -> ForAll( B, y -> ( x * y )^f = x^f * y^f ) );
>    end;;
gap> for q in [ 2, 3, 4, 5, 8 ] do
>      for n in [ 2, 3, 4 ] do
>        for K in AllSolvableLieAlgebras( GF(q), n ) do
>          if not ForAll( [ 1 .. 3 ], i -> CheckIdentification( K ) ) then
>            Print( GF(q), " ", K!.arg, "\n" );
>          fi;
>        od;
>      od;
>    od;

#
gap> STOP_TEST("misc.tst");

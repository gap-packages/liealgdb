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

# structure constants outside the prime field
gap> T := EmptySCTable( 4, Zero(GF(4)), "antisymmetric" );;
gap> SetEntrySCTable( T, 1, 2, [ Z(4)^2, 1 ] );
gap> SetEntrySCTable( T, 3, 4, [ Z(2)^0, 4 ] );
gap> L := LieAlgebraByStructureConstants( GF(4), T );;
gap> LieAlgebraIdentification( L ).name;
"L4_8( GF(2^2) )"

#
gap> STOP_TEST("misc.tst");

"
I test `DCLLayerConstraint` on the KGB test resource packages P1, P2, P3 and P5 (one module each, `#moduleOfPackage:`): P1 -> P2, P5, P6; P2 -> P5; P3 -> P2, P5; P5 -> P6.

## Collaborators & Context
- `DCLAbstractTest`: imports the test resources into a Famix model.

"
Class {
	#name : 'DCLLayerConstraintTest',
	#superclass : 'DCLAbstractTest',
	#instVars : [
		'p1',
		'p2',
		'p3',
		'p5'
	],
	#category : 'ArchitecturalConstraints-Tests',
	#package : 'ArchitecturalConstraints',
	#tag : 'Tests'
}

{ #category : 'running' }
DCLLayerConstraintTest >> moduleOfPackage: aString [
	"The classes and methods of a test resource package, e.g. 'P3' for Moose-TestResources-KGB-P3InteractedReferencer"

	^ DCLModuleOnMooseName new
		  name: aString;
		  description: '.*M\d+' , aString , 'C.*';
		  model: mooseModel;
		  yourself
]

{ #category : 'running' }
DCLLayerConstraintTest >> setUp [
	"Dependencies between the packages of the test resources:
	 P1 -> P2, P5, P6; P2 -> P5; P3 -> P2, P5; P5 -> P6"

	super setUp.
	p1 := self moduleOfPackage: 'P1'.
	p2 := self moduleOfPackage: 'P2'.
	p3 := self moduleOfPackage: 'P3'.
	p5 := self moduleOfPackage: 'P5'
]

{ #category : 'tests' }
DCLLayerConstraintTest >> testCheckNotOKUpward [
	"P2 -> P5 (1), P3 -> P2 (2) and P3 -> P5 (2) all go up"

	| violations |
	violations := (DCLLayerConstraint layers: {
				               p5.
				               p2.
				               p3 })
		              association: FamixTAssociation;
		              check.
	self assert: violations size equals: 5
]

{ #category : 'tests' }
DCLLayerConstraintTest >> testCheckOKDownward [
	"P3 -> P2, P3 -> P5 and P2 -> P5 all go down"

	| violations |
	violations := (DCLLayerConstraint layers: {
				               p3.
				               p2.
				               p5 })
		              association: FamixTAssociation;
		              check.
	self assert: violations isEmpty
]

{ #category : 'tests' }
DCLLayerConstraintTest >> testCheckOKOutsideTheLayers [
	"P1 -> P5 and P1 -> P6: neither is a layer"

	| violations |
	violations := (DCLLayerConstraint layers: {
				               p1.
				               p2 })
		              association: FamixTAssociation;
		              check.
	self assert: violations isEmpty
]

{ #category : 'tests' }
DCLLayerConstraintTest >> testCheckOnlyTheAssociation [
	"P3 -> P2 (1) and P3 -> P5 (1) are invocations going up; P2 -> P5 is an inheritance"

	| violations |
	violations := (DCLLayerConstraint layers: {
				               p5.
				               p2.
				               p3 })
		              association: FamixTInvocation;
		              check.
	self assert: violations size equals: 2
]

{ #category : 'tests' }
DCLLayerConstraintTest >> testIsFullySpecified [

	self assert: ((DCLLayerConstraint layers: {
					  p3.
					  p2 })
			 association: FamixTAssociation;
			 yourself) isFullySpecified
]

{ #category : 'tests' }
DCLLayerConstraintTest >> testIsNotFullySpecifiedWithOneLayer [

	self deny: ((DCLLayerConstraint layers: { p3 })
			 association: FamixTAssociation;
			 yourself) isFullySpecified
]

{ #category : 'tests' }
DCLLayerConstraintTest >> testIsNotFullySpecifiedWithoutAssociation [

	self deny: (DCLLayerConstraint layers: {
				 p3.
				 p2 }) isFullySpecified
]

{ #category : 'tests' }
DCLLayerConstraintTest >> testStrictCheckNotOKSkippingALayer [
	"P3 -> P5 (2) skips P2"

	| violations |
	violations := (DCLLayerConstraint layers: {
				               p3.
				               p2.
				               p5 })
		              association: FamixTAssociation;
		              strictLayer: true;
		              check.
	self assert: violations size equals: 2
]

{ #category : 'tests' }
DCLLayerConstraintTest >> testStrictCheckNotOKUpward [
	"Upward dependencies stay violations in a strict layering: P2 -> P5 (1), P3 -> P2 (2), P3 -> P5 (2)"

	| violations |
	violations := (DCLLayerConstraint layers: {
				               p5.
				               p2.
				               p3 })
		              association: FamixTAssociation;
		              strictLayer: true;
		              check.
	self assert: violations size equals: 5
]

{ #category : 'tests' }
DCLLayerConstraintTest >> testStrictCheckOKNextLayer [
	"P3 -> P2 goes to the next layer"

	| violations |
	violations := (DCLLayerConstraint layers: {
				               p3.
				               p2 })
		              association: FamixTAssociation;
		              strictLayer: true;
		              check.
	self assert: violations isEmpty
]

{ #category : 'tests' }
DCLLayerConstraintTest >> testStrictLayerIsFalseByDefault [

	self deny: (DCLLayerConstraint layers: {
				 p3.
				 p2 }) strictLayer
]

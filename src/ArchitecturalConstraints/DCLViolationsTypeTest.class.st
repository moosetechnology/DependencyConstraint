Class {
	#name : 'DCLViolationsTypeTest',
	#superclass : 'DCLAbstractConstraintTest',
	#category : 'ArchitecturalConstraints-Tests',
	#package : 'ArchitecturalConstraints',
	#tag : 'Tests'
}

{ #category : 'tests' }
DCLViolationsTypeTest >> testViolationKnowsItsConstraintAndAssociation [

	| constraint |
	constraint := p3 cannot invoke: p2p5.

	self assert:
		(constraint check allSatisfy: [ :violation | violation constraint == constraint and: [ violation violatingEntity isInvocation ] ])
]

{ #category : 'tests' }
DCLViolationsTypeTest >> testViolationsAreDCLViolations [
	"m1p3c6Mtd2 -> m2p5c11InstCreation1
	 m1p3c6Mtd1 -> m1p2c3Mtd3"

	| violations constraint |
	constraint := p3 cannot invoke: p2p5.
	violations := constraint check.

	self assert: violations size equals: 2.
	self assert: (violations allSatisfy: [ :violation | violation class = DCLViolation ])
]

{ #category : 'tests' }
DCLViolationsTypeTest >> testViolationsAreThoseOfTheLastCheck [

	| constraint |
	constraint := p3 cannot invoke: p2p5.
	constraint check.

	self assert: constraint check size equals: 2.
	self assert: constraint violations size equals: 2
]

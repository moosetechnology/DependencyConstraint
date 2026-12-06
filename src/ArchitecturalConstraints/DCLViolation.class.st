"
I am a violation of an architectural constraint: one dependency (a Famix association) that the constraint forbids, or for a `must` constraint the source entity that lacks one.

## Collaborators & Context
- `DCLAbstractConstraint`: makes me while checking (`#check`) and keeps me (`#violations`).
- `violatingEntity`: the Famix association that breaks the constraint.

## Assumptions & Invariants
- Made complete (`#constraint:violatingEntity:`) and never changed.

## Main API
- `DCLViolation constraint: aConstraint violatingEntity: anAssociation`
- `#constraint`, `#violatingEntity`.
"
Class {
	#name : 'DCLViolation',
	#superclass : 'Object',
	#instVars : [
		'constraint',
		'violatingEntity'
	],
	#category : 'ArchitecturalConstraints-Constraints',
	#package : 'ArchitecturalConstraints',
	#tag : 'Constraints'
}

{ #category : 'instance creation' }
DCLViolation class >> constraint: aConstraint violatingEntity: anAssociation [

	^ self new
		  setConstraint: aConstraint violatingEntity: anAssociation;
		  yourself
]

{ #category : 'accessing' }
DCLViolation >> constraint [

	^ constraint
]

{ #category : 'printing' }
DCLViolation >> printOn: aStream [

	super printOn: aStream.
	aStream
		nextPutAll: ' of ';
		print: constraint name;
		nextPutAll: ': ';
		print: violatingEntity
]

{ #category : 'initialization' }
DCLViolation >> setConstraint: aConstraint violatingEntity: anAssociation [

	constraint := aConstraint.
	violatingEntity := anAssociation
]

{ #category : 'accessing' }
DCLViolation >> violatingEntity [

	^ violatingEntity
]

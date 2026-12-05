"
I am a module whose member entities are given as a collection (`#memberEntities:`), not computed.

## Collaborators & Context
- `DCLAbstractModule`: the constraints and the tagging I inherit.

## Assumptions & Invariants
- My members are fully specified as soon as they are given; my model defaults to the Moose model of any member.
- Changing the model (`#model:`) keeps my members: they are not computed, so they are not forgotten.
- Until members are given, I am not fully specified and have none (an empty group).

## Main API
- `DCLModuleExplicit new name: 'UI'; memberEntities: aCollectionOfEntities; yourself`

"
Class {
	#name : 'DCLModuleExplicit',
	#superclass : 'DCLAbstractModule',
	#category : 'ArchitecturalConstraints-Modules',
	#package : 'ArchitecturalConstraints',
	#tag : 'Modules'
}

{ #category : 'testing' }
DCLModuleExplicit >> isFullySpecified [
	^memberEntities isCollection
]

{ #category : 'accessing' }
DCLModuleExplicit >> memberEntities: aCollection [
	memberEntities := aCollection
]

{ #category : 'accessing' }
DCLModuleExplicit >> model [

	^ model ifNil: [
		self model: (self memberEntities anyOne mooseModel).
		self model
	]
]

{ #category : 'accessing' }
DCLModuleExplicit >> privateComputeMembers [
	Error signal: 'You should have given a list of member entities when creating this DCLModuleExplicit'
]

{ #category : 'initialization' }
DCLModuleExplicit >> resetCaches [
	"do not wipe out #memberentities of explicit module"

	cache := Dictionary new
]

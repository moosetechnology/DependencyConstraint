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
- `DCLModuleExplicit fromBase: aModule minus: aCollectionOfModules`: the members of aModule but those of the other modules, named '<name of aModule> (altered)'

"
Class {
	#name : 'DCLModuleExplicit',
	#superclass : 'DCLAbstractModule',
	#category : 'ArchitecturalConstraints-Modules',
	#package : 'ArchitecturalConstraints',
	#tag : 'Modules'
}

{ #category : 'instance creation' }
DCLModuleExplicit class >> fromBase: baseModule minus: aCollectionOfModules [
	"A module with the member entities of baseModule but those of the modules of aCollectionOfModules, named '<name of baseModule> (altered)' and on its model. baseModule is not changed"

	| entities |
	entities := IdentitySet withAll: baseModule memberEntities.
	aCollectionOfModules do: [ :each | entities removeAllFoundIn: each memberEntities ].

	^ self new
		  name: (baseModule name , ' (altered)');
		  model: baseModule model;
		  memberEntities: entities;
		  yourself
]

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

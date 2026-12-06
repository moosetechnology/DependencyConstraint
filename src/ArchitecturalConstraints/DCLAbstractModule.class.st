"
I am an architectural module: a named set of Famix entities (my member entities), between which constraints are stated.

## Collaborators & Context
- `DCLCannotConstraint`, `DCLCanOnlyConstraint`, `DCLOnlyCanConstraint`, `DCLMustConstraint`: the constraints I start (`#cannot`, `#canOnly`, `#onlyCan`, `#must`), with me as their module A; the constraint then names the dependency (`reference:`, `inherit:`, `invoke:`...) and module B.
- My `#model`: the Moose entities among which my members are taken (a MooseModel or a group of entities); `#mooseModel` is the model they belong to.
- My subclasses tell how members are found (`#privateComputeMembers`): given explicitly (`DCLModuleExplicit`), or matched by a regular expression on their name (`DCLModuleOnName`) or mooseName (`DCLModuleOnMooseName`).

## Assumptions & Invariants
- Members are taken as they are: a constraint checks the dependencies of each member itself and tests whether a dependency's target is itself a member. A package or class does not stand for the entities it contains: to check the code of a package, its classes and methods must be members too.
- Until I am fully specified (`#isFullySpecified`: a model, and what my subclass needs), I have no member.
- Members are computed once, on first use; changing the model (`#model:`) forgets them.
- `#outgoingDependencies:for:` and `#incomingDependencies:for:` cache Moose queries per entity; the constraints do not use them.

## Main API
- `#name:`, `#model:`, `#memberEntities`.
- `#cannot`, `#canOnly`, `#onlyCan`, `#must`: start a constraint, e.g. `(moduleA cannot reference: moduleB) check`.
- `#asTag`: tag my members in the Moose model with a tag of my name.

"
Class {
	#name : 'DCLAbstractModule',
	#superclass : 'Object',
	#instVars : [
		'name',
		'model',
		'cache',
		'memberEntities'
	],
	#category : 'ArchitecturalConstraints-Modules',
	#package : 'ArchitecturalConstraints',
	#tag : 'Modules'
}

{ #category : 'converting' }
DCLAbstractModule >> asTag [

	| tag |
	self isFullySpecified ifFalse: [ ^ nil ].
	tag := self mooseModel tagNamed: name.
	self memberEntities do: [ :e |
		(e hasTag: tag) ifFalse: [ e tagWith: tag ] ].
	^ tag
]

{ #category : 'DSL' }
DCLAbstractModule >> canOnly [
	^self constraint: DCLCanOnlyConstraint
]

{ #category : 'DSL' }
DCLAbstractModule >> cannot [
	^self constraint: DCLCannotConstraint 
]

{ #category : 'accessing' }
DCLAbstractModule >> constraint: aDCLConstraint [
	^aDCLConstraint  new
		moduleA: self ;
		yourself
]

{ #category : 'accessing' }
DCLAbstractModule >> incomingDependencies: association for: anEntity [
	^cache
		at: { anEntity . #incoming . association }
		ifAbsentPut: [ anEntity queryIncoming: association ]
]

{ #category : 'initialization' }
DCLAbstractModule >> initialize [ 
	super initialize.
	self resetCaches 
]

{ #category : 'testing' }
DCLAbstractModule >> isEmpty [

	^memberEntities isEmpty 
]

{ #category : 'testing' }
DCLAbstractModule >> isFullySpecified [
	^self model isCollection
]

{ #category : 'accessing' }
DCLAbstractModule >> memberEntities [

	self isFullySpecified ifFalse: [ ^ MooseSpecializedGroup new ].

	^ memberEntities ifNil: [ memberEntities := self privateComputeMembers ]
]

{ #category : 'accessing' }
DCLAbstractModule >> model [

	^ model
]

{ #category : 'accessing' }
DCLAbstractModule >> model: anObject [

	model := anObject.
	self resetCaches
]

{ #category : 'accessing' }
DCLAbstractModule >> mooseModel [
	"returns the MooseModel containing entities in my #model"
	model isCollection ifFalse: [ ^nil ].
	^model anyOne mooseModel
]

{ #category : 'DSL' }
DCLAbstractModule >> must [
	^self constraint: DCLMustConstraint
]

{ #category : 'accessing' }
DCLAbstractModule >> name [

	^ name
]

{ #category : 'accessing' }
DCLAbstractModule >> name: anObject [

	name := anObject
]

{ #category : 'DSL' }
DCLAbstractModule >> onlyCan [
	^self constraint: DCLOnlyCanConstraint
]

{ #category : 'accessing' }
DCLAbstractModule >> outgoingDependencies: association for: anEntity [
	^cache
		at: { anEntity . #outgoing . association }
		ifAbsentPut: [ anEntity queryOutgoing: association ]
]

{ #category : 'accessing' }
DCLAbstractModule >> privateComputeMembers [
	self subclassResponsibility 
]

{ #category : 'initialization' }
DCLAbstractModule >> resetCaches [
	cache := Dictionary new.
	memberEntities := nil
]

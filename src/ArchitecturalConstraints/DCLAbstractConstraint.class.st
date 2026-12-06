"
I represent an architectural rule between two architectural modules (DCL modules): what module A may, may not or must depend on in module B.

## Collaborators & Context
- `DCLAbstractModule` subclasses: module A (`#moduleA`, whose model gives the Famix associations) and module B (`#moduleB`).
- The kind of dependency, set by the DSL: `#access:`, `#invoke:`, `#reference:`, `#inherit:`, `#depend:` (any dependency), or a Famix association trait (`#metaAssociation:opposite:`).
- `DCLViolation`: one per association that breaks the rule, made by `#violationOf:`.
- Subclasses: `DCLCannotConstraint`, `DCLCanOnlyConstraint`, `DCLOnlyCanConstraint`, `DCLMustConstraint`, `DCLLayerConstraint`. They say which module is checked (`#moduleToCheck`), which side of the associations (`#fmProperties`) and what a violation is (`#isViolation:`).

## Assumptions & Invariants
- `#violations` holds the result of the last `#check` only: each check starts from no violation.
- I know nothing of MooseIDE: a tool that wants to show my violations wraps me.

## Main API
- `(moduleA cannot invoke: moduleB) check`: the violations.
- `#description:`, `#name:`: how the rule reads in reports (the name defaults to the description).
- `#isFullySpecified`.
"
Class {
	#name : 'DCLAbstractConstraint',
	#superclass : 'Object',
	#instVars : [
		'moduleB',
		'moduleA',
		'associations',
		'description',
		'name',
		'violations'
	],
	#category : 'ArchitecturalConstraints-Constraints',
	#package : 'ArchitecturalConstraints',
	#tag : 'Constraints'
}

{ #category : 'DSL' }
DCLAbstractConstraint >> access: aDCLModule [

	self metaAssociation: FamixTAccess opposite: aDCLModule
]

{ #category : 'running' }
DCLAbstractConstraint >> addViolation: aViolation [

	violations add: aViolation
]

{ #category : 'checking' }
DCLAbstractConstraint >> allAssociationsOn: anEntity forFMProperties: fmProperties [
	"For each fmProperty finds associations from (or to) anEntity.
	 - first checks that the entity can have this type of relation
	 - then call the accessor fot that property on anEntity"

	^fmProperties
		flatCollect: [ :aFmProperty |
			(anEntity usesFamixTrait: aFmProperty type implementingClass)
				ifTrue: [ self allAssociationsOn: anEntity forFMProperty: aFmProperty ]
				ifFalse: [ #() ]
		].
]

{ #category : 'checking' }
DCLAbstractConstraint >> allAssociationsOn: anEntity forFMProperty: aFmProperty [
	"Finds associations from/to anEntity by calling the accessor ('aFmProperty opposite name')
	 for that property on anEntity"

	| assoc |
	assoc := anEntity perform: aFmProperty opposite name.
	^assoc
		ifNil: [ #() ]
		ifNotNil: [ assoc isCollection
			ifTrue: [ assoc ]
			ifFalse: [ { assoc } ]
		]
]

{ #category : 'DSL' }
DCLAbstractConstraint >> associationClassesFor: aFamixTrait [
	"returns the concrete classes of ModuleA's metamodel that can implement aFamixTrait"

	^moduleA model metamodel concreteImplementingClasses select: [ :c |
		  c usesFamixTrait: aFamixTrait ]
]

{ #category : 'accessing' }
DCLAbstractConstraint >> associations [

	^ associations
]

{ #category : 'accessing' }
DCLAbstractConstraint >> associations: anObject [

	associations := anObject
]

{ #category : 'checking' }
DCLAbstractConstraint >> check [

	self runOn: self moduleToCheck memberEntities.

	^ self violations
]

{ #category : 'DSL' }
DCLAbstractConstraint >> depend: aDCLModule [

	self metaAssociation: FamixTAssociation opposite: aDCLModule
]

{ #category : 'accessing' }
DCLAbstractConstraint >> description [

	^description ifNil: [ 'An undescribed architectural constraint' ]
]

{ #category : 'accessing' }
DCLAbstractConstraint >> description: aString [

	description := aString.
]

{ #category : 'checking' }
DCLAbstractConstraint >> fmProperties [
	"must return the fmProperties associated with all the #associations of this constraint
	 The choice is between the #source or #target properties of these associations"

	self subclassResponsibility 
]

{ #category : 'DSL' }
DCLAbstractConstraint >> inherit: aDCLModule [

	self metaAssociation: FamixTInheritance opposite: aDCLModule
]

{ #category : 'initialization' }
DCLAbstractConstraint >> initialize [

	super initialize.
	violations := OrderedCollection new
]

{ #category : 'DSL' }
DCLAbstractConstraint >> invoke: aDCLModule [

	self metaAssociation: FamixTInvocation opposite: aDCLModule
]

{ #category : 'testing' }
DCLAbstractConstraint >> isFullySpecified [ 

	^ (moduleA notNil) and:
		[ moduleA isFullySpecified and: 
		[ moduleB isNotNil and:
		[ moduleB isFullySpecified and:
		[ associations notNil ] ] ] ].

]

{ #category : 'checking' }
DCLAbstractConstraint >> isViolation: entityAssociation [

	self subclassResponsibility 
]

{ #category : 'DSL' }
DCLAbstractConstraint >> metaAssociation: aFamixTrait opposite: aDCLModule [

	associations := self associationClassesFor: aFamixTrait.
	moduleB := aDCLModule
]

{ #category : 'accessing' }
DCLAbstractConstraint >> moduleA [

	^ moduleA
]

{ #category : 'accessing' }
DCLAbstractConstraint >> moduleA: anObject [

	moduleA := anObject.

]

{ #category : 'accessing' }
DCLAbstractConstraint >> moduleB [

	^ moduleB
]

{ #category : 'accessing' }
DCLAbstractConstraint >> moduleB: anObject [

	moduleB := anObject
]

{ #category : 'checking' }
DCLAbstractConstraint >> moduleToCheck [

	self subclassResponsibility 
]

{ #category : 'accessing' }
DCLAbstractConstraint >> name [

	^ name ifNil: [ self description ]
]

{ #category : 'accessing' }
DCLAbstractConstraint >> name: aString [

	name := aString
]

{ #category : 'DSL' }
DCLAbstractConstraint >> reference: aDCLModule [

	self metaAssociation: FamixTReference opposite: aDCLModule
]

{ #category : 'running' }
DCLAbstractConstraint >> removeAllViolations [

	violations removeAll
]

{ #category : 'checking' }
DCLAbstractConstraint >> result: result belongsTo: module [

	^result isCollection
		ifTrue: [ result anySatisfy: [ :entity | self result: entity belongsTo: module ] ]
		ifFalse: [ module memberEntities includes: result ]
]

{ #category : 'running' }
DCLAbstractConstraint >> runOn: aCollection [

	| fmProperties members |
	
	fmProperties := self fmProperties.
	members := self moduleToCheck memberEntities asSet.
	
	self removeAllViolations.
	
	(aCollection select: [ :e | members includes: e ]) do: [ :entity |
			(self allAssociationsOn: entity forFMProperties: fmProperties) do: [ :assoc |
				(self isViolation: assoc) ifTrue: [ 
					self addViolation: (self violationOf: assoc) 
					] ] ]
]

{ #category : 'accessing' }
DCLAbstractConstraint >> sourceFmProperties [
	"collects all fmProperties that are source of any of the #associtions"

	^associations collect: [ :asso |
		(moduleA model metamodel fmTypeOf: asso) allProperties detect: #isSource
	].
]

{ #category : 'accessing' }
DCLAbstractConstraint >> targetFmProperties [
	"collects all fmProperties that are target of any of the #associations"

	^ associations collect: [ :asso |
		  (moduleA model metamodel fmTypeOf: asso) allProperties detect: #isTarget ]
]

{ #category : 'running' }
DCLAbstractConstraint >> violationOf: anAssociation [
	"A violation of mine by anAssociation"

	^ DCLViolation constraint: self violatingEntity: anAssociation
]

{ #category : 'accessing' }
DCLAbstractConstraint >> violations [
	"The violations found by the last check (#check), DCLViolations"

	^ violations
]

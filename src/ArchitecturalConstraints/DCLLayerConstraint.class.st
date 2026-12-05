"
I am an architectural rule on layers: an ordered list of modules (DCLModule), top layer first. Dependencies may only go down: a layer may depend on the layers after it in the list, never on those before it. With `#strictLayer` true, a layer may only depend on the layer just after it.

## Collaborators & Context
- My layers: DCL modules (`DCLAbstractModule`); my top layer is also my module A, which gives the model of the associations.
- `FamixCBViolation`: one per forbidden dependency, answered by `#check`.

## Assumptions & Invariants
- Dependencies within a layer, or to entities in no layer, are not constrained.
- `#strictLayer` is false by default.
- I am fully specified with at least two fully specified layers and the kind of dependency (`#association:`).
- As in the other constraints, members are taken as they are: a dependency is checked from each member of a layer to a target that is itself a member of a layer.

## Main API
- `(DCLLayerConstraint layers: { ui. model. persistence }) association: FamixTAssociation; strictLayer: true; check`
- `#association:` with FamixTAssociation (any dependency), FamixTReference, FamixTInvocation, FamixTInheritance or FamixTAccess.

"
Class {
	#name : 'DCLLayerConstraint',
	#superclass : 'DCLAbstractConstraint',
	#instVars : [
		'layers',
		'strictLayer'
	],
	#category : 'ArchitecturalConstraints-Constraints',
	#package : 'ArchitecturalConstraints',
	#tag : 'Constraints'
}

{ #category : 'instance creation' }
DCLLayerConstraint class >> layers: aCollectionOfModules [
	"The layers, top first"

	^ self new
		  layers: aCollectionOfModules;
		  yourself
]

{ #category : 'dependencies' }
DCLLayerConstraint >> association: aFamixTrait [
	"The dependencies checked: FamixTAssociation (any), FamixTReference, FamixTInvocation, FamixTInheritance, FamixTAccess"

	associations := self associationClassesFor: aFamixTrait
]

{ #category : 'checking' }
DCLLayerConstraint >> check [
	"The dependencies of each layer on a layer it may not depend on (#forbiddenLayersFrom:)"

	| fmProperties |
	fmProperties := self fmProperties.
	self removeAllViolations.
	layers doWithIndex: [ :layer :index |
			| forbidden |
			forbidden := self forbiddenLayersFrom: index.
			layer memberEntities do: [ :entity |
					(self allAssociationsOn: entity forFMProperties: fmProperties) do: [ :association |
							(forbidden anySatisfy: [ :each | self result: association target belongsTo: each ]) ifTrue: [
								self addViolation: (FamixCBViolation new violatingEntity: association) ] ] ] ].
	^ self violations
]

{ #category : 'checking' }
DCLLayerConstraint >> fmProperties [

	^ self sourceFmProperties
]

{ #category : 'running' }
DCLLayerConstraint >> forbiddenLayersFrom: anIndex [
	"The layers above the one at anIndex and, in a strict layering, those below the next one"

	^ (layers first: anIndex - 1) , (strictLayer
		   ifTrue: [ layers allButFirst: (anIndex + 1 min: layers size) ]
		   ifFalse: [ #(  ) ])
]

{ #category : 'initialization' }
DCLLayerConstraint >> initialize [

	super initialize.
	strictLayer := false
]

{ #category : 'testing' }
DCLLayerConstraint >> isFullySpecified [

	^ layers size > 1 and: [ (layers allSatisfy: [ :each | each isFullySpecified ]) and: [ associations isNotNil ] ]
]

{ #category : 'accessing' }
DCLLayerConstraint >> layers [

	^ layers
]

{ #category : 'accessing' }
DCLLayerConstraint >> layers: aCollectionOfModules [
	"The layers, top first. The top layer is also my module A: the model of the associations"

	layers := aCollectionOfModules.
	moduleA := layers first
]

{ #category : 'accessing' }
DCLLayerConstraint >> strictLayer [

	^ strictLayer
]

{ #category : 'accessing' }
DCLLayerConstraint >> strictLayer: aBoolean [
	"true: a layer may only depend on the layer just below it"

	strictLayer := aBoolean
]

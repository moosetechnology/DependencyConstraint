"
I am a module whose member entities are the entities of my model whose string (given by my subclasses, `#matchedStringOf:`) matches a regular expression, and does not match an optional second one.

## Collaborators & Context
- `DCLModuleOnName` (simple names) and `DCLModuleOnMooseName` (fully qualified mooseNames): what is matched.
- My model must answer `#entities`: all of them are matched, whatever their kind (packages, classes, methods, attributes...).

## Assumptions & Invariants
- The regular expression is my `#description`; `#description:` and `#exclude:` compile their expression and forget the members computed before.
- I am fully specified with a model and a description.
- The expression must match the whole string (`matches:`), not a part of it.

## Main API
- `DCLModuleOnMooseName new name: 'UI'; model: aMooseModel; description: 'MyApp-UI.*'; exclude: '.*Test.*'; yourself`

"
Class {
	#name : 'DCLModuleOnRegexp',
	#superclass : 'DCLAbstractModule',
	#instVars : [
		'description',
		'regexp',
		'exclude',
		'excludeRegexp'
	],
	#category : 'ArchitecturalConstraints-Modules',
	#package : 'ArchitecturalConstraints',
	#tag : 'Modules'
}

{ #category : 'accessing' }
DCLModuleOnRegexp >> description [

	^ description
]

{ #category : 'accessing' }
DCLModuleOnRegexp >> description: aString [
	description := aString.
	regexp := aString asRegex.
	self resetCaches 
]

{ #category : 'testing' }
DCLModuleOnRegexp >> descriptionMatches: aMooseEntity [

	| string |
	string := self matchedStringOf: aMooseEntity.
	^ (regexp matches: string) and: [ (self isExcluded: string) not ]
]

{ #category : 'accessing' }
DCLModuleOnRegexp >> exclude [

	^ exclude
]

{ #category : 'testing' }
DCLModuleOnRegexp >> exclude: aString [

	exclude := aString.
	excludeRegexp := aString ifNotNil: [ aString asRegex ].
	self resetCaches 
]

{ #category : 'testing' }
DCLModuleOnRegexp >> isExcluded: aString [

	^ excludeRegexp notNil and: [ excludeRegexp matches: aString ]
]

{ #category : 'testing' }
DCLModuleOnRegexp >> isFullySpecified [
	^super isFullySpecified and:
	[(regexp notNil) and:
	 [(regexp class canUnderstand: #matches:) ] ]
]

{ #category : 'testing' }
DCLModuleOnRegexp >> matchedStringOf: anEntity [

	self subclassResponsibility
]

{ #category : 'accessing' }
DCLModuleOnRegexp >> privateComputeMembers [
	^model entities select: [ :each | self descriptionMatches: each ]
]

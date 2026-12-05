"
I am a module whose member entities are the entities of my model whose simple name (not qualified, e.g. `myMethod`) matches my regular expression.

## Collaborators & Context
- `DCLModuleOnRegexp`: the matching, the exclusion and the constraints I inherit.

## Assumptions & Invariants
- Entities of different kinds or containers with the same name are all members: a class and a method both named `parse` match `parse`.

## Main API
- `DCLModuleOnName new name: 'Parsers'; model: aMooseModel; description: '.*Parser'; yourself`

"
Class {
	#name : 'DCLModuleOnName',
	#superclass : 'DCLModuleOnRegexp',
	#category : 'ArchitecturalConstraints-Modules',
	#package : 'ArchitecturalConstraints',
	#tag : 'Modules'
}

{ #category : 'testing' }
DCLModuleOnName >> matchedStringOf: anEntity [

	^ anEntity name
]

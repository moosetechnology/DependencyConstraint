"
I am a module whose member entities are the entities of my model whose mooseName (fully qualified, e.g. `Smalltalk.MyClass.myMethod()`) matches my regular expression.

## Collaborators & Context
- `DCLModuleOnRegexp`: the matching, the exclusion and the constraints I inherit.

## Main API
- `DCLModuleOnMooseName new name: 'UI'; model: aMooseModel; description: '.*MyApp.*UI.*'; yourself`

"
Class {
	#name : 'DCLModuleOnMooseName',
	#superclass : 'DCLModuleOnRegexp',
	#category : 'ArchitecturalConstraints-Modules',
	#package : 'ArchitecturalConstraints',
	#tag : 'Modules'
}

{ #category : 'testing' }
DCLModuleOnMooseName >> matchedStringOf: anEntity [

	^ anEntity mooseName
]

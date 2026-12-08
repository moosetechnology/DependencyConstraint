"
I am the baseline of DCL, the Dependency Constraint Language (package ArchitecturalConstraints).

## Collaborators & Context
- Famix: the Smalltalk metamodel and importer (groups EntitiesSmalltalk, Importers), and the KGB test resources (TestsResources) that the tests import.
- FamixTagging (group TaggingMinimal): the tags that a module can become (`DCLAbstractModule>>#asTag`).
- Nothing from MooseIDE: MooseIDE requires DCL, for its architecture tests and to run DCL constraints in its critic browser.

## Assumptions & Invariants
- I depend on Famix and FamixTagging only, so that BaselineOfMooseIDE can require me without a cycle between the two baselines.

## Main API
- Metacello new baseline: 'ArchitecturalConstraints'; repository: 'github://moosetechnology/DependencyConstraint:master/src'; load
"
Class {
	#name : 'BaselineOfArchitecturalConstraints',
	#superclass : 'BaselineOf',
	#category : 'BaselineOfArchitecturalConstraints',
	#package : 'BaselineOfArchitecturalConstraints'
}

{ #category : 'baselines' }
BaselineOfArchitecturalConstraints >> baseline: spec [

	<baseline>
	spec for: #common do: [
		spec description: 'Dependency Constraint Language'.
		self definePackages: spec.
		"self defineGroups: spec."
	]
]

{ #category : 'baselines' }
BaselineOfArchitecturalConstraints >> definePackages: spec [

	spec package: 'ArchitecturalConstraints'
]

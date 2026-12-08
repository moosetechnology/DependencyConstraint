"
I am the baseline of DCL, the Dependency Constraint Language (package ArchitecturalConstraints).

## Collaborators & Context
- Famix: the Smalltalk metamodel and importer (groups EntitiesSmalltalk, Importers), and the KGB test resources (TestsResources) that the tests import.
- FamixTagging (group TaggingMinimal): the tags that a module can become (`DCLAbstractModule>>#asTag`).
- Nothing from MooseIDE: MooseIDE requires DCL, for its architecture tests and to run DCL constraints in its critic browser.

## Assumptions & Invariants
- The default group loads DCL alone: it expects Famix and FamixTagging to be in the image already, as in a Moose image.
- The WithFamix group also loads Famix and FamixTagging, for a plain Pharo image (the CI).
- I depend on Famix and FamixTagging only, so that BaselineOfMooseIDE can require me without a cycle between the two baselines.

## Main API
- In a Moose image: Metacello new baseline: 'ArchitecturalConstraints'; repository: 'github://moosetechnology/DependencyConstraint:master/src'; load
- In a plain Pharo image: the same, with load: 'WithFamix'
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
			self defineDependencies: spec.
			self definePackages: spec.
			self defineGroups: spec ]
]

{ #category : 'baselines' }
BaselineOfArchitecturalConstraints >> defineDependencies: spec [
	"From Famix: the Smalltalk metamodel and importer, and the KGB packages that the tests import. From FamixTagging: the tags that a module can become (DCLAbstractModule>>#asTag). Loaded only by the WithFamix group: a Moose image already has them. Nothing from MooseIDE: MooseIDE requires DCL (its architecture tests use it, and its critic browser can run DCL constraints)"

	spec
		baseline: 'Famix' with: [
				spec
					loads: #( 'BasicTraits' 'Basic' 'EntitiesSmalltalk' 'Importers' 'TestsResources' );
					repository: 'github://moosetechnology/Famix:development' ];
		baseline: 'FamixTagging' with: [
				spec
					loads: #( 'TaggingMinimal' );
					repository: 'github://moosetechnology/FamixTagging:development/src' ]
]

{ #category : 'baselines' }
BaselineOfArchitecturalConstraints >> defineGroups: spec [
	"default: DCL alone, for a Moose image. WithFamix: DCL with what it needs from Famix and FamixTagging, for a plain Pharo image (the CI)"

	spec group: 'default' with: #( 'ArchitecturalConstraints' ).
	spec group: 'WithFamix' with: #( 'ArchitecturalConstraints' 'Famix' 'FamixTagging' )
]

{ #category : 'baselines' }
BaselineOfArchitecturalConstraints >> definePackages: spec [

	spec package: 'ArchitecturalConstraints'
]

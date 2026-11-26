"
I am the baseline of DCL, the Dependency Constraint Language (package ArchitecturalConstraints).

## Collaborators & Context
- Famix: the Smalltalk metamodel and importer (groups EntitiesSmalltalk, Importers), and the KGB test resources (TestsResources) that the tests import.
- MooseIDE: only MooseIDE-Core (`MiApplication`, where the constraints register as producers of violations) and Famix-CriticBrowser-Entities (`FamixCBCondition`, the superclass of the constraints).

## Assumptions & Invariants
- I depend on MooseIDE: a MooseIDE package that uses DCL cannot be in BaselineOfMooseIDE without a cycle between the two baselines.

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
			self defineDependencies: spec.
			self definePackages: spec ]
]

{ #category : 'baselines' }
BaselineOfArchitecturalConstraints >> defineDependencies: spec [
	"From Famix: the Smalltalk metamodel and importer, and the KGB packages that the tests import.
	 From MooseIDE: the constraints are conditions of the critic browser (FamixCBCondition, in Famix-CriticBrowser-Entities) and register in MiApplication (MooseIDE-Core). Nothing else: loading all of MooseIDE would load both of its front-ends"

	spec
		baseline: 'Famix' with: [
				spec
					loads: #( 'BasicTraits' 'Basic' 'EntitiesSmalltalk' 'Importers' 'TestsResources' );
					repository: 'github://moosetechnology/Famix:development' ];
		baseline: 'MooseIDE' with: [
			spec
				loads: #( 'MooseIDE-Core' 'Famix-CriticBrowser-Entities' );
				repository: 'github://moosetechnology/MooseIDE:development' ]
]

{ #category : 'baselines' }
BaselineOfArchitecturalConstraints >> definePackages: spec [

	spec
		package: 'ArchitecturalConstraints' with: [ spec requires: #('Famix' 'MooseIDE') ]


]

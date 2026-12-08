# DependencyConstraint
DCL is a language to define dependency constraints between software entities.
It is intended to define and check architectural constraints.

It is inspired by: Valente, Terra, "[A dependency constraint language to manage object-oriented software architectures](https://homepages.dcc.ufmg.br/~mtov/pub/2009_spe.pdf)", *Software Practice and Experience,* 39(12), 1073-1094, August 2009

## Using

### Create "Modules"

```Smalltalk
gui := DCLModuleOnName new
  name: 'gui' ;
  description: '.*\.gui'; "match entities with name ending in '.gui'"
  model: <a-moose-model> ;
  yourself.
draw := DCLModuleOnName new
  name: 'draw' ;
  description: '.*\.draw'; "match entities with name ending in '.draw'"
  model: <a-moose-model> ;
  yourself.
```

One can get the members of a module with the getter: `memberEntities`.
This list is cached; to force recomputing it (for example after changing the model), reset the cache with `resetCaches`.

### Define constraints

```Smalltalk
constraint := gui canOnly depend: draw.
```
### Check constraints

```Smalltalk
violations := constraint check.
```
This returns the violations of the constraint (`DCLViolation`), one per dependency that violates it: `violatingEntity` answers that dependency (a Famix association), and `constraint` the constraint it violates.

DCL uses Famix and FamixTagging. The default group of its baseline does not load them: load it in a Moose image, which already has them. In a plain Pharo image, load the `WithFamix` group:

```Smalltalk
Metacello new
  baseline: 'ArchitecturalConstraints';
  repository: 'github://moosetechnology/DependencyConstraint:master/src';
  load: 'WithFamix'.
```

MooseIDE uses it for its architecture tests and to run DCL constraints in its critic browser.

## Dependency Constraint Language

Possible "modules" are:
- `DCLModuleExplicit` -- A module created with an explicit list of member entities (setter: `memberEntities:`)
- `DCLModuleOnName` -- A module where member entities are computed from a regexp on their name (setter: `description:`)
- `DCLModuleOnMooseName` -- A module where member entities are computed from a regexp on their fully qualified name (aka mooseName, setter: `description:`)

The last two are subclasses of `DCLModuleOnRegexp`, which also accepts a second regexp with `exclude:`: the entities it matches are removed from the module.
There is no module on package names: to make one, select the entities of the packages and give them to a `DCLModuleExplicit`.
`DCLModuleExplicit fromBase: aModule minus: aCollectionOfModules` makes a module of the members of `aModule` but those of the other modules, named `'<name of aModule> (altered)'`.

Possible constraints are:
- `moduleA cannot <a-dependence> moduleB` -- moduleA cannot depend on moduleB
- `moduleA must <a-dependence> moduleB` -- moduleA must have dependence(s) on moduleB
- `moduleA canOnly <a-dependence> moduleB` -- moduleA can only depend on moduleB (apart from self dependencies in moduleA)
- `moduleA onlyCan <a-dependence> moduleB` -- moduleA only, can depend on moduleB (apart from self dependencies in moduleB)
- `DCLLayerConstraint layers: { moduleA. moduleB. moduleC }` -- layers, top first: dependencies may only go down the list (a module may depend on the modules after it, never on those before it). Dependencies within a layer, or to entities in no layer, are not constrained. With `strictLayer: true` (false by default), a module may only depend on the module just after it. The dependency is given with `association:` and a Famix trait (`FamixTAssociation` for any dependency, `FamixTReference`, `FamixTInvocation`...):

```Smalltalk
constraint := (DCLLayerConstraint layers: { gui. draw. model })
  association: FamixTAssociation ;
  strictLayer: true ;
  yourself.
```

Possible dependencies are:
- `depend:` -- looks for any dependency (`FamixTAssociation`) from a memberEntity in moduleA to a memberEntity in moduleB
- `access:` -- looks for accesses in moduleA to variables (attributes, parameters,...) of moduleB (`FamixTAccess`)
- `invoke:` -- looks for invocations from moduleA methods to methods in moduleB (`FamixTInvocation`)
- `reference:` -- looks for references in moduleA to class name of moduleB (`FamixTReference`)
- `inherit:` -- looks for sub-classes in moduleA inheriting from super-classes in moduleB (`FamixTInheritance`)

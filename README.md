# Serial 2D shallow-wave model specification

[日本語](README.ja.md) · [English](README.md)

Specification for a single-process, single-thread Fortran model evolving a surface perturbation and horizontal velocities on a flat, doubly periodic domain. The baseline uses the existing shallow-wave model’s centered differences and forward Euler step.

| Reading order | What it defines |
|---|---|
| [pulse](spec/problem/shallow_water/pulse/controlled_spec.md) | Experiment, initial state and NetCDF output |
| [centered2_euler](spec/profile/dynamics/shallow_water/centered2_euler/controlled_spec.md) · [centered2_ssprk2](spec/profile/dynamics/shallow_water/centered2_ssprk2/controlled_spec.md) · [upwind1_euler](spec/profile/dynamics/shallow_water/upwind1_euler/controlled_spec.md) | Numerical method combinations selectable by the experiment |
| [primitive_rhs](spec/component/dynamics/shallow_water/primitive_rhs/controlled_spec.md) · [periodic](spec/component/dynamics/shallow_water/periodic/controlled_spec.md) · [centered2](spec/component/dynamics/shallow_water/centered2/controlled_spec.md) · [upwind1](spec/component/dynamics/shallow_water/upwind1/controlled_spec.md) · [euler](spec/component/dynamics/shallow_water/euler/controlled_spec.md) · [ssprk2](spec/component/dynamics/shallow_water/ssprk2/controlled_spec.md) | Equations, boundary, and input/output contracts for spatial and time operators |
| [acceptance](spec/targets/serial/acceptance.md) | Acceptance tests for a future implementation |

The experiment selects its profile in [deps.yaml](spec/problem/shallow_water/pulse/deps.yaml); each profile pins component IDs and versions in its own deps.yaml. The Japanese and English documents describe the same requirements and share IDs, equations and configuration files.

To extend the model, add a component satisfying the shared interface and register a profile that uses it. The experiment changes only its profile ID. Version any change to a component formula. [Spec catalog](spec/registry/spec_catalog.yaml)

Structure inspired by [spec2science](https://github.com/seiya/spec2science/tree/main/sample/spec/profile/dynamics/shallow_water). The YAML manifests use a project-specific lightweight format.

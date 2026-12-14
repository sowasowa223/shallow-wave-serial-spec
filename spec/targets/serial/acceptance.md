# Serial acceptance criteria

`spec_version=0.1.0`

The baseline implementation must support centered2_euler. The other two profiles specify extensions; the following tests apply whenever support is claimed.

1. Rest state. Uniform h and zero velocity stay unchanged after one step for every profile, with s=0.
2. Boundary. On a rectangular grid use different x and y patterns and compare differences on all four edges against direct modulo indexing.
3. Time operator. For test RHS R(Q)=λQ and z=λΔt=−0.2, one-step amplification equals 1+z for Euler and 1+z+z²/2 for SSPRK2.
4. Spatial operator. Reverse velocity over a nonlinear grid pattern and verify that upwinding switches neighbors while centered advection uses both neighbors.
5. Integration. Run 12 steps on a 24×22 grid with other pulse defaults. Compare all records of h,u,v,s to an independent full-grid reference. For every element require finite values and |error|≤2×10⁻¹⁸+2×10⁻¹²|reference| in the field’s SI units. Check dimensions, coordinates, time and selection IDs. For the baseline run verify shape, timestamps and finiteness across all 600 records.
6. Selection. Changing only the profile selects the corresponding operators. Unknown IDs or incompatible versions fail before time stepping. The serial executable runs without an MPI launcher or MPI library.

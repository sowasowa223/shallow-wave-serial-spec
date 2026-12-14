# periodic

`spec_kind=component` · `spec_version=0.1.0`

Interior indices are i=0…Nx−1 and j=0…Ny−1. Obtain neighbors q(i,j) from q(modulo(i,Nx),modulo(j,Ny)). If storing explicit halos, fill one layer from the current state before each stage RHS and before post-step vorticity diagnosis.

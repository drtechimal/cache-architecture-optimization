# cache-architecture-optimization
overall this project is to test whether or not alternating the way the cache accesses the speed of cache access.
installation steps.
step 1)download all of the vhd files
step 2) keep them all together in one place for ease of use.

how to run code:
step 1) create a questa project folder.
step 2) place all vhd files in the project.
step 3) set the testbench as the top level file.
step 4) compile in order:
  cache_pkg.vhs
  alternating_cache.vhd
  traditional_cache.vhd
  cache_tb.vhd
step 5) run the simulation, using the testbench
step 6) add wave plot to the simulation
  sub step 1) set run time to 100ns
  sub step 2) runs all
  sub step 3) show all using zoom fit
step 7) change radix of the variables on the wave plot to hexidecimal.

items:
  cache_pkg.vhs - general cache file of the 8x8 matrix cache
  alternating_cache.vhd - the alternating cache accessing file
  traditional_cache.vhd - the standard cache file used in most cache systems
  cache_tb.vhd - the test bed to simulate everything all together.

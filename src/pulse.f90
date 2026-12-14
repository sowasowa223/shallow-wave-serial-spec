!> Main program of problem pulse 0.2.1: `pulse [config_path]`.
program pulse
  use pulse_mod, only: pulse_main
  implicit none
  call pulse_main()
end program pulse

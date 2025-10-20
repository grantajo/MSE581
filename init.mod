# NOTE: This script can be modified for different atomic structures, 
# units, etc. See in.elastic for more info.
#

# Define the finite deformation size. Try several values of this
# variable to verify that results do not depend on it.
variable up equal 5e-7
 
# metal units, elastic constants in GPa
units		metal
variable cfac equal 1.0e-4
variable cunits string GPa

# Define MD parameters
variable nevery equal 50                  # sampling interval
variable nrepeat equal 50                 # number of samples
variable nfreq equal ${nevery}*${nrepeat} # length of one average
variable nthermo equal ${nfreq}           # interval for thermo output
variable nequil equal 10*${nthermo}       # length of equilibration run
variable nrun equal 3*${nthermo}          # length of equilibrated run
variable temp equal 500.0                 # temperature of initial sample
variable timestep equal 0.001             # timestep
variable massv equal 50.9415              # mass of vanadium
variable massw equal 183.84		  # mass of tungsten
variable adiabatic equal 2                # adiabatic (1) or isothermal (2)
variable tdamp equal 0.01                 # time constant for thermostat
variable seed equal 123457                # seed for thermostat

# generate the box and atom positions
variable a equal 3.172
boundary	p p p

lattice         bcc $a
region		box prism 0 10.0 0 10.0 0 10.0 0.0 0.0 0.0
atom_style	atomic
create_box	1 box 				# 1 for single component, 2 for multicomponent
create_atoms	1 box				# create the atoms
# labelmap	atom 1 V			# create labels for different atom types
# labelmap	atom 2 W		
# set		atom * type/ratio 2 0.5 436721	# set half of the atoms to the second atom type
mass 1 ${massw}					# set the mass for the atoms
# mass 2 ${massw}
velocity	all create ${temp} 87287	# start the velocities of the atoms





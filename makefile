# ......................................................................
# 2d scalar advection equation using the muscl scheme
# ......................................................................

FC = gfortran -ffree-line-length-none

# ......................................................................

PROGRAM = advection

SOURCES = muscl_vars.f tass_vars.f \
	  main_driver.f \
	  allocate_memory.f \
	  initialize_flow.f \
	  boundary_conditions.f \
	  runge_kutta.f \
	  godunov_flux.f \
	  limiter_function.f \
          utilities.f io.f

OBJECTS = muscl_vars.o tass_vars.o \
	  main_driver.o \
	  allocate_memory.o \
	  initialize_flow.o \
	  boundary_conditions.o \
	  runge_kutta.o \
	  godunov_flux.o \
	  limiter_function.o \
          utilities.o io.o

LIBS = -lm

INCLUDES =

# ......................................................................

all: ${PROGRAM}

${PROGRAM}: ${OBJECTS}
	${FC} -o ${PROGRAM} ${OBJECTS} ${LIBS}

clean:
	rm -f ${OBJECTS} advec*.exe advection *.mod core

cdata:
	rm -f *.gmv *.dat

# ......................................................................

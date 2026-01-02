# Description

This will "sleep" a program for a specified number of secs.  It is not interrupt driven but polling driving.

# Objects Created

Objects created:
- Sleep_Data

Public Functions:
-none

Public subroutines:
- sleep ( secs )
   * sec - rkind: the number of seconds to sleep

Public data:
- none

# Use

```fortran
Use kind_parametgers_mod
Use sleep_data_mod
!
Real(KIND=rkind)    :: secs
Type ( Sleep_Data ) :: SD
!
secs = 3.2
Call SD%Sleep ( secs )
```

# Called Objects

- kind_parameters_mod

# Testing

No extra testing needed.  Need to test across midnight.

# Left to do

1. verify that it works across midnight

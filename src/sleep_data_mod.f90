Module sleep_data_mod
!
  Use kind_parameters_mod
!
  Implicit None
!
  Private
  Public :: Sleep_Data
!
  Type Sleep_Data
  Contains
    Procedure :: sleep
  End Type Sleep_Data
!
  Interface
     Module Subroutine sleep ( SD, secs )
       Implicit None
       Class ( Sleep_Data ), Intent(inout) :: SD
       Real(KIND=rkind),     Intent(in)    :: secs
     End Subroutine sleep
  End Interface
!
End Module sleep_data_mod

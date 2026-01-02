Submodule ( sleep_data_mod ) sleep_data_smod
!
  Implicit None
!
Contains
!
  Module Procedure sleep
!
    Real(KIND=rkind)     :: sec
    Integer(KIND=ikind)  :: init_count, count_rate, count_max, count, to=0
    Integer(KIND=sikind) :: dpcount, dpinit_count
!
    Call system_clock ( init_count, count_rate, count_max )
!
    dpinit_count = init_count
!
    Do
       Call system_clock ( count )
       If ( count .lt. init_count ) Then
          to = to + 1
          dpcount = to*count_max + count
       Else
          dpcount = count
       End If
       sec = dble ( dpcount - dpinit_count ) / dble(count_rate)
       If ( sec .ge. secs ) Then
          exit
       End If
!
    End Do
!
  End Procedure sleep
!
End Submodule sleep_data_smod

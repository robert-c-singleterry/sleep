Program test
!
  Use kind_parameters_mod
  Use command_line_argument_data_mod
  Use sleep_data_mod
!
  Implicit None
!
  Integer(KIND=ikind)                 :: i, num, LU, t0, t1, cr
  Real(KIND=rkind)                    :: tol, secs, tsecs
  Character(LEN=1024)                 :: FILE, csecs, ctol
  Logical                             :: Error
  Type ( Command_Line_Argument_Data ) :: CLAD
  Type ( Sleep_Data )                 :: SD
!
! Get the input data file name
!
  Error = CLAD%Command_Line_Argument ( 1, FILE )
!
! Open and read the number of tests to be performed and the tolerance
  !
  Open ( newunit=LU, file=FILE, status='old' )
  Read ( unit=LU, fmt=* ) num
  Read ( unit=LU, fmt=* ) tol
!
! Loop over the number of tests
!
  Do i = 1, num
!
! Read the number of seconds to sleep
!
     Read ( unit=LU, fmt=* ) secs
!
! Actually sleep and measure the time before and after
!
     Write (*,'(a,f5.2,a)') 'About to sleep for ', secs, ' seconds'
!
     Call system_clock(t0,cr)
     Call SD%sleep ( secs )
     Call system_clock(t1)
!
! Check the times
!
     tsecs = dble(t1-t0) / dble(cr)
     If ( absolute(tsecs,secs) .gt. tol ) Then
        Write ( ctol, '(1pe14.7)' ) tol
        Write ( csecs, '(f5.2)'   ) secs
        Error Stop "Failed timing for " // trim(csecs) // " seconds to a tolerance of " // trim(ctol)
     End If
!
     Write (*,'(a)') 'Done'
!
! End of loop over the n umber of tests
!
  End Do
!
! Test Passed
!
  Print *, 'Test passed.'
!
Contains
!
  elemental function absolute ( val, expect ) result ( re )
    implicit none
    real(KIND=rkind), Intent(in) :: val, expect
    real(KIND=rkind)             :: re
    if ( expect .ne. 0.0_rkind ) then
       re = abs(val-expect)/expect
    else
       re = abs(val-expect)
    end if
 end function absolute
!
End Program test

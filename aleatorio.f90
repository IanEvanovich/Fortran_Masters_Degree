PROGRAM aleatorio

    IMPLICIT NONE

    REAL :: x
    INTEGER :: i

    DO i = 1, 10
        CALL random_number(x)
        x = 2*(x-0.5)
        WRITE(*,*) i, x
    END DO

END PROGRAM aleatorio


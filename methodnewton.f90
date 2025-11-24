PROGRAM methodnewton

IMPLICIT NONE

INTEGER :: n
REAL :: x
REAL, PARAMETER :: eps = 1.e-5

WRITE(*,*) ' x_0: '
READ(*,*) x
n = 0

DO 
    n = n+1
    x = x - (fun(x) / deriv(x))
    IF (ABS(fun(x)) < eps) EXIT
    WRITE(*,*) n, x
END DO

WRITE(*,*) 'Raiz: ', x 

    CONTAINS

        REAL FUNCTION deriv(x)
            
            IMPLICIT NONE

            REAL, INTENT(IN) :: x

            deriv = 2*x

        END FUNCTION deriv

        !!!!!!!!!!!!!!!!!!!!!!!!!!

        REAL FUNCTION fun(x)
            
            IMPLICIT NONE

            REAL, INTENT(IN) :: x

            fun = x**2 - 4.

        END FUNCTION fun

END PROGRAM methodnewton
PROGRAM taylor
IMPLICIT NONE

! Programa que calcula uma série de Taylor de uma função f(x) = exp(x).
! Declaração de variáveis.
REAL :: x, e

! Valores de entrada.
WRITE(*,*) 'Insira o valor X de entrada'
READ(*,*) x

! Função exponencial obtida pela FUNCTION.
e = exponencial(x)

! Dados de saída.
WRITE(*,*) 'Exp(x): ', e
WRITE(*,*) '        ', exp(x)

CONTAINS ! FUNCTION interna.
    REAL FUNCTION exponencial(x)
        IMPLICIT NONE
        
        REAL, intent(in) :: x
        INTEGER :: n
        REAL :: t!, eps 

        !eps = 1.e-6
        exponencial = 1.
        t = 1.
        n = 0

        DO 
            n = n + 1
            t = t * x / n
            IF (exponencial + t == exponencial) exit
            exponencial = exponencial + t
                !IF (abs(t) < eps) exit
        END DO
        WRITE(*,*) 'N: ', n

    END FUNCTION exponencial

END PROGRAM taylor
SUBROUTINE radg(radianos, graus, minutos, segundos)

IMPLICIT NONE

REAL, INTENT(IN) :: radianos
INTEGER, INTENT(OUT) :: graus, minutos
REAL, INTENT(OUT) :: segundos
REAL :: aux1, aux2
REAL, PARAMETER :: pi = 3.14159265359

aux1 = radianos*180/pi
graus = INT(aux1)

aux2 = (aux1 - graus)*60
minutos = INT(aux2)
segundos = (aux2-minutos)*60

END SUBROUTINE 

PROGRAM angulos

IMPLICIT NONE

REAL :: radianos, segundos
INTEGER :: graus, minutos

WRITE(*,*) 'INFORME O VALOR EM RADIANOS'
READ(*,*) radianos

CALL radg(radianos, graus, minutos, segundos)

WRITE(*,*) radianos, 'rad = ', graus, 'graus', minutos, 'minutos', segundos, 'segundos'

END PROGRAM angulos
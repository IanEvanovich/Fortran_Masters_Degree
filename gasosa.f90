PROGRAM gasosa

IMPLICIT NONE

INTEGER :: i
REAL :: km, l, c, soma, soma_l, soma_km

soma = 0.
soma_l = 0.
soma_km = 0.

DO i = 1, 3
    WRITE(*,*) 'quantos litros? (-1 para terminar)'
    READ(*,*) l
    WRITE(*,*) 'quantos quilômetros? '
    READ(*,*) km
    IF (l == -1) EXIT
        c = km / l
        WRITE (*,*) 'no trecho', i, ':', c, 'km/l'
    soma_l = soma_l + l
    soma_km = soma_km + km
    soma = soma_km / soma_l

END DO

WRITE(*,*) 'Em todo o percurso', i, ': ', soma

END PROGRAM gasosa

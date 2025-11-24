PROGRAM gasosa2

IMPLICIT NONE

REAL :: km, l, soma_km, soma_l
INTEGER :: n

n = 1
soma_km = 0
soma_l = 0

    DO 
        WRITE(*,*) 'QUANTOS LITROS? (DIGITE -1 PARA SAIR)'
        READ(*,*) L
        IF (l == -1) THEN
            IF (soma_l == 0) THEN
                WRITE(*,*) ' SEM INFORMAÇÕES PARA O CONSUMO'
                STOP
            ELSE 
                WRITE(*,*) 'PARA TODO O PERCURSO: ', soma_km, soma_l, 'KM/L'
                STOP
                END IF
        ELSE
            WRITE(*,*) 'QUANTOS QUILOMETROS?'
            READ(*,*) km 
        END IF
        WRITE(*,*) 'NO TRECHO', n, ':', km/l,'KM/L'
        soma_km = soma_km + km 
        soma_l = soma_l + l 
        n = n + 1
    END DO
END PROGRAM
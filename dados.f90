INTEGER FUNCTION lanca_dado()

    IMPLICIT NONE

    REAL :: x

    CALL random_number(x)
        lanca_dado = INT (6 * x + 1.)

END FUNCTION lanca_dado

PROGRAM dados

    IMPLICIT NONE

    INTEGER :: I, F, N
    INTEGER :: lanca_dado
    INTEGER :: F1, F2, F3, F4, F5, F6
    
    F1 = 0
    F2 = 0
    F3 = 0
    F4 = 0
    F5 = 0
    F6 = 0

    WRITE(*,*) 'quantos dados serão jogados para o teste?'
    READ (*,*) N

    DO I = 1, N
        F = lanca_dado()
        IF (F == 1) THEN
            F1 = F1 + 1
        ELSE IF (F == 2) THEN
            F2 = F2 + 1
        ELSE IF (F == 3) THEN
            F3 = F3 + 1
        ELSE IF (F == 4) THEN
            F4 = F4 + 1
        ELSE IF (F == 5) THEN
            F5 = F5 + 1
        ELSE 
            F6 = F6 + 1
        END IF
    END DO

    WRITE(*,*) 'Probabilidade da face do dado dar 1: ', 100 * (F1 / real(N))
    WRITE(*,*) 'Probabilidade da face do dado dar 2: ', 100 * (F2 / real(N))
    WRITE(*,*) 'Probabilidade da face do dado dar 3: ', 100 * (F3 / real(N))
    WRITE(*,*) 'Probabilidade da face do dado dar 4: ', 100 * (F4 / real(N))
    WRITE(*,*) 'Probabilidade da face do dado dar 5: ', 100 * (F5 / real(N))
    WRITE(*,*) 'Probabilidade da face do dado dar 6: ', 100 * (F6 / real(N))

END PROGRAM dados
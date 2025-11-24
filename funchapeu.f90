PROGRAM funchapeu
IMPLICIT NONE

! Declaração de variáveis a e x no programa principal.
REAL :: a, x, erro
REAL :: funcao_chapeu

! Valores de entrada solicitado pelo usuário.
WRITE (*,*) "Dê um valor para o a e x da função: "
READ (*,*) a, x

    IF (a /= 0.) THEN
        funcao_chapeu = chapeu (a, x)
    ELSE 
        erro = 1    
    END IF

! Visualiza a função no terminal com os valores da funcao_chapeu.
WRITE (*,*) "Esse é o valor da função: ", funcao_chapeu 

    ! Comando CONTAINS para a existência de uma FUNCTION.
    CONTAINS
        REAL FUNCTION chapeu (a, x)
        IMPLICIT NONE
        REAL, intent (in):: a, x 

        ! Estrutura de condições para definir os intervalos da função "chapeu".
        IF (x<-a) THEN
            chapeu = 0.
        ELSE IF (x < 0.) THEN 
            chapeu = (a + x) / a
        ELSE IF (x < a) THEN
            chapeu = (a - x) / a
        ELSE   
            CHAPEU = 0.          
        END IF
    END FUNCTION chapeu

END PROGRAM funchapeu
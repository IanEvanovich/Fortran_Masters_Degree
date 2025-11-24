PROGRAM media
IMPLICIT NONE
    
    ! Declaração de variáveis no programa principal.
    REAL :: x, soma, m
    INTEGER :: i, n

    ! Deixando o loop começar em zero.
    soma = 0.

    ! Valores de entrada solicitado pelo usuário.
    WRITE (*,*) "Qual o número de medidas que você irá fazer?"
    READ (*,*) n

    ! Loop do programa pedindo os valores e somando.
    DO i = 1, n
        WRITE (*,*) "Insira um valor para a medida ", i, " :"
        READ (*,*) x   
            soma = soma + x
    END DO

    ! Formula para calcular a média araitmética.
    m = soma / n

    ! Mostrando o dado de saída.
    WRITE (*,*) 'O valor da média é: ', m

END PROGRAM media
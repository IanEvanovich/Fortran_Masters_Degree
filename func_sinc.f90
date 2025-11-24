! Definição da função Sinc
REAL FUNCTION Sinc(x)
    IMPLICIT NONE
    REAL, intent(in) :: x
    
    ! Verifica se x é igual a zero e, se for, retorna 1.0
    IF (x == 0.0) THEN
        Sinc = 1.0
    ELSE
        ! Calcula o valor de Sinc usando a função SIN do Fortran
        Sinc = SIN(x) / x
    END IF
    
END FUNCTION Sinc

! Programa principal
PROGRAM calcular_sinc
    IMPLICIT NONE
    ! Declaração das variáveis
    REAL :: x, resultado, sinc
    
    ! Solicitação do valor de x ao usuário
    WRITE(*,*) 'Digite o valor de x:'
    READ(*,*) x
    
    ! Cálculo do valor de Sinc para o valor de x informado pelo usuário
    resultado = Sinc(x)
    
    ! Exibição do resultado na tela
    WRITE(*,*) 'Sinc(', x, ') = ', resultado
    
END PROGRAM calcular_sinc

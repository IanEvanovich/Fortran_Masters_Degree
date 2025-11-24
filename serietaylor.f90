program main
    implicit none

    ! Declaração das variáveis
    real*8 :: x, s, c
    integer :: i

    ! Definição do valor de pi
    real*8, parameter :: pi = 3.14159265359

    ! Teste da função taylor_sin_cos para diferentes valores de x
    do i = 1, 10

        ! Cálculo de x para o valor atual de i
        x = i * pi / 4.0d0

        ! Cálculo do valor de seno e cosseno usando a função taylor_sin_cos
        s = taylor_sin_cos(x)
        c = taylor_sin_cos(x, 1)

        ! Exibição dos resultados
        write(*,*) "x = ", x, ", sin(x) = ", sin(x), ", taylor_sin(x) = ", s
        write(*,*) "x = ", x, ", cos(x) = ", cos(x), ", taylor_cos(x) = ", c
    end do

    ! Teste da função taylor_sin_cos para valores grandes de x
    x = 100.0d0
    s = taylor_sin_cos(x)
    c = taylor_sin_cos(x, 1)

    ! Exibição dos resultados
    write(*,*) "x = ", x, ", sin(x) = ", sin(x), ", taylor_sin(x) = ", s
    write(*,*) "x = ", x, ", cos(x) = ", cos(x), ", taylor_cos(x) = ", c

contains

    ! Função para calcular a série de Taylor das funções seno e cosseno
    real*8 function taylor_sin_cos(x, flag)
        implicit none

        ! Declaração das variáveis
        real*8 :: x
        integer, optional :: flag
        real*8 :: term, result
        integer :: i, j, sign

        ! Verifica se o valor de x está fora do intervalo [-π, π]
        if (present(flag)) then
            if (flag == 1) then

                ! Calcula o número entre -π e π que tem o mesmo valor de seno e cosseno que x
                j = nint(x / pi)
                x = x - j * pi
            end if
        end if

        ! Calcula a série de Taylor para seno
        term = x
        result = x
        sign = 1
        do i = 1, 20

            ! Calcula cada termo da série de Taylor
            term = -term * x * x / ((2.0d0*i) * (2.0d0*i+1.0d0))
            result = result + sign * term
            sign = -sign
        end do

        ! Retorna o valor de seno, a menos que o parâmetro flag seja igual a 1,
        ! neste caso retorna o valor de cosseno
        if (present(flag)) then
            taylor_sin_cos = result
        else
            taylor_sin_cos = result
        end if

    end function taylor_sin_cos

end program main

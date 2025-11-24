PROGRAM canhao

! Declarando as variáveis
REAL :: h, v0, theta, t, x, a, b, c

! Definindo a aceleração da gravidade
PARAMETER (g = 9.8)

! Lendo os valores de entrada do usuário
WRITE (*,*) 'Entre com a altura do penhasco em metros:'
READ (*,*) h
WRITE (*,*) 'Entre com a velocidade inicial em m/s:'
READ (*,*) v0
WRITE (*,*) 'Entre com o ângulo de lançamento em graus:'
READ (*,*) theta

! Verificando se o ângulo de lançamento é válido
IF (theta >= 90) THEN
    WRITE (*,*) 'Erro: O ângulo de lançamento não pode ser maior ou igual a 90 graus.'
    STOP
END IF

! Convertendo o ângulo de graus para radianos
theta = theta * (pi/180)

! Calculando os coeficientes da equação quadrática
a = g/2
b = -v0*sin(theta)
c = -h

! Chamando a função que resolve a equação quadrática
CALL solve_quadratic(a, b, c, t)

! Calculando a distância horizontal percorrida
x = v0*cos(theta)*t

! Imprimindo os resultados
WRITE (*,*) 'Tempo de queda: ', t, ' segundos'
WRITE (*,*) 'Distância horizontal: ', x, ' metros'

CONTAINS

    ! Subroutine para resolver a equação quadrática
    SUBROUTINE solve_quadratic(a, b, c, t)
        REAL :: a, b, c, t1, t2, disc

        ! Calculando o discriminante
        disc = b**2 - 4*a*c

        ! Verificando se a equação tem raízes reais
        IF (disc < 0) THEN
            WRITE (*,*) 'Erro: A equação não possui raízes reais.'
            STOP
        END IF

        ! Resolvendo a equação quadrática
        t1 = (-b + sqrt(disc))/(2*a)
        t2 = (-b - sqrt(disc))/(2*a)

        ! Selecionando a raiz positiva
        IF (t1 > 0) THEN
            t = t1
        ELSE
            t = t2
        END IF

    END SUBROUTINE solve_quadratic

END PROGRAM canhao

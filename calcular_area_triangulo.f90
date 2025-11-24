PROGRAM calcular_area_triangulo_principal

    ! Declaração das variáveis a serem lidas do usuário
    REAL :: a, b, c, area
    
    ! Solicitação dos valores dos lados do triângulo ao usuário
    WRITE(*,*) 'Digite o valor do lado a do triângulo:'
    READ(*,*) a
    
    WRITE(*,*) 'Digite o valor do lado b do triângulo:'
    READ(*,*) b
    
    WRITE(*,*) 'Digite o valor do lado c do triângulo:'
    READ(*,*) c
    
    ! Cálculo da área do triângulo utilizando a função "calcular_area_triangulo"
    area = calcular_area_triangulo(a, b, c)
    
    ! Exibição do resultado para o usuário
    WRITE(*,*) 'A área do triângulo é:', area
    
CONTAINS

    ! Definição da função "calcular_area_triangulo" para calcular a área do triângulo
    FUNCTION calcular_area_triangulo(a, b, c)
        REAL :: a, b, c, p, area
        
        ! Cálculo do semi-perímetro do triângulo
        p = (a + b + c) / 2.0
        
        ! Cálculo da área do triângulo utilizando a fórmula de Heron
        area = SQRT(p * (p - a) * (p - b) * (p - c))
        
        ! Retorno da área calculada
        calcular_area_triangulo = area
    END FUNCTION

END PROGRAM calcular_area_triangulo_principal

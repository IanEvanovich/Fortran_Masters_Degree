PROGRAM distancia_entre_pontos
  
  ! Declaração das variáveis a serem lidas do usuário
  REAL :: x1, y1, x2, y2, distancia
  
  ! Solicitação das coordenadas dos pontos ao usuário
  WRITE (*,*) "Digite as coordenadas do primeiro ponto (x1, y1):"
  READ (*,*) x1, y1
  
  WRITE (*,*) "Digite as coordenadas do segundo ponto (x2, y2):"
  READ (*,*) x2, y2
  
  ! Cálculo da distância entre os pontos utilizando a função "calcular_distancia"
  distancia = calcular_distancia(x1, y1, x2, y2)
  
  ! Exibição do resultado para o usuário
  WRITE (*,*) "A distância entre os pontos é:", distancia
  
CONTAINS
  
  ! Definição da função "calcular_distancia" para calcular a distância entre dois pontos
  FUNCTION calcular_distancia(x1, y1, x2, y2)
    REAL :: x1, y1, x2, y2, distancia
    
    ! Cálculo da distância utilizando o teorema de Pitágoras
    distancia = SQRT((x2 - x1)**2 + (y2 - y1)**2)
    
    ! Retorno da distância calculada
    calcular_distancia = distancia
    
  END FUNCTION calcular_distancia

END PROGRAM distancia_entre_pontos

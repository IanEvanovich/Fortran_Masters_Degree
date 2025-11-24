! Função para determinar se três valores reais podem representar os lados de um triângulo
function forma_triangulo(a, b, c) result(resp)
  real, intent(in) :: a, b, c ! Declaração das variáveis de entrada a, b e c como reais
  logical :: resp ! Declaração da variável de saída resp como lógica
  
  if (a < b + c .and. b < a + c .and. c < a + b) then ! Verifica se a soma de quaisquer dois lados é maior que o terceiro
    resp = .true. ! Se a condição for verdadeira, retorna verdadeiro
  else
    resp = .false. ! Se a condição for falsa, retorna falso
  endif
end function forma_triangulo

! Função para determinar se três valores inteiros podem representar os lados de um triângulo retângulo
function forma_triangulo_retangulo(a, b, c) result(resp)
  integer, intent(in) :: a, b, c ! Declaração das variáveis de entrada a, b e c como inteiros
  logical :: resp ! Declaração da variável de saída resp como lógica
  
  if (a*a == b*b + c*c .or. b*b == a*a + c*c .or. c*c == a*a + b*b) then ! Verifica se os valores formam um triângulo retângulo usando o teorema de Pitágoras
    resp = .true. ! Se a condição for verdadeira, retorna verdadeiro
  else
    resp = .false. ! Se a condição for falsa, retorna falso
  endif
end function forma_triangulo_retangulo

program trios_pitagoricos
  implicit none
  
  integer :: a, b, c
  
  do a = 1, 500
    do b = a, 500 ! Limita o valor de b para evitar triângulos repetidos
      do c = b, 500 ! Limita o valor de c para evitar triângulos repetidos
        if (a*a + b*b == c*c) then ! Verifica se o trio de valores forma um triângulo retângulo usando o teorema de Pitágoras
          write(*,*) a, b, c ! Imprime o trio de valores se for um triângulo retângulo
        endif
      enddo
    enddo
  enddo
  
end program trios_pitagoricos

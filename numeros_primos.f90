PROGRAM chamando_primo ! Define um programa chamado chamando_primo.

  IMPLICIT NONE ! Define que todas as variáveis ​​devem ser explicitamente declaradas.
  
  ! PROGRAMA (A), comentar ou descomentar para funcionar.
  INTEGER :: x ! Define a variável x como um número inteiro.
  CHARACTER (15) :: final ! Define a variável eprimo como um caractere de comprimento 15 e final como um caractere.

  WRITE (*,*) 'Qual o valor que você quer saber se é número primo?' ! Exibe uma mensagem pedindo ao usuário um valor para verificar se é primo.
  READ (*,*) x ! Lê o valor fornecido pelo usuário e armazena na variável x.

  final = eprimo(x) ! Chama a função eprimo com o valor de x e atribui o resultado à variável final.

  WRITE(*,*) 'O Número', x, final ! Exibe uma mensagem com o valor de x e se é primo ou não.

  ! PROGRAMA (B)
  !INTEGER :: i ! Define a variável i como um número inteiro.
  
  !DO i = 1, 10000                         ! Loop que vai de 1 a 10000.
  !DO i = 10000, 1, -1                     ! Loop que vai de 10000 a 1.
    !IF (eprimo(i) == 'É primo') THEN      ! Verifica se a função eprimo retorna 'É primo'.
      !WRITE(*,*) i                        ! Se a função eprimo retornar 'É primo', exibe o número.
    !END IF                                ! Fim do bloco de verificação.
  !END DO                                  ! Fim do loop.

  CONTAINS 

    CHARACTER (15) FUNCTION eprimo(x)
      
      IMPLICIT NONE ! Define que todas as variáveis ​​devem ser explicitamente declaradas.
      
      REAL :: tes ! Define a variável tes como um número real.
      INTEGER :: cont, div, x, j ! Define as variáveis ​​cont, div e x como números inteiros.

      cont = 0. ! Define o valor inicial da variável cont como 0.
      j = 3

      IF (x == 1) THEN                        ! Verifica se x é igual a 1.
        cont = 1.                             ! Se x for igual a 1, define o valor de cont como 1.
      ELSE IF (x == 2) THEN                   ! Verifica se x é igual a 2.
        cont = 0.                             ! Se x for igual a 2, define o valor de cont como 0.
      ELSE                                    ! Se x não for igual a 1 ou 2, execute o loop abaixo.
        DO 
          IF (j**2 > x) THEN
            eprimo ='é primo'
          ELSE IF ((MOD(x, div)) /= 0) THEN
            j = j + 2
          ELSE
            eprimo = 'Não é primo'
          END IF
        END DO
      END IF                                  ! Fim do bloco de verificação.
   
    END FUNCTION 

END PROGRAM chamando_primo ! Fim do programa.

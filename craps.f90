program craps
    implicit none

    integer :: saldo = 1000, aposta, soma_dados, ponto, i
    logical :: jogando = .true.
    character(len=3) :: resposta

    do while (saldo > 0 .and. jogando)
        write(*,*) 'Saldo atual: R$', saldo
        write(*,*) 'Qual o valor da sua aposta?'
        read(*,*) aposta
        do while (aposta > saldo)
            write(*,*) 'Aposta maior que o saldo atual. Digite um valor válido.'
            read(*,*) aposta
        end do
        
        soma_dados = 0
        do i=1,2
            soma_dados = soma_dados + lancamento_dado() !Soma os valores dos dois dados
        end do
        
        write(*,*) 'Você jogou', soma_dados
        if (soma_dados == 7 .or. soma_dados == 11) then !Verifica se o jogador ganhou na primeira jogada
            write(*,*) 'O jogador ganhou!'
            saldo = saldo + aposta !Adiciona a aposta ao saldo
        else if (soma_dados == 2 .or. soma_dados == 3 .or. soma_dados == 12) then !Verifica se o jogador perdeu na primeira jogada
            write(*,*) 'O jogador perde.'
            saldo = saldo - aposta !Subtrai a aposta do saldo
        else !Se a soma dos dados for diferente de 7, 11, 2, 3 ou 12, o jogo continua
            ponto = soma_dados !Define o ponto como a soma dos dados na primeira jogada que não é 7, 11, 2, 3 ou 12
            write(*,*) 'Seu ponto é', ponto
            do while (.true.) !Loop que continua até que o jogador ganhe ou perca
                soma_dados = 0
                do i=1,2
                    soma_dados = soma_dados + lancamento_dado() !Soma os valores dos dois dados
                end do
                
                write(*,*) 'Você jogou', soma_dados
                if (soma_dados == ponto) then !Verifica se o jogador ganhou
                    write(*,*) 'O jogador ganhou!'
                    saldo = saldo + aposta !Adiciona a aposta ao saldo
                    exit !Sai do loop
                else if (soma_dados == 7) then !Verifica se o jogador perdeu
                    write(*,*) 'O jogador perde.'
                    saldo = saldo - aposta !Subtrai a aposta do saldo
                    exit !Sai do loop
                end if
            end do
        end if
        
        write(*,*) 'Deseja jogar novamente? (s/n)'
        read(*,*) resposta
        jogando = resposta == 's' .or. resposta == 'S' !Se a resposta for s ou S, o jogo continua
    end do

    if (saldo == 0) write(*,*) 'Lamento, você faliu.' !Mensagem exibida quando o saldo do jogador chega a zero

contains
    function lancamento_dado() result(dado) !Função que retorna um número aleatório de 1 a 6
        implicit none
        integer :: dado

        dado = int(6*rand()) + 1
    end function lancamento_dado
end program craps

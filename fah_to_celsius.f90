program conversao_temperature
    ! Converse temperature from Fahrenheit to Celsius
    
    implicit none
    
    Real :: F ! Temperature in Fahrenheit
    Real :: C ! Temperature in Celsius

    ! Leitura do programa     
    write(*,*) 'Qual teperatura em F?'
    read(*,*) F 

    C = 5.*(F-32.)/9.

    ! Saída do resultado
    write(*,*) 'Temperatura em Celsius:', C 


end program 

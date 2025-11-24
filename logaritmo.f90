FUNCTION loga(x, a)
    REAL :: x, a
    REAL :: logx_b, loga_b

    logx_b = LOG10(x) / LOG10(a)   ! calcula log(x) na base b
    loga_b = LOG10(a) / LOG10(a)   ! calcula log(a) na base b
 loga = logx_b / loga_b         ! calcula log(x) na base a usando a fórmula
END FUNCTION loga

PROGRAM logaritmo
    REAL :: x, a, result

    x = 100.0
    a = 10.0

    result = loga(x, a)

    WRITE(*,*) "O logaritmo de", x, "na base", a, "é", result
END PROGRAM logaritmo

using Plots 

# Parámetros físicos y condiciones iniciales
g = 9.81
l = 1.0
θ0 = π/3
ω0 = 0.0
t0 = 0.0
tf = 5.0
h = 0.001

#CÓDIGO JUAN BUENO
F(t, u) = [u[2], -(g/l)*sin(u[1])]

function euler(f, u0, t0, tf, h) #u0 es un vector con el número de condiciones inciales y sus valores predefinidos
    t = t0:h:tf
    U = zeros(length(u0), length(t)) #El tamaño de u0 definirá el número de las filas de la matriz de soluciones 
    U[:, 1] = u0
    for n in 1:length(t)-1
        U[:, n+1] = U[:, n] + h*f(t[n], U[:, n])
    end
    return t, U #Devuelve t y una matriz de soluciones, las primera fila  son los theta y la segunda los omega 
end


#Comprobación visual para θ
plot(t1, U[1, :], label="U[1, :] (θ)", lw=3)

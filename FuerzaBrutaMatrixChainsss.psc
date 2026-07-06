SubProceso costo <- MatrixChainFB(dimensiones, i, j)
	Definir costo, costoMin, izquierda, derecha, actual, k Como Entero
	Si i = j Entonces
		costo <- 0
	SiNo
		costoMin <- 999999999
		Para k <- i Hasta j - 1 Hacer
			izquierda <- MatrixChainFB(dimensiones, i, k)
			derecha <- MatrixChainFB(dimensiones, k+1, j)
			actual <- izquierda + derecha + dimensiones[i]*dimensiones[k+1]*dimensiones[j+1]
			Si actual < costoMin Entonces
				costoMin <- actual
			FinSi
		FinPara
		costo <- costoMin
	FinSi
FinSubProceso
Proceso FuerzaBrutaMatrixChain
	Definir n, i Como Entero
	Definir costoMin Como Entero
	Dimension dimensiones[20]
	Escribir "======================================="
	Escribir "MATRIX CHAIN - FUERZA BRUTA"
	Escribir "======================================="
	Escribir "Ingrese cantidad de matrices:"
	Leer n
	Para i <- 1 Hasta n + 1 Hacer
		Escribir Sin Saltar "Dimension ", i, ": "
		Leer dimensiones[i]
	FinPara
	costoMin <- MatrixChainFB(dimensiones, 1, n)
	Escribir ""
	Escribir "Costo minimo (Fuerza Bruta): ", costoMin
FinProceso

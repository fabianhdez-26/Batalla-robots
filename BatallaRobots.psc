Algoritmo BatallaRobots

	Definir modeloR1, modeloR2 Como Cadena
	Definir categoriaR1, categoriaR2 Como Cadena
	Definir fuerzaR1, fuerzaR2 Como Entero
	Definir energiaR1, energiaR2 Como Real
	Definir velocidadR1, velocidadR2 Como Real
	Definir iniciativaR1, iniciativaR2 Como Entero
	Definir danioR1, danioR2 Como Real

	modeloR1 <- "Ironclad X"
	categoriaR1 <- "pesado"
	energiaR1 <- 120
	fuerzaR1 <- 85
	velocidadR1 <- 4.2

	modeloR2 <- "SwiftBot Z"
	categoriaR2 <- "ligero"
	energiaR2 <- 90
	fuerzaR2 <- 60
	velocidadR2 <- 7.8

	iniciativaR1 <- Trunc((fuerzaR1 * velocidadR1) / 10)
	iniciativaR2 <- Trunc((fuerzaR2 * velocidadR2) / 10)

	danioR1 <- fuerzaR1 * 0.75
	danioR2 <- fuerzaR2 * 0.75

	Si categoriaR2 = "ligero" Entonces
		danioR1 <- danioR1 * 0.8
	FinSi

	Si categoriaR1 = "pesado" Entonces
		danioR2 <- danioR2 * 0.8
	FinSi

	Escribir "===== DATOS DE LOS ROBOTS ====="
	Escribir modeloR1, " - Categoria: ", categoriaR1
	Escribir "Energia: ", energiaR1
	Escribir "Fuerza: ", fuerzaR1
	Escribir "Velocidad: ", velocidadR1
	Escribir "Iniciativa: ", iniciativaR1
	Escribir "Danio que causa: ", danioR1

	Escribir ""

	Escribir modeloR2, " - Categoria: ", categoriaR2
	Escribir "Energia: ", energiaR2
	Escribir "Fuerza: ", fuerzaR2
	Escribir "Velocidad: ", velocidadR2
	Escribir "Iniciativa: ", iniciativaR2
	Escribir "Danio que causa: ", danioR2

	Escribir ""
	Escribir "===== BATALLA ====="

	Si iniciativaR1 > iniciativaR2 Entonces

		Escribir modeloR1, " ataca primero"
		energiaR2 <- energiaR2 - danioR1

		Si energiaR2 > 0 Entonces
			Escribir modeloR2, " contraataca"
			energiaR1 <- energiaR1 - danioR2
		SiNo
			Escribir modeloR2, " queda fuera de combate"
		FinSi

	SiNo

		Si iniciativaR2 > iniciativaR1 Entonces

			Escribir modeloR2, " ataca primero"
			energiaR1 <- energiaR1 - danioR2

			Si energiaR1 > 0 Entonces
				Escribir modeloR1, " contraataca"
				energiaR2 <- energiaR2 - danioR1
			SiNo
				Escribir modeloR1, " queda fuera de combate"
			FinSi

		SiNo

			Escribir "Ambos robots tienen la misma iniciativa"
			Escribir "Atacan al mismo tiempo"
			energiaR1 <- energiaR1 - danioR2
			energiaR2 <- energiaR2 - danioR1

		FinSi

	FinSi

	Si energiaR1 < 0 Entonces
		energiaR1 <- 0
	FinSi

	Si energiaR2 < 0 Entonces
		energiaR2 <- 0
	FinSi

	Escribir ""
	Escribir "===== RESULTADO FINAL ====="
	Escribir "Energia final de ", modeloR1, ": ", energiaR1
	Escribir "Energia final de ", modeloR2, ": ", energiaR2

	Si energiaR1 > energiaR2 Entonces
		Escribir "Ganador: ", modeloR1
	SiNo
		Si energiaR2 > energiaR1 Entonces
			Escribir "Ganador: ", modeloR2
		SiNo
			Escribir "La batalla termino en empate"
		FinSi
	FinSi

FinAlgoritmo

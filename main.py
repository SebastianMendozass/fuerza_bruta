from fuerza_bruta import matrix_chain_brute_force


def main():
    print("=" * 55)
    print("PARTICIONAMIENTO ÓPTIMO DE MATRICES")
    print("ALGORITMO DE FUERZA BRUTA")
    print("=" * 55)

    n = int(input("\nIngrese la cantidad de matrices: "))

    dimensiones = []

    print("\nIngrese las dimensiones:")

    for i in range(n + 1):
        dimension = int(input(f"Dimensión {i + 1}: "))
        dimensiones.append(dimension)

    resultado = matrix_chain_brute_force(dimensiones, 1, n)

    print("\nCosto mínimo:", resultado)


if __name__ == "__main__":
    main()
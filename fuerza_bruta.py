def matrix_chain_brute_force(dimensiones, i, j):
    
    if i == j:
        return 0

    costo_minimo = float("inf")

    for k in range(i, j):

        costo = (
            matrix_chain_brute_force(dimensiones, i, k)
            + matrix_chain_brute_force(dimensiones, k + 1, j)
            + dimensiones[i - 1] * dimensiones[k] * dimensiones[j]
        )

        if costo < costo_minimo:
            costo_minimo = costo

    return costo_minimo
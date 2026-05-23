print("PARQUEO: Parqueo El Centro\n")

// 1. Crear un parqueo con nombre y tarifa por hora.
let miParqueo = Parqueo(nombre: "Parqueo El Centro", tarifaHora: 20.00)

// 2. Crear al menos 5 espacios de parqueo.
for i in 1...5 {
    let nuevoEspacio = Espacio(numero: i)
    miParqueo.agregarEspacio(espacio: nuevoEspacio)
}

// 3. Crear al menos 3 vehículos.
let carro1 = Vehiculo(placa: "HAA1234", marca: "Toyota", color: "Rojo", tipo: "Carro")
let moto1 = Vehiculo(placa: "HBB5678", marca: "Honda", color: "Negro", tipo: "Moto")
let carro2 = Vehiculo(placa: "HCC9012", marca: "Ford", color: "Azul", tipo: "Carro")

// 4 y 5. Registrar la entrada de vehículos y asignar automáticamente espacio.
miParqueo.ingresarVehiculo(vehiculo: carro1, horaEntrada: 8)
miParqueo.ingresarVehiculo(vehiculo: moto1, horaEntrada: 9)

// 7. No permitir ingresar dos veces un vehículo con la misma placa.
miParqueo.ingresarVehiculo(vehiculo: carro1, horaEntrada: 10)

// 8, 9 y 10. Registrar salida, liberar el espacio y calcular el total.
miParqueo.retirarVehiculo(placa: "HAA1234", horaSalida: 11)

// Generar reportes
let reporte = ReporteParqueo(parqueo: miParqueo)

reporte.mostrarEspaciosDisponibles()

// 11. Mostrar los vehículos que siguen dentro.
miParqueo.mostrarVehiculosDentro()

// 12. Mostrar el total recaudado.
reporte.mostrarTotalRecaudado()
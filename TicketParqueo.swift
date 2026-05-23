class TicketParqueo {
    var numeroTicket: Int
    var vehiculo: Vehiculo
    var espacio: Espacio
    var horaEntrada: Int
    var horaSalida: Int? // Es opcional porque al entrar todavía no sabemos cuándo va a salir
    var totalPagar: Double = 0.0
    var activo: Bool = true // Define si el carro sigue dentro del parqueo
    
    init(numeroTicket: Int, vehiculo: Vehiculo, espacio: Espacio, horaEntrada: Int) {
        self.numeroTicket = numeroTicket
        self.vehiculo = vehiculo
        self.espacio = espacio
        self.horaEntrada = horaEntrada
    }
    
    // Método para registrar la salida
    func registrarSalida(horaSalida: Int, tarifaHora: Double) {
        self.horaSalida = horaSalida
        self.activo = false // Ya salió, el ticket ya no está activo
        self.totalPagar = calcularPago(tarifaHora: tarifaHora)
    }
    
    // Método para calcular el dinero según la regla del profesor
    func calcularPago(tarifaHora: Double) -> Double {
        // Usamos 'if let' para desempaquetar de forma segura la hora de salida
        if let salida = horaSalida {
            let horasEstacionado = salida - horaEntrada
            return Double(horasEstacionado) * tarifaHora
        }
        return 0.0
    }
    
    func mostrarTicket() {
        print("Placa: \(vehiculo.placa)")
        print("Espacio: \(espacio.numero)")
        print("Hora entrada: \(horaEntrada):00")
        
        if let salida = horaSalida {
            print("Hora salida: \(salida):00")
            let horasEstacionado = salida - horaEntrada
            print("Horas: \(horasEstacionado)")
            print("Total a pagar: L \(totalPagar)")
        }
    }
}
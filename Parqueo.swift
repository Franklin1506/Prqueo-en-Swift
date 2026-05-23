class Parqueo {
    var nombre: String
    var espacios: [Espacio] = []
    var tickets: [TicketParqueo] = []
    var tarifaHora: Double
    
    init(nombre: String, tarifaHora: Double) {
        self.nombre = nombre
        self.tarifaHora = tarifaHora
    }
    
    func agregarEspacio(espacio: Espacio) {
        espacios.append(espacio)
    }
    
    func mostrarEspacios() {
        for espacio in espacios {
            espacio.mostrarEspacio()
        }
    }
    
    // Retorna el primer espacio que no esté ocupado
    func buscarEspacioDisponible() -> Espacio? {
        return espacios.first { $0.ocupado == false }
    }
    
    func ingresarVehiculo(vehiculo: Vehiculo, horaEntrada: Int) {
        // Validación: Revisar si ya hay un ticket activo con esa misma placa
        let yaEstaDentro = tickets.contains { $0.activo && $0.vehiculo.placa == vehiculo.placa }
        
        if yaEstaDentro {
            print("ERROR: El vehículo con placa \(vehiculo.placa) ya se encuentra dentro del parqueo.\n")
            return
        }
        
        // Validación: Revisar si hay un espacio libre
        guard let espacioDisponible = buscarEspacioDisponible() else {
            print("ERROR: No hay espacios disponibles.\n")
            return
        }
        
        // Si pasa las validaciones, ocupamos el espacio y generamos el ticket
        espacioDisponible.ocupar(vehiculo: vehiculo)
        let nuevoTicket = TicketParqueo(numeroTicket: tickets.count + 1, vehiculo: vehiculo, espacio: espacioDisponible, horaEntrada: horaEntrada)
        tickets.append(nuevoTicket)
        
        print("Vehículo ingresado correctamente.")
        vehiculo.mostrarVehiculo()
        print("Espacio asignado: \(espacioDisponible.numero)")
        print("Hora de entrada: \(horaEntrada):00\n")
    }
    
    func retirarVehiculo(placa: String, horaSalida: Int) {
        // Busca el ticket activo del carro que se quiere ir
        if let ticket = tickets.first(where: { $0.activo && $0.vehiculo.placa == placa }) {
            ticket.registrarSalida(horaSalida: horaSalida, tarifaHora: tarifaHora)
            ticket.espacio.liberar() // Desocupamos el espacio físicamente
            
            print("SALIDA REGISTRADA")
            ticket.mostrarTicket()
            print("")
        } else {
            print("ERROR: No se encontró un vehículo activo con placa \(placa).\n")
        }
    }
    
    func mostrarVehiculosDentro() {
        print("VEHICULOS DENTRO:")
        let ticketsActivos = tickets.filter { $0.activo }
        for ticket in ticketsActivos {
            print("Placa: \(ticket.vehiculo.placa)")
            print("Marca: \(ticket.vehiculo.marca)")
            print("Espacio: \(ticket.espacio.numero)\n")
        }
    }
    
    func mostrarHistorialTickets() {
        print("Historial de tickets generados: \(tickets.count)")
    }
}
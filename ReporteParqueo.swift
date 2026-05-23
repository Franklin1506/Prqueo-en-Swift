import Foundation

class ReporteParqueo {
    var parqueo: Parqueo
    
    init(parqueo: Parqueo) {
        self.parqueo = parqueo
    }
    
    func mostrarEspaciosDisponibles() {
        print("ESPACIOS DISPONIBLES:")
        let disponibles = parqueo.espacios.filter { $0.ocupado == false }
        for espacio in disponibles {
            print("Espacio \(espacio.numero) - Disponible")
        }
        print("")
    }
    
    func mostrarEspaciosOcupados() {
        print("ESPACIOS OCUPADOS:")
        let ocupados = parqueo.espacios.filter { $0.ocupado == true }
        for espacio in ocupados {
            print("Espacio \(espacio.numero) - Ocupado por placa \(espacio.vehiculo?.placa ?? "Desconocida")")
        }
        print("")
    }
    
    func mostrarTotalRecaudado() {
        print("TOTAL RECAUDADO:")
        // Suma el total a pagar de todos los tickets en el arreglo
        let total = parqueo.tickets.reduce(0) { $0 + $1.totalPagar }
        // Le damos formato de 2 decimales para que se vea como moneda (ej: 60.00)
        let totalFormateado = String(format: "%.2f", total)
        print("L \(totalFormateado)\n")
    }
}
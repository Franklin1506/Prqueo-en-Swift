class Espacio {
    var numero: Int
    var ocupado: Bool = false
    var vehiculo: Vehiculo? = nil // Es Opcional (?) porque puede estar vacío
    
    init(numero: Int) {
        self.numero = numero
    }
    
    func ocupar(vehiculo: Vehiculo) {
        self.vehiculo = vehiculo
        self.ocupado = true
    }
    
    func liberar() {
        self.vehiculo = nil
        self.ocupado = false
    }
    
    func mostrarEspacio() {
        let estado = ocupado ? "Ocupado" : "Disponible"
        print("Espacio \(numero) - \(estado)")
    }
}
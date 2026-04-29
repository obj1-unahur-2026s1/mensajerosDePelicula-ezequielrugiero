import paquete.*
import mensajeros.*
object mensajeria {

    const mensajeros = []
    method contratarUnMensajero(unMensajero){
        mensajeros.add(unMensajero)
    }
    method despedirUnMensajero(unMensajero){
        mensajeros.remove(unMensajero)}

    method despedirATodos(){
        mensajeros.clear()
    }
    method esGrande(){
        return mensajeros.size() > 2
    }    
    method elPrimerEmpleadoPuedeEntregar(unPaquete){
        return unPaquete.puedeEntregarse(self.primerEmpleado())
    }
    method primerEmpleado() = mensajeros.first()
    method pesoUltimoMensajero() = self.ultimoMensajero().pesoTotal()
    method ultimoMensajero() = mensajeros.last()
    method pesoTotalDeLosMensajeros() = 
            mensajeros.sum({m =>m.pesoTotal()})

    method alMenosUnMensajeroPuedeEntregar(unPaquete){
        return mensajeros.any({m => unPaquete.puedeEntregarse(m)})
    }  
    method losquePuedenLlevar(unPaquete) {
      return mensajeros.filter({m => unPaquete.puedeEntregarse(m)})
    }      
}
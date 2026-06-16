import universidad.*
import profesionales.*

class Empresa {
    const profesionales = #{}
    const property horonariosDeReferencia 

method agregarProfesional(unProfesional) {
  profesionales.add(unProfesional)
}

method quitarProfesional(unProfesional) {
  profesionales.remove(unProfesional)
}
method cantidadDeProfesionalesContratados(unaUni) = 
    profesionales.count({prof => prof.universidad() == unaUni})

method profesionalesCaros() =
    profesionales.filter({ prof => prof.horonarioPorHora() > horonariosDeReferencia})

method universidadesFormadoras() =
 profesionales.map({prof => prof.universidad()}).asSet()


method profesionalMasBarato() =
    profesionales.min({ prof => prof.horonarioPorHora()})
 
method esGenteAcotada() = profesionales.all({prof => prof.provinciasEnLasQuePuedeTrabajar().size() <= 3})

method puedeSatisfacerSolicitante(unSolicitante) =  profesionales.any({prof => unSolicitante.puedeSerAtendidaPor(prof)})



}



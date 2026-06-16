import provincias.*
import universidad.*

class ProfesionalVinculado {
    var property universidad
   
    
    method horonarioPorHora() = universidad.horonariosPorHoraRecomendado()

    method provinciasEnLasQuePuedeTrabajar() = #{universidad.provinciaDeOrigen() }// retorna una liasta de las provincias en las qe puede trabajar)

    //method cobrar(unImporte) = universidad.recibirUnImporte(unImporte/2)
} 

class ProfesionalAsociadoLitoral {
    var property universidad
    var property totalRecaudado = 0 
    method provinciasEnLasQuePuedeTrabajar() = #{entreRios, santaFe, corrientes}
    method horonarioPorHora() = 3000
    //method cobrar(unImporte) = totalRecaudado + unImporte 

}

class ProfesionalLibre {
  var property universidad
  var property provinciasEnLasQuePuedeTrabajar
  var property horonariosPorHora
  var property totalRecaudado = 0 

  method horonarioPorHora() = horonariosPorHora /// como es polimorfismo se debe armar el metodo

//method cobrar(unImporte) = totalRecaudado + unImporte  DUDAS CON EL COBRAR



}
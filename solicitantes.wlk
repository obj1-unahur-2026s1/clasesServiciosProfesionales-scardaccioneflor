import provincias.*

class Persona {
  var property provincia 
     method puedeSerAtendidaPor(unProfesional) =
        unProfesional.provinciasEnLasQuePuedeTrabajar().contains(provincia)
}



class Club {
    const provincias = #{}

    method agregarProvincia(unaProvincia) {
        provincias.add(unaProvincia)
    }

    method puedeSerAtendidaPor(unProfesional) =
        provincias.any({
            provincia =>
                unProfesional.provinciasEnLasQuePuedeTrabajar().contains(provincia)
        })
}

class Institucion {
    const universidadesReconocidas = #{}

    method agregarUniversidad(unaUniversidad) {
        universidadesReconocidas.add(unaUniversidad)
    }

    method puedeSerAtendidaPor(unProfesional) =
        universidadesReconocidas.contains(unProfesional.universidad())
}




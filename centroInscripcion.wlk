import elAlambiqueViajero.*

object centroDeInscripcion {

    const inscriptos = []
    const rechazados = []
    const potencialesInscriptos = []
    const potencialesRechazados = []
    var ciudadSede = paris

    method inscriptos() {

        return inscriptos

    }

    method rechazados() {

        return rechazados

    }

    method ciudadSede(nuevaCiudad) {

        ciudadSede = nuevaCiudad
        self.actualizarListas()

    }

    method inscribir(unParticipante) {

        if (ciudadSede.puedeLlegar(unParticipante)) {

            inscriptos.add(unParticipante)

        }

        else {

            rechazados.add(unParticipante)

        }

    }

    method inscriptosQueSiguen() {

        return inscriptos.filter({ p => ciudadSede.puedeLlegar(p) })

    }

    method rechazadosQueAhoraPueden() {

        return rechazados.filter({ p => ciudadSede.puedeLlegar(p) })

    }

    method inscriptosQueYaNoPueden() {

        return inscriptos.filter({ p => not ciudadSede.puedeLlegar(p) })

    }

    method rechazadosQueSiguenAfuera() {

        return rechazados.filter({ p => not ciudadSede.puedeLlegar(p) })

    }

    method obtenerPotencialesInscriptos() {

        potencialesInscriptos.clear()
        potencialesInscriptos.addAll(self.inscriptosQueSiguen() + self.rechazadosQueAhoraPueden())

    }

    method obtenerPotencialesRechazados() {

        potencialesRechazados.clear()
        potencialesRechazados.addAll(self.inscriptosQueYaNoPueden() + self.rechazadosQueSiguenAfuera())

    }

    method actualizarListas() {

        self.obtenerPotencialesInscriptos()
        self.obtenerPotencialesRechazados()

        inscriptos.clear()
        rechazados.clear()

        inscriptos.addAll(potencialesInscriptos)
        rechazados.addAll(potencialesRechazados)

    }

    method realizarCarrera() {

        inscriptos.forEach({ p => p.viajar(ciudadSede) })

    }

    method ganador() {

        if (inscriptos.isEmpty()) {

            self.error("No hay inscriptos para correr")

        }

        return inscriptos.min({ p => p.tiempoEnRecorrer(ciudadSede) })

    }

}
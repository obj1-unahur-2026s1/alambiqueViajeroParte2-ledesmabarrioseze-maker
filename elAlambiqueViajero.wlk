object luke {

    var cantidadViajes = 0
    var recuerdo = null
    var vehiculo = alambiqueVeloz

    method cantidadViajes() {

        return cantidadViajes

    }

    method viajar(lugar) {

        if (lugar.puedeLlegar(self)) {

            cantidadViajes = cantidadViajes + 1
            recuerdo = lugar.recuerdoTipico()
            vehiculo.desgaste()

        }

    }

    method tiempoEnRecorrer(lugar) {

        return vehiculo.tiempoEnRecorrer(lugar)

    }

    method vehiculo() {

        return vehiculo

    }

    method vehiculo(nuevo) {

        vehiculo = nuevo

    }

    method puedeFuncionar() {

        return vehiculo.puedeFuncionar()

    }

    method rapido() {

        return vehiculo.rapido()

    }

    method patenteValida() {

        return vehiculo.patenteValida()

    }

}

object alambiqueVeloz {

    var rapido = true
    var combustible = 20
    const consumoPorViaje = 10
    var patente = "AB123JK"

    method puedeFuncionar() {

        return combustible >= consumoPorViaje

    }

    method velocidad() {

        return if (rapido) 100 else 70

    }

    method tiempoEnRecorrer(lugar) {

        return lugar.distancia() / self.velocidad()

    }

    method desgaste() {

        combustible = combustible - consumoPorViaje

    }

    method rapido() {

        return rapido

    }

    method patenteValida() {

        return patente.head() == "A"

    }

}

object antigualla {

    var gangsters = 7

    method puedeFuncionar() {

        return gangsters.even()

    }

    method velocidad() {

        return 80

    }

    method tiempoEnRecorrer(lugar) {

        return lugar.distancia() / self.velocidad()

    }

    method rapido() {

        return gangsters > 6

    }

    method desgaste() {

        gangsters = gangsters - 1

    }

    method patenteValida() {

        return true

    }

}

object chatarra {

    var cañones = 10
    var municiones = "ACME"

    method puedeFuncionar() {

        return municiones == "ACME" and cañones.between(6, 12)

    }

    method velocidad() {

        return 40 + cañones

    }

    method tiempoEnRecorrer(lugar) {

        return lugar.distancia() / self.velocidad()

    }

    method rapido() {

        return municiones.size() < cañones

    }

    method desgaste() {

        cañones = (cañones / 2).roundUp(0)

        if (cañones < 5) {

            municiones = municiones + " Obsoleto"

        }

    }

    method patenteValida() {

        return municiones.take(4) == "ACME"

    }

}

object antiguallaBlindada {

    const nombresGangsters = ["Shorty", "Smiley", "Boss", "Lefty", "Louie", "Rico", "Chuck"]

    method agregarGangster(nombre) {

        nombresGangsters.add(nombre)

    }

    method quitarGangster(nombre) {

        nombresGangsters.remove(nombre)

    }

    method velocidad() {

        return nombresGangsters.sum({ n => n.size() })

    }

    method tiempoEnRecorrer(lugar) {

        return lugar.distancia() / self.velocidad()

    }

    method puedeFuncionar() {

        return not nombresGangsters.isEmpty()

    }

    method rapido() {

        return self.velocidad() > 50

    }

    method desgaste() {

    }

    method patenteValida() {

        return true

    }

}

object superChatarraSpecial {

    var trampasRealizadas = 0

    method velocidad() {

        return 150

    }

    method tiempoEnRecorrer(lugar) {

        return (lugar.distancia() / self.velocidad()) + (trampasRealizadas * 10)

    }

    method puedeFuncionar() {

        return true

    }

    method rapido() {

        return true

    }

    method desgaste() {

        trampasRealizadas = trampasRealizadas + 1

    }

    method patenteValida() {

        return false

    }

}

object profesorLocovich {

    const formasPosibles = [alambiqueVeloz, antigualla, chatarra]
    var formaActual = alambiqueVeloz

    method cambiarDeForma() {

        formaActual = formasPosibles.anyOne()

    }

    method velocidad() {

        return formaActual.velocidad()

    }

    method tiempoEnRecorrer(lugar) {

        return formaActual.tiempoEnRecorrer(lugar)

    }

    method puedeFuncionar() {

        return formaActual.puedeFuncionar()

    }

    method rapido() {

        return formaActual.rapido()

    }

    method desgaste() {

        formaActual.desgaste()

    }

    method patenteValida() {

        return formaActual.patenteValida()

    }

}

object moto {

    method rapido() {

        return true

    }

    method velocidad() {

        return 120

    }

    method tiempoEnRecorrer(lugar) {

        return lugar.distancia() / self.velocidad()

    }

    method puedeFuncionar() {

        return false

    }

    method desgaste() {

    }

    method patenteValida() {

        return false

    }

}

object paris {

    method distancia() { 
        
        return 11000 
        
    }

    method recuerdoTipico() {

        return "Llavero Torre Eiffel"

    }

    method puedeLlegar(participante) {

        return participante.puedeFuncionar()

    }

}

object buenosAires {

    method distancia() { 
        
        return 0 
        
    }

    method recuerdoTipico() {

        return "Mate"

    }

    method puedeLlegar(participante) {

        return participante.rapido()

    }

}

object bagdad {

    var recuerdo = "bidon de petroleo"

    method distancia() { 
        
        return 13000 
        
    }

    method recuerdoTipico() {

        return recuerdo

    }

    method puedeLlegar(participante) {

        return true

    }

}

object lasVegas {

    var homenaje = paris

    method distancia() { 
        
        return 9000 
        
    }

    method recuerdoTipico() {

        return homenaje.recuerdoTipico()

    }

    method puedeLlegar(participante) {

        return homenaje.puedeLlegar(participante)

    }

}

object hurlingham {

    method distancia() {
        
        return 30 
        
    }

    method puedeLlegar(participante) {

        return participante.puedeFuncionar() and participante.rapido() and participante.patenteValida()

    }

    method recuerdoTipico() {

        return "sticker de la Unahur"

    }

}
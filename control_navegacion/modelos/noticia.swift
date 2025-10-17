//
//  personajes.swift
//  control_navegacion
//
//  Created by alumno on 9/29/25.
//

import Foundation

enum Prioridades{
    case normal
    case importante
    case sociales
}

struct Noticia: Identifiable{
    var id = UUID()
    
    var titular: String
    var cuerpo: String
    var imagen: String
    var prioridad: Prioridades
    
    init(titular: String, cuerpo: String, imagen: String, prioridad: Prioridades) {
        self.titular = titular
        self.cuerpo = cuerpo
        self.imagen = imagen
        self.prioridad = prioridad
    }
}
/// Seccion de placeholder

let noticias = [
    // Noticia seria
    Noticia(titular: "Avances en la investigación del cambio climático",
            cuerpo: "Un equipo internacional de científicos ha logrado avances significativos en la comprensión de los efectos del cambio climático sobre los ecosistemas marinos. Este descubrimiento podría ayudar a mitigar los impactos del calentamiento global en los próximos años.",
            imagen: "pez",
            prioridad: .importante),
    
    // Noticia amarillista
    Noticia(titular: "¡Escándalo! ¿Los famosos ocultaron un secreto por años?",
            cuerpo: "Rumores apuntan a que varias celebridades están vinculadas a un escandaloso encubrimiento de relaciones y secretos financieros. Fuentes anónimas aseguran que esto podría cambiar la industria del entretenimiento para siempre.",
            imagen: "gatoFamoso",
            prioridad: .importante),
    
    // Noticia cómica
    Noticia(titular: "Gato se convierte en el nuevo alcalde de un pueblo",
            cuerpo: "En una insólita votación, un gato llamado ‘Mr. Whiskers’ fue elegido como alcalde en el pequeño pueblo de Whiskerton. Los residentes aseguran que sus promesas de no hacer nada son exactamente lo que el pueblo necesita.",
            imagen: "gatoPresidente",
            prioridad: .normal),
    
    // Evento social
    Noticia(titular: "Gran fiesta de gala en la ciudad",
            cuerpo: "La élite social se dio cita en la Gran Gala Anual en el Hotel Royale. Con un tema de ‘Estrellas del Cine’, invitados de alto perfil desfilaron por la alfombra roja en un evento que será recordado por su lujo y elegancia.",
            imagen: "gatoConcierto2",
            prioridad: .sociales),
    
    // Noticia seria
    Noticia(titular: "Nuevas tecnologías prometen revolucionar la medicina",
            cuerpo: "Un grupo de investigadores ha desarrollado un dispositivo portátil que puede detectar enfermedades graves en etapas tempranas. Esta innovación promete salvar miles de vidas, especialmente en zonas rurales donde el acceso a la salud es limitado.",
            imagen: "GatoComputadora",
            prioridad: .importante),
    
    // Noticia amarillista
    Noticia(titular: "Misterioso objeto en el cielo provoca pánico en varias ciudades",
            cuerpo: "Una extraña luz que apareció en el cielo de varias ciudades del mundo ha causado pánico entre los habitantes. Expertos aseguran que se trata de una aeronave secreta, pero algunos no descartan teorías extraterrestres.",
            imagen: "gatoAlien",
            prioridad: .normal),
    
    // Evento social
    Noticia(titular: "Concierto benéfico para salvar la selva amazónica",
            cuerpo: "Famosos músicos se unieron en un evento benéfico para recaudar fondos para la protección de la selva amazónica. Artistas como Beyoncé y Ed Sheeran fueron los principales protagonistas de una noche inolvidable de música y solidaridad.",
            imagen: "gatoConcierto",
            prioridad: .sociales),
    
    // Noticia cómica
    Noticia(titular: "Hombre se gradúa de universidad con su perro como compañero",
            cuerpo: "Un hombre en Nueva York se ha graduado de la universidad con su perro, quien ha sido su compañero de estudio durante los últimos años. El perro incluso tiene su propio diploma, según los organizadores de la ceremonia.",
            imagen: "perroGraduado",
            prioridad: .normal)
]

//
//  errores.swift
//  control_navegacion
//
//  Created by alumno on 10/6/25.
//

enum ErroresDeRed: Error{
    case url_mala //Hay una direccion mal escrita
    case peticion_invalida //existe un error en la peticion http
    case respuesta_erronea //los datos recibidos son incorrectos
    case estado_negativo // Algo diferente al statuscode: 200 de HTTP
    case falla_al_decodificar_informacion //la cajetie al escribir el modelo
}

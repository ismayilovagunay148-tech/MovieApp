//
//  ActorUseCase.swift
//  MovieAppp
//
//  Created by Gunay Ismayilova on 11.10.25.
//

import Foundation

protocol ActorUseCase {
    func getPopularActors(page:Int, completion: @escaping ((Actor?, String?) -> Void))
    func getActorMovies(actorId: Int, completion: @escaping ((MovieCredit?, String?) -> Void))
}

//
//  PokemonManager.swift
//  Pokedex
//
//  Created by Jeroen Voogd on 02/05/2023.
//

import Foundation

class PokemonManager {
    func getPokemon() -> [PokemonSummary] {
        let data: PokemonPage = Bundle.main.decode(file:"pokemon.json")
        return data.results
    }
    
    func getDetailedPokemon(pokemon: PokemonSummary, _ completion:@escaping (PokemonDetails) -> ()) {
        Bundle.main.fetchData(url: pokemon.url, model: PokemonDetailsJson.self) { data in
            let intern = PokemonDetails(
                name: data.name,
                id: data.id,
                height: data.height,
                weight: data.weight,
                stats: Stats(
                    hp: self.findStat(data, "hp"),
                    attack: self.findStat(data, "attack"),
                    defense: self.findStat(data, "defense"),
                    special_attack: self.findStat(data, "special-attack"),
                    special_defense: self.findStat(data, "special-defense"),
                    speed: self.findStat(data, "speed")),
                types: Types.single(kind: Kind.grass)
            )
            completion(intern)
            
        } failure: { error in
            print(error)
        }
    }
    
    private func findStat(_ data : PokemonDetailsJson, _ name: String) -> Int {
        return data.stats.filter { $0.stat.name == name }.first?.base_stat ?? 0
    }

//    private func findType(_ data : PokemonDetailsJson, _ name: Any) -> Any {
//        return data.types.filter { $0.type.name == Kind }
//    }
}



struct PokemonPage: Codable {
    let count: Int
    let next: String
    let results: [PokemonSummary]
}

struct Pokemon: Codable, Identifiable, Equatable {
    let id = UUID()
    let name: String
    let url: String
    
    static var samplePokemon = Pokemon(name: "bulbasaur", url: "https://pokeapi.co/api/v2/pokemon/1/")
}

struct PokemonDetailsJson: Codable {
    let id: Int
    let height: Int
    let weight: Int
    let stats: [Stat]
    let name: String
    let types: [PokeTypes]
}

struct Stat: Codable {
    let base_stat: Int
    let stat: StatName
}

struct StatName: Codable {
    let name: String
}

struct PokeTypes: Codable {
    let type: TypeName
    
}

struct TypeName: Codable {
    let name: String
}

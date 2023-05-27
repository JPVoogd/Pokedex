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
                types: self.toType(data)
            )
            completion(intern)
            
        } failure: { error in
            print(error)
        }
    }
    
    private func findStat(_ data : PokemonDetailsJson, _ name: String) -> Int {
        return data.stats.filter { $0.stat.name == name }.first?.base_stat ?? 0
    }

    private func toType(_ data : PokemonDetailsJson) -> Types {
        if data.types.count == 1 {
            return Types.single(kind: toKind(data.types[0]))
        } else {
            return Types.dual(first: toKind(data.types[0]), second: toKind(data.types[1]))
        }
    }

    private func toKind(_ kindName: PokeTypes) -> Kind {
        switch kindName.type.name {
        case "normal": return Kind.normal
        case "fire": return Kind.fire
        case "water": return Kind.water
        case "electric": return Kind.electric
        case "grass": return Kind.grass
        case "ice": return Kind.ice
        case "fighting": return Kind.fighting
        case "poison": return Kind.poison
        case "ground": return Kind.ground
        case "flying": return Kind.flying
        case "psychic": return Kind.psychic
        case "bug": return Kind.bug
        case "rock": return Kind.rock
        case "ghost": return Kind.ghost
        case "dragon": return Kind.dragon
        case "dark": return Kind.dark
        case "steel": return Kind.steel
        case "fairy": return Kind.fairy
        default: return Kind.normal
        }
    }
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

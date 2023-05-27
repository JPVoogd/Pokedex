//
//  PokemonModel.swift
//  Pokedex
//
//  Created by Jeroen Voogd on 02/05/2023.
//

import Foundation

struct PokemonSummary: Codable, Equatable, Identifiable {
    let id = UUID()

    let name: String
    let url: String
}

struct PokemonDetails {
    let name: String
    let id: Int
    let height: Int
    let weight: Int
    let stats: Stats
    let types: Types

}

struct Stats {
    let hp: Int
    let attack: Int
    let defense: Int
    let special_attack: Int
    let special_defense: Int
    let speed: Int

    func total() -> Int {
        self.attack + self.hp + self.defense + self.special_attack + self.special_defense + self.speed
    }
}

enum Types {
    case single(kind: Kind)
    case dual(first: Kind, second: Kind)
}

enum Kind {
    case normal
    case fire
    case water
    case electric
    case grass
    case ice
    case fighting
    case poison
    case ground
    case flying
    case psychic
    case bug
    case rock
    case ghost
    case dragon
    case dark
    case steel
    case fairy

    func name() -> String {
        "Normal"
    }
}


//
//  ViewModel.swift
//  Pokedex
//
//  Created by Jeroen Voogd on 02/05/2023.
//

import Foundation
import SwiftUI

class ViewModel: ObservableObject {
    private let pokemonManager = PokemonManager()

    @Published var pokemonList = [PokemonSummary]()
    @Published var pokemonDetails: PokemonDetails?
    @Published var searchText = ""

    // Used with searchText to filter pokemon results
    var filteredPokemon: [PokemonSummary] {
                return searchText == "" ? pokemonList : pokemonList.filter { $0.name.contains(searchText.lowercased()) }
            }

    init() {
        self.pokemonList = pokemonManager.getPokemon()
    }


    // Get the index of a pokemon ( index + 1 = pokemon id)
    func getPokemonIndex(pokemon: PokemonSummary) -> Int {
        if let index = self.pokemonList.firstIndex(of: pokemon) {
            return index + 1
        }
        return 0
    }

    // Get specific details for a pokemon
    func getDetails(pokemon: PokemonSummary) {
        self.pokemonDetails = nil

        pokemonManager.getDetailedPokemon(pokemon: pokemon) { data in
            DispatchQueue.main.async {
                self.pokemonDetails = data
            }
        }
    }

    // Formats the Height or the Weight of a given pokemon
    func formatHW(value: Int) -> String {
        let dValue = Double(value)
        let string = String(format: "%.1f", dValue / 10)

        return string
    }

    func formatKgtoLbs(value: Int) -> String {
        let dValue = Double(value) / 10
        let string = String(format: "%.1f", dValue / 0.45359237)

        return string
    }

    func formatMeterstoFeet(value: Int) -> String {
        let dValue = Double(value) / 0.0254 / 100
        let string = String(format: "%.1f", dValue / 12)

        return string
    }
}

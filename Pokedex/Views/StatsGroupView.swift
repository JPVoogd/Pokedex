//
//  StatsGroupView.swift
//  Pokedex
//
//  Created by Jeroen Voogd on 06/05/2023.
//

import SwiftUI

struct StatsGroupView: View {
    @EnvironmentObject var vm: ViewModel
    let pokemon: PokemonSummary

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            StatsView(pokemon: pokemon, statName: "HP", statColor: .blue, statValue: vm.pokemonDetails?.stats.hp ?? 0)
            StatsView(pokemon: pokemon, statName: "Attack", statColor: .blue, statValue: vm.pokemonDetails?.stats.attack ?? 0)
            StatsView(pokemon: pokemon, statName: "Defense", statColor: .blue, statValue: vm.pokemonDetails?.stats.defense ?? 0)
            StatsView(pokemon: pokemon, statName: "Sp. Attack", statColor: .blue, statValue: vm.pokemonDetails?.stats.special_attack ?? 0)
            StatsView(pokemon: pokemon, statName: "Sp. Defense", statColor: .blue, statValue: vm.pokemonDetails?.stats.special_defense ?? 0)
            StatsView(pokemon: pokemon, statName: "Speed", statColor: .blue, statValue: vm.pokemonDetails?.stats.speed ?? 0)
//            Group {
//                StatsView(pokemon: pokemon, statName: "Total", statColor: .cyan, statValue: (vm.pokemonDetails?.stats.hp ?? 0) + (vm.pokemonDetails?.stats.attack ?? 0) + (vm.pokemonDetails?.stats.defense ?? 0) + (vm.pokemonDetails?.stats.special_attack ?? 0) + (vm.pokemonDetails?.stats.special_defense ?? 0) + (vm.pokemonDetails?.stats.speed ?? 0))
//            }
        }
    }
}

struct StatsGroupView_Previews: PreviewProvider {
    static var previews: some View {
        StatsGroupView(pokemon: PokemonSummary(name: "bubla", url: "https://www.google.nl"))
            .environmentObject(ViewModel())
    }
}

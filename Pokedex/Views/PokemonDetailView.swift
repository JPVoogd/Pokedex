//
//  PokemonDetailView.swift
//  Pokedex
//
//  Created by Jeroen Voogd on 02/05/2023.
//

import SwiftUI

struct PokemonDetailView: View {
    @EnvironmentObject var vm: ViewModel
    let pokemon: PokemonSummary

    var body: some View {
        VStack {
            PokemonView(pokemon: pokemon)

            VStack(spacing: 10) {
                Text("**ID**: \(vm.pokemonDetails?.id ?? 0)")
                Text("**Weight**: \(vm.formatHW(value: vm.pokemonDetails?.weight ?? 0))kg - \(vm.formatKgtoLbs(value: vm.pokemonDetails?.weight ?? 0))lbs")
                Text("**Height**: \(vm.formatHW(value: vm.pokemonDetails?.height ?? 0))m - \(vm.formatMeterstoFeet(value: vm.pokemonDetails?.weight ?? 0))ft")
//                Text(vm.pokemonDetails?.types ?? Types)
//                Text(vm.pokemonDetails?.types ?? nil)
                Spacer()
                StatsGroupView(pokemon: PokemonSummary(name: "Bulba", url: "www"))
            }
            .padding()
        }
        .onAppear {
            vm.getDetails(pokemon: pokemon)
        }
    }
}

struct pokemonDetailView_Previews: PreviewProvider {
    static var previews: some View {
        PokemonDetailView(pokemon: PokemonSummary(name: "bubla", url: "https://www.google.nl"))
            .environmentObject(ViewModel())
    }
}

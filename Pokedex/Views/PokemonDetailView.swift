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
    let dimensions: Double = 250

    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack {
                AsyncImage(url: URL(string: "https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/official-artwork/\(vm.getPokemonIndex(pokemon: pokemon)).png")) { image in

                    image
                        .resizable()
                        .scaledToFit()
                        .frame(width: dimensions, height: dimensions)

                } placeholder: {
                    ProgressView()
                        .frame(width: dimensions, height: dimensions)

                }
            }
            VStack(alignment: .leading, spacing: 10) {
                Text("**#** \(vm.pokemonDetails?.id ?? 0)")
                    .foregroundColor(.gray)
                    .tracking(-1)
                    .padding(.bottom, -18)
                    .bold()


                Text(vm.pokemonDetails?.name.capitalized ?? "Bulba")
                    .font(.largeTitle)
                    .bold()

                HStack {
//                    switch vm.pokemonDetails?.types {
//                        case Types.single(let kind):
//                        ZStack {
//                            Rectangle()
//                                .fill(Color.green)
//                                .frame(width: 78, height: 28)
//                                .cornerRadius(25)
//
//                            Text(kind.name())
//                                .foregroundColor(.white)
//                                .bold()
//
//                        }
//                    default:
                        ZStack {
                            Rectangle()
                                .fill(Color.green)
                                .frame(width: 78, height: 28)
                                .cornerRadius(25)

                            Text("Grass")
                                .foregroundColor(.white)
                                .bold()

                        }
                        ZStack {
                            Rectangle()
                                .fill(Color.purple)
                                .frame(width: 78, height: 28)
                                .cornerRadius(25)

                            Text("Poison")
                                .foregroundColor(.white)
                                .bold()
//                        }
                    }
                }
                VStack(alignment: .leading, spacing: 10) {

                    Text("**Weight**: \(vm.formatHW(value: vm.pokemonDetails?.weight ?? 0))kg - \(vm.formatKgtoLbs(value: vm.pokemonDetails?.weight ?? 0))lbs")
                    Text("**Height**: \(vm.formatHW(value: vm.pokemonDetails?.height ?? 0))m - \(vm.formatMeterstoFeet(value: vm.pokemonDetails?.weight ?? 0))ft")
                    Text("A strange seed was planted on its back at birth. The plant sprouts and grows with this POKéMON.")
                    Spacer()
                    Text("**Stats**")
                        .font(.largeTitle)
                    StatsGroupView(pokemon: PokemonSummary(name: "Bulba", url: "www"))
                }
            }
            .padding(20)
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

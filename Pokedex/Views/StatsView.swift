//
//  StatsView.swift
//  Pokedex
//
//  Created by Jeroen Voogd on 06/05/2023.
//

import SwiftUI

struct StatsView: View {
    @EnvironmentObject var vm: ViewModel
    let pokemon: PokemonSummary
    var statName: String
    var statColor = Color(.red)
    var statValue: Int
    
    var body: some View {
        HStack {
            Text(statName)
                .font(.system(.body, design: .monospaced))

            Text("\(statValue)")
                .font(.system(.body, design: .monospaced))

Spacer()

            ZStack(alignment: .leading) {
                RoundedRectangle(cornerRadius: 30)
                    .foregroundColor(.gray)
                    .frame(width: 170, height: 15)

                RoundedRectangle(cornerRadius: 30)
                    .foregroundColor(statColor)
                    .frame(width: statValue <= 100 ? 150 * (CGFloat(statValue) / 100) : 150, height: 15)
            }

        }
    }
}

struct StatsView_Previews: PreviewProvider {
    static var previews: some View {
        StatsView(pokemon: PokemonSummary(name: "bubla", url: "https://www.google.nl"), statName: "Test", statValue: 0)
            .environmentObject(ViewModel())
    }
}

//
//  CommandBarView.swift
//  Aero
//
//  Created by Toope Oladunjoye on 6/1/26.
//

import SwiftUI

struct CommandBarView: View {
    @Binding var newUrl: String
    @FocusState private var focus: Bool
    var body: some View {
        HStack {
            Image(systemName: "magnifyingglass")
                .padding(10)
            TextField("Search Here...", text: $newUrl)
                .textFieldStyle(.plain)
                .focused($focus)
        }
        .transition(.move(edge: .bottom))
        .frame(width: 480)
        .font(.system(size: 20))
        .glassEffect(.regular, in: RoundedRectangle(cornerRadius: 15))
        .clipShape(.rect(cornerRadius: 15))
        .onAppear {
            focus = true
        }
    }
}

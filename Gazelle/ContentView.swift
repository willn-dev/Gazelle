//
//  ContentView.swift
//  Gazelle
//
//  Created by Will N on 12/13/26.
//

import SwiftUI

struct ContentView: View {
    
    @State private var searchTerm: String = ""
    
    
    var body: some View {
        HStack{
            
            Image(systemName: "magnifyingglass")
            TextField("Search", text: $searchTerm)
                .textFieldStyle(.roundedBorder)
                .frame(width: 250, height: 70)
            
        }
        .clipShape(RoundedRectangle(cornerRadius: 20))
        .padding()
    }
}

#Preview {
    ContentView()
}

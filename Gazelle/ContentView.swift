//
//  ContentView.swift
//  Gazelle
//
//  Created by Will N on 12/13/26.
//

import SwiftUI
import AppKit

struct ContentView: View {
    
    @State private var searchTerm: String = ""
    @FocusState private var searchIsFocused: Bool
    var onSearchSubmitted: () -> Void
    
    
    var body: some View {
        HStack(spacing: 12){
            
            Image(systemName: "magnifyingglass")
                .font(.system(size: 22, weight: .regular))
                .foregroundStyle(.secondary)
            
            
            TextField("Search", text: $searchTerm)
                .textFieldStyle(.plain)
                .font(.system(size: 22, weight: .regular))
                .focused($searchIsFocused)
                .autocorrectionDisabled(false)
                .onSubmit {
                    guard let searchURL = URL(string:"https://www.google.com/search?q=\(searchTerm.replacingOccurrences(of: " ", with: "+")) ") else {
                        return
                    }
                    
                    NSWorkspace.shared.open(searchURL)
                    searchTerm = ""
                    onSearchSubmitted()
                }
        
        }
        .frame(width: 650, height: 64)
        .padding(.horizontal, 18)
        .background(
            .regularMaterial,
            in: RoundedRectangle(cornerRadius: 25)
        )
        .onAppear {
            searchIsFocused = true
        }
    }
}

#Preview {
    ContentView(onSearchSubmitted:{})
}

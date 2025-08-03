//
//  ContentView.swift
//  SwiftUITest
//
//  Created by Hatice Kar on 10.08.2024.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        VStack {
            Image(systemName: "globe")
                .imageScale(.large)
                .foregroundStyle(.tint)
            Text("Hello, SwiftUI!")
            Spacer()
            Text("Merhaba")
        }
        .padding()
    }
}

#Preview {
    ContentView()
}

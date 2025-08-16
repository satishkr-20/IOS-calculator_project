//
//  ContentView.swift
//  calculator_project
//
//  Created by Getepay 2022 on 16/02/25.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        ZStack {
            LinearGradient(gradient: Gradient(colors: [.pink.opacity(0.3), .purple.opacity(0.5)]), startPoint: .top, endPoint: .bottom).edgesIgnoringSafeArea(.all)
            KeyView()
        }
       
    }
}

#Preview {
    ContentView()
}

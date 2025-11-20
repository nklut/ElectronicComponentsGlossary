//
//  ParametricsView.swift
//  ElectronicComponentsGlossary
//
//  Created by Nikita on 14.11.2025.
//

import SwiftUI

struct ParametricsView: View {
    let productParameter: some
    
    var body: some View {
        HStack {
            Text("Frequency:")
                .padding(.leading, 16)
            Text(String(productParameter)+"MHz")
            Spacer()
        }
        
    }
}

#Preview {
    ParametricsView(productParameter: FrequencyProductSamples.first?.frequency)
}

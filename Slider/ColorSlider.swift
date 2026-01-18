//
//  COlorSlide.swift
//  Slider
//
//  Created by 孜 on 2026/1/17.
//
import SwiftUI


struct ColorSlider: View {
    let title : String
    let color : Color
    
    @Binding var value : Double
    
    var body: some View {

        HStack{
                Text(title)
                    .frame(width: 72,alignment: .leading)
                Slider(value:$value)
                    .tint(color)
                Text(value.formatted(.number.precision(.fractionLength(0...2))))
                    .frame(width: 40,alignment: .trailing)
            
        } .padding()
            .background(.white)
            .clipShape(Capsule())
            .padding([.leading, .trailing], 24)
    }
}

#Preview {
    ColorSlider(title: "String",color:.black,value:.constant(0.5))
}

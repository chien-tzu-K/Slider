//
//  ContentView.swift
//  Slider
//
//  Created by 孜 on 2026/1/17.
//

import SwiftUI

struct ContentView: View {

    @State private var red = 1.0
    @State private var blue = 1.0
    @State private var green = 1.0
    @State private var opacity = 1.0

    @State private var withStroke = true

    var body: some View {

        ZStack {
            Color.pGreen
                .ignoresSafeArea()
            VStack {

                Image(.logo)
                    .resizable()
                    .scaledToFit()

                    //可換背景色
                    .background(
                        Color(
                            red: red,
                            green: green,
                            blue: blue,
                            opacity: opacity
                        )
                    )
                    //最下層
                    .background(.white)

                    .clipShape(RoundedRectangle(cornerRadius: 30))
                    //外框
                    .shadow(color: .black.opacity(0.5), radius: 10, x: 5, y: 5)

                    .overlay(
                        withStroke
                            ? RoundedRectangle(cornerRadius: 30)
                                .stroke(
                                    Color.yellow,
                                    style: StrokeStyle(lineWidth: 12.0)
                                ) : nil
                    )
                    .padding([.top, .bottom], 40)

                ColorSlider(title: "RED", color: .red, value: $red)

                ColorSlider(title: "GREEN", color: .green, value: $green)

                ColorSlider(title: "BLUE", color: .blue, value: $blue)

                Toggle("來個外框？", isOn: $withStroke)
                    .padding()
                    .foregroundStyle(.white)
                    .font(.system(size: 20, weight: .bold, design: .rounded))
                    .background(.pRed)
                    .clipShape(Capsule())
                    .padding([.leading, .trailing], 24)
                HStack{
                    Button {
                        red = .random(in: 0...1)
                        green = .random(in: 0...1)
                        blue = .random(in: 0...1)
                        opacity = .random(in: 0...1)
                        withStroke = .random()
                        
                    } label: {
                        Text("隨機組合！")
                            .font(
                                .system(size: 20, weight: .bold, design: .rounded)
                            )
                            .padding()
                            .frame(maxWidth: .infinity)
                            .foregroundStyle(.white)
                            .background(.pYellow)
                            .clipShape(Capsule())
                            .padding([.leading], 24)
                    }
                    Button {
                        red = 1
                        green = 1
                        blue = 1
                        opacity = 1
                        withStroke = true
                        
                    } label: {
                        Text("再來一次")
                            .font(
                                .system(size: 20, weight: .bold, design: .rounded)
                            )
                            .padding()
                            .frame(maxWidth: .infinity)
                            .foregroundStyle(.white)
                            .background(.pYellow)
                            .clipShape(Capsule())
                            .padding([.trailing], 24)
                    }
                }
                Spacer()
            }
        }

    }
}

#Preview {
    ContentView()
}

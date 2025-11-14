//
//  ContentView.swift
//  suan
//
//  Created by 114-1iosClassStudent01 on 2025/11/14.
//

import SwiftUI

struct ContentView: View {
    @State private var tall: String = ""
    @State private var weight: String = ""
    @State private var bmitext: String = ""
    @State private var inc: String = ""
    @State private var inct: String = ""
    @State private var sa: Bool = false
    @State private var s: String = ""

    var body: some View {
        
        ZStack {
            Color.blue.ignoresSafeArea(edges: .all)
            
            VStack{
                Text("我要當股神")
                    .foregroundStyle(.white)
                        .font(.largeTitle)
                        .bold(true)
                Image(.e)
                    .resizable()
                    .scaledToFit()
                
                TextField("購入價格/每股",text:$tall)
                    .textFieldStyle(.roundedBorder)
                    .padding()
                    .keyboardType(.decimalPad)
                TextField("當前價格/每股",text:$weight)
                    .textFieldStyle(.roundedBorder)
                    .padding()
                    .keyboardType(.decimalPad)
                TextField("買了幾股",text:$inc)
                    .textFieldStyle(.roundedBorder)
                    .padding()
                    .keyboardType(.decimalPad)
                Button("大展鴻圖")
                {
                    if Double(tall) != nil && Double(weight) != nil&&Double(inc) != nil{
                        let t=Double(tall)!
                        let w=Double(weight)!
                        let i = Double(inc)!
                        let bmi:Double = (w-t)/t*100
                        let income: Double = (w-t)*i
                        bmitext = bmi.formatted(.number.precision(.fractionLength(0))) + "%"
                        inct = income.formatted(.number.precision(.fractionLength(0)))
                        sa = true
                        if w-t>0{
                            s = "漲幅：\(bmitext)\n收益:\(inct)"
                        }
                       else if w-t == 0{
                            s = "持平：\(bmitext)\n無損無益"
                        }
                        else{
                            s = "跌幅：\(bmitext)\n虧損:\(inct)"
                        }
                    }
                }.foregroundStyle(.white)
                    .font(.largeTitle)
                    .bold(true)
                
             
            }
           
        }.sheet(isPresented: $sa){
            VStack{
                Text(s).font(.largeTitle).foregroundStyle(.black)
            }
        }
    }
}
#Preview {
    ContentView()
}

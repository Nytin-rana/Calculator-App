//
//  ContentView.swift
//  calculator
//
//  Created by Nytin Rana on 23/05/26.
//

import SwiftUI
import SwiftData
import JavaScriptCore

struct ContentView: View {
    
    @State private var input: String = ""
    @State private var input1: String = ""
    @State private var result: String = ""
    func calculate(input: String) -> String {
        let context = JSContext()
        let result = context?.evaluateScript(input)
        return result?.toString() ?? ""
        }
    func replace(input: String) -> String {
        let normalized = input
            .replacingOccurrences(of: "÷", with: "/")
            .replacingOccurrences(of: "x", with: "*")
            .replacingOccurrences(of: "%", with: "*0.01")
        return normalized
    }
    
    
    var body: some View {
        VStack(spacing: 5){
            Spacer()
            TextField("", text: $input)
                .multilineTextAlignment(.trailing)
                .font(.system(size: 40))
                .frame(width: 300, height: 40)
                .foregroundStyle(Color.gray)
                
            TextField("", text: $result)
                .multilineTextAlignment(.trailing)
                .font(.system(size: 60))
                .frame(width: 300, height: 70)
                .foregroundStyle(Color.white)
               
            HStack(spacing: 5){
                Button(action:{
                    let res = result.dropLast()
                    result = String(res)
                    input = ""
                }){
                    Text("DEL").font(.title)
                        .foregroundColor(.white)
                        .frame(width: 95, height: 95)
                        .background(Color(white: 0.3))
                        .clipShape(Circle())
                    
                }
                Button(action:{
                    result = ""
                    input = ""
                }){
                    Text("AC").font(.title)
                        .foregroundColor(.white)
                        .frame(width: 95, height: 95)
                        .background(Color(white: 0.3))
                        .clipShape(Circle())
                    
                }
                Button(action:{
                    result = result + "%"
                    input = ""
                }){
                    Text("%").font(.title)
                        .foregroundColor(.white)
                        .frame(width: 95, height: 95)
                        .background(Color(white: 0.3))
                        .clipShape(Circle())
                    
                }
                Button(action:{
                    result = result + "÷"
                    input = ""
                }){
                    Text("÷").font(.title)
                        .foregroundColor(.white)
                        .frame(width: 95, height: 95)
                        .background(.orange)
                        .clipShape(Circle())
                    
                }

            }
            HStack(spacing: 5){
                Button(action:{
                    result = result + "7"
                    input = ""
                }){
                    Text("7").font(.title)
                        .foregroundColor(.white)
                        .frame(width: 95, height: 95)
                        .background(Color(white: 0.2))
                        .clipShape(Circle())
                    
                }
                Button(action:{
                    result = result + "8"
                    input = ""

                }){
                    Text("8").font(.title)
                        .foregroundColor(.white)
                        .frame(width: 95, height: 95)
                        .background(Color(white: 0.2))
                        .clipShape(Circle())
                    
                }
                Button(action:{
                    result = result + "9"
                    input = ""

                }){
                    Text("9").font(.title)
                        .foregroundColor(.white)
                        .frame(width: 95, height: 95)
                        .background(Color(white: 0.2))
                        .clipShape(Circle())
                    
                }
                Button(action:{
                    result = result + "x"
                    input = ""
                }){
                    Text("x").font(.title)
                        .foregroundColor(.white)
                        .frame(width: 95, height: 95)
                        .background(.orange)
                        .clipShape(Circle())
                    
                }

            }
            HStack(spacing: 5){
                Button(action:{
                    result = result + "4"
                    input = ""

                }){
                    Text("4").font(.title)
                        .foregroundColor(.white)
                        .frame(width: 95, height: 95)
                        .background(Color(white: 0.2))
                        .clipShape(Circle())
                    
                }
                Button(action:{
                    result = result + "5"
                    input = ""

                }){
                    Text("5").font(.title)
                        .foregroundColor(.white)
                        .frame(width: 95, height: 95)
                        .background(Color(white: 0.2))
                        .clipShape(Circle())
                    
                }
                Button(action:{
                    result = result + "6"
                    input = ""

                }){
                    Text("6").font(.title)
                        .foregroundColor(.white)
                        .frame(width: 95, height: 95)
                        .background(Color(white: 0.2))
                        .clipShape(Circle())
                    
                }
                Button(action:{
                    result = result + "-"
                    input = ""

                }){
                    Text("-").font(.title)
                        .foregroundColor(.white)
                        .frame(width: 95, height: 95)
                        .background(.orange)
                        .clipShape(Circle())
                    
                }

            }
            HStack(spacing: 5){
                Button(action:{
                    result = result + "1"
                    input = ""

                }){
                    Text("1").font(.title)
                        .foregroundColor(.white)
                        .frame(width: 95, height: 95)
                        .background(Color(white: 0.2))
                        .clipShape(Circle())
                    
                }
                Button(action:{
                    result = result + "2"
                    input = ""

                }){
                    Text("2").font(.title)
                        .foregroundColor(.white)
                        .frame(width: 95, height: 95)
                        .background(Color(white: 0.2))
                        .clipShape(Circle())
                    
                }
                Button(action:{
                    result = result + "3"
                    input = ""

                }){
                    Text("3").font(.title)
                        .foregroundColor(.white)
                        .frame(width: 95, height: 95)
                        .background(Color(white: 0.2))
                        .clipShape(Circle())
                    
                }
                Button(action:{
                    result = result + "+"
                    input = ""

                }){
                    Text("+").font(.title)
                        .foregroundColor(.white)
                        .frame(width: 95, height: 95)
                        .background(.orange)
                        .clipShape(Circle())
                    
                }

            }
            HStack(spacing: 5){
                Button(action:{
                    input = ""
                    result = result + "*-1"
                    result = replace(input: result)
                    result = calculate(input: result)
                }){
                    Text("-/+").font(.title)
                        .foregroundColor(.white)
                        .frame(width: 95, height: 95)
                        .background(Color(white: 0.2))
                        .clipShape(Circle())
                    
                }
                Button(action:{
                    result = result + "0"
                    input = ""
                }){
                    Text("0").font(.title)
                        .foregroundColor(.white)
                        .frame(width: 95, height: 95)
                        .background(Color(white: 0.2))
                        .clipShape(Circle())
                    
                }
                Button(action:{
                    result = result + "."
                    input = ""
                }){
                    Text(".").font(.title)
                        .foregroundColor(.white)
                        .frame(width: 95, height: 95)
                        .background(Color(white: 0.2))
                        .clipShape(Circle())
                    
                }
                Button(action:{
                    input = result
                    let expression = replace(input: result)
                    result = calculate(input: expression)
                    
                    
                }){
                    Text("=").font(.title)
                        .foregroundColor(.white)
                        .frame(width: 95, height: 95)
                        .background(.orange)
                        .clipShape(Circle())
                    
                }
                
                

            }
            TextField("", text: $input1)
                .multilineTextAlignment(.trailing)
                .font(.system(size: 60))
                .frame(width: 300, height: 20)
                .foregroundStyle(Color.white)
        }.frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color.black)
            .ignoresSafeArea()


        }

}


    

#Preview {
    ContentView()
        .modelContainer(for: Item.self, inMemory: true)
}


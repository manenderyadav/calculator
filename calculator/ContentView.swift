//
//  ContentView.swift
//  calculator
//
//  Created by MANENDER on 21/09/25.
//

import SwiftUI

struct ContentView: View {
    @State var display="0"
    @State var operatorpressed:String? = nil
    @State var storingnums:Double? = nil
    @State var istyping:Bool = false
    
    let buttons: [[String]] = [
        ["7", "8", "9", "%"],
        ["4", "5", "6", "*"],
        ["1", "2", "3", "−"],
        ["0", ".", "=", "+"]
    ]
    var body: some View{
        VStack(spacing: 12) {
            Spacer()
            
            // Display
            HStack {
                Spacer()
                Text(display)
                    .font(.largeTitle)
                    .padding()
            }
            ForEach(buttons, id: \.self){ row in
                HStack(spacing: 20){
                    ForEach(row , id: \.self){ button in
                        Button(action : {
                            self.buttontaped(button)
                        }){
                            Text(button).font(.title)
                                .frame(width: 80, height: 80)
                                .background(Color.red.opacity(0.2))
                                .cornerRadius(30)
                        }
                        
                    }
                }
            }
        }
    }
    func buttontaped(_ symbol: String){
        switch symbol{
        case "0"..."9",".":
            if(istyping){
                display+=symbol
            }
            else{
                display=symbol
                istyping=true
            }
        case "+","-","*","%":
            storingnums = Double(display)
            operatorpressed = symbol
            istyping = false
            
        case "=":
            if let first=storingnums , let opp=operatorpressed,let sec = Double(display){
                switch opp {
                case "+": display=String(first + sec)
                case "-": display=String(first - sec)
                case "*": display=String(first * sec)
                case "%": if sec == 0 {display = "error"}
                    else{
                        display = String(first / sec )
                    }
                default : break
                }
                
                istyping=false
                storingnums=nil
                operatorpressed=nil
            }
        default:
            break
        }
        
    }
    
    
}
#Preview {
    ContentView()
}

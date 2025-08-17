import SwiftUI

struct BarGraphView: View {
    var isWeekView: Bool
    
    var body: some View {
        ZStack {
            // background of graph
            RoundedRectangle(cornerRadius: 18)
                .frame(width: 330, height: 320)
                .foregroundColor(Color.gray.opacity(0.3))
            
            VStack {
                HStack{
                    if isWeekView {
                        VStack(alignment: .leading) {
                            Text("week's focus")
                                .font(Font.custom("Jua-Regular", size: 18))
                                .foregroundStyle(Color.black.opacity(0.6))
                            
                            Text("8h 27m")
                                .font(Font.custom("Jua-Regular", size: 28))
                                .foregroundStyle(.black)
                            
                        }//VStack
                        
                    } else {
                        VStack(alignment: .leading) {
                            Text("today's focus")
                                .font(Font.custom("Jua-Regular", size: 18))
                                .foregroundStyle(Color.black.opacity(0.6))
                            
                            Text("5h 29m")
                                .font(Font.custom("Jua-Regular", size: 28))
                                .foregroundStyle(.black)
                            
                        }//VStack
                    }//if/else
                    
                    Spacer()
                    
                    VStack(alignment: .leading) {
                        Text("total focus")
                            .font(Font.custom("Jua-Regular", size: 18))
                            .foregroundStyle(Color.black.opacity(0.6))
                        
                        Text("90h 43m")
                            .font(Font.custom("Jua-Regular", size: 28))
                            .foregroundStyle(.black)
                    }//VStack
                }//HStack
                .padding(.bottom, 10)
                .padding(.horizontal, 20)
                .frame(width: 310)
                
                
                HStack(alignment: .bottom, spacing: 0) {
                    let weekBars = [
                        (height: 140.0, label: "s"),
                        (height: 100.0, label: "m"),
                        (height: 110.0, label: "t"),
                        (height: 100.0, label: "w"),
                        (height: 40.0, label: "t"),
                        (height: 10.0, label: "f"),
                        (height: 80.0, label: "s")
                    ]
                    
                    let dayBars = [
                        (height: 60.0, label: "12 am"),
                        (height: 1.0, label: "6 am"),
                        (height: 80.0, label: "12 pm"),
                        (height: 10.0, label: "6 pm")
                    ]
                    
                    let bars = isWeekView ? weekBars : dayBars
                    
                    if isWeekView {
                        ForEach(0..<bars.count, id: \.self) { i in
                            VStack(alignment: .leading) {
                                Spacer()
                                
                                Rectangle()
                                    .fill(Color.white)
                                    .frame(width: 30, height: bars[i].height)
                
                                Text(bars[i].label)
                                    .font(Font.custom("Jua-Regular", size: 16))
                            }
                            .frame(width: 30, height: 200)
                            .padding(.horizontal, 5)
                            
                            // dividers between bars
                            if i < bars.count - 1 {
                                Rectangle()
                                    .fill(Color.black.opacity(0.2))
                                    .frame(width: 1, height: 200)
                            }//if i
                        }//ForEach
                        
                    } else {
                        ForEach(0..<bars.count, id: \.self) { i in
                            VStack(alignment: .leading) {
                                Spacer()
                                
                                Rectangle()
                                    .fill(Color.white)
                                    .frame(width: 45, height: bars[i].height)
                
                                Text(bars[i].label)
                                    .font(Font.custom("Jua-Regular", size: 16))
                            }
                            .frame(width: 60, height: 200)
                            .padding(.horizontal, 5)
                            
                            // dividers between bars
                            if i < bars.count - 1 {
                                Rectangle()
                                    .fill(Color.black.opacity(0.2))
                                    .frame(width: 1, height: 200)
                            }//if i
                        }//ForEach
                    }//if/else
                }//HStack
            }//VStack
            .padding(.horizontal)
            
        }//ZStack
        
    }//body
}//View

#Preview {
    BarGraphView(isWeekView: false)
}


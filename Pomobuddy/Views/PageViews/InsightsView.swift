import SwiftUI

struct InsightsView: View {
    @State private var isWeekView = true
    
    var body: some View {
        ScrollView {
            VStack {
                HStack(spacing: 4) {
                    Image("tomato-checkmark")
                        .resizable()
                        .frame(width: 105, height: 90)
                    
                    VStack(alignment: .leading, spacing: 0) {
                        Text("16")
                            .font(Font.custom("Jua-Regular", size: 55))
                        
                        Text("day streak!")
                            .font(Font.custom("Jua-Regular", size: 20))
                    }//VStack
                }//HStack
                .padding(.vertical, 20)
                
                Text("longest streak: 16")
                    .font(Font.custom("Jua-Regular", size: 15))
                    .foregroundStyle(.gray)

            }//VStack
            .padding(.vertical, 30)
            .padding(.horizontal)
            
            VStack {
                HStack {
                    Text("week")
                        .font(Font.custom("Jua-Regular", size: 20))
                        .foregroundColor(isWeekView ? .black : .gray)
                        .frame(maxWidth: 50)
                    
                    Text("day")
                        .font(Font.custom("Jua-Regular", size: 20))
                        .foregroundColor(isWeekView ? .gray : .black)
                        .frame(maxWidth: 50)
                }
                .padding()
                .background(
                    Capsule()
                        .fill(Color.gray.opacity(0.2))
                )
                .overlay(
                    // Move the highlight slider
                    Capsule()
                        .fill(Color.gray.opacity(0.2))
                        .frame(width: 65, height: 40)
                        .offset(x: isWeekView ? -30 : 30)
                        .animation(.easeInOut(duration: 0.3), value: isWeekView)
                        
                )
                .onTapGesture {
                    // Toggle between "Day" and "Week" on tap
                    isWeekView.toggle()
                }
                .cornerRadius(20)
                .padding(.horizontal)
                
                BarGraphView(isWeekView: isWeekView)
                    .padding()
            }//VStack
            .padding()
            
            VStack(alignment: .leading, spacing: 10) {
                Text("completed tasks")
                    .font(Font.custom("Jua-Regular", size: 20))
                
                Divider()
                    .padding(.bottom, 5)
                
                HStack {
                    Image(systemName: "checkmark.circle.fill")
                        .foregroundColor(.gray)
                    Text("project 1")
                        .strikethrough()
                        .foregroundColor(.black)
                }//HStack
                .padding()
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(Color.gray.opacity(0.2))
                .cornerRadius(10)
                
                HStack {
                    Image(systemName: "checkmark.circle.fill")
                        .foregroundColor(.gray)
                    Text("project 2")
                        .strikethrough()
                        .foregroundColor(.black)
                }//HStack
                .padding()
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(Color.gray.opacity(0.2))
                .cornerRadius(10)
                
                HStack {
                    Image(systemName: "checkmark.circle.fill")
                        .foregroundColor(.gray)
                    Text("project 3")
                        .strikethrough()
                        .foregroundColor(.black)
                }//HStack
                .padding()
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(Color.gray.opacity(0.2))
                .cornerRadius(10)
            }
            .padding()
            
        }//VStack
        
    }//body
}//View

#Preview {
    InsightsView()
}

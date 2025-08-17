import SwiftUI

struct TaskListView: View {
    @State private var taskList: [Task] = []
    @State private var newTaskName: String = ""
    @State private var isAddingTask: Bool = false
    @State private var editingTaskID: UUID? = nil
    @State private var editedTaskName: String = ""

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Spacer()
                .frame(height: 20)
            
            Text("tasks")
                .font(Font.custom("Jua-Regular", size: 20))
            
            Divider()
                .padding(.bottom, 5)
           
            ForEach(taskList) { task in
                HStack {
                    Button {
                        if let index = taskList.firstIndex(where: { $0.id == task.id }) {
                            taskList[index].isCompleted.toggle()
                        }//if let
                    } label: {
                        Image(systemName: task.isCompleted ? "checkmark.circle.fill" : "circle")
                            .foregroundColor(.gray)
                    }//Button
                    
                    if editingTaskID == task.id {
                        VStack {
                            TextField("Edit task", text: $editedTaskName)
                                .textFieldStyle(RoundedBorderTextFieldStyle())
                                .font(.system(.body, design: .rounded))
                                .frame(maxWidth: .infinity)
                            
                            HStack {
                                Button {
                                    if let index = taskList.firstIndex(where: { $0.id == task.id }) {
                                        taskList[index].name = editedTaskName
                                        editingTaskID = nil
                                    }//if let
                                } label: {
                                    HStack {
                                        ZStack {
                                            RoundedRectangle(cornerRadius: 5)
                                                .frame(width: 60, height: 30)
                                                .foregroundStyle(Color(red: 0.1, green: 0.1, blue: 0.1))
                                            
                                            Text("save")
                                                .font(.system(.body, design: .rounded))
                                                .fontWeight(.medium)
                                                .foregroundColor(.white)
                                        }//ZStack
                                    }//HStack
                                    .padding(.top, 10)
                                    .frame(maxWidth: .infinity, alignment: .trailing)
                                    
                                }//Button
                                .font(.system(size: 14))
                            }//HStack
                        }//VStack
                        
                    } else {
                        Text(task.name)
                            .strikethrough(task.isCompleted)
                            .foregroundColor(.black)
                        
                        Spacer()
                        
                        Menu {
                            // edit button
                            Button("edit") {
                                editingTaskID = task.id
                                editedTaskName = task.name
                            }//Button
                            
                            // delete button
                            Button("delete") {
                                if let index = taskList.firstIndex(where: { $0.id == task.id }) {
                                    taskList.remove(at: index)
                                }//if let
                            }//Button
                        } label: {
                            Image(systemName: "ellipsis")
                                .rotationEffect(.degrees(90))
                                .padding(.horizontal)
                                .foregroundStyle(.black)
                            
                        }//Menu
                    }//if/else
                }//HStack
                .padding()
                .background(Color.white)
                .cornerRadius(10)
                .shadow(radius: 2)
                
            }//ForEach
      
        
            if isAddingTask {
                VStack {
                    TextField("what are you working on?", text: $newTaskName)
                        .padding(.top)
                        .textFieldStyle(RoundedBorderTextFieldStyle())
                        .font(.system(.body, design: .rounded))
                        .fontWeight(.medium)
                    
                    HStack {
                        // cancel button
                        Button {
                            newTaskName = ""
                            isAddingTask = false //hide input view
                        } label: {
                            Text("cancel")
                                .font(.system(.body, design: .rounded))
                                .fontWeight(.medium)
                                .foregroundColor(.gray)
                            
                        }//Button
                        .padding(.trailing, 8)
                        
                        // save button
                        Button {
                            if !newTaskName.isEmpty {
                                taskList.append(Task(name: newTaskName))
                                newTaskName = "" //clear input field
                            }//if
                            isAddingTask = false //hide input view
                        } label: {
                            ZStack {
                                RoundedRectangle(cornerRadius: 5)
                                    .frame(width: 60, height: 30)
                                    .foregroundStyle(Color(red: 0.1, green: 0.1, blue: 0.1))
                                
                                Text("save")
                                    .font(.system(.body, design: .rounded))
                                    .fontWeight(.medium)
                                    .foregroundColor(.white)
                                
                            }//ZStack
                        }//Button
                    }//HStack
                    .padding(.vertical, 10)
                    .frame(maxWidth: .infinity, alignment: .trailing)
                    
                }//VStack
                .padding(.vertical, 5)
                .padding(.horizontal, 10)
                .background(Color.white)
                .cornerRadius(10)
                .shadow(radius: 2)
                
            } else {
                Button {
                    isAddingTask.toggle()
                } label: {
                    ZStack {
                        RoundedRectangle(cornerRadius: 10)
                            .frame(height: 70)
                            .foregroundStyle(.gray)
                            .opacity(0.3)
                        
                        HStack {
                            Image(systemName: "plus.circle.fill")
                                .foregroundStyle(.gray)
                            
                            Text("add task")
                                .font(Font.custom("Jua-Regular", size: 20))
                                .foregroundStyle(.gray)
                        }//HStack
                        .frame(maxWidth: .infinity)
                        
                    }//ZStack
                }//Button
            }//if isAddingTask
        }//VStack
        .padding(20)
        
    }//body
}//View

#Preview {
    TaskListView()
}

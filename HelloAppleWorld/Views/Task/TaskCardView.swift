//
//  TaskCardView.swift
//  HelloAppleWorld
//
//  Created by 이은지 on 3/30/26.
//

import SwiftUI

struct TaskCardView: View {
    @Binding var task: Task
    
    let onTap: () -> Void
    
    var body: some View {
        VStack(alignment: .leading, spacing: 15) {
            HStack {
                Button(action: {
                    task.isDone.toggle()
                }) {
                    Image(systemName: task.isDone ? "checkmark.square.fill" : "square")
                        .foregroundStyle(task.isDone ? .green : .primary)
                }
                
                Text(task.title)
                    .font(.title3.bold())
                    .strikethrough(task.isDone, color: .primary)
                
                Spacer()
            }
            
            HStack(spacing: 10) {
                ForEach(task.labels, id: \.self) { label in
                    Text(label)
                        .padding(.horizontal, 10)
                        .padding(.vertical, 5)
                        .background(
                            RoundedRectangle(cornerRadius: 8)
                                .fill(.blue)
                        )
                        .foregroundStyle(.white)
                        .font(.caption.bold())
                }
            }
            
            Text(task.content)
            
            HStack(alignment: .center, spacing: 10) {
                Spacer()
                
                Button(action: {
                    task.isStarred.toggle()
                }) {
                    Image(systemName: task.isStarred ? "bookmark.fill" : "bookmark")
                        .foregroundStyle(task.isStarred ? .yellow : .primary)
                }
            }
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 10, style: .continuous)
                .fill(.background)
                .shadow(color: .black.opacity(0.1), radius: 10, x: 0, y: 2)
        )
        .onTapGesture {
            onTap()
        }
    }
}

//#Preview {
//    TaskCardView(task: .constant(Task(title: "운동하기", labels: ["운동", "건강"], content: "오늘은 30분만 달려보자!", isDone: false, isStarred: true)))
//}

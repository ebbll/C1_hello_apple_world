//
//  TaskCardView.swift
//  HelloAppleWorld
//
//  Created by 이은지 on 3/30/26.
//

import SwiftUI

struct TaskCardView: View {
    @Binding var task: Task
    
    var body: some View {
        // TODO - Group, GroupBox, Section 중 뭘 쓰는 게 좋을까?
        VStack(alignment: .leading) {
            Label(task.title, systemImage: "wand.and.stars")
                .font(.title3.bold())
            
            HStack(spacing: 20) {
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
            
            HStack {
                Spacer()
                
//                Toggle(task.isDone ? "완료" : "완료하기", isOn: $task.isDone)
//                    .toggleStyle(.button)
//                Toggle("즐겨찾기", isOn: $task.isStarred)
//                    .toggleStyle(.button)
                
                // TODO - Toggle 대신 Image로 바꿔도 되는 걸까?
                Image(systemName: task.isDone ? "checkmark.square.fill" : "square")
                    .onTapGesture {
                        task.isDone.toggle()
                    }
                    .foregroundStyle(task.isDone ? .green : .primary)
                    .font(Font.title2.bold())

                Image(systemName: task.isStarred ? "star.fill" : "star")
                    .onTapGesture {
                        task.isStarred.toggle()
                    }
                    .foregroundStyle(task.isStarred ? .yellow : .primary)
                    .font(Font.title2.bold())
            }
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 10, style: .continuous)
                .fill(.background)
                .shadow(color: .black.opacity(0.1), radius: 5, x: 0, y: 2)
        )
    }
}

//#Preview {
//    TaskCardView()
//}

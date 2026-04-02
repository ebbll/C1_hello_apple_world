//
//  TotalTaskView.swift
//  HelloAppleWorld
//
//  Created by 이은지 on 3/30/26.
//

import SwiftUI

struct TotalTaskView: View {
    @Binding var tasks: [Task]
    let filter: TaskFilter

    private var filteredTaskIndices: [Int] {
        tasks.indices.filter { index in
            switch filter {
            case .all:
                return true
            case .done:
                return tasks[index].isDone
            case .starred:
                return tasks[index].isStarred
            }
        }
    }
    
    var body: some View {
        Group {
            if filteredTaskIndices.isEmpty {
                ContentUnavailableView(
                    filter == .starred ? "북마크한 할 일이 없어요." : "표시할 할 일이 없어요.",
                    systemImage: (filter == .starred ? "bookmark" : "checklist")
                )
            } else {
                ScrollView {
                    VStack(spacing: 30) {
                        ForEach(filteredTaskIndices, id: \.self) { index in
                            TaskCardView(task: $tasks[index])
                        }
                    }
                    .padding(.horizontal, 10)
                }
                .scrollIndicators(.hidden)
                .padding(.horizontal, 15)
            }
        }
    }
}

//#Preview {
//    TotalTaskView()
//}

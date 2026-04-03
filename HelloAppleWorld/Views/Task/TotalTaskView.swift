//
//  TotalTaskView.swift
//  HelloAppleWorld
//
//  Created by 이은지 on 3/30/26.
//

import SwiftUI

struct TotalTaskView: View {
    @State private var selectedTaskIndex: Int?
    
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
        if filteredTaskIndices.isEmpty {
            ContentUnavailableView(
                filter == .starred ? "북마크한 할 일이 없어요." : "표시할 할 일이 없어요.",
                systemImage: (filter == .starred ? "bookmark" : "checklist")
            )
        } else {
            ScrollView {
                VStack(spacing: 30) {
                    ForEach(filteredTaskIndices, id: \.self) { index in
                        TaskCardView(task: $tasks[index]) {
                            selectedTaskIndex = index
                        }
                    }
                }
                .padding(.horizontal, 10)
                .padding(.vertical, 10)
            }
            .scrollClipDisabled()
            .scrollIndicators(.hidden)
            .padding(.horizontal, 15)
            .sheet(
                isPresented: Binding(
                    get: { selectedTaskIndex != nil },
                    set: { isPresented in
                        if !isPresented {
                            selectedTaskIndex = nil
                        }
                    }
                )
            ) {
                if let selectedTaskIndex {
                    VStack(spacing: 20) {
                        Text(tasks[selectedTaskIndex].title)
                            .font(.title.bold())
                            .padding(.vertical, 20)
                        
                        Text(tasks[selectedTaskIndex].content)
                            .font(.title3)
                            .frame(maxWidth: .infinity, alignment: .leading)
                        
                        Text(tasks[selectedTaskIndex].detail)
                            .font(.title3)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .padding(.bottom, 20)
                        
                        HStack {
                            Image(systemName: "location.fill")
                            Text(tasks[selectedTaskIndex].location)
                        }
                        
                        Spacer()
                        
                        Button("닫기") {
                            self.selectedTaskIndex = nil
                        }
                    }
                    .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
                    .padding()
                    .presentationDetents([.medium])
                }
            }
        }
    }
}

//#Preview {
//    TotalTaskView()
//}

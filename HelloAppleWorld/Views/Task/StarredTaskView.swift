//
//  StarredTaskView.swift
//  HelloAppleWorld
//
//  Created by 이은지 on 3/30/26.
//

import SwiftUI

struct StarredTaskView: View {
    @Binding var tasks: [Task]
    
    var body: some View {
        ScrollView {
            VStack(spacing: 30) {
                ForEach(tasks.indices, id: \.self) { index in
                    if tasks[index].isStarred {
                        TaskCardView(task: $tasks[index])
                    }
                }
            }
            .padding(.horizontal, 10)
        }
        .scrollIndicators(.hidden)
        .padding(.horizontal, 15)
    }
}

//#Preview {
//    StarredTaskView(tasks: Task)
//}

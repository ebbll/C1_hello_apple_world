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
            VStack(spacing: 20) {
                ForEach(tasks.indices, id: \.self) { index in
                    if tasks[index].isStarred {
                        TaskCardView(task: $tasks[index])
                    }
                }
            }
        }
        .padding(.horizontal)
    }
}

//#Preview {
//    StarredTaskView(tasks: Task)
//}

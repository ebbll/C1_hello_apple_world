//
//  ContentView.swift
//  HelloAppleWorld
//
//  Created by 이은지 on 3/27/26.
//

import SwiftUI

struct UserInfo {
    var nickname: String?
    var profileImage: Image?
}

struct Task {
//    var id: UUID = UUID()
    var title: String
    var labels: [String]
    var content: String
    var isDone: Bool
    var isStarred: Bool
//    var doneDate: Date? = nil
}

struct ContentView: View {
    @State var userInfo: UserInfo = UserInfo(nickname: "넵튠", profileImage: Image(systemName: "person.circle.fill"))
    
    @State var tasks: [Task] = [
        Task(title: "피그마 학생 플랜을 신청해 볼까요?", labels: ["툴", "학생 플랜"], content: "링크: https://www.figma.com/education/apply\n소요시간: 3일\n설명: 포스텍 학생증이 필요해요.", isDone: false, isStarred: true),
        Task(title: "Task 2", labels: ["시설", "포스텍"], content: "Buy groceries for the week.", isDone: true, isStarred: false),
        Task(title: "Task 3", labels: ["시설", "C5"], content: "Prepare presentation slides for Monday's meeting.", isDone: false, isStarred: false),
        Task(title: "Task 4", labels: ["할인", "포항"], content: "Schedule a doctor's appointment.", isDone: true, isStarred: true),
        Task(title: "Task 5", labels: ["아카데미", "필수"], content: "Practice guitar for 30 minutes.", isDone: false, isStarred: false)
    ]
    
    var body: some View {
        NavigationStack {
            VStack {
                HStack {
                    Text("로고'v'")
                        .font(.title)
                    
                    Spacer()
                    
                    // TODO - userInfo 연결
                    NavigationLink {
                        UserInfoView(userInfo: $userInfo)
                    } label : {
                        MyProfileView(userInfo: $userInfo)
                    }
                    .buttonStyle(.plain)
                }
            }
            .padding()
            
            TabView {
                Tab("전체보기", systemImage: "checklist.rtl") {
                    TotalTaskView(tasks: $tasks)
                }

                Tab("즐겨찾기", systemImage: "star.fill") {
                    StarredTaskView(tasks: $tasks)
                }
            }
        }
    }
}

#Preview {
    ContentView()
}

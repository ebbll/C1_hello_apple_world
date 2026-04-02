//
//  ContentView.swift
//  HelloAppleWorld
//
//  Created by 이은지 on 3/27/26.
//

import SwiftUI

enum TaskFilter: String, CaseIterable, Identifiable {
    case all = "전체"
    case done = "완료한 일"
    case starred = "북마크"

    var id: Self { self }
}

struct UserInfo {
    var nickname: String
    var profileImage: String
}

struct Task {
//    var id: UUID = UUID()
//    var dueDate: Date? = nil
//    var doneDate: Date? = nil
    var title: String
    var labels: [String]
    var content: String
    var location: String?
    var isDone: Bool
    var isStarred: Bool
}

struct ContentView: View {
    @State var userInfo: UserInfo = UserInfo(nickname: "넵튠", profileImage: "Avatar")
    @State private var selectedFilter: TaskFilter = .all
    
    @State var tasks: [Task] = [
        Task(title: "임시출입증과 장비 수령하기", labels: ["아카데미 생활"], content: "아카데미에 도착하면 가장 먼저 들러야 할 곳이에요. 데스크 번호를 기억해두면 편리해요", location: "C5", isDone: false, isStarred: false),
        Task(title: "학생증 발급", labels: ["포스텍", "시설"], content: "학생증과 아이폰만 있으면 어디든 갈 수 있어요.", location: "학생회관", isDone: false, isStarred: false),
        Task(title: "피그마 학생 플랜", labels: ["툴", "학생 플랜"], content: "https://www.figma.com/education/apply\n증빙 자료로 포스텍 학생증이 필요해요.", isDone: false, isStarred: false),
        Task(title: "첫 세션 출석", labels: ["아카데미 생활"], content: "커피머신을 사용해 볼까요?", isDone: false, isStarred: false),
        Task(title: "포항사랑카드 발급", labels: ["포항", "할인"], content: "포항으로 주소지를 이전한 사람만 발급받을 수 있어요.", isDone: false, isStarred: false),
        Task(title: "의무식 신청", labels: ["포스텍", "학생 복지"], content: "매달 말 잇츠미 어플에서 신청해요. 자세한 내용은 교내회보에 있어요.", isDone: false, isStarred: false)
    ]
    
    func calculateProgress() -> Double {
        let doneTasks = tasks.filter { $0.isDone }.count
        return Double(doneTasks) / Double(tasks.count)
    }
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 20) {
                VStack {
                    HStack {
                        Text("하쉽지않구마")
                            .font(.title)
                        
                        Spacer()
                        
                        NavigationLink {
                            UserInfoView(userInfo: $userInfo, progress: .constant(calculateProgress()))
                        } label : {
                            MyProfileView(userInfo: $userInfo)
                        }
                        .buttonStyle(.plain)
                    }
                }
                .padding(.horizontal)
                .padding(.top)

                Picker("할 일 필터", selection: $selectedFilter) {
                    ForEach(TaskFilter.allCases) { filter in
                        Text(filter.rawValue).tag(filter)
                    }
                }
                .pickerStyle(.segmented)
                .padding(.horizontal, 50)

                TotalTaskView(tasks: $tasks, filter: selectedFilter)
            }
        }
    }
}

#Preview {
    ContentView()
}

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
    var detail: String
    var location: String
    var isDone: Bool
    var isStarred: Bool
}

struct ContentView: View {
    @State var userInfo: UserInfo = UserInfo(nickname: "넵튠", profileImage: "Avatar")
    @State private var selectedFilter: TaskFilter = .all
    
    @State var tasks: [Task] = [
        Task(title: "임시출입증과 장비 수령", labels: ["아카데미 생활"], content: "아카데미에 도착하면 가장 먼저 들러야 할 곳이에요.", detail: "데스크 번호를 기억해두면 편리해요. 장비 세팅 가이드는 아카데미 노션 페이지에서 확인할 수 있어요.", location: "C5", isDone: false, isStarred: false),
        Task(title: "첫 세션 출석", labels: ["아카데미 생활"], content: "아카데미 첫 시작을 축하해요!", detail: "오늘은 아카데미 공간을 둘러보고, 1년 동안 함께할 러너들을 만나봐요.", location: "C5 누리랩", isDone: false, isStarred: false),
        Task(title: "학생증 발급", labels: ["포스텍", "시설"], content: "학생증과 아이폰만 있으면 학교 어디든 갈 수 있어요.", detail: "아카데미 노션 페이지에서 신청 방법을 확인할 수 있어요.", location: "학생회관", isDone: false, isStarred: false),
        Task(title: "Figma 학생 플랜 신청", labels: ["툴", "학생 플랜"], content: "Figma의 다양한 도구들을 1년 동안 학생 플랜으로 이용할 수 있어요.", detail: "증빙 자료로 포스텍 학생증이 필요해요. 최대 3일 정도 소요될 수 있어요.", location: "https://www.figma.com/education/apply", isDone: false, isStarred: false),
        Task(title: "포항사랑카드 발급", labels: ["포항", "할인"], content: "포항으로 주소지를 이전한 사람만 발급받을 수 있어요.", detail: "포항 지역에서 사용할 수 있는 금액권이에요. 자세한 내용은 포항사랑카드 홈페이지에서 확인할 수 있어요.", location:"포항사랑카드 홈페이지", isDone: false, isStarred: false),
        Task(title: "의무식 신청", labels: ["포스텍", "학생 복지"], content: "매달 말 잇츠미 어플에서 신청해요.", detail: "일정, 가격 등 자세한 내용은 교내회보와 잇츠미 어플에서 확인할 수 있어요.", location: "잇츠미 어플", isDone: false, isStarred: false)
    ]
    
    func calculateProgress() -> Double {
        let doneTasks = tasks.filter { $0.isDone }.count
        return Double(doneTasks) / Double(tasks.count)
    }
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 20) {
                VStack(spacing: 20) {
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
                    
                    Picker("할 일 필터", selection: $selectedFilter) {
                        ForEach(TaskFilter.allCases) { filter in
                            Text(filter.rawValue).tag(filter)
                        }
                    }
                    .pickerStyle(.segmented)
                    .padding(.horizontal, 50)
                }
                .padding(.horizontal)
                .padding(.top)
                .padding(.bottom, 8)
                .background(Color(.systemBackground))
                .zIndex(1)

                TotalTaskView(tasks: $tasks, filter: selectedFilter)
            }
            .background(Color(.systemBackground))
        }
    }
}

#Preview {
    ContentView()
}

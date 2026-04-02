//
//  ContentView.swift
//  HelloAppleWorld
//
//  Created by 이은지 on 3/27/26.
//

import SwiftUI

struct UserInfo {
    var nickname: String
    var profileImage: String
}

struct Task {
//    var id: UUID = UUID()
//    var doneDate: Date? = nil
    var title: String
    var labels: [String]
    var content: String
    var isDone: Bool
    var isStarred: Bool
}

struct ContentView: View {
    @State var userInfo: UserInfo = UserInfo(nickname: "넵튠", profileImage: "Avatar")
    
    @State var tasks: [Task] = [
        Task(title: "임시출입증과 장비 수령하기", labels: ["아카데미"], content: "아카데미에 도착하면 가장 먼저 들러야 할 곳이에요. 데스크 번호를 기억해두면 편리해요", isDone: true, isStarred: false),
        Task(title: "학생증 발급", labels: ["포스텍", "시설"], content: "학생증과 아이폰만 있으면 어디든 갈 수 있어요.", isDone: true, isStarred: false),
        Task(title: "피그마 학생 플랜", labels: ["툴", "학생 플랜"], content: "https://www.figma.com/education/apply\n포스텍 학생증이 필요해요.", isDone: false, isStarred: true),
        Task(title: "첫 세션 출석", labels: ["아카데미"], content: "커피머신을 사용해 볼까요?", isDone: false, isStarred: false),
        Task(title: "포항사랑카드 발급", labels: ["포항", "할인"], content: "포항으로 주소지를 이전한 사람만 발급받을 수 있어요.", isDone: true, isStarred: true),
        Task(title: "의무식 신청", labels: ["포스텍", "학생 복지"], content: "매달 말 잇츠미 어플에서 신청해요. 자세한 내용은 교내회보에 있어요.", isDone: false, isStarred: false)
    ]
    
    var body: some View {
        NavigationStack {
            VStack {
                HStack {
                    Text("하쉽지않구마")
                        .font(.title)
                    
                    Spacer()
                    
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

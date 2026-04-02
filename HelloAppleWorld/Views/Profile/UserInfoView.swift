//
//  UserInfoView.swift
//  HelloAppleWorld
//
//  Created by 이은지 on 3/30/26.
//

import SwiftUI

struct UserInfoView: View {
    @Binding var userInfo: UserInfo
    @Binding var progress: Double
    
    var body: some View {
        VStack {
            VStack(spacing: 10) {
                Image(userInfo.profileImage)
                    .resizable()
                    .frame(width: 160, height: 160)
                    .clipShape(RoundedRectangle(cornerRadius: 100))
                
                Text(userInfo.nickname)
                    .font(.title.bold())
                
                Text("5기 러너")
            }
            .padding()
            
            VStack {
                Text("전체 목표 중 \(Int(progress * 100))% 달성했어요")
                    .font(.title2.bold())

                Text(progress < 1.0 ? "느림보 하마가 벅뚜벅뚜 걸어가는 중...🦛" : "완벽한 아카데미 적응을 축하해요! 🦛 🎉")
                    .font(.caption)

                ProgressView(value: progress)
                    .padding()
            }
            .padding()
        }
    }
}

#Preview {
    UserInfoView(userInfo: .constant(UserInfo(nickname: "이은지", profileImage: "Avatar")), progress: .constant(0.5))
}

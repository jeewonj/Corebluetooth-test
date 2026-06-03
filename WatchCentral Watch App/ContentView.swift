//
//  ContentView.swift
//  WatchCentral Watch App
//
//  Created by jeegarden on 5/28/26.
//

import SwiftUI

struct ContentView: View {
    
    @State private var model = WatchViewModel()
    @State private var manager : WatchCentralManager?
    
    var body: some View {
        VStack(spacing: 10) {
            HStack(spacing: 10) {
                Button("살리기") {
                    manager?.send(.save)
                }
                
                Button("죽이기") {
                    manager?.send(.kill)
                }
            }
            
            Button("Reconnect") {
                manager?.scan()
            }
        }
        .onAppear {
            if manager == nil {
                manager = WatchCentralManager(model: model)
                manager?.scan()
            }
        }
        //문제 핵심은 Watch 쪽에서 WatchCentralManager를 생성하지 않고 있어요.그래서 버튼을 눌러도 [line 19, 24]의 manager?.send(...)가 nil이라서 조용히 아무 일도 안 합니다.
    }
}


//#Preview {
//    ContentView()
//}

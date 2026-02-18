//
//  ChatPage.swift
//  ChatPrototype
//
//  Created by Pavan Kalyan Beemoju on 17/02/26.
//

import SwiftUI

struct ChatPage: View {
    var body: some View {
        VStack {
            Text("Knock Knock!")
                .padding()
                .background(.yellow, in: RoundedRectangle(cornerRadius: 10))
            Text("Who's there?")
                .padding()
                .background(.teal, in: RoundedRectangle(cornerRadius: 10))
        }
        .padding()
    }
}

#Preview {
    ChatPage()
}

//
//  SignInView.swift
//  Jiba Maps
//
//  Created by Akshay on 6/26/26.
//

import SwiftUI

struct SignInView: View {
    @State private var email = ""
    @State private var password = ""

    var body: some View {
        Form {
            Section("Account") {
                TextField("Email", text: $email)
                    .textContentType(.emailAddress)
                    .keyboardType(.emailAddress)
                    .textInputAutocapitalization(.never)
                    .autocorrectionDisabled()
                SecureField("Password", text: $password)
                    .textContentType(.password)
            }

            Section {
                Button {
                    // Authentication to be implemented.
                } label: {
                    Text("Sign In")
                        .frame(maxWidth: .infinity)
                }
                .disabled(email.isEmpty || password.isEmpty)
            }
        }
        .navigationTitle("Sign In")
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    NavigationStack {
        SignInView()
    }
}

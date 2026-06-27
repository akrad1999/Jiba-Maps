//
//  HomeView.swift
//  Jiba Maps
//
//  Created by Akshay on 6/26/26.
//

import SwiftUI

struct HomeView: View {
    var body: some View {
        NavigationStack {
            ZStack {
                LinearGradient(
                    colors: [Color(red: 0.10, green: 0.45, blue: 0.55), Color(red: 0.05, green: 0.20, blue: 0.35)],
                    startPoint: .top,
                    endPoint: .bottom
                )
                .ignoresSafeArea()

                VStack(spacing: 16) {
                    Spacer()

                    Image(systemName: "map.fill")
                        .font(.system(size: 72))
                        .foregroundStyle(.white)
                        .accessibilityHidden(true)

                    Text("Jiba Maps")
                        .font(.system(size: 44, weight: .bold, design: .rounded))
                        .foregroundStyle(.white)

                    Text("Explore the world around you")
                        .font(.headline)
                        .foregroundStyle(.white.opacity(0.85))

                    Spacer()

                    VStack(spacing: 16) {
                        NavigationLink {
                            SignInView()
                        } label: {
                            Text("Sign In")
                                .font(.headline)
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(.white)
                                .foregroundStyle(Color(red: 0.05, green: 0.20, blue: 0.35))
                                .clipShape(RoundedRectangle(cornerRadius: 14))
                        }

                        NavigationLink {
                            RegisterView()
                        } label: {
                            Text("Register")
                                .font(.headline)
                                .frame(maxWidth: .infinity)
                                .padding()
                                .overlay(
                                    RoundedRectangle(cornerRadius: 14)
                                        .stroke(.white, lineWidth: 2)
                                )
                                .foregroundStyle(.white)
                        }
                    }
                    .padding(.horizontal, 32)
                    .padding(.bottom, 48)
                }
            }
        }
    }
}

#Preview {
    HomeView()
}

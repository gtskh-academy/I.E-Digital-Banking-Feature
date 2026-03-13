//
//  LoginView.swift
//  TechXplore
//

import SwiftUI

struct LoginView: View {
    @State private var viewModel: LoginViewModel

    init(authService: AuthServiceProtocol) {
        _viewModel = State(initialValue: LoginViewModel(authService: authService))
    }

    var body: some View {
        ZStack {
            Color.bankBackground
                .ignoresSafeArea()

            ScrollView {
                VStack(spacing: 0) {
                    HStack {
                        Image(systemName: "line.3.horizontal")
                            .font(.title2)
                            .foregroundColor(Color.bankTextPrimary)
                            .frame(width: 44, height: 44)
                        Spacer()
                    }
                    .padding(.horizontal, 20)
                    .padding(.top, 8)

                    Text("Welcome")
                        .font(.largeTitle.bold())
                        .foregroundColor(Color.bankTextPrimary)
                        .padding(.top, 32)
                        .padding(.bottom, 40)

                    VStack(alignment: .leading, spacing: 12) {
                        authTextField(placeholder: "Username", text: $viewModel.username)
                            .onChange(of: viewModel.username) { _, _ in viewModel.clearErrors() }
                            .textContentType(.username)
                            .autocapitalization(.none)
                            .autocorrectionDisabled()

                        if let msg = viewModel.shortError(forFieldKey: "Email") {
                            Text(msg)
                                .font(.caption)
                                .foregroundColor(.red)
                        }

                        authTextField(placeholder: "Password", text: $viewModel.password, isSecure: true)
                            .onChange(of: viewModel.password) { _, _ in viewModel.clearErrors() }
                            .textContentType(.password)

                        if let msg = viewModel.shortError(forFieldKey: "Password") {
                            Text(msg)
                                .font(.caption)
                                .foregroundColor(.red)
                        }
                    }
                    .padding(.horizontal, 24)
                    .padding(.bottom, 16)

                    HStack(spacing: 10) {
                        Button {
                            viewModel.rememberMe.toggle()
                        } label: {
                            ZStack {
                                RoundedRectangle(cornerRadius: 4)
                                    .stroke(Color.bankTextSecondary, lineWidth: 1)
                                    .frame(width: 22, height: 22)
                                if viewModel.rememberMe {
                                    RoundedRectangle(cornerRadius: 4)
                                        .fill(Color.bankAccent)
                                        .frame(width: 22, height: 22)
                                    Image(systemName: "checkmark")
                                        .font(.caption.bold())
                                        .foregroundColor(.white)
                                }
                            }
                        }
                        .buttonStyle(.plain)

                        Text("Remember me")
                            .font(.body)
                            .foregroundColor(Color.bankTextPrimary)
                        Spacer()
                    }
                    .padding(.horizontal, 24)
                    .padding(.bottom, 24)

                    if let message = viewModel.errorMessage {
                        Text(message)
                            .font(.caption)
                            .foregroundColor(.red)
                            .multilineTextAlignment(.center)
                            .padding(.horizontal, 24)
                            .padding(.bottom, 10)
                    }

                    BankPrimaryButton(
                        title: "Login",
                        action: { Task { await viewModel.login() } },
                        isLoading: viewModel.isLoading
                    )
                    .padding(.horizontal, 24)
                    .padding(.bottom, 16)

                    Button("Username and password recovery.") {}
                        .font(.subheadline)
                        .foregroundColor(Color.bankAccent)
                        .buttonStyle(.plain)
                        .padding(.bottom, 32)
                }
            }
        }
        .preferredColorScheme(.dark)
    }

    private func authTextField(placeholder: String, text: Binding<String>, isSecure: Bool = false) -> some View {
        Group {
            if isSecure {
                SecureField(placeholder, text: text)
            } else {
                TextField(placeholder, text: text)
            }
        }
        .font(.body)
        .foregroundColor(Color.bankTextPrimary)
        .padding(.horizontal, 16)
        .padding(.vertical, 14)
        .background(Color.bankSurface)
        .overlay(
            RoundedRectangle(cornerRadius: 10)
                .stroke(Color.white.opacity(0.4), lineWidth: 1)
        )
        .clipShape(RoundedRectangle(cornerRadius: 10))
    }
}

#Preview {
    LoginView(authService: AuthService())
}

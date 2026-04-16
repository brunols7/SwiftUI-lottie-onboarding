//
//  ContentView.swift
//  OnboardingScreens
//
//  Created by Bruno Silva on 15/04/26.
//

import SwiftUI
import DotLottie

struct ContentView: View {
    
    @AppStorage("currentPage") var currentPage = 1
    
    var body: some View {
        if currentPage > totalPages {
            Home()
        }
        
        else {
            OnboardingScreen()
        }
    }
}

#Preview {
    ContentView()
}

// Home Screen
struct Home: View {
    
    @AppStorage("currentPage") var currentPage = 1
    
    var body: some View {
        VStack{
            Text("Welcome to Home Screen")
                .font(.title)
                .fontWeight(.heavy)
            
            Text("Do you want to go back?")
                .font(.body)
                .fontWeight(.medium)
            
            Button(action: {
                currentPage = 1
            }, label: {
                Text("Back")
                    .padding()
                    .padding(.horizontal, 16)
                    .background(Color("mainColor"))
                    .foregroundColor(.white)
                    .cornerRadius(12)
            })
            
        }
    }
}

// Onboarding Screens
struct OnboardingScreen: View {
    
    let cat1 = DotLottieAnimation(
            fileName: "cat_lottie",
            config: AnimationConfig(autoplay: true, loop: true)
        )
    let cat2 = DotLottieAnimation(
        fileName: "cat_in_box",
        config: AnimationConfig(autoplay: true, loop: true)
    )
    let cat3 = DotLottieAnimation(
        fileName: "cat_typing",
        config: AnimationConfig(autoplay: true, loop: true)
    )
    
    @AppStorage("currentPage") var currentPage = 1
    
    var body: some View {
        ZStack{
            
            if currentPage == 1 {
                OnboardingContentView(dotLottie: cat1, title: "Hello There", description: "Meet your creative space. A simple and friendly start to explore your portfolio.")
            }
            
            if currentPage == 2 {
                OnboardingContentView(dotLottie: cat2, title: "Stay Secure", description: "Your work and data are protected, so you can focus on what truly matters.")
            }
            
            if currentPage == 3 {
                OnboardingContentView(dotLottie: cat3, title: "Build Fast", description: "Start creating, organizing, and showcasing your projects with ease.")
            }
            
            
        }
    }
}

var totalPages = 3

struct OnboardingContentView: View {
    
    @AppStorage("currentPage") var currentPage = 1
    
    let dotLottie: DotLottieAnimation
    var title: String
    var description: String

    var body: some View {
        VStack{
            HStack{
                
                if currentPage == 1 {
                    Text("UI Onboarding")
                        .font(.title)
                        .fontWeight(.semibold)
                        .kerning(1.4)
                }
                
                else {
                    Button(action: {
                        currentPage -= 1
                    }, label:{
                        Image(systemName: "chevron.left")
                            .foregroundColor(.white)
                            .padding()
                            .background(Color.black.opacity(0.4))
                            .cornerRadius(10)
                    })
                }
                
                

                Spacer()

                Button(action: {
                    currentPage = 4
                }, label:{
                    Text("Skip")
                        .fontWeight(.semibold)
                        .kerning(1.2)
                })
            }
            .padding()
            .foregroundColor(.black)

            Spacer(minLength: 0)

            DotLottieView(dotLottie: dotLottie)
                .frame(width: 250, height: 300)
                .padding(.horizontal, 16)

            Spacer(minLength: 80)

            Text(title)
                .font(.largeTitle)
                .fontWeight(.bold)
                .kerning(1.2)
                .padding(.top)
                .padding(.bottom, 5)
                .foregroundColor(Color("mainColor"))

            Text(description)
                .font(.body)
                .fontWeight(.regular)
                .kerning(1.2)
                .padding([.leading, .trailing])
                .multilineTextAlignment(.center)

            Spacer(minLength: 0)

            Button(action: {
                if currentPage <= totalPages {
                    currentPage += 1
                } else {
                    currentPage = 1
                }
            }, label:{
                Text("Next")
                    .fontWeight(.semibold)
                    .frame(minWidth:0, maxWidth: .infinity)
                    .padding()
                    .foregroundColor(.white)
                    .background(Color("mainColor"))
                    .cornerRadius(40)
                    .padding(.horizontal, 16)
            })
        }
    }
}

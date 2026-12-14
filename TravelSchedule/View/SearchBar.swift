//
//  SearchBar.swift
//  SwiftUIProject
//

import SwiftUI

//MARK: - SearchBar

struct SearchBar: View {
    
    //MARK: - Environment properties
    
    @Environment(\.colorScheme) var colorScheme
    
    //MARK: - State properties
    
    @State var isSearching: Bool = false
    
    
    //MARK: - Binding properties
    
    @Binding var searchText: String
    
    
    //MARK: - Public properties
    
    var placeholder = "Введите запрос"
    
    //MARK: - Body
    
    var body: some View {
        HStack (spacing: 0) {
            HStack (spacing: 0) {
                HStack {
                    TextField("", text: $searchText, prompt: Text(placeholder).foregroundColor(.ypGrayIOS))
                        .font(.system(size: 17))
                        .padding(.leading, 8)
                        .autocorrectionDisabled(true)
                        .autocapitalization(.none)
                }
                .padding()
                .cornerRadius(16)
                .padding(.horizontal)
                .onTapGesture(perform: {
                    isSearching = true
                })
                .overlay(
                    HStack {
                        if colorScheme == .light {
                            Image(systemName: "magnifyingglass")
                                .resizable()
                                .frame(width: 17, height: 17)
                                .foregroundColor(searchText.count > 0 ? .ypBlackIOS : .ypGrayIOS)
                        }else {
                            Image(systemName: "magnifyingglass")
                                .resizable()
                                .frame(width: 17, height: 17)
                                .foregroundColor(searchText.count > 0 ? .ypWhiteIOS : .ypGrayIOS)
                            
                        }
                        Spacer()
                        if searchText.count > 0 {
                            Button(action: { searchText = "" }, label: {
                                Image(systemName: "xmark.circle.fill")
                                    .foregroundColor(.ypGrayIOS)
                                    .padding(.vertical)
                            })
                        }
                    }.padding(.horizontal, 10)
                        .foregroundColor(.ypGrayIOS)
                )
            }
            .frame(height: 37)
            .background(Color(red: 118.0/255, green: 118.0/255, blue: 128.0/255).opacity(0.12))
            .cornerRadius(10)
            
            if isSearching {
                Button(action: {
                    isSearching = false
                    searchText = ""
                    
                    UIApplication.shared.sendAction(#selector(UIResponder.resignFirstResponder), to: nil, from: nil, for: nil)
                    
                }, label: {
                    Text("Отмена")
                        .foregroundColor(.blue)
                        .padding(.leading, 14)
                })
            }
        }
        .frame(height: 37)
        .padding(.horizontal, 16)
    }
}

//
//  WebViewModel.swift
//  TravelSchedule
//
//  Created by Aleksey Kosichenko on 11.12.2026.
//


import SwiftUI
import WebKit

//MARK: - WebViewModel

struct WebViewService: UIViewRepresentable {
    
    
    //MARK: - Properties
    
    let url: URL?
    
    //MARK: - ObservedObjects
    
    @ObservedObject var webViewModel: WebViewModel
    
    //MARK: - Methods
    
    func makeUIView(context: Context) -> WKWebView {
        let webView = WKWebView()
        webView.navigationDelegate = webViewModel
        DispatchQueue.main.async {
            webViewModel.webView = webView
        }
        guard let url else {
            print("URL не найден")
            return webView}
        let request = URLRequest(url: url)
        webView.load(request)
        return webView
    }
    
    func updateUIView(_ view: WKWebView, context: Context) {
        guard let url else {
            print("URL не найден")
            return }
        let request = URLRequest(url: url)
        view.load(request)
    }
}

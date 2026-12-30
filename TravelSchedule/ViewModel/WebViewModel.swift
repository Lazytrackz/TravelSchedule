//
//  WebViewCoordinator.swift
//  TravelSchedule
//
//  Created by Aleksey Kosichenko on 12.12.2026.
//

import UIKit
import WebKit
import Combine

//MARK: - WebViewModel

@MainActor
final class WebViewModel: UIViewController, ObservableObject {
    
    //MARK: - Published properties
    
    @Published var webView: WKWebView?
    @Published var isLoading = false
    
    //MARK: - Init
    
    override func viewDidLoad() {
        super.viewDidLoad()
        webView?.navigationDelegate = self
    }
}

//MARK: - Extension

extension WebViewModel: WKNavigationDelegate {
    func webView(_ webView: WKWebView, didFinish navigation: WKNavigation!) {
        DispatchQueue.main.async {
            self.isLoading = true
        }
    }
}

//
//  WebViewCoordinator.swift
//  TravelSchedule
//
//  Created by Aleksey Kosichenko on 12.12.2026.
//

import UIKit
import WebKit

//MARK: - WebViewCoordinator

@Observable class WebViewCoordinator: UIViewController {
    
    //MARK: - Static properties
    
    static let shared = WebViewCoordinator()
    
    //MARK: - Properties
    
    var webView: WKWebView!
    var isLoading = false
    
    //MARK: - Init
    
    override func viewDidLoad() {
        super.viewDidLoad()
        webView?.navigationDelegate = self
    }
}

//MARK: - Extension

extension WebViewCoordinator: WKNavigationDelegate {
    func webView(_ webView: WKWebView, didFinish navigation: WKNavigation!) {
        DispatchQueue.main.async {
            self.isLoading = true
        }
    }
}

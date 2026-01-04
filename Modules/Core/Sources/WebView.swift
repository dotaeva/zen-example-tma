//
//  WebView.swift
//  Landmarks
//
//  Created by Alexandr Valíček on 02.01.2026.
//

import SwiftUI
import WebKit

public struct WebView: UIViewRepresentable {
    public let url: URL
    
    public func makeUIView(context: Context) -> WKWebView {
        return WKWebView()
    }
    
    public func updateUIView(_ webView: WKWebView, context: Context) {
        let request = URLRequest(url: url)
        webView.load(request)
    }
    
    public init(url: URL) {
        self.url = url
    }
}

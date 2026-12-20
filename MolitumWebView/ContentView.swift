import SwiftUI
import WebKit

struct ContentView: View {
    private let url = URL(string: "https://www.molitum.de/prod/appstart.php")!

    var body: some View {
        WebView(url: url)
    }
}

private struct WebView: UIViewRepresentable {
    let url: URL

    func makeUIView(context: Context) -> WKWebView {
        let webView = WKWebView()
        webView.load(URLRequest(url: url))
        return webView
    }

    func updateUIView(_ webView: WKWebView, context: Context) {}
}

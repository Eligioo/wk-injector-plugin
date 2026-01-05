import Foundation
import WebKit

@objc public class Injector: NSObject {
    @objc public func echo(_ value: String) -> String {
        print(value)
        return value
    }

    @objc public func injectScript(
        into webView: WKWebView,
        script: String,
        injectionTime: WKUserScriptInjectionTime,
        forMainFrameOnly: Bool,
        executeImmediately: Bool
    ) -> Bool {
        let userScript = WKUserScript(
            source: script,
            injectionTime: injectionTime,
            forMainFrameOnly: forMainFrameOnly
        )

        webView.configuration.userContentController.addUserScript(userScript)

        print("Script injected successfully at \(injectionTime == .atDocumentStart ? "document start" : "document end")")

        // If executeImmediately is true, also run the script now
        if executeImmediately {
            webView.evaluateJavaScript(script) { result, error in
                if let error = error {
                    print("Error executing script immediately: \(error)")
                } else {
                    print("Script executed immediately with result: \(String(describing: result))")
                }
            }
        }

        return true
    }

    @objc public func executeScript(
        in webView: WKWebView,
        script: String,
        completion: @escaping (Bool, String?) -> Void
    ) {
        webView.evaluateJavaScript(script) { result, error in
            if let error = error {
                print("Error executing script: \(error)")
                completion(false, error.localizedDescription)
            } else {
                let resultString = result != nil ? String(describing: result!) : nil
                print("Script executed successfully with result: \(String(describing: result))")
                completion(true, resultString)
            }
        }
    }
}

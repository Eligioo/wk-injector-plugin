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
        // Wrap the script to only execute in iframes, not the main frame
        let wrappedScript: String
        if forMainFrameOnly {
            // If forMainFrameOnly is true, use the script as-is for main frame
            wrappedScript = script
        } else {
            // If forMainFrameOnly is false, skip execution in main frame
            // This script will only run in iframes, not in the top-level frame
            wrappedScript = """
            (function() {
                // Only execute if we're NOT in the main frame (i.e., we're in an iframe)
                if (window.self !== window.top) {
                    \(script)
                }
            })();
            """
        }

        let userScript = WKUserScript(
            source: wrappedScript,
            injectionTime: injectionTime,
            forMainFrameOnly: false  // Always false to allow injection into all frames
        )

        webView.configuration.userContentController.addUserScript(userScript)

        print("Script injected successfully at \(injectionTime == .atDocumentStart ? "document start" : "document end"), iframes only: \(!forMainFrameOnly)")

        // If executeImmediately is true, also run the script now
        if executeImmediately {
            if forMainFrameOnly {
                // Execute only in main frame
                webView.evaluateJavaScript(script) { result, error in
                    if let error = error {
                        print("Error executing script immediately in main frame: \(error)")
                    } else {
                        print("Script executed immediately in main frame with result: \(String(describing: result))")
                    }
                }
            } else {
                // Execute only in iframes, not main frame
                let iframesOnlyScript = """
                (function() {
                    // Execute in all iframes only
                    const iframes = document.querySelectorAll('iframe');
                    iframes.forEach((iframe, index) => {
                        try {
                            if (iframe.contentWindow) {
                                iframe.contentWindow.eval(`\(script.replacingOccurrences(of: "`", with: "\\`"))`);
                                console.log('Script executed in iframe ' + index);
                            }
                        } catch (e) {
                            console.log('Could not execute in iframe ' + index + ': ' + e.message);
                        }
                    });
                })();
                """

                webView.evaluateJavaScript(iframesOnlyScript) { result, error in
                    if let error = error {
                        print("Error executing script immediately in iframes: \(error)")
                    } else {
                        print("Script executed immediately in iframes with result: \(String(describing: result))")
                    }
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

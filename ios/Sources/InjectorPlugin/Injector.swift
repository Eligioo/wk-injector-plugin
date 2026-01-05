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

        print("Script injected successfully at \(injectionTime == .atDocumentStart ? "document start" : "document end"), forMainFrameOnly: \(forMainFrameOnly)")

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
                // Execute in all frames (main frame and iframes)
                // We'll use a wrapper script that executes in all frames
                let allFramesScript = """
                (function() {
                    // Execute in main frame
                    \(script)

                    // Execute in all iframes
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

                webView.evaluateJavaScript(allFramesScript) { result, error in
                    if let error = error {
                        print("Error executing script immediately in all frames: \(error)")
                    } else {
                        print("Script executed immediately in all frames with result: \(String(describing: result))")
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

import Foundation
import Capacitor
import WebKit

/**
 * Please read the Capacitor iOS Plugin Development Guide
 * here: https://capacitorjs.com/docs/plugins/ios
 */
@objc(InjectorPlugin)
public class InjectorPlugin: CAPPlugin, CAPBridgedPlugin {
    public let identifier = "InjectorPlugin"
    public let jsName = "Injector"
    public let pluginMethods: [CAPPluginMethod] = [
        CAPPluginMethod(name: "echo", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "injectScript", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "executeScript", returnType: CAPPluginReturnPromise)
    ]
    private let implementation = Injector()

    @objc func echo(_ call: CAPPluginCall) {
        let value = call.getString("value") ?? ""
        call.resolve([
            "value": implementation.echo(value)
        ])
    }

    @objc func injectScript(_ call: CAPPluginCall) {
        guard let script = call.getString("script") else {
            call.reject("Script is required")
            return
        }

        let injectionTimeString = call.getString("injectionTime") ?? "atDocumentEnd"
        let forMainFrameOnly = call.getBool("forMainFrameOnly") ?? true
        let executeImmediately = call.getBool("executeImmediately") ?? false

        let injectionTime: WKUserScriptInjectionTime = injectionTimeString == "atDocumentStart"
            ? .atDocumentStart
            : .atDocumentEnd

        guard let webView = self.bridge?.webView else {
            call.reject("WebView not available")
            return
        }

        let success = implementation.injectScript(
            into: webView,
            script: script,
            injectionTime: injectionTime,
            forMainFrameOnly: forMainFrameOnly,
            executeImmediately: executeImmediately
        )

        call.resolve([
            "success": success
        ])
    }

    @objc func executeScript(_ call: CAPPluginCall) {
        guard let script = call.getString("script") else {
            call.reject("Script is required")
            return
        }

        guard let webView = self.bridge?.webView else {
            call.reject("WebView not available")
            return
        }

        implementation.executeScript(in: webView, script: script) { success, result in
            call.resolve([
                "success": success,
                "result": result as Any
            ])
        }
    }
}

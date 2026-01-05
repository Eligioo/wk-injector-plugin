export interface InjectorPlugin {
  echo(options: { value: string }): Promise<{ value: string }>;
  injectScript(options: {
    script: string;
    injectionTime?: 'atDocumentStart' | 'atDocumentEnd';
    /**
     * If true, inject into main frame only.
     * If false (default), inject into iframes only, NOT the main frame.
     */
    forMainFrameOnly?: boolean;
    executeImmediately?: boolean;
  }): Promise<{ success: boolean }>;
  executeScript(options: { script: string }): Promise<{ success: boolean; result?: string }>;
}

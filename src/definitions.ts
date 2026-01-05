export interface InjectorPlugin {
  echo(options: { value: string }): Promise<{ value: string }>;
  injectScript(options: {
    script: string;
    injectionTime?: 'atDocumentStart' | 'atDocumentEnd';
    forMainFrameOnly?: boolean;
    executeImmediately?: boolean;
  }): Promise<{ success: boolean }>;
  executeScript(options: { script: string }): Promise<{ success: boolean; result?: string }>;
}

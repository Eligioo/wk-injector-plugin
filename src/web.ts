import { WebPlugin } from '@capacitor/core';

import type { InjectorPlugin } from './definitions';

export class InjectorWeb extends WebPlugin implements InjectorPlugin {
  async echo(options: { value: string }): Promise<{ value: string }> {
    console.log('ECHO', options);
    return options;
  }

  async injectScript(_options: {
    script: string;
    injectionTime?: 'atDocumentStart' | 'atDocumentEnd';
    forMainFrameOnly?: boolean;
    executeImmediately?: boolean;
  }): Promise<{ success: boolean }> {
    throw this.unimplemented('Not implemented on web.');
  }

  async executeScript(_options: { script: string }): Promise<{ success: boolean; result?: string }> {
    throw this.unimplemented('Not implemented on web.');
  }
}

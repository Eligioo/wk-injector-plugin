# wk-injector

Inject JS in frames

## Install

```bash
npm install wk-injector
npx cap sync
```

## API

<docgen-index>

* [`echo(...)`](#echo)
* [`injectScript(...)`](#injectscript)
* [`executeScript(...)`](#executescript)

</docgen-index>

<docgen-api>
<!--Update the source file JSDoc comments and rerun docgen to update the docs below-->

### echo(...)

```typescript
echo(options: { value: string; }) => Promise<{ value: string; }>
```

| Param         | Type                            |
| ------------- | ------------------------------- |
| **`options`** | <code>{ value: string; }</code> |

**Returns:** <code>Promise&lt;{ value: string; }&gt;</code>

--------------------


### injectScript(...)

```typescript
injectScript(options: { script: string; injectionTime?: 'atDocumentStart' | 'atDocumentEnd'; forMainFrameOnly?: boolean; executeImmediately?: boolean; }) => Promise<{ success: boolean; }>
```

| Param         | Type                                                                                                                                             |
| ------------- | ------------------------------------------------------------------------------------------------------------------------------------------------ |
| **`options`** | <code>{ script: string; injectionTime?: 'atDocumentStart' \| 'atDocumentEnd'; forMainFrameOnly?: boolean; executeImmediately?: boolean; }</code> |

**Returns:** <code>Promise&lt;{ success: boolean; }&gt;</code>

--------------------


### executeScript(...)

```typescript
executeScript(options: { script: string; }) => Promise<{ success: boolean; result?: string; }>
```

| Param         | Type                             |
| ------------- | -------------------------------- |
| **`options`** | <code>{ script: string; }</code> |

**Returns:** <code>Promise&lt;{ success: boolean; result?: string; }&gt;</code>

--------------------

</docgen-api>

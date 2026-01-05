import { Injector } from 'wk-injector';

window.testEcho = () => {
    const inputValue = document.getElementById("echoInput").value;
    Injector.echo({ value: inputValue })
}

const hostName = document.location.href;
const hostNameLink = document.querySelector('.host-name');
hostNameLink.href = hostName;
hostNameLink.innerHTML = hostName;
const container = document.querySelector("#barcodes");

values.forEach((value, i) => {
    // Обёртка с подписью
    const wrapper = document.createElement("div");
    wrapper.className = "barcode-item";

    // SVG-элемент для штрихкода
    const svg = document.createElementNS("http://www.w3.org/2000/svg", "svg");
    svg.id = `barcode-${i}`;
    wrapper.appendChild(svg);

    // Подпись значением
    //const label = document.createElement("p");
    //label.textContent = value;
    //wrapper.appendChild(label);

    container.appendChild(wrapper);

    // Генерация штрихкода
    try {
        JsBarcode(svg, value, {
            format: "CODE128",     // авто-режим, принимает любые ASCII-строки
            width: 2,
            height: 100,
            displayValue: true,
            margin: 5,
            fontSize: 18
        });
    } catch (e) {
        // Удаляем пустую обёртку, если генерация штрихкода завершилась ошибкой.
        wrapper.remove();
        console.error(`Не удалось сгенерировать штрихкод для "${value}":`, e.message);
    }
});
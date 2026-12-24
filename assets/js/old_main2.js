const pageUrl = window.location.href;

const hostNameLink = document.querySelector(".host-name");
const container = document.querySelector("#barcodes");

if (hostNameLink) {
    // Используем textContent, чтобы URL отображался как текст и не интерпретировался как HTML.
    hostNameLink.href = pageUrl;
    hostNameLink.textContent = pageUrl;
}

if (!container) {
    console.error('Контейнер "#barcodes" не найден.');
} else if (typeof JsBarcode !== "function") {
    console.error("Библиотека JsBarcode не загружена.");
} else {
    values.forEach((value, index) => {
        const wrapper = document.createElement("div");
        wrapper.className = "barcode-item";

        const svg = document.createElementNS("http://www.w3.org/2000/svg", "svg");
        svg.id = `barcode-${index}`;
        wrapper.appendChild(svg);
        container.appendChild(wrapper);

        try {
            JsBarcode(svg, String(value), {
                format: "CODE128",
                width: 2,
                height: 100,
                displayValue: true,
                margin: 5,
                fontSize: 18
            });
        } catch (error) {
            // Удаляем пустую обёртку, если генерация штрихкода завершилась ошибкой.
            wrapper.remove();
            console.error(`Не удалось сгенерировать штрихкод для "${value}":`, error);
        }
    });
}
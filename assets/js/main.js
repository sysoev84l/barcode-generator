function renderBarcodes() {
    const pageUrl = window.location.href;
    const hostNameLink = document.querySelector(".host-name");
    const container = document.querySelector("#barcodes");

    if (hostNameLink) {
        hostNameLink.href = pageUrl;
        hostNameLink.textContent = pageUrl;
    }

    if (!container) {
        console.error('Контейнер "#barcodes" не найден.');
        return;
    }

    if (typeof JsBarcode !== "function") {
        console.error("Библиотека JsBarcode не загружена.");
        return;
    }

    if (typeof values === "undefined" || !Array.isArray(values)) {
        console.error("Переменная values должна быть массивом.");
        return;
    }

    // Удаляем штрихкоды, добавленные при предыдущем запуске.
    container.replaceChildren();

    values.forEach((value, index) => {
        if (value === null || value === undefined || String(value).trim() === "") {
            console.warn(`Пропущено пустое значение с индексом ${index}.`);
            return;
        }

        const wrapper = document.createElement("div");
        wrapper.className = "barcode-item";

        const svg = document.createElementNS(
            "http://www.w3.org/2000/svg",
            "svg"
        );
        svg.id = `barcode-${index}`;
        wrapper.appendChild(svg);

        try {
            JsBarcode(svg, String(value), {
                format: "CODE128",
                width: 2,
                height: 100,
                displayValue: true,
                margin: 5,
                fontSize: 18
            });

            container.appendChild(wrapper);
        } catch (error) {
            
            console.error(`Не удалось сгенерировать штрихкод для "${value}":`, error);
        }
    });
}

if (document.readyState === "loading") {
    document.addEventListener("DOMContentLoaded", renderBarcodes);
} else {
    renderBarcodes();
}
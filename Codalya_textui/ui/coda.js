const container = document.getElementById('textui-container');
const textElement = document.getElementById('textui-text');

const iconSVGs = {
    info: `<svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
        <circle cx="12" cy="12" r="10"></circle>
        <line x1="12" y1="16" x2="12" y2="12"></line>
        <line x1="12" y1="8" x2="12.01" y2="8"></line>
    </svg>`,
    warning: `<svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
        <path d="M10.29 3.86L1.82 18a2 2 0 0 0 1.71 3h16.94a2 2 0 0 0 1.71-3L13.71 3.86a2 2 0 0 0-3.42 0z"></path>
        <line x1="12" y1="9" x2="12" y2="13"></line>
        <line x1="12" y1="17" x2="12.01" y2="17"></line>
    </svg>`,
    error: `<svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
        <circle cx="12" cy="12" r="10"></circle>
        <line x1="15" y1="9" x2="9" y2="15"></line>
        <line x1="9" y1="9" x2="15" y2="15"></line>
    </svg>`,
    success: `<svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
        <circle cx="12" cy="12" r="10"></circle>
        <polyline points="9 12 11 14 15 10"></polyline>
    </svg>`,
    custom: `<svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
        <polygon points="12 2 15.09 8.26 22 9.27 17 14.14 18.18 21.02 12 17.77 5.82 21.02 7 14.14 2 9.27 8.91 8.26 12 2"></polygon>
    </svg>`
};

function parseGTAColors(text) {
    const colorMap = {
        '~r~': '<span style="color: #ef4444;">',
        '~g~': '<span style="color: #22c55e;">',
        '~b~': '<span style="color: #3b82f6;">',
        '~y~': '<span style="color: #fbbf24;">',
        '~p~': '<span style="color: #a855f7;">',
        '~o~': '<span style="color: #f97316;">',
        '~c~': '<span style="color: #6b7280;">',
        '~m~': '<span style="color: #1f2937;">',
        '~u~': '<span style="color: #000000;">',
        '~w~': '<span style="color: #ffffff;">',
        '~s~': '</span>'
    };

    let parsedText = text;
    for (const [code, replacement] of Object.entries(colorMap)) {
        parsedText = parsedText.split(code).join(replacement);
    }

    return parsedText;
}

function showTextUI(text, type = 'info') {
    container.classList.remove('type-info', 'type-warning', 'type-error', 'type-success', 'type-custom');
    container.classList.add(`type-${type}`);

    const iconContainer = container.querySelector('.textui-icon');
    iconContainer.innerHTML = iconSVGs[type] || iconSVGs.info;

    textElement.innerHTML = parseGTAColors(text);

    container.classList.remove('hidden');

    setTimeout(() => {
        container.classList.add('show');
    }, 10);
}

function hideTextUI() {
    container.classList.remove('show');

    setTimeout(() => {
        container.classList.add('hidden');
    }, 400);
}

function updateTextUI(text, type) {
    if (type) {
        container.classList.remove('type-info', 'type-warning', 'type-error', 'type-success', 'type-custom');
        container.classList.add(`type-${type}`);

        const iconContainer = container.querySelector('.textui-icon');
        iconContainer.innerHTML = iconSVGs[type] || iconSVGs.info;
    }

    textElement.innerHTML = parseGTAColors(text);
}

window.addEventListener('message', function(event) {
    const data = event.data;

    switch(data.action) {
        case 'show':
            showTextUI(data.text, data.type);
            break;
        case 'hide':
            hideTextUI();
            break;
        case 'update':
            updateTextUI(data.text, data.type);
            break;
    }
});

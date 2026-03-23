(function () {
    const indicator = document.getElementById('stream-indicator');
    if (!indicator) {
        return;
    }

    let timeout_id = null;

    function showIndicator() {
        indicator.classList.remove('hidden');
        if (timeout_id) {
            window.clearTimeout(timeout_id);
        }
        timeout_id = window.setTimeout(() => {
            indicator.classList.add('hidden');
        }, 4000);
    }

    function checkLatestMessageText() {
        const items = document.querySelectorAll('.chat-msg__text');
        if (!items.length) {
            return;
        }
        const latest = items[items.length - 1];
        const text = (latest.textContent || '').trim();
        if (text.startsWith('[stream]') || text.startsWith('[stream_done]')) {
            showIndicator();
            latest.textContent = text
                .replace(/^\[stream\]/, '')
                .replace(/^\[stream_done\]/, '');
        }
    }

    const observer = new MutationObserver(checkLatestMessageText);
    observer.observe(document.body, {
        childList: true,
        subtree: true,
    });
})();

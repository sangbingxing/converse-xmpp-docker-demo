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

    function checkMessageTexts() {
        const items = document.querySelectorAll('.chat-msg__text');
        items.forEach((element) => {
            const text = (element.textContent || '').trim();
            if (!text) {
                return;
            }

            if (element.dataset.lastProcessedText === text) {
                return;
            }

            let processedText = text;
            if (processedText.startsWith('[stream]') || processedText.startsWith('[stream_done]')) {
                showIndicator();
                processedText = processedText
                    .replace(/^\[stream\]/, '')
                    .replace(/^\[stream_done\]/, '')
                    .trim();
                element.textContent = processedText;
            }

            const urlMatch = processedText.match(/https?:\/\/[^\s]+/i);
            const imageUrl = urlMatch ? urlMatch[0] : null;
            const isImage = imageUrl && /\.(png|jpe?g|gif|webp|bmp|svg|heic|avif)(\?.*)?$/i.test(imageUrl);

            if (isImage) {
                element.textContent = '';

                const image = document.createElement('img');
                image.src = imageUrl;
                image.alt = '聊天图片';
                image.style.maxWidth = '240px';
                image.style.maxHeight = '240px';
                image.style.borderRadius = '8px';
                image.style.display = 'block';

                const link = document.createElement('a');
                link.href = imageUrl;
                link.target = '_blank';
                link.rel = 'noopener noreferrer';
                link.textContent = '查看原图';
                link.style.display = 'inline-block';
                link.style.marginTop = '6px';

                element.appendChild(image);
                element.appendChild(link);
            }

            element.dataset.lastProcessedText = text;
        });
    }

    const observer = new MutationObserver(checkMessageTexts);
    observer.observe(document.body, {
        childList: true,
        subtree: true,
    });
})();

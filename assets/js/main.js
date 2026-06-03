(() => {
    // Minimal live suggestion for search inputs.
    const inputs = document.querySelectorAll('[data-live-search="1"]');
    if (!inputs.length) {
        return;
    }

    inputs.forEach((input) => {
        const wrapper = input.closest('.position-relative');
        if (!wrapper) {
            return;
        }

        const resultBox = wrapper.querySelector('[data-live-suggest-results]');
        if (!resultBox) {
            return;
        }

        const endpoint = input.dataset.suggestEndpoint || '/Slangnesia/search_suggest.php';
        let debounceTimer = null;

        const closeResults = () => {
            resultBox.innerHTML = '';
            resultBox.classList.add('d-none');
        };

        input.addEventListener('input', () => {
            const keyword = input.value.trim();

            clearTimeout(debounceTimer);
            if (keyword.length < 3) {
                closeResults();
                return;
            }

            debounceTimer = setTimeout(async () => {
                try {
                    const response = await fetch(`${endpoint}?q=${encodeURIComponent(keyword)}`, {
                        headers: { Accept: 'application/json' },
                    });
                    if (!response.ok) {
                        closeResults();
                        return;
                    }

                    const data = await response.json();
                    const suggestions = Array.isArray(data.suggestions) ? data.suggestions : [];

                    if (!suggestions.length) {
                        closeResults();
                        return;
                    }

                    resultBox.innerHTML = '';
                    suggestions.forEach((item) => {
                        const button = document.createElement('button');
                        button.type = 'button';
                        button.className = 'list-group-item list-group-item-action';
                        button.textContent = item.term || '';
                        button.addEventListener('click', () => {
                            input.value = item.term || '';
                            closeResults();
                            const form = input.form;
                            if (form) {
                                form.submit();
                            }
                        });
                        resultBox.appendChild(button);
                    });
                    resultBox.classList.remove('d-none');
                } catch (_error) {
                    closeResults();
                }
            }, 200);
        });

        input.addEventListener('blur', () => {
            // Delay close so click event on suggestion button still fires.
            setTimeout(closeResults, 150);
        });

        input.addEventListener('focus', () => {
            if (input.value.trim().length >= 3 && resultBox.children.length) {
                resultBox.classList.remove('d-none');
            }
        });
    });
})();

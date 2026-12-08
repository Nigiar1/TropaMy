const search = document.querySelector('#product-search');
const category = document.querySelector('#product-category');
const sort = document.querySelector('#product-sort');
const list = document.querySelector('#product-list');
const cards = Array.from(list.children);
const emptyMessage = document.querySelector('#no-products');

function updateCatalog() {
    const query = search.value.trim().toLocaleLowerCase('ru');
    const orderedCards = [...cards];
    if (sort.value) {
        const direction = sort.value === 'asc' ? 1 : -1;
        orderedCards.sort((a, b) => direction * (Number(a.dataset.price) - Number(b.dataset.price)));
    }

    let visibleCount = 0;
    for (const card of orderedCards) {
        const matchesText = card.dataset.name.toLocaleLowerCase('ru').includes(query)
            || card.dataset.description.toLocaleLowerCase('ru').includes(query);
        const matchesCategory = !category.value || card.dataset.category === category.value;
        card.hidden = !matchesText || !matchesCategory;
        if (!card.hidden) visibleCount += 1;
        list.append(card);
    }
    emptyMessage.hidden = visibleCount > 0;
}

search.addEventListener('input', updateCatalog);
category.addEventListener('change', updateCatalog);
sort.addEventListener('change', updateCatalog);
window.addEventListener('pageshow', updateCatalog);

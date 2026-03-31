const products = [
  {
    id: "chocolate-drip",
    name: "Chocolate Drip Cake",
    category: "cake",
    categoryLabel: "Cake",
    description: "Rich cocoa sponge layered with silky cream, dark glaze, and fresh strawberry on top for a smooth balanced bite.",
    image: "../img/pngwing (2).png",
    price: 24.9,
    calories: "420 kcal",
    time: "20 min",
    weight: "540 g",
    note: "Dark chocolate and berry"
  },
  {
    id: "blossom-wedding",
    name: "Blossom Wedding Cake",
    category: "cake",
    categoryLabel: "Cake",
    description: "Elegant vanilla layers with soft cream frosting and floral details, perfect for a light and delicate dessert mood.",
    image: "../img/pngwing (1).png",
    price: 29.5,
    calories: "380 kcal",
    time: "18 min",
    weight: "610 g",
    note: "Floral vanilla finish"
  },
  {
    id: "berry-party",
    name: "Berry Party Cake",
    category: "cake",
    categoryLabel: "Cake",
    description: "Chocolate cake topped with strawberries and airy cream, bringing a playful sweet finish to every celebration.",
    image: "../img/pngwing.png",
    price: 26.7,
    calories: "410 kcal",
    time: "22 min",
    weight: "560 g",
    note: "Chocolate and berry"
  }
];

const sizePriceMap = {
  S: 0,
  M: 3,
  L: 6
};

const state = {
  activeScreen: "welcome",
  activeCategory: "all",
  searchQuery: "",
  selectedProductId: products[0].id,
  quantity: 1,
  size: "M",
  favorites: new Set()
};

const screens = [...document.querySelectorAll(".screen")];
const productGrid = document.querySelector("#product-grid");
const searchInput = document.querySelector("#search-input");
const categoryButtons = [...document.querySelectorAll(".category-pill")];
const sizeButtons = [...document.querySelectorAll(".size-button")];
const quantityValue = document.querySelector("#quantity-value");
const detailName = document.querySelector("#detail-name");
const detailCategory = document.querySelector("#detail-category");
const detailPrice = document.querySelector("#detail-price");
const detailImage = document.querySelector("#detail-image");
const detailCalories = document.querySelector("#detail-calories");
const detailTime = document.querySelector("#detail-time");
const detailWeight = document.querySelector("#detail-weight");
const detailDescription = document.querySelector("#detail-description");
const detailFavorite = document.querySelector("#detail-favorite");
const addCartButton = document.querySelector("#add-cart-button");
const cartToast = document.querySelector("#cart-toast");

let toastTimer = null;

function formatPrice(amount) {
  return `$${amount.toFixed(2)}`;
}

function getSelectedProduct() {
  return products.find((product) => product.id === state.selectedProductId) ?? products[0];
}

function getFilteredProducts() {
  return products.filter((product) => {
    const matchesCategory =
      state.activeCategory === "all" || product.category === state.activeCategory;
    const query = state.searchQuery.trim().toLowerCase();
    const matchesQuery =
      query.length === 0 ||
      product.name.toLowerCase().includes(query) ||
      product.note.toLowerCase().includes(query);

    return matchesCategory && matchesQuery;
  });
}

function showScreen(screenName) {
  state.activeScreen = screenName;

  screens.forEach((screen) => {
    const isCurrent = screen.dataset.screen === screenName;
    screen.classList.toggle("is-active", isCurrent);
    screen.hidden = !isCurrent;
  });

  window.scrollTo({ top: 0, behavior: "smooth" });
}

function renderProducts() {
  const filteredProducts = getFilteredProducts();

  if (!filteredProducts.length) {
    productGrid.innerHTML = `
      <div class="empty-state">
        No cakes match this filter yet. Try another category or clear the search to see the popular items again.
      </div>
    `;
    return;
  }

  productGrid.innerHTML = filteredProducts
    .map((product) => {
      const isFavorite = state.favorites.has(product.id);

      return `
        <article class="product-card" data-product-id="${product.id}" tabindex="0" role="button" aria-label="Open ${product.name}">
          <button class="favorite-badge ${isFavorite ? "is-active" : ""}" type="button" data-favorite-id="${product.id}" aria-label="Toggle favorite for ${product.name}" aria-pressed="${isFavorite}">
            <img src="../img/Fill-4.svg" alt="">
          </button>
          <div class="product-media">
            <img src="${product.image}" alt="${product.name}">
          </div>
          <div class="product-meta">
            <p class="eyebrow">${product.categoryLabel}</p>
            <h4 class="product-title">${product.name}</h4>
            <p class="product-desc">${product.note}</p>
          </div>
          <div class="product-bottom">
            <span class="product-price">${formatPrice(product.price)}</span>
            <span class="product-open" aria-hidden="true">+</span>
          </div>
        </article>
      `;
    })
    .join("");
}

function renderDetail() {
  const product = getSelectedProduct();
  const totalPrice = (product.price + sizePriceMap[state.size]) * state.quantity;
  const isFavorite = state.favorites.has(product.id);

  detailName.textContent = product.name;
  detailCategory.textContent = product.categoryLabel;
  detailPrice.textContent = formatPrice(totalPrice);
  detailImage.src = product.image;
  detailImage.alt = product.name;
  detailCalories.textContent = product.calories;
  detailTime.textContent = product.time;
  detailWeight.textContent = product.weight;
  detailDescription.textContent = product.description;
  quantityValue.textContent = String(state.quantity);

  sizeButtons.forEach((button) => {
    const isActive = button.dataset.size === state.size;
    button.classList.toggle("is-active", isActive);
    button.setAttribute("aria-pressed", String(isActive));
  });

  detailFavorite.classList.toggle("is-active", isFavorite);
  detailFavorite.setAttribute("aria-pressed", String(isFavorite));
}

function setCategory(category) {
  state.activeCategory = category;

  categoryButtons.forEach((button) => {
    const isActive = button.dataset.category === category;
    button.classList.toggle("is-active", isActive);
    button.setAttribute("aria-pressed", String(isActive));
  });

  renderProducts();
}

function openProduct(productId) {
  const targetProduct = products.find((product) => product.id === productId);

  if (!targetProduct) {
    return;
  }

  state.selectedProductId = targetProduct.id;
  state.quantity = 1;
  state.size = "M";
  renderDetail();
  showScreen("detail");
}

function toggleFavorite(productId) {
  if (state.favorites.has(productId)) {
    state.favorites.delete(productId);
  } else {
    state.favorites.add(productId);
  }

  renderProducts();
  renderDetail();
}

function showToast(message) {
  cartToast.textContent = message;
  cartToast.classList.add("is-visible");

  window.clearTimeout(toastTimer);
  toastTimer = window.setTimeout(() => {
    cartToast.classList.remove("is-visible");
  }, 1800);
}

document.addEventListener("click", (event) => {
  const navButton = event.target.closest("[data-nav-target]");
  if (navButton) {
    const { navTarget } = navButton.dataset;
    showScreen(navTarget);
  }

  const favoriteButton = event.target.closest("[data-favorite-id]");
  if (favoriteButton) {
    event.stopPropagation();
    toggleFavorite(favoriteButton.dataset.favoriteId);
    return;
  }

  const productCard = event.target.closest("[data-product-id]");
  if (productCard && !event.target.closest("[data-favorite-id]")) {
    openProduct(productCard.dataset.productId);
  }

  const qtyButton = event.target.closest("[data-qty-step]");
  if (qtyButton) {
    state.quantity = Math.max(1, state.quantity + Number(qtyButton.dataset.qtyStep));
    renderDetail();
  }

  const sizeButton = event.target.closest("[data-size]");
  if (sizeButton) {
    state.size = sizeButton.dataset.size;
    renderDetail();
  }
});

productGrid.addEventListener("keydown", (event) => {
  const productCard = event.target.closest("[data-product-id]");

  if (!productCard) {
    return;
  }

  if (event.key === "Enter" || event.key === " ") {
    event.preventDefault();
    openProduct(productCard.dataset.productId);
  }
});

categoryButtons.forEach((button) => {
  button.addEventListener("click", () => {
    setCategory(button.dataset.category);
  });
});

searchInput.addEventListener("input", (event) => {
  state.searchQuery = event.target.value;
  renderProducts();
});

detailFavorite.addEventListener("click", () => {
  toggleFavorite(getSelectedProduct().id);
});

addCartButton.addEventListener("click", () => {
  const product = getSelectedProduct();
  showToast(`${state.quantity} ${product.name} (${state.size}) added to cart`);
});

renderProducts();
renderDetail();

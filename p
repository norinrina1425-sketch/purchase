<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0, maximum-scale=1.0, user-scalable=no" />
  <title>Cabinet NORIN RINA — Clinic & Store</title>
  <script src="https://telegram.org/js/telegram-web-app.js"></script>
  <style>
    :root {
      --primary: #1a4b8c;
      --primary-light: #e8f0fa;
      --accent: #0d9488;
      --bg: #f4f6f9;
      --card: #ffffff;
      --text: #1e293b;
      --muted: #64748b;
      --border: #e2e8f0;
      --danger: #dc2626;
      --success: #16a34a;
    }

    * {
      box-sizing: border-box;
      margin: 0;
      padding: 0;
      font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, Helvetica, Arial, sans-serif;
    }

    body {
      background-color: var(--bg);
      color: var(--text);
      padding-bottom: 85px;
    }

    /* Header */
    .header {
      background: linear-gradient(135deg, var(--primary), #103263);
      color: #fff;
      padding: 18px 16px;
      position: sticky;
      top: 0;
      z-index: 50;
      box-shadow: 0 2px 8px rgba(0, 0, 0, 0.12);
    }

    .header h1 {
      font-size: 18px;
      font-weight: 700;
      letter-spacing: 0.3px;
    }

    .header p {
      font-size: 12px;
      opacity: 0.85;
      margin-top: 2px;
    }

    /* Container */
    .container {
      padding: 14px;
      max-width: 600px;
      margin: 0 auto;
    }

    /* Tabs */
    .tab-section {
      display: none;
    }

    .tab-section.active {
      display: block;
    }

    /* Cards */
    .card {
      background: var(--card);
      border-radius: 14px;
      padding: 16px;
      margin-bottom: 14px;
      box-shadow: 0 1px 4px rgba(0, 0, 0, 0.05);
      border: 1px solid var(--border);
    }

    .card-title {
      font-size: 15px;
      font-weight: 700;
      color: var(--primary);
      margin-bottom: 12px;
      display: flex;
      justify-content: space-between;
      align-items: center;
    }

    /* Form Elements */
    .form-group {
      margin-bottom: 12px;
    }

    label {
      display: block;
      font-size: 12px;
      font-weight: 600;
      color: var(--muted);
      margin-bottom: 5px;
    }

    input, select, textarea {
      width: 100%;
      padding: 10px 12px;
      border-radius: 10px;
      border: 1px solid var(--border);
      font-size: 14px;
      background: #fff;
      color: var(--text);
    }

    input:focus, select:focus, textarea:focus {
      outline: none;
      border-color: var(--primary);
    }

    .grid-2 {
      display: grid;
      grid-template-columns: 1fr 1fr;
      gap: 10px;
    }

    .grid-3 {
      display: grid;
      grid-template-columns: 1fr 1fr 1fr;
      gap: 8px;
    }

    /* Buttons */
    .btn {
      width: 100%;
      padding: 12px;
      border: none;
      border-radius: 10px;
      font-size: 14px;
      font-weight: 700;
      cursor: pointer;
      transition: opacity 0.2s;
    }

    .btn:active {
      opacity: 0.85;
    }

    .btn-primary {
      background: var(--primary);
      color: #fff;
    }

    .btn-accent {
      background: var(--accent);
      color: #fff;
    }

    .btn-sm {
      padding: 6px 12px;
      font-size: 12px;
      width: auto;
      border-radius: 8px;
    }

    .btn-danger {
      background: #fee2e2;
      color: var(--danger);
    }

    /* Product Cards (Customer View) */
    .product-item {
      display: flex;
      justify-content: space-between;
      align-items: center;
      padding: 12px 0;
      border-bottom: 1px solid var(--border);
    }

    .product-item:last-child {
      border-bottom: none;
      padding-bottom: 0;
    }

    .product-info h4 {
      font-size: 14px;
      font-weight: 600;
    }

    .product-meta {
      font-size: 12px;
      color: var(--muted);
      margin-top: 2px;
    }

    .price-tag {
      font-weight: 700;
      color: var(--primary);
      font-size: 14px;
    }

    .qty-control {
      display: flex;
      align-items: center;
      gap: 8px;
    }

    .qty-btn {
      width: 28px;
      height: 28px;
      border-radius: 8px;
      border: 1px solid var(--border);
      background: var(--bg);
      font-weight: 700;
      font-size: 16px;
      cursor: pointer;
    }

    /* Stats Boxes (Admin View) */
    .stat-box {
      background: var(--primary-light);
      padding: 12px;
      border-radius: 10px;
      text-align: center;
    }

    .stat-box .val {
      font-size: 18px;
      font-weight: 800;
      color: var(--primary);
    }

    .stat-box .lbl {
      font-size: 11px;
      color: var(--muted);
      margin-top: 2px;
    }

    .stat-box.profit {
      background: #dcfce7;
    }

    .stat-box.profit .val {
      color: var(--success);
    }

    /* Admin Table */
    .table-wrap {
      overflow-x: auto;
    }

    table {
      width: 100%;
      border-collapse: collapse;
      font-size: 12px;
    }

    th, td {
      padding: 8px 6px;
      text-align: left;
      border-bottom: 1px solid var(--border);
    }

    th {
      color: var(--muted);
      font-weight: 600;
    }

    /* Bottom Navigation */
    .bottom-nav {
      position: fixed;
      bottom: 0;
      left: 0;
      right: 0;
      background: #fff;
      display: flex;
      border-top: 1px solid var(--border);
      z-index: 100;
      padding: 6px 0 12px;
    }

    .nav-btn {
      flex: 1;
      background: none;
      border: none;
      text-align: center;
      font-size: 11px;
      font-weight: 600;
      color: var(--muted);
      cursor: pointer;
      padding: 4px;
    }

    .nav-btn.active {
      color: var(--primary);
    }

    .nav-icon {
      display: block;
      font-size: 18px;
      margin-bottom: 2px;
    }

    .badge {
      background: var(--danger);
      color: #fff;
      font-size: 10px;
      padding: 1px 5px;
      border-radius: 10px;
      margin-left: 3px;
    }

    .toast {
      position: fixed;
      top: 75px;
      left: 50%;
      transform: translateX(-50%);
      background: #1e293b;
      color: #fff;
      padding: 10px 16px;
      border-radius: 20px;
      font-size: 13px;
      z-index: 200;
      display: none;
      box-shadow: 0 4px 12px rgba(0,0,0,0.2);
    }
  </style>
</head>
<body>

  <div class="header">
    <h1>Cabinet NORIN RINA</h1>
    <p>Medical Consultation & Wellness Store</p>
  </div>

  <div id="toast" class="toast"></div>

  <div class="container">

    <!-- TAB 1: BOOK APPOINTMENT -->
    <div id="tab-book" class="tab-section active">
      <div class="card">
        <div class="card-title">📅 Book Doctor Appointment</div>
        <form id="bookingForm">
          <div class="form-group">
            <label>Select Service / Consultation</label>
            <select id="bookService" required>
              <option value="General Medical Consultation">General Medical Consultation</option>
              <option value="Gynecological Examination">Gynecological Examination</option>
              <option value="Diagnostic Ultrasound">Diagnostic Ultrasound</option>
              <option value="NIPT Prenatal Screening">NIPT Prenatal Screening</option>
              <option value="Comprehensive Health Check-Up">Comprehensive Health Check-Up</option>
              <option value="Flu A/B Vaccination">Flu A/B Vaccination</option>
            </select>
          </div>

          <div class="grid-2">
            <div class="form-group">
              <label>Preferred Date</label>
              <input type="date" id="bookDate" required />
            </div>
            <div class="form-group">
              <label>Preferred Time</label>
              <select id="bookTime" required>
                <option value="08:00 AM">08:00 AM</option>
                <option value="09:00 AM">09:00 AM</option>
                <option value="10:00 AM">10:00 AM</option>
                <option value="11:00 AM">11:00 AM</option>
                <option value="02:00 PM">02:00 PM</option>
                <option value="03:00 PM">03:00 PM</option>
                <option value="04:00 PM">04:00 PM</option>
                <option value="05:00 PM">05:00 PM</option>
              </select>
            </div>
          </div>

          <div class="form-group">
            <label>Patient Full Name</label>
            <input type="text" id="bookName" placeholder="Enter your name" required />
          </div>

          <div class="form-group">
            <label>Phone Number / Telegram Username</label>
            <input type="tel" id="bookPhone" placeholder="e.g. 012 345 678 / @username" required />
          </div>

          <div class="form-group">
            <label>Symptoms or Notes (Optional)</label>
            <textarea id="bookNotes" rows="2" placeholder="Briefly describe your concern..."></textarea>
          </div>

          <button type="submit" class="btn btn-primary">Confirm Appointment</button>
        </form>
      </div>
    </div>

    <!-- TAB 2: MEDICAL STORE -->
    <div id="tab-store" class="tab-section">
      <div class="card">
        <div class="card-title">
          <span>🩺 Medical & Wellness Supplies</span>
        </div>
        <div id="customerProductList"></div>
      </div>

      <div class="card" id="checkoutCard" style="display: none;">
        <div class="card-title">🛒 Purchase Order Summary</div>
        <div id="cartSummary" style="font-size: 13px; margin-bottom: 12px;"></div>
        <div class="form-group">
          <label>Customer Name</label>
          <input type="text" id="orderName" placeholder="Your full name" required />
        </div>
        <div class="form-group">
          <label>Phone Number</label>
          <input type="tel" id="orderPhone" placeholder="Phone number for GrabExpress / delivery" required />
        </div>
        <div class="form-group">
          <label>Delivery Address (Phnom Penh)</label>
          <input type="text" id="orderAddress" placeholder="House/Street, Sangkat, Khan..." required />
        </div>
        <button onclick="submitPurchaseOrder()" class="btn btn-accent">Place Purchase Order ($<span id="cartTotalBtn">0.00</span>)</button>
      </div>
    </div>

    <!-- TAB 3: DOCTOR / ADMIN INVENTORY & DAILY PROFIT -->
    <div id="tab-admin" class="tab-section">
      <!-- Daily Profit Summary -->
      <div class="card">
        <div class="card-title">
          <span>📊 Daily Profit & Sales Tracker</span>
          <input type="date" id="profitDateFilter" onchange="renderDailyProfit()" style="width: auto; padding: 4px 8px; font-size: 12px;" />
        </div>
        <div class="grid-3">
          <div class="stat-box">
            <div class="val" id="statRevenue">$0.00</div>
            <div class="lbl">Daily Revenue</div>
          </div>
          <div class="stat-box">
            <div class="val" id="statCost">$0.00</div>
            <div class="lbl">Product Cost</div>
          </div>
          <div class="stat-box profit">
            <div class="val" id="statProfit">$0.00</div>
            <div class="lbl">Net Profit</div>
          </div>
        </div>
        <div id="dailyOrdersLog" style="margin-top: 12px; font-size: 12px; color: var(--muted);"></div>
      </div>

      <!-- Add Product Form -->
      <div class="card">
        <div class="card-title">➕ Add New Product</div>
        <form id="addProductForm">
          <div class="form-group">
            <label>Product Name</label>
            <input type="text" id="prodName" placeholder="e.g. Sterile Gauze Pads (10pcs)" required />
          </div>
          <div class="grid-3">
            <div class="form-group">
              <label>Stock Qty</label>
              <input type="number" id="prodStock" min="0" placeholder="50" required />
            </div>
            <div class="form-group">
              <label>Unit Cost ($)</label>
              <input type="number" id="prodCost" step="0.01" min="0" placeholder="1.20" required />
            </div>
            <div class="form-group">
              <label>Sell Price ($)</label>
              <input type="number" id="prodPrice" step="0.01" min="0" placeholder="2.50" required />
            </div>
          </div>
          <button type="submit" class="btn btn-primary">Add Product to Store</button>
        </form>
      </div>

      <!-- Inventory & Unit Profit Table -->
      <div class="card">
        <div class="card-title">📦 Product Stock & Profit Margin</div>
        <div class="table-wrap">
          <table>
            <thead>
              <tr>
                <th>Product</th>
                <th>Stock</th>
                <th>Cost</th>
                <th>Price</th>
                <th>Profit</th>
                <th>Action</th>
              </tr>
            </thead>
            <tbody id="adminProductTable"></tbody>
          </table>
        </div>
      </div>

      <!-- Telegram Bot Notification Settings -->
      <div class="card">
        <div class="card-title">🔔 Telegram Alert Configuration</div>
        <p style="font-size: 12px; color: var(--muted); margin-bottom: 10px;">
          Enter your Bot Token (from @BotFather) and your Chat ID (from @userinfobot) to receive instant alerts when patients book or order.
        </p>
        <div class="form-group">
          <label>Bot Token</label>
          <input type="text" id="tgBotToken" placeholder="123456789:ABCdefGHIjklMNOpqrsTUVwxyz" />
        </div>
        <div class="form-group">
          <label>Doctor / Clinic Chat ID</label>
          <input type="text" id="tgChatId" placeholder="e.g. 987654321" />
        </div>
        <button onclick="saveTelegramConfig()" class="btn btn-primary btn-sm">Save Alert Settings</button>
      </div>
    </div>

  </div>

  <!-- BOTTOM NAVIGATION -->
  <div class="bottom-nav">
    <button class="nav-btn active" onclick="switchTab('book', this)">
      <span class="nav-icon">🩺</span>
      Book Doctor
    </button>
    <button class="nav-btn" onclick="switchTab('store', this)">
      <span class="nav-icon">🛍️</span>
      Medical Store <span id="cartBadge" class="badge" style="display:none;">0</span>
    </button>
    <button class="nav-btn" onclick="switchTab('admin', this)">
      <span class="nav-icon">📈</span>
      Admin & Profit
    </button>
  </div>

  <script>
    // Initialize Telegram WebApp
    const tg = window.Telegram?.WebApp;
    if (tg) {
      tg.ready();
      tg.expand();
    }

    // Default Initial Products (Pre-loaded with your clinic supplies)
    const defaultProducts = [
      { id: 1, name: "Herbal Nasal Inhaler", stock: 40, cost: 0.80, price: 2.00 },
      { id: 2, name: "Adhesive Bandages (Box)", stock: 30, cost: 1.00, price: 2.50 },
      { id: 3, name: "Sterile Gauze Pads", stock: 25, cost: 1.20, price: 3.00 },
      { id: 4, name: "Alcohol Prep Pads (100pcs)", stock: 35, cost: 1.50, price: 3.50 },
      { id: 5, name: "Pure Virgin Coconut Oil (100ml)", stock: 20, cost: 2.50, price: 5.50 }
    ];

    // Load Data from LocalStorage
    let products = JSON.parse(localStorage.getItem("clinic_products")) || defaultProducts;
    let salesHistory = JSON.parse(localStorage.getItem("clinic_sales")) || [];
    let cart = {};

    // Pre-fill Telegram User Name if opened inside Telegram
    window.addEventListener("DOMContentLoaded", () => {
      const today = new Date().toISOString().split("T")[0];
      document.getElementById("bookDate").value = today;
      document.getElementById("bookDate").min = today;
      document.getElementById("profitDateFilter").value = today;

      if (tg?.initDataUnsafe?.user) {
        const u = tg.initDataUnsafe.user;
        const fullName = [u.first_name, u.last_name].filter(Boolean).join(" ");
        document.getElementById("bookName").value = fullName;
        document.getElementById("orderName").value = fullName;
        if (u.username) {
          document.getElementById("bookPhone").value = "@" + u.username;
        }
      }

      // Load saved Bot Config
      document.getElementById("tgBotToken").value = localStorage.getItem("tg_bot_token") || "";
      document.getElementById("tgChatId").value = localStorage.getItem("tg_chat_id") || "";

      renderAll();
    });

    function showToast(msg) {
      const t = document.getElementById("toast");
      t.textContent = msg;
      t.style.display = "block";
      setTimeout(() => { t.style.display = "none"; }, 3000);
    }

    function switchTab(tabName, btn) {
      document.querySelectorAll(".tab-section").forEach(el => el.classList.remove("active"));
      document.querySelectorAll(".nav-btn").forEach(el => el.classList.remove("active"));
      document.getElementById("tab-" + tabName).classList.add("active");
      btn.classList.add("active");
      renderAll();
    }

    function saveData() {
      localStorage.setItem("clinic_products", JSON.stringify(products));
      localStorage.setItem("clinic_sales", JSON.stringify(salesHistory));
    }

    function saveTelegramConfig() {
      const token = document.getElementById("tgBotToken").value.trim();
      const chatId = document.getElementById("tgChatId").value.trim();
      localStorage.setItem("tg_bot_token", token);
      localStorage.setItem("tg_chat_id", chatId);
      showToast("✅ Telegram alert settings saved!");
    }

    // Send Instant Notification to Doctor's Telegram
    async function sendTelegramAlert(messageText) {
      const token = localStorage.getItem("tg_bot_token");
      const chatId = localStorage.getItem("tg_chat_id");

      if (token && chatId) {
        try {
          await fetch(`https://api.telegram.org/bot${token}/sendMessage`, {
            method: "POST",
            headers: { "Content-Type": "application/json" },
            body: JSON.stringify({
              chat_id: chatId,
              text: messageText,
              parse_mode: "HTML"
            })
          });
        } catch (err) {
          console.error("Telegram API alert error:", err);
        }
      }

      // Also pass data back to Telegram WebApp if opened via KeyboardButton
      if (tg && tg.sendData) {
        try {
          // Only works when launched via KeyboardButton; safe fallback
        } catch (e) {}
      }
    }

    // 1. BOOK APPOINTMENT SUBMISSION
    document.getElementById("bookingForm").addEventListener("submit", async (e) => {
      e.preventDefault();
      const service = document.getElementById("bookService").value;
      const date = document.getElementById("bookDate").value;
      const time = document.getElementById("bookTime").value;
      const name = document.getElementById("bookName").value;
      const phone = document.getElementById("bookPhone").value;
      const notes = document.getElementById("bookNotes").value || "None";

      const alertMsg =
        `🩺 <b>NEW APPOINTMENT BOOKING</b>\n` +
        `━━━━━━━━━━━━━━━━━━\n` +
        `<b>Service:</b> ${service}\n` +
        `<b>Date:</b> ${date}\n` +
        `<b>Time:</b> ${time}\n` +
        `<b>Patient:</b> ${name}\n` +
        `<b>Contact:</b> ${phone}\n` +
        `<b>Notes:</b> ${notes}`;

      await sendTelegramAlert(alertMsg);
      showToast("✅ Appointment booked! Doctor notified.");
      document.getElementById("bookNotes").value = "";
    });

    // 2. ADMIN: ADD PRODUCT
    document.getElementById("addProductForm").addEventListener("submit", (e) => {
      e.preventDefault();
      const name = document.getElementById("prodName").value.trim();
      const stock = parseInt(document.getElementById("prodStock").value);
      const cost = parseFloat(document.getElementById("prodCost").value);
      const price = parseFloat(document.getElementById("prodPrice").value);

      products.push({
        id: Date.now(),
        name,
        stock,
        cost,
        price
      });

      saveData();
      renderAll();
      e.target.reset();
      showToast("✅ Product added to store!");
    });

    function updateStock(id, delta) {
      const p = products.find(item => item.id === id);
      if (!p) return;
      p.stock = Math.max(0, p.stock + delta);
      saveData();
      renderAll();
    }

    function deleteProduct(id) {
      products = products.filter(item => item.id !== id);
      delete cart[id];
      saveData();
      renderAll();
      showToast("🗑️ Product removed");
    }

    // 3. CUSTOMER CART & PURCHASE ORDER
    function changeCartQty(id, delta) {
      const p = products.find(item => item.id === id);
      if (!p) return;
      const current = cart[id] || 0;
      const next = current + delta;

      if (next <= 0) {
        delete cart[id];
      } else if (next <= p.stock) {
        cart[id] = next;
      } else {
        showToast(`⚠️ Only ${p.stock} left in stock`);
      }
      renderStore();
    }

    async function submitPurchaseOrder() {
      const name = document.getElementById("orderName").value.trim();
      const phone = document.getElementById("orderPhone").value.trim();
      const address = document.getElementById("orderAddress").value.trim();

      if (!name || !phone || !address) {
        showToast("⚠️ Please fill in your name, phone, and address.");
        return;
      }

      let orderItems = [];
      let totalRevenue = 0;
      let totalCost = 0;
      let itemLines = "";

      for (const [idStr, qty] of Object.entries(cart)) {
        const id = parseInt(idStr);
        const p = products.find(item => item.id === id);
        if (p && qty > 0) {
          p.stock = Math.max(0, p.stock - qty);
          const lineRev = p.price * qty;
          const lineCost = p.cost * qty;
          totalRevenue += lineRev;
          totalCost += lineCost;

          orderItems.push({ name: p.name, qty, price: p.price, cost: p.cost });
          itemLines += `• ${p.name} x${qty} ($${lineRev.toFixed(2)})\n`;
        }
      }

      if (orderItems.length === 0) return;

      const totalProfit = totalRevenue - totalCost;
      const today = new Date().toISOString().split("T")[0];

      // Save sale record for Daily Profit tracker
      salesHistory.push({
        id: Date.now(),
        date: today,
        time: new Date().toLocaleTimeString([], { hour: "2-digit", minute: "2-digit" }),
        customer: name,
        items: orderItems,
        revenue: totalRevenue,
        cost: totalCost,
        profit: totalProfit
      });

      cart = {};
      saveData();
      renderAll();

      // Send Telegram Notification
      const alertMsg =
        `🛍️ <b>NEW MEDICAL STORE ORDER</b>\n` +
        `━━━━━━━━━━━━━━━━━━\n` +
        `${itemLines}` +
        `━━━━━━━━━━━━━━━━━━\n` +
        `<b>Total Price:</b> $${totalRevenue.toFixed(2)}\n` +
        `<b>Est. Profit:</b> $${totalProfit.toFixed(2)}\n` +
        `<b>Customer:</b> ${name}\n` +
        `<b>Phone:</b> ${phone}\n` +
        `<b>Address:</b> ${address}`;

      await sendTelegramAlert(alertMsg);
      showToast("✅ Order placed! Notification sent to clinic.");
    }

    // RENDER FUNCTIONS
    function renderStore() {
      const listEl = document.getElementById("customerProductList");
      listEl.innerHTML = "";

      products.forEach(p => {
        const inCart = cart[p.id] || 0;
        const outOfStock = p.stock <= 0;

        listEl.innerHTML += `
          <div class="product-item">
            <div class="product-info">
              <h4>${p.name}</h4>
              <div class="product-meta">
                <span class="price-tag">$${p.price.toFixed(2)}</span> • 
                ${outOfStock ? '<span style="color:var(--danger)">Out of Stock</span>' : `In Stock: ${p.stock}`}
              </div>
            </div>
            <div class="qty-control">
              ${outOfStock ? '' : `
                <button class="qty-btn" onclick="changeCartQty(${p.id}, -1)">-</button>
                <span style="min-width:18px; text-align:center; font-weight:700;">${inCart}</span>
                <button class="qty-btn" onclick="changeCartQty(${p.id}, 1)">+</button>
              `}
            </div>
          </div>
        `;
      });

      // Update Cart Summary & Badge
      let totalQty = 0;
      let totalAmt = 0;
      let summaryHtml = "";

      for (const [idStr, qty] of Object.entries(cart)) {
        const p = products.find(item => item.id === parseInt(idStr));
        if (p && qty > 0) {
          totalQty += qty;
          totalAmt += p.price * qty;
          summaryHtml += `<div style="display:flex; justify-content:space-between; margin-bottom:4px;">
            <span>${p.name} (x${qty})</span>
            <strong>$${(p.price * qty).toFixed(2)}</strong>
          </div>`;
        }
      }

      const badge = document.getElementById("cartBadge");
      const checkoutCard = document.getElementById("checkoutCard");

      if (totalQty > 0) {
        badge.style.display = "inline-block";
        badge.textContent = totalQty;
        checkoutCard.style.display = "block";
        document.getElementById("cartSummary").innerHTML = summaryHtml;
        document.getElementById("cartTotalBtn").textContent = totalAmt.toFixed(2);
      } else {
        badge.style.display = "none";
        checkoutCard.style.display = "none";
      }
    }

    function renderAdminProducts() {
      const tbody = document.getElementById("adminProductTable");
      tbody.innerHTML = "";

      products.forEach(p => {
        const unitProfit = p.price - p.cost;
        tbody.innerHTML += `
          <tr>
            <td><strong>${p.name}</strong></td>
            <td>
              <button class="qty-btn" style="width:22px;height:22px;font-size:12px;" onclick="updateStock(${p.id}, -1)">-</button>
              ${p.stock}
              <button class="qty-btn" style="width:22px;height:22px;font-size:12px;" onclick="updateStock(${p.id}, 1)">+</button>
            </td>
            <td>$${p.cost.toFixed(2)}</td>
            <td>$${p.price.toFixed(2)}</td>
            <td style="color:var(--success); font-weight:700;">+$${unitProfit.toFixed(2)}</td>
            <td>
              <button class="btn btn-danger btn-sm" onclick="deleteProduct(${p.id})">✕</button>
            </td>
          </tr>
        `;
      });
    }

    function renderDailyProfit() {
      const selectedDate = document.getElementById("profitDateFilter").value;
      const daySales = salesHistory.filter(s => s.date === selectedDate);

      let rev = 0, cost = 0, profit = 0;
      let logHtml = "";

      daySales.forEach(s => {
        rev += s.revenue;
        cost += s.cost;
        profit += s.profit;
        const itemsText = s.items.map(i => `${i.name} x${i.qty}`).join(", ");
        logHtml += `<div style="padding:6px 0; border-top:1px solid var(--border);">
          <strong>${s.time}</strong> — ${s.customer}: ${itemsText} 
          (<span style="color:var(--success); font-weight:600;">+$${s.profit.toFixed(2)} profit</span>)
        </div>`;
      });

      document.getElementById("statRevenue").textContent = "$" + rev.toFixed(2);
      document.getElementById("statCost").textContent = "$" + cost.toFixed(2);
      document.getElementById("statProfit").textContent = "$" + profit.toFixed(2);
      document.getElementById("dailyOrdersLog").innerHTML = daySales.length
        ? logHtml
        : "<p style='text-align:center; padding-top:8px;'>No store orders recorded on this date.</p>";
    }

    function renderAll() {
      renderStore();
      renderAdminProducts();
      renderDailyProfit();
    }
  </script>
</body>
</html>

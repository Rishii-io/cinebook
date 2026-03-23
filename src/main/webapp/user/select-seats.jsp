<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en" data-theme="dark">
<head>
    <meta charset="UTF-8"><meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Select Seats - CineBook</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
</head>
<body>
    <nav class="navbar"><div class="nav-container">
        <a href="${pageContext.request.contextPath}/home" class="logo"><i class="fas fa-film"></i><span>CineBook</span></a>
        <div class="nav-links"><button class="theme-toggle" onclick="toggleTheme()"><i class="fas fa-moon"></i></button></div>
    </div></nav>

    <div class="container seat-page">
        <div class="seat-header glass-card">
            <h2><i class="fas fa-ticket-alt"></i> ${show.movieTitle}</h2>
            <div class="show-info-bar">
                <span><i class="fas fa-building"></i> ${show.theatreName}</span>
                <span><i class="fas fa-calendar"></i> ${show.showDate}</span>
                <span><i class="fas fa-clock"></i> ${show.formattedTime}</span>
                <span><i class="fas fa-map-marker-alt"></i> ${show.theatreCity}</span>
            </div>
        </div>

        <form action="${pageContext.request.contextPath}/user/booking" method="post" id="bookingForm">
            <input type="hidden" name="action" value="book">
            <input type="hidden" name="showId" value="${show.showId}">

            <div class="seat-layout">
                <!-- Screen -->
                <div class="screen-container">
                    <div class="screen">SCREEN</div>
                    <div class="screen-curve"></div>
                </div>

                <!-- Seat Legend -->
                <div class="seat-legend">
                    <div class="legend-item"><span class="seat-demo vip"></span> VIP (₹${show.basePrice * 1.5})</div>
                    <div class="legend-item"><span class="seat-demo premium"></span> Premium (₹${show.basePrice * 1.2})</div>
                    <div class="legend-item"><span class="seat-demo regular"></span> Regular (₹${show.basePrice})</div>
                    <div class="legend-item"><span class="seat-demo booked"></span> Booked</div>
                    <div class="legend-item"><span class="seat-demo selected"></span> Selected</div>
                </div>

                <!-- Seat Grid -->
                <div class="seat-grid" id="seatGrid">
                    <c:forEach var="entry" items="${seatsByRow}">
                        <div class="seat-row">
                            <span class="row-label">${entry.key}</span>
                            <div class="seats-in-row">
                                <c:forEach var="seat" items="${entry.value}">
                                    <c:choose>
                                        <c:when test="${seat.booked}">
                                            <div class="seat booked" title="Booked"><i class="fas fa-times"></i></div>
                                        </c:when>
                                        <c:otherwise>
                                            <div class="seat ${seat.seatType == 'VIP' ? 'vip' : seat.seatType == 'PREMIUM' ? 'premium' : 'regular'}"
                                                 data-seat-id="${seat.seatId}" data-price="${seat.price}" data-label="${seat.seatLabel}"
                                                 onclick="toggleSeat(this)" title="${seat.seatLabel} - ₹${seat.price}">
                                                ${seat.seatNumber}
                                            </div>
                                        </c:otherwise>
                                    </c:choose>
                                </c:forEach>
                            </div>
                            <span class="row-label">${entry.key}</span>
                        </div>
                    </c:forEach>
                </div>
            </div>

            <!-- Booking Summary -->
            <div class="booking-summary glass-card" id="bookingSummary" style="display:none;">
                <h3><i class="fas fa-receipt"></i> Booking Summary</h3>
                <div class="summary-row"><span>Selected Seats:</span><span id="selectedSeats">-</span></div>
                <div class="summary-row"><span>Total Seats:</span><span id="totalSeatsCount">0</span></div>
                <div class="summary-row"><span>Subtotal:</span><span>₹<span id="subtotalAmount">0</span></span></div>

                <!-- Coupon -->
                <div class="coupon-section">
                    <div class="coupon-input-group">
                        <input type="text" name="couponCode" id="couponCode" placeholder="Enter coupon code" class="form-input">
                        <button type="button" class="btn btn-outline btn-sm" onclick="applyCoupon()">Apply</button>
                    </div>
                    <div id="couponMsg" class="coupon-msg"></div>
                    <div class="available-coupons">
                        <small>Available: </small>
                        <c:forEach var="coupon" items="${coupons}">
                            <span class="coupon-tag" onclick="document.getElementById('couponCode').value='${coupon.code}'">${coupon.code}</span>
                        </c:forEach>
                    </div>
                </div>

                <div class="summary-row discount-row" id="discountRow" style="display:none;"><span>Discount:</span><span>- ₹<span id="discountAmount">0</span></span></div>
                <div class="summary-row total-row"><span>Total Amount:</span><span class="total-price">₹<span id="totalAmount">0</span></span></div>

                <!-- Payment Method -->
                <div class="payment-methods">
                    <h4>Payment Method</h4>
                    <div class="payment-options">
                        <label class="payment-option"><input type="radio" name="paymentMethod" value="CREDIT_CARD" checked><span class="payment-label"><i class="fas fa-credit-card"></i> Credit Card</span></label>
                        <label class="payment-option"><input type="radio" name="paymentMethod" value="DEBIT_CARD"><span class="payment-label"><i class="fas fa-credit-card"></i> Debit Card</span></label>
                        <label class="payment-option"><input type="radio" name="paymentMethod" value="UPI"><span class="payment-label"><i class="fas fa-mobile-alt"></i> UPI</span></label>
                        <label class="payment-option"><input type="radio" name="paymentMethod" value="NET_BANKING"><span class="payment-label"><i class="fas fa-university"></i> Net Banking</span></label>
                    </div>
                </div>

                <div id="seatIdsContainer"></div>
                <button type="submit" class="btn btn-primary btn-block btn-lg" id="payBtn">
                    <i class="fas fa-lock"></i> Pay ₹<span id="payAmount">0</span>
                </button>
            </div>
        </form>
    </div>

    <script src="${pageContext.request.contextPath}/js/app.js"></script>
    <script>
        let selectedSeats = [];
        let subtotal = 0;
        let discount = 0;

        function toggleSeat(el) {
            if (el.classList.contains('booked')) return;
            const seatId = el.dataset.seatId;
            const price = parseFloat(el.dataset.price);
            const label = el.dataset.label;

            if (el.classList.contains('selected')) {
                el.classList.remove('selected');
                selectedSeats = selectedSeats.filter(s => s.id !== seatId);
                subtotal -= price;
            } else {
                if (selectedSeats.length >= 10) { alert('Max 10 seats allowed'); return; }
                el.classList.add('selected');
                selectedSeats.push({ id: seatId, label: label, price: price });
                subtotal += price;
            }
            updateSummary();
        }

        function updateSummary() {
            const summary = document.getElementById('bookingSummary');
            if (selectedSeats.length > 0) {
                summary.style.display = 'block';
                document.getElementById('selectedSeats').textContent = selectedSeats.map(s => s.label).join(', ');
                document.getElementById('totalSeatsCount').textContent = selectedSeats.length;
                document.getElementById('subtotalAmount').textContent = subtotal.toFixed(2);
                const total = subtotal - discount;
                document.getElementById('totalAmount').textContent = total.toFixed(2);
                document.getElementById('payAmount').textContent = total.toFixed(2);

                // Update hidden inputs
                const container = document.getElementById('seatIdsContainer');
                container.innerHTML = '';
                selectedSeats.forEach(s => {
                    const input = document.createElement('input');
                    input.type = 'hidden'; input.name = 'seatIds'; input.value = s.id;
                    container.appendChild(input);
                });
            } else {
                summary.style.display = 'none';
                discount = 0;
            }
        }

        function applyCoupon() {
            const code = document.getElementById('couponCode').value;
            if (!code) return;
            fetch('${pageContext.request.contextPath}/user/booking?action=applyCoupon&couponCode=' + code + '&subtotal=' + subtotal, { method: 'POST' })
                .then(r => r.json()).then(d => {
                    const msg = document.getElementById('couponMsg');
                    if (d.success) {
                        discount = d.discount;
                        document.getElementById('discountRow').style.display = 'flex';
                        document.getElementById('discountAmount').textContent = d.discount.toFixed(2);
                        msg.innerHTML = '<i class="fas fa-check-circle" style="color:#4caf50"></i> ' + d.description;
                        updateSummary();
                    } else {
                        msg.innerHTML = '<i class="fas fa-times-circle" style="color:#f44336"></i> ' + d.message;
                    }
                });
        }
    </script>
</body>
</html>

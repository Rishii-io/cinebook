<%@ page contentType="text/html;charset=UTF-8" %><%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html><html lang="en" data-theme="dark"><head><meta charset="UTF-8"><meta name="viewport" content="width=device-width, initial-scale=1.0"><title>${not empty coupon ? 'Edit' : 'Add'} Coupon</title><link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css"><link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap" rel="stylesheet"><link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css"></head>
<body class="admin-body">
    <aside class="admin-sidebar"><div class="sidebar-header"><div class="logo"><i class="fas fa-film"></i><span>CineBook</span></div></div><nav class="sidebar-nav"><a href="${pageContext.request.contextPath}/admin/coupons" class="sidebar-link active"><i class="fas fa-tags"></i> Coupons</a></nav></aside>
    <main class="admin-main">
        <div class="admin-header"><h1>${not empty coupon ? 'Edit' : 'Add'} Coupon</h1></div>
        <div class="form-card glass-card"><form action="${pageContext.request.contextPath}/admin/coupons" method="post" class="admin-form">
            <c:if test="${not empty coupon}"><input type="hidden" name="couponId" value="${coupon.couponId}"></c:if>
            <div class="form-row"><div class="form-group"><label>Code</label><input type="text" name="code" value="${coupon.code}" required class="form-input"></div><div class="form-group"><label>Description</label><input type="text" name="description" value="${coupon.description}" class="form-input"></div></div>
            <div class="form-row"><div class="form-group"><label>Discount %</label><input type="number" name="discountPercent" value="${empty coupon.discountPercent ? '0' : coupon.discountPercent}" step="0.01" class="form-input"></div><div class="form-group"><label>Discount ₹</label><input type="number" name="discountAmount" value="${empty coupon.discountAmount ? '0' : coupon.discountAmount}" step="0.01" class="form-input"></div></div>
            <div class="form-row"><div class="form-group"><label>Min Order</label><input type="number" name="minOrderAmount" value="${empty coupon.minOrderAmount ? '0' : coupon.minOrderAmount}" step="0.01" class="form-input"></div><div class="form-group"><label>Max Discount</label><input type="number" name="maxDiscount" value="${empty coupon.maxDiscount ? '0' : coupon.maxDiscount}" step="0.01" class="form-input"></div></div>
            <div class="form-row"><div class="form-group"><label>Usage Limit</label><input type="number" name="usageLimit" value="${empty coupon.usageLimit ? '100' : coupon.usageLimit}" class="form-input"></div><div class="form-group"><label>Expiry</label><input type="datetime-local" name="expiryDate" class="form-input" required></div></div>
            <div class="form-actions"><button type="submit" class="btn btn-primary"><i class="fas fa-save"></i> Save</button><a href="${pageContext.request.contextPath}/admin/coupons" class="btn btn-outline">Cancel</a></div>
        </form></div>
    </main>
</body></html>

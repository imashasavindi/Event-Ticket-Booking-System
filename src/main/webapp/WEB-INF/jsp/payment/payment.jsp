<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<jsp:include page="../common/header.jsp">
  <jsp:param name="title" value="Payment" />
</jsp:include>

<div class="row mb-4">
  <div class="col-md-6">
    <h2><i class="fas fa-credit-card me-2"></i>Payment</h2>
  </div>
  <div class="col-md-6 text-md-end">
    <a href="${pageContext.request.contextPath}/booking/history" class="btn btn-outline-primary">
      <i class="fas fa-arrow-left me-1"></i>Back to Bookings
    </a>
  </div>
</div>

<div class="row">
  <div class="col-md-8">
    <div class="card shadow mb-4">
      <div class="card-header bg-primary text-white">
        <h4 class="mb-0">Payment Details</h4>
      </div>
      <div class="card-body">
        <c:if test="${not empty error}">
          <div class="alert alert-danger">
            <i class="fas fa-exclamation-circle me-2"></i>${error}
          </div>
        </c:if>

        <form action="${pageContext.request.contextPath}/payment/process" method="post">
          <input type="hidden" name="bookingId" value="${booking.id}">
          <input type="hidden" name="amount" value="${amount}">

          <div class="mb-3">
            <label for="paymentMethod" class="form-label">Payment Method</label>
            <select class="form-select" id="paymentMethod" name="paymentMethod" required>
              <option value="">Select Payment Method</option>
              <option value="CREDIT_CARD">Credit Card</option>
              <option value="DEBIT_CARD">Debit Card</option>
              <option value="PAYPAL">PayPal</option>
              <option value="BANK_TRANSFER">Bank Transfer</option>
            </select>
          </div>

          <div id="creditCardDetails" class="mb-3">
            <div class="row mb-3">
              <div class="col-md-12">
                <label for="cardNumber" class="form-label">Card Number</label>
                <input type="text" class="form-control" id="cardNumber" placeholder="1234 5678 9012 3456">
              </div>
            </div>
            <div class="row mb-3">
              <div class="col-md-6">
                <label for="expiryDate" class="form-label">Expiry Date</label>
                <input type="text" class="form-control" id="expiryDate" placeholder="MM/YY">
              </div>
              <div class="col-md-6">
                <label for="cvv" class="form-label">CVV</label>
                <input type="text" class="form-control" id="cvv" placeholder="123">
              </div>
            </div>
            <div class="row">
              <div class="col-md-12">
                <label for="nameOnCard" class="form-label">Name on Card</label>
                <input type="text" class="form-control" id="nameOnCard">
              </div>
            </div>
          </div>

          <hr>

          <div class="d-grid gap-2">
            <button type="submit" class="btn btn-primary btn-lg">
              <i class="fas fa-dollar-sign me-1"></i>Pay $${amount}
            </button>
          </div>
        </form>
      </div>
    </div>
  </div>

  <div class="col-md-4">
    <div class="card shadow mb-4">
      <div class="card-header bg-primary text-white">
        <h4 class="mb-0">Order Summary</h4>
      </div>
      <div class="card-body">
        <h5>${event.name}</h5>
        <p class="text-muted">${event.venue}</p>
        <fmt:parseDate value="${event.date}" pattern="yyyy-MM-dd'T'HH:mm" var="parsedDate" type="both" />
        <p><i class="fas fa-calendar me-2"></i><fmt:formatDate value="${parsedDate}" pattern="MMMM dd, yyyy" /></p>
        <p><i class="fas fa-clock me-2"></i><fmt:formatDate value="${parsedDate}" pattern="hh:mm a" /></p>

        <hr>

        <p class="d-flex justify-content-between">
          <span>Tickets (${booking.numberOfTickets})</span>
          <span>$${amount}</span>
        </p>
        <p class="d-flex justify-content-between">
          <span>Tax</span>
          <span>$0.00</span>
        </p>
        <p class="d-flex justify-content-between">
          <span>Processing Fee</span>
          <span>$0.00</span>
        </p>

        <hr>

        <p class="d-flex justify-content-between fw-bold">
          <span>Total</span>
          <span>$${amount}</span>
        </p>
      </div>
    </div>

    <div class="card shadow">
      <div class="card-header bg-primary text-white">
        <h4 class="mb-0">Secure Payment</h4>
      </div>
      <div class="card-body">
        <p class="mb-0"><i class="fas fa-lock me-2"></i>Your payment information is secure.</p>
      </div>
    </div>
  </div>
</div>

<jsp:include page="../common/footer.jsp" />
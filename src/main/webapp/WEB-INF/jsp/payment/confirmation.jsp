<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<jsp:include page="../common/header.jsp">
  <jsp:param name="title" value="Payment Confirmation" />
</jsp:include>

<div class="row mb-4">
  <div class="col-md-6">
    <h2><i class="fas fa-check-circle me-2 text-success"></i>Payment Confirmation</h2>
  </div>
  <div class="col-md-6 text-md-end">
    <a href="${pageContext.request.contextPath}/booking/history" class="btn btn-outline-primary">
      <i class="fas fa-list me-1"></i>View My Bookings
    </a>
  </div>
</div>

<div class="card shadow mb-4">
  <div class="card-header bg-success text-white">
    <h4 class="mb-0">Payment Successful!</h4>
  </div>
  <div class="card-body">
    <div class="alert alert-success mb-4">
      <i class="fas fa-check-circle me-2"></i>Your payment has been processed successfully. Your booking is now confirmed.
    </div>

    <div class="row">
      <div class="col-md-6">
        <h5>Event Details</h5>
        <table class="table">
          <tr>
            <th>Event Name:</th>
            <td>${event.name}</td>
          </tr>
          <tr>
            <th>Date:</th>
            <td>
              <fmt:parseDate value="${event.date}" pattern="yyyy-MM-dd'T'HH:mm" var="parsedDate" type="both" />
              <fmt:formatDate value="${parsedDate}" pattern="MMMM dd, yyyy" />
            </td>
          </tr>
          <tr>
            <th>Time:</th>
            <td>
              <fmt:formatDate value="${parsedDate}" pattern="hh:mm a" />
            </td>
          </tr>
          <tr>
            <th>Venue:</th>
            <td>${event.venue}</td>
          </tr>
        </table>
      </div>

      <div class="col-md-6">
        <h5>Payment Information</h5>
        <table class="table">
          <tr>
            <th>Booking ID:</th>
            <td>${booking.id}</td>
          </tr>
          <tr>
            <th>Transaction ID:</th>
            <td>${payment.transactionId}</td>
          </tr>
          <tr>
            <th>Payment Method:</th>
            <td>${payment.paymentMethod}</td>
          </tr>
          <tr>
            <th>Amount:</th>
            <td>$${payment.amount}</td>
          </tr>
          <tr>
            <th>Date:</th>
            <td>
              <fmt:parseDate value="${payment.paymentTime}" pattern="yyyy-MM-dd'T'HH:mm" var="paymentDate" type="both" />
              <fmt:formatDate value="${paymentDate}" pattern="MMMM dd, yyyy hh:mm a" />
            </td>
          </tr>
        </table>
      </div>
    </div>

    <hr>

    <div class="row">
      <div class="col-md-12">
        <h5>Ticket Information</h5>
        <table class="table">
          <tr>
            <th>Number of Tickets:</th>
            <td>${booking.numberOfTickets}</td>
          </tr>
          <tr>
            <th>Seat Numbers:</th>
            <td>${booking.seatNumbers}</td>
          </tr>
        </table>
      </div>
    </div>

    <div class="d-grid gap-2 d-md-flex justify-content-md-center mt-4">
      <a href="${pageContext.request.contextPath}/event/list" class="btn btn-primary">
        <i class="fas fa-calendar-alt me-1"></i>Browse More Events
      </a>
      <a href="#" class="btn btn-outline-primary" onclick="window.print()">
        <i class="fas fa-print me-1"></i>Print Receipt
      </a>
    </div>
  </div>
</div>

<jsp:include page="../common/footer.jsp" />
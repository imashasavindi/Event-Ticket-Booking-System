<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<jsp:include page="../common/header.jsp">
  <jsp:param name="title" value="Book Tickets" />
</jsp:include>

<div class="row mb-4">
  <div class="col-md-6">
    <h2><i class="fas fa-ticket-alt me-2"></i>Book Tickets</h2>
  </div>
  <div class="col-md-6 text-md-end">
    <a href="${pageContext.request.contextPath}/event/details/${event.id}" class="btn btn-outline-primary">
      <i class="fas fa-arrow-left me-1"></i>Back to Event
    </a>
  </div>
</div>

<div class="row">
  <div class="col-md-8">
    <div class="card shadow mb-4">
      <div class="card-header bg-primary text-white">
        <h4 class="mb-0">Booking Form</h4>
      </div>
      <div class="card-body">
        <c:if test="${not empty error}">
          <div class="alert alert-danger">
            <i class="fas fa-exclamation-circle me-2"></i>${error}
          </div>
        </c:if>

        <form action="${pageContext.request.contextPath}/booking/create" method="post">
          <input type="hidden" name="eventId" value="${event.id}">

          <div class="mb-3">
            <label for="tickets" class="form-label">Number of Tickets</label>
            <input type="number" class="form-control" id="tickets" name="tickets" min="1" max="${event.availableSeats}" required>
            <div class="form-text">Maximum available: ${event.availableSeats}</div>
          </div>

          <div class="mb-3">
            <label for="seatNumbers" class="form-label">Seat Numbers (Optional)</label>
            <input type="text" class="form-control" id="seatNumbers" name="seatNumbers" placeholder="e.g. A1, A2, A3">
            <div class="form-text">Leave blank for auto-assignment</div>
          </div>

          <div class="d-grid gap-2">
            <button type="submit" class="btn btn-primary btn-lg">
              <i class="fas fa-shopping-cart me-1"></i>Proceed to Payment
            </button>
          </div>
        </form>
      </div>
    </div>
  </div>

  <div class="col-md-4">
    <div class="card shadow">
      <div class="card-header bg-primary text-white">
        <h4 class="mb-0">Event Details</h4>
      </div>
      <div class="card-body">
        <h5>${event.name}</h5>
        <p><i class="fas fa-map-marker-alt text-primary me-2"></i>${event.venue}</p>
        <p><i class="fas fa-calendar-day text-primary me-2"></i>
          <fmt:parseDate value="${event.date}" pattern="yyyy-MM-dd'T'HH:mm" var="parsedDate" type="both" />
          <fmt:formatDate value="${parsedDate}" pattern="MMM dd, yyyy hh:mm a" />
        </p>
        <hr>
        <p><strong>Price per ticket:</strong> $${event.ticketPrice}</p>
        <p><strong>Available seats:</strong> ${event.availableSeats}</p>
      </div>
    </div>
  </div>
</div>

<jsp:include page="../common/footer.jsp" />
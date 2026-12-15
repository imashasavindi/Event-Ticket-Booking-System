<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<jsp:include page="../common/header.jsp">
  <jsp:param name="title" value="${event.name}" />
</jsp:include>

<div class="row">
  <div class="col-md-8">
    <div class="card shadow mb-4">
      <div class="card-header bg-primary text-white">
        <h3 class="card-title mb-0">${event.name}</h3>
      </div>
      <div class="card-body">
        <div class="mb-4">
          <h5><i class="fas fa-info-circle me-2"></i>Event Details</h5>
          <p>${event.description}</p>
        </div>

        <div class="row mb-3">
          <div class="col-md-6">
            <h5><i class="fas fa-map-marker-alt me-2"></i>Venue</h5>
            <p>${event.venue}</p>
          </div>
          <div class="col-md-6">
            <h5><i class="fas fa-calendar-alt me-2"></i>Date & Time</h5>
            <p>
              <fmt:parseDate value="${event.date}" pattern="yyyy-MM-dd'T'HH:mm" var="parsedDate" type="both" />
              <fmt:formatDate value="${parsedDate}" pattern="MMMM dd, yyyy hh:mm a" />
            </p>
          </div>
        </div>

        <div class="row mb-4">
          <div class="col-md-6">
            <h5><i class="fas fa-tag me-2"></i>Ticket Price</h5>
            <p>$${event.ticketPrice}</p>
          </div>
          <div class="col-md-6">
            <h5><i class="fas fa-chair me-2"></i>Availability</h5>
            <p>
              <c:choose>
                <c:when test="${event.availableSeats > 0}">
                  <span class="text-success">${event.availableSeats} of ${event.totalSeats} seats available</span>
                </c:when>
                <c:otherwise>
                  <span class="text-danger">Sold Out</span>
                </c:otherwise>
              </c:choose>
            </p>
          </div>
        </div>

        <div class="row">
          <div class="col-12">
            <div class="d-grid gap-2 d-md-flex justify-content-md-start">
              <a href="${pageContext.request.contextPath}/event/list" class="btn btn-outline-primary">
                <i class="fas fa-arrow-left me-1"></i>Back to Events
              </a>
              <c:if test="${not empty sessionScope.user && event.availableSeats > 0}">
                <a href="${pageContext.request.contextPath}/booking/book/${event.id}" class="btn btn-primary">
                  <i class="fas fa-ticket-alt me-1"></i>Book Tickets
                </a>
              </c:if>
              <c:if test="${sessionScope.isAdmin == true}">
                <a href="${pageContext.request.contextPath}/event/edit/${event.id}" class="btn btn-warning">
                  <i class="fas fa-edit me-1"></i>Edit Event
                </a>
                <a href="${pageContext.request.contextPath}/event/delete/${event.id}" class="btn btn-danger"
                   onclick="return confirm('Are you sure you want to delete this event?');">
                  <i class="fas fa-trash me-1"></i>Delete Event
                </a>
              </c:if>
            </div>
          </div>
        </div>
      </div>
    </div>

    <!-- Reviews Section -->
    <div class="card shadow">
      <div class="card-header bg-primary text-white">
        <h4 class="mb-0"><i class="fas fa-star me-2"></i>Reviews</h4>
      </div>
      <div class="card-body">
        <c:if test="${not empty sessionScope.user}">
          <div class="mb-4">
            <h5>Write a Review</h5>
            <form action="${pageContext.request.contextPath}/event/review" method="post">
              <input type="hidden" name="eventId" value="${event.id}">
              <div class="mb-3">
                <label for="rating" class="form-label">Rating</label>
                <select class="form-select" id="rating" name="rating" required>
                  <option value="">Select Rating</option>
                  <option value="5">5 - Excellent</option>
                  <option value="4">4 - Very Good</option>
                  <option value="3">3 - Good</option>
                  <option value="2">2 - Fair</option>
                  <option value="1">1 - Poor</option>
                </select>
              </div>
              <div class="mb-3">
                <label for="comment" class="form-label">Comment</label>
                <textarea class="form-control" id="comment" name="comment" rows="3"></textarea>
              </div>
              <button type="submit" class="btn btn-primary">
                <i class="fas fa-paper-plane me-1"></i>Submit Review
              </button>
            </form>
          </div>
        </c:if>

        <h5>Event Reviews</h5>
        <div class="mb-3">
          <p>
                        <span class="star-rating">
                            <c:forEach begin="1" end="5" var="i">
                              <i class="fas fa-star${i <= avgRating ? '' : '-o'}"></i>
                            </c:forEach>
                        </span>
            <span class="ms-2">${avgRating}/5 based on ${reviews.size()} reviews</span>
          </p>
        </div>

        <c:choose>
          <c:when test="${not empty reviews}">
            <c:forEach items="${reviews}" var="review">
              <div class="card mb-3">
                <div class="card-body">
                  <div class="d-flex justify-content-between">
                    <h6 class="card-subtitle mb-2 text-muted">Anonymous User</h6>
                    <div class="star-rating">
                      <c:forEach begin="1" end="5" var="i">
                        <i class="fas fa-star${i <= review.rating ? '' : '-o'}"></i>
                      </c:forEach>
                    </div>
                  </div>
                  <p class="card-text">${review.comment}</p>
                  <div class="d-flex justify-content-between">
                    <small class="text-muted">
                      <fmt:parseDate value="${review.reviewDate}" pattern="yyyy-MM-dd'T'HH:mm" var="parsedReviewDate" type="both" />
                      <fmt:formatDate value="${parsedReviewDate}" pattern="MMMM dd, yyyy" />
                    </small>
                    <c:if test="${sessionScope.user.id == review.userId || sessionScope.isAdmin == true}">
                      <div>
                        <a href="${pageContext.request.contextPath}/review/edit/${review.id}" class="btn btn-sm btn-outline-primary">
                          <i class="fas fa-edit"></i>
                        </a>
                        <a href="${pageContext.request.contextPath}/review/delete/${review.id}" class="btn btn-sm btn-outline-danger"
                           onclick="return confirm('Are you sure you want to delete this review?');">
                          <i class="fas fa-trash"></i>
                        </a>
                      </div>
                    </c:if>
                  </div>
                </div>
              </div>
            </c:forEach>
          </c:when>
          <c:otherwise>
            <div class="alert alert-info">
              <i class="fas fa-info-circle me-2"></i>No reviews yet. Be the first to review this event!
            </div>
          </c:otherwise>
        </c:choose>
      </div>
    </div>
  </div>

  <div class="col-md-4">
    <div class="card shadow mb-4">
      <div class="card-header bg-primary text-white">
        <h5 class="card-title mb-0"><i class="fas fa-ticket-alt me-2"></i>Event Summary</h5>
      </div>
      <div class="card-body">
        <ul class="list-group list-group-flush">
          <li class="list-group-item d-flex justify-content-between align-items-center">
            <span><i class="fas fa-calendar me-2"></i>Date</span>
            <span>
                            <fmt:parseDate value="${event.date}" pattern="yyyy-MM-dd'T'HH:mm" var="parsedDate" type="both" />
                            <fmt:formatDate value="${parsedDate}" pattern="MMM dd, yyyy" />
                        </span>
          </li>
          <li class="list-group-item d-flex justify-content-between align-items-center">
            <span><i class="fas fa-clock me-2"></i>Time</span>
            <span>
                            <fmt:formatDate value="${parsedDate}" pattern="hh:mm a" />
                        </span>
          </li>
          <li class="list-group-item d-flex justify-content-between align-items-center">
            <span><i class="fas fa-map-marker-alt me-2"></i>Venue</span>
            <span>${event.venue}</span>
          </li>
          <li class="list-group-item d-flex justify-content-between align-items-center">
            <span><i class="fas fa-tag me-2"></i>Price</span>
            <span>$${event.ticketPrice}</span>
          </li>
          <li class="list-group-item d-flex justify-content-between align-items-center">
            <span><i class="fas fa-chair me-2"></i>Available Seats</span>
            <span>${event.availableSeats} / ${event.totalSeats}</span>
          </li>
        </ul>

        <c:if test="${not empty sessionScope.user && event.availableSeats > 0}">
          <div class="d-grid gap-2 mt-3">
            <a href="${pageContext.request.contextPath}/booking/book/${event.id}" class="btn btn-primary btn-lg">
              <i class="fas fa-ticket-alt me-1"></i>Book Now
            </a>
          </div>
        </c:if>
      </div>
    </div>

    <div class="card shadow">
      <div class="card-header bg-primary text-white">
        <h5 class="card-title mb-0"><i class="fas fa-share-alt me-2"></i>Share This Event</h5>
      </div>
      <div class="card-body">
        <div class="d-flex justify-content-between">
          <a href="#" class="btn btn-outline-primary">
            <i class="fab fa-facebook-f"></i>
          </a>
          <a href="#" class="btn btn-outline-info">
            <i class="fab fa-twitter"></i>
          </a>
          <a href="#" class="btn btn-outline-danger">
            <i class="fab fa-instagram"></i>
          </a>
          <a href="#" class="btn btn-outline-success">
            <i class="fab fa-whatsapp"></i>
          </a>
          <a href="#" class="btn btn-outline-secondary">
            <i class="fas fa-envelope"></i>
          </a>
        </div>
      </div>
    </div>
  </div>
</div>

<jsp:include page="../common/footer.jsp" />
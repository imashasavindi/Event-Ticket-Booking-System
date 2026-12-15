<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<jsp:include page="../common/header.jsp">
    <jsp:param name="title" value="Edit Event" />
</jsp:include>

<div class="row mb-4">
    <div class="col-md-6">
        <h2><i class="fas fa-edit me-2"></i>Edit Event</h2>
    </div>
    <div class="col-md-6 text-md-end">
        <a href="${pageContext.request.contextPath}/event/details/${event.id}" class="btn btn-outline-primary">
            <i class="fas fa-arrow-left me-1"></i>Back to Event Details
        </a>
    </div>
</div>

<div class="row justify-content-center">
    <div class="col-md-10">
        <div class="card shadow">
            <div class="card-header bg-primary text-white">
                <h4 class="mb-0">Event Details</h4>
            </div>
            <div class="card-body">
                <form action="${pageContext.request.contextPath}/event/update" method="post">
                    <input type="hidden" name="id" value="${event.id}">

                    <div class="row mb-3">
                        <div class="col-md-12">
                            <label for="name" class="form-label">Event Name</label>
                            <input type="text" class="form-control" id="name" name="name" value="${event.name}" required>
                        </div>
                    </div>

                    <div class="row mb-3">
                        <div class="col-md-12">
                            <label for="description" class="form-label">Description</label>
                            <textarea class="form-control" id="description" name="description" rows="4" required>${event.description}</textarea>
                        </div>
                    </div>

                    <div class="row mb-3">
                        <div class="col-md-12">
                            <label for="venue" class="form-label">Venue</label>
                            <input type="text" class="form-control" id="venue" name="venue" value="${event.venue}" required>
                        </div>
                    </div>

                    <div class="row mb-3">
                        <div class="col-md-6">
                            <label for="dateTime" class="form-label">Date & Time</label>
                            <fmt:parseDate value="${event.date}" pattern="yyyy-MM-dd'T'HH:mm" var="parsedDate" type="both" />
                            <fmt:formatDate value="${parsedDate}" pattern="yyyy-MM-dd'T'HH:mm" var="formattedDate" />
                            <input type="datetime-local" class="form-control" id="dateTime" name="dateTime" value="${formattedDate}" required>
                        </div>
                        <div class="col-md-6">
                            <label for="ticketPrice" class="form-label">Ticket Price ($)</label>
                            <input type="number" class="form-control" id="ticketPrice" name="ticketPrice" min="0" step="0.01" value="${event.ticketPrice}" required>
                        </div>
                    </div>

                    <div class="row mb-3">
                        <div class="col-md-6">
                            <label for="totalSeats" class="form-label">Total Seats</label>
                            <input type="number" class="form-control" id="totalSeats" name="totalSeats" min="1" value="${event.totalSeats}" required>
                            <div class="form-text">
                                Current available seats: ${event.availableSeats} / ${event.totalSeats}
                            </div>
                        </div>
                        <div class="col-md-6">
                            <label for="popularity" class="form-label">Popularity</label>
                            <input type="number" class="form-control" id="popularity" value="${event.popularity}" readonly disabled>
                            <div class="form-text">
                                Popularity is calculated automatically based on bookings.
                            </div>
                        </div>
                    </div>

                    <div class="d-grid gap-2">
                        <button type="submit" class="btn btn-primary">
                            <i class="fas fa-save me-1"></i>Update Event
                        </button>
                    </div>
                </form>
            </div>
        </div>
    </div>
</div>

<jsp:include page="../common/footer.jsp" />
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<jsp:include page="../common/header.jsp">
    <jsp:param name="title" value="Create Event" />
</jsp:include>

<div class="row mb-4">
    <div class="col-md-6">
        <h2><i class="fas fa-calendar-plus me-2"></i>Create New Event</h2>
    </div>
    <div class="col-md-6 text-md-end">
        <a href="${pageContext.request.contextPath}/event/list" class="btn btn-outline-primary">
            <i class="fas fa-arrow-left me-1"></i>Back to Events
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
                <form action="${pageContext.request.contextPath}/event/create" method="post">
                    <div class="row mb-3">
                        <div class="col-md-12">
                            <label for="name" class="form-label">Event Name</label>
                            <input type="text" class="form-control" id="name" name="name" required>
                        </div>
                    </div>

                    <div class="row mb-3">
                        <div class="col-md-12">
                            <label for="description" class="form-label">Description</label>
                            <textarea class="form-control" id="description" name="description" rows="4" required></textarea>
                        </div>
                    </div>

                    <div class="row mb-3">
                        <div class="col-md-12">
                            <label for="venue" class="form-label">Venue</label>
                            <input type="text" class="form-control" id="venue" name="venue" required>
                        </div>
                    </div>

                    <div class="row mb-3">
                        <div class="col-md-6">
                            <label for="dateTime" class="form-label">Date & Time</label>
                            <input type="datetime-local" class="form-control" id="dateTime" name="dateTime" required>
                        </div>
                        <div class="col-md-6">
                            <label for="ticketPrice" class="form-label">Ticket Price ($)</label>
                            <input type="number" class="form-control" id="ticketPrice" name="ticketPrice" min="0" step="0.01" required>
                        </div>
                    </div>

                    <div class="row mb-3">
                        <div class="col-md-6">
                            <label for="totalSeats" class="form-label">Total Seats</label>
                            <input type="number" class="form-control" id="totalSeats" name="totalSeats" min="1" required>
                        </div>
                    </div>

                    <div class="d-grid gap-2">
                        <button type="submit" class="btn btn-primary">
                            <i class="fas fa-save me-1"></i>Create Event
                        </button>
                    </div>
                </form>
            </div>
        </div>
    </div>
</div>

<jsp:include page="../common/footer.jsp" />
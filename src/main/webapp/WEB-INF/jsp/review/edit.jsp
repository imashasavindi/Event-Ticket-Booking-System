<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<jsp:include page="../common/header.jsp">
    <jsp:param name="title" value="Edit Review" />
</jsp:include>

<div class="row mb-4">
    <div class="col-md-6">
        <h2><i class="fas fa-edit me-2"></i>Edit Review</h2>
    </div>
    <div class="col-md-6 text-md-end">
        <a href="${pageContext.request.contextPath}/event/details/${review.eventId}" class="btn btn-outline-primary">
            <i class="fas fa-arrow-left me-1"></i>Back to Event
        </a>
    </div>
</div>

<div class="row justify-content-center">
    <div class="col-md-8">
        <div class="card shadow">
            <div class="card-header bg-primary text-white">
                <h4 class="mb-0">Edit Your Review</h4>
            </div>
            <div class="card-body">
                <form action="${pageContext.request.contextPath}/review/update" method="post">
                    <input type="hidden" name="reviewId" value="${review.id}">

                    <div class="mb-3">
                        <label for="rating" class="form-label">Rating</label>
                        <select class="form-select" id="rating" name="rating" required>
                            <option value="5" ${review.rating == 5 ? 'selected' : ''}>5 - Excellent</option>
                            <option value="4" ${review.rating == 4 ? 'selected' : ''}>4 - Very Good</option>
                            <option value="3" ${review.rating == 3 ? 'selected' : ''}>3 - Good</option>
                            <option value="2" ${review.rating == 2 ? 'selected' : ''}>2 - Fair</option>
                            <option value="1" ${review.rating == 1 ? 'selected' : ''}>1 - Poor</option>
                        </select>
                    </div>

                    <div class="mb-3">
                        <label for="comment" class="form-label">Comment</label>
                        <textarea class="form-control" id="comment" name="comment" rows="5">${review.comment}</textarea>
                    </div>

                    <div class="d-grid gap-2">
                        <button type="submit" class="btn btn-primary">
                            <i class="fas fa-save me-1"></i>Update Review
                        </button>
                    </div>
                </form>
            </div>
        </div>
    </div>
</div>

<jsp:include page="../common/footer.jsp" />
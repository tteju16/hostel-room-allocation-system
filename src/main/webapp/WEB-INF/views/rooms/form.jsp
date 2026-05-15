<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Room Form - Hostel HMS</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">
</head>
<body>
<nav class="navbar navbar-expand-lg navbar-dark bg-dark">
    <div class="container-fluid">
        <a class="navbar-brand fw-bold" href="/"><i class="bi bi-building"></i> Hostel HMS</a>
        <div class="navbar-nav ms-3">
            <a class="nav-link text-white active" href="/rooms">Rooms</a>
            <a class="nav-link text-white" href="/students">Students</a>
            <a class="nav-link text-white" href="/allocations">Allocations</a>
            <a class="nav-link text-white" href="/requests">Requests</a>
        </div>
    </div>
</nav>

<div class="container mt-4">
    <div class="row justify-content-center">
        <div class="col-md-6">
            <div class="card shadow-sm">
                <div class="card-header bg-dark text-white">
                    <c:choose>
                        <c:when test="${room.id != null}">Edit Room</c:when>
                        <c:otherwise>Add New Room</c:otherwise>
                    </c:choose>
                </div>
                <div class="card-body">
                    <c:set var="action" value="${room.id != null ? '/rooms/edit/'.concat(room.id) : '/rooms/add'}"/>
                    <form action="${action}" method="post">
                        <div class="mb-3">
                            <label class="form-label">Room Number</label>
                            <input type="text" name="roomNumber" class="form-control"
                                   value="${room.roomNumber}" required placeholder="e.g. 101">
                        </div>
                        <div class="mb-3">
                            <label class="form-label">Type</label>
                            <select name="type" class="form-select" required>
                                <option value="">-- Select Type --</option>
                                <c:forEach var="t" items="${roomTypes}">
                                    <option value="${t}" ${room.type == t ? 'selected' : ''}>${t}</option>
                                </c:forEach>
                            </select>
                        </div>
                        <div class="mb-3">
                            <label class="form-label">Floor</label>
                            <input type="number" name="floor" class="form-control"
                                   value="${room.floor}" required min="0">
                        </div>
                        <div class="mb-3">
                            <label class="form-label">Status</label>
                            <select name="status" class="form-select">
                                <c:forEach var="s" items="${roomStatuses}">
                                    <option value="${s}" ${room.status == s ? 'selected' : ''}>${s}</option>
                                </c:forEach>
                            </select>
                        </div>
                        <div class="d-flex gap-2">
                            <button type="submit" class="btn btn-primary">Save</button>
                            <a href="/rooms" class="btn btn-secondary">Cancel</a>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>
</div>
</body>
</html>

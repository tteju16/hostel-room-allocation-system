package com.hostel.repository;

import com.hostel.model.RoomRequest;
import org.springframework.data.jpa.repository.JpaRepository;
import java.util.List;

public interface RoomRequestRepository extends JpaRepository<RoomRequest, Long> {
    List<RoomRequest> findByStatus(RoomRequest.RequestStatus status);
    long countByStatus(RoomRequest.RequestStatus status);
}

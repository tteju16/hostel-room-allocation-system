package com.hostel.service;

import com.hostel.model.RoomRequest;
import com.hostel.repository.RoomRequestRepository;
import org.springframework.stereotype.Service;
import java.util.List;
import java.util.Optional;

@Service
public class RoomRequestService {

    private final RoomRequestRepository requestRepository;

    public RoomRequestService(RoomRequestRepository requestRepository) {
        this.requestRepository = requestRepository;
    }

    public List<RoomRequest> getAllRequests() {
        return requestRepository.findAll();
    }

    public List<RoomRequest> getPendingRequests() {
        return requestRepository.findByStatus(RoomRequest.RequestStatus.PENDING);
    }

    public Optional<RoomRequest> getById(Long id) {
        return requestRepository.findById(id);
    }

    public RoomRequest save(RoomRequest request) {
        return requestRepository.save(request);
    }

    public void approve(Long id) {
        requestRepository.findById(id).ifPresent(r -> {
            r.setStatus(RoomRequest.RequestStatus.APPROVED);
            requestRepository.save(r);
        });
    }

    public void reject(Long id) {
        requestRepository.findById(id).ifPresent(r -> {
            r.setStatus(RoomRequest.RequestStatus.REJECTED);
            requestRepository.save(r);
        });
    }

    public long countPending() {
        return requestRepository.countByStatus(RoomRequest.RequestStatus.PENDING);
    }
}

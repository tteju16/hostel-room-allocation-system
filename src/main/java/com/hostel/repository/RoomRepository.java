package com.hostel.repository;

import com.hostel.model.Room;
import org.springframework.data.jpa.repository.JpaRepository;
import java.util.List;

public interface RoomRepository extends JpaRepository<Room, Long> {
    List<Room> findByStatus(Room.RoomStatus status);
    List<Room> findByStatusNot(Room.RoomStatus status);
}

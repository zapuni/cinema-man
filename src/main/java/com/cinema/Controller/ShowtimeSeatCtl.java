package com.cinema.Controller;

import com.cinema.DAO.SeatDAO;
import jakarta.servlet.ServletContextEvent;
import jakarta.servlet.ServletContextListener;
import jakarta.servlet.annotation.WebListener;

import java.util.Timer;
import java.util.TimerTask;

@WebListener
public class ShowtimeSeatCtl implements ServletContextListener {
    private Timer timer;

    @Override
    public void contextInitialized(ServletContextEvent sce) {
        // Khởi tạo Timer để chạy task định kỳ
        timer = new Timer("SeatCleanupTimer", true);

        // Tạo TimerTask để giải phóng ghế hết hạn
        TimerTask cleanupTask = new TimerTask() {
            @Override
            public void run() {
                try {
                    SeatDAO seatDAO = new SeatDAO();
                    int releasedCount = seatDAO.releaseExpiredSeats();
                    if (releasedCount > 0) {
                        System.out.println("[SeatCleanup] Released " + releasedCount + " expired seats");
                    }
                } catch (Exception e) {
                    System.err.println("[SeatCleanup] Error releasing expired seats: " + e.getMessage());
                    e.printStackTrace();
                }
            }
        };

        // Chạy task mỗi 1 phút (60000 milliseconds)
        // Delay 0 để chạy ngay khi start, sau đó lặp lại mỗi 0.5 phút
        timer.scheduleAtFixedRate(cleanupTask, 0, 30000);

        System.out.println("[SeatCleanup] Seat cleanup timer started - running every 1 minute");
    }

    @Override
    public void contextDestroyed(ServletContextEvent sce) {
        // Dừng timer khi ứng dụng shutdown
        if (timer != null) {
            timer.cancel();
            System.out.println("[SeatCleanup] Seat cleanup timer stopped");
        }
    }
}

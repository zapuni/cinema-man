package com.cinema.Model;

import java.time.LocalDateTime;
import java.util.List;

public class Booking {
    private int id;
    private LocalDateTime bookingTime;
    private String status;
    private double discountApplied;
    private double totalAmount;
    private Staff saler;
    private Customer cus;
    private Invoice inv;
    private Payment pay;
    private List<Ticket> ticket;

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public LocalDateTime getBookingTime() {
        return bookingTime;
    }

    public void setBookingTime(LocalDateTime bookingTime) {
        this.bookingTime = bookingTime;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    public double getDiscountApplied() {
        return discountApplied;
    }

    public void setDiscountApplied(double discountApplied) {
        this.discountApplied = discountApplied;
    }

    public double getTotalAmount() {
        return totalAmount;
    }

    public void setTotalAmount(double totalAmount) {
        this.totalAmount = totalAmount;
    }

    public Staff getSaler() {
        return saler;
    }

    public void setSaler(Staff saler) {
        this.saler = saler;
    }

    public Customer getCus() {
        return cus;
    }

    public void setCus(Customer cus) {
        this.cus = cus;
    }

    public Invoice getInv() {
        return inv;
    }

    public void setInv(Invoice inv) {
        this.inv = inv;
    }

    public Payment getPay() {
        return pay;
    }

    public void setPay(Payment pay) {
        this.pay = pay;
    }

    public List<Ticket> getTicket() {
        return ticket;
    }

    public void setTicket(List<Ticket> ticket) {
        this.ticket = ticket;
    }
}



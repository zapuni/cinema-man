package com.cinema.Model;

import java.time.LocalDate;
import java.time.LocalDateTime;

public class ShowtimeSeatPrice {
    private double price;
    private String currency;
    private LocalDate effectiveFrom;
    private LocalDateTime lockedUntil;
    private Seat seat;
    private Showtime st;

    public double getPrice() {
        return price;
    }

    public void setPrice(double price) {
        this.price = price;
    }

    public String getCurrency() {
        return currency;
    }

    public void setCurrency(String currency) {
        this.currency = currency;
    }

    public LocalDate getEffectiveFrom() {
        return effectiveFrom;
    }

    public void setEffectiveFrom(LocalDate effectiveFrom) {
        this.effectiveFrom = effectiveFrom;
    }

    public LocalDateTime getLockedUntil() {
        return lockedUntil;
    }

    public void setLockedUntil(LocalDateTime lockedUntil) {
        this.lockedUntil = lockedUntil;
    }

    public Seat getSeat() {
        return seat;
    }

    public void setSeat(Seat seat) {
        this.seat = seat;
    }

    public Showtime getSt() {
        return st;
    }

    public void setSt(Showtime st) {
        this.st = st;
    }
}



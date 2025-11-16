package com.cinema.Model;

public class Ticket {
    private int id;
    private double price;
    private Seat seat;
    private Showtime st;

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public double getPrice() {
        return price;
    }

    public void setPrice(double price) {
        this.price = price;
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



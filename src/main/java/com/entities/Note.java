package com.entities;

import java.util.Date;
import java.util.Random;

import jakarta.persistence.*;

@Entity
public class Note {

	@Id
	private int id;
	private String title;
	@Lob
	@Column(name = "content", columnDefinition = "TEXT")
	private String content;
	private Date addedDate;
	 @ManyToOne
	    private User user;
	 
	 public User getUser() { return user; }
	    public void setUser(User user) { this.user = user; }
	    
	public int getId() {
		return id;
	}
	public void setId(int id) {
		this.id = id;
	}
	public String getTitle() {
		return title;
	}
	public void setTitle(String title) {
		this.title = title;
	}
	public String getContent() {
		return content;
	}
	public void setContent(String content) {
		this.content = content;
	}
	public Date getAddedDate() {
		return addedDate;
	}
	public void setAddedDate(Date addedDate) {
		this.addedDate = addedDate;
	}
	public Note(String title, String content, Date addedDate, User user) {
		super();
		this.id = new Random().nextInt(100000);
		this.title = title;
		this.content = content;
		this.addedDate = addedDate;
		this.user = user;
	}
	public Note() {
		super();
		// TODO Auto-generated constructor stub
	}
	
	
}

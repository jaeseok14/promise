package kr.or.ddit.exception;

import java.time.LocalDateTime;

public class ErrorResponse {
	private int statusCode;
	private String error;
	private String message;
	private String timestamp = LocalDateTime.now().toString();
	private String status;
	
	public ErrorResponse(int statusCode, String error, String message,String status) {
		this.statusCode = statusCode;
		this.error = error;
		this.message = message;
		this.status = status;
	}
}

package kr.or.ddit.exception;

import org.springframework.http.HttpStatus;
import org.springframework.web.bind.annotation.ResponseStatus;

@ResponseStatus(HttpStatus.PARTIAL_CONTENT)
public class PartialContentException extends RuntimeException{
	
	public PartialContentException() {
		super();
	}
	
	public PartialContentException(String message){
		super(message);
	}
	
	public PartialContentException(String message, Throwable cause) {
		super(message,cause);
	}
	
	public PartialContentException(Throwable cause) {
		super(cause);
	}
}

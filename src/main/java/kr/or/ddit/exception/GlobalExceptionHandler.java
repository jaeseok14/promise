package kr.or.ddit.exception;

import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.ControllerAdvice;
import org.springframework.web.bind.annotation.ExceptionHandler;

import lombok.extern.slf4j.Slf4j;

@Slf4j
@ControllerAdvice
public class GlobalExceptionHandler {

	@ExceptionHandler(NoDataFoundException.class)
	public ResponseEntity<ErrorResponse> handleNoDataFoundException(NoDataFoundException ex) {
		ErrorResponse errorResponse = new ErrorResponse(
				HttpStatus.NOT_FOUND.value(),
				HttpStatus.NOT_FOUND.getReasonPhrase(),
				ex.getMessage(),
				"failed");
		return ResponseEntity.status(HttpStatus.NOT_FOUND).body(errorResponse);
	}

	@ExceptionHandler(InsertFailedException.class)
	public ResponseEntity<ErrorResponse> handleInsertFailedException(InsertFailedException ex) {
		ErrorResponse errorResponse = new ErrorResponse(
				HttpStatus.UNPROCESSABLE_ENTITY.value(),
				HttpStatus.UNPROCESSABLE_ENTITY.getReasonPhrase(),
				ex.getMessage(),
				"failed");
		return ResponseEntity.status(HttpStatus.UNPROCESSABLE_ENTITY).body(errorResponse);
	}

	@ExceptionHandler(InvalidPaymentException.class)
	public ResponseEntity<ErrorResponse> handleInvalidPaymentException(InvalidPaymentException ex) {
		ErrorResponse errorResponse = new ErrorResponse(
				HttpStatus.BAD_REQUEST.value(),
				HttpStatus.BAD_REQUEST.getReasonPhrase(),
				ex.getMessage(),
				"failed");
		return ResponseEntity.status(HttpStatus.BAD_REQUEST).body(errorResponse);
	}
	
	@ExceptionHandler(PartialContentException.class)
	public ResponseEntity<ErrorResponse> handlePartialContentException(PartialContentException ex){
		ErrorResponse errorResponse = new ErrorResponse(
				HttpStatus.PARTIAL_CONTENT.value(),
				HttpStatus.PARTIAL_CONTENT.getReasonPhrase(),
				ex.getMessage(),
				"failed"
				);
		return ResponseEntity.status(HttpStatus.PARTIAL_CONTENT).body(errorResponse);
	}

	// 일반 예외처리는 나중에 주석 해제? -----------------------------------------------------
//    @ExceptionHandler(Exception.class)
//    public ResponseEntity<ErrorResponse> handleGenericException(Exception ex) {
//        ErrorResponse errorResponse = new ErrorResponse(
//            HttpStatus.INTERNAL_SERVER_ERROR.value(),
//            HttpStatus.INTERNAL_SERVER_ERROR.getReasonPhrase(),
//            "서버 내부 오류가 발생했습니다."
//        );
//        log.error(ex.toString()); // 또는 로그 기록
//        return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR).body(errorResponse);
//    }

}

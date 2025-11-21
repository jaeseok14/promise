package kr.or.ddit.aop;

import java.util.Collection;
import java.util.List;
import java.util.Map;

import org.aspectj.lang.JoinPoint;
import org.aspectj.lang.annotation.AfterReturning;
import org.aspectj.lang.annotation.Aspect;
import org.aspectj.lang.annotation.Before;
import org.aspectj.lang.reflect.CodeSignature;
import org.springframework.stereotype.Component;

import lombok.extern.slf4j.Slf4j;

@Slf4j
@Aspect
@Component
public class ControllerLoggingAspect {

	@Before("execution(* kr.or.ddit..controller..*(..))")
	public void logControllerMethodParams(JoinPoint joinPoint) {
		try {
			// 컨트롤러명
			String className = joinPoint.getTarget().getClass().getSimpleName();
			// 메서드명
			String methodName = joinPoint.getSignature().getName();
			// 파라미터명 배열
			String[] paramNames = ((CodeSignature) joinPoint.getSignature()).getParameterNames();
			// 파라미터 값 배열
			Object[] paramValues = joinPoint.getArgs();
			
			StringBuilder sb = new StringBuilder("Parameters: ");
			
			for (int i = 0; i < paramNames.length; i++) {
	            sb.append(paramNames[i]).append("=");

	            Object value = paramValues[i];
	            if (value == null) {
	                sb.append("null");
	            } else if (value instanceof String && ((String) value).isEmpty()) {
	                sb.append("empty string");
	            } else if (value instanceof Map) {
	                Map<?, ?> map = (Map<?, ?>) value;
	                if (map.isEmpty()) {
	                    sb.append("empty map");
	                } else {
	                    sb.append("map contents: {");
	                    boolean first = true;
	                    for (Map.Entry<?, ?> entry : map.entrySet()) {
	                        if (!first) sb.append(", ");
	                        sb.append(entry.getKey()).append(": ")
	                          .append(entry.getValue() != null ? entry.getValue().toString() : "null");
	                        first = false;
	                    }
	                    sb.append("}");
	                }
	            } else if (value instanceof List) {
	                List<?> list = (List<?>) value;
	                if (list.isEmpty()) {
	                    sb.append("empty list");
	                } else {
	                    sb.append("list contents: [");
	                    boolean first = true;
	                    for (Object elem : list) {
	                        if (!first) sb.append(", ");
	                        sb.append(elem != null ? elem.toString() : "null");
	                        first = false;
	                    }
	                    sb.append("]");
	                }
	            } else if (value instanceof Collection) {
	                Collection<?> collection = (Collection<?>) value;
	                if (collection.isEmpty()) {
	                    sb.append("empty collection");
	                } else {
	                    sb.append("collection contents: [");
	                    boolean first = true;
	                    for (Object elem : collection) {
	                        if (!first) sb.append(", ");
	                        sb.append(elem != null ? elem.toString() : "null");
	                        first = false;
	                    }
	                    sb.append("]");
	                }
	            } else {
	                sb.append(value.toString());
	            }

	            if (i < paramNames.length - 1) {
	                sb.append(", ");
	            }
	        }

	        if (paramNames.length == 0) {
	            sb.append("Null");
	        }
			log.debug("***********************************************************");
			log.debug("Controller Aspect [Input] - "+ className +"."+ methodName +"()");
			log.debug(sb.toString());
			log.debug("***********************************************************");
		} catch(Exception e) {
			log.error("Exception during logging controller params",e);
		}
	
	}
//	@AfterReturning(pointcut = "execution(* kr.or.ddit..controller..*(..))", returning="returnValue")
//	public void logControllerMethodReturnValue(JoinPoint joinPoint,Object returnValue) {
//		try {
//			// 컨트롤러명
//			String className = joinPoint.getTarget().getClass().getSimpleName();
//			// 메서드명
//			String methodName = joinPoint.getSignature().getName();
//			String returnValueStr = null;
//			if(returnValue == null) {
//				returnValueStr = "NULL";
//			} else {
//				returnValueStr = returnValue.toString();
//			}
//			log.debug("***********************************************************");
//			log.debug("Controller Aspect [Output] - "+ className +"."+ methodName +"()");
//			log.debug("Return Value: "+ returnValueStr);
//			log.debug("***********************************************************");
//		} catch(Exception e) {
//			log.error("Exception during logging controller return value",e);
//		}
//	}
}

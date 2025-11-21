package kr.or.ddit.util;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

public class ParamMap extends HashMap<String, Object> {
	private ParamMap() {
	}

	public static ParamMap init() {
		return new ParamMap();
	}
	public static ParamMap init(Map<String,Object> param) {
		ParamMap paramMap = new ParamMap();
		if(param != null) {
			paramMap.putAll(param);
		}
		return paramMap;
	}
	public String getString(String key) {
		Object value = this.get(key);
		if(value == null) {
			return null;
		}
		return (String) value;
	}

	public String toString(String key) {
		Object object = this.get(key);
		if (object == null) {
			return null;
		} else {
			return String.valueOf(object);
		}
	}

	public Integer getInteger(String key) {
		Object value = this.get(key);
		if(value == null) {
			return null;
		}
		return (Integer) value;
	}

	public <T> T get(String key, Class<T> clazz) {
		Object value = this.get(key);
		if(value == null) {
			return null;
		}
		return (T) value;
	}
	public List<String> getNullKeys() {
	    List<String> nullKeys = new ArrayList<>();
	    for (Entry<String, Object> entry : this.entrySet()) {
	        if (entry.getValue() == null) {
	            nullKeys.add(entry.getKey());
	        }
	    }
	    return nullKeys;
	}
}

package kr.or.ddit.admin.adminCalendar.service;

import java.util.List;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import kr.or.ddit.admin.adminCalendar.mapper.IScheduleMapper;
import kr.or.ddit.vo.ScheduleVO;


/**
 * <pre>
 * PROJ : PromiseProject
 * NAME : ScheduleServiceImpl
 * DESC : 스케쥴 CRUD
 * </pre>
 * 
 * 
 * @author [대덕인재개발원/능력개발팀] PYH
 * @version 1.0, 2025.08
 */
@Service
public class ScheduleServiceImpl implements IScheduleService {

	@Autowired
	private IScheduleMapper mapper;
	
	
	/**
	 * <p>
	 * 게시판 검색 이벤트
	 * </p>
	 * 
	 * @date 2025.08.27
	 * @author PYH(ddit)
	 * @param 없음
	 * @return 일정을 리스트로 담아서 리턴
	 */
	@Override
	public List<ScheduleVO> selectScheduleList(Long id) {
		List<ScheduleVO> list = mapper.selectScheduleList(id);		
		return list;
	} 
	
	/**
	 * <p>
	 * 게시판 삽입 이벤트
	 * </p>
	 * 
	 * @date 2025.08.27
	 * @author PYH(ddit)
	 * @param json을 담을 map
	 * @return 시퀀스다음값
	 */
	public Long insertEvent(Map<String,Object> p) {
	    mapper.insertEvent(p);
	    return mapper.currval();
	}

	/**
	 * <p>
	 * 게시판 업데이트 이벤트
	 * </p>
	 * 
	 * @date 2025.08.27
	 * @author PYH(ddit)
	 * @param 게시판id와 json을 담을 map
	 * @return 없음
	 */
	public void updateEvent(Long id, Map<String,Object> p) {
	    mapper.updateEvent(id, p);
	}

	/**
	 * <p>
	 * 게시판 삭제 이벤트
	 * </p>
	 * 
	 * @date 2025.08.27
	 * @author PYH(ddit)
	 * @param 스케쥴 id
	 * @return 없음
	 */
	public void deleteEvent(Long id) {
	    mapper.deleteEvent(id);
	}

	/**
	 * <p>
	 * 게시판 아이디로 검색 이벤트
	 * </p>
	 * 
	 * @date 2025.08.27
	 * @author PYH(ddit)
	 * @param 스케쥴 id
	 * @return 스케쥴 VO
	 */
	public ScheduleVO selectById(Long id) {
	    return mapper.selectById(id);
	}

}



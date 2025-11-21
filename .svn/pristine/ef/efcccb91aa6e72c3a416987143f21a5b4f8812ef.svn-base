package kr.or.ddit.admin.adminCalendar.service;

import java.util.List;
import java.util.Map;

import kr.or.ddit.vo.ScheduleVO;

public interface IScheduleService {
    
    /** 일정 전체 조회 */
    public List<ScheduleVO> selectScheduleList(Long id);

    /** 일정 등록 */
    public Long insertEvent(Map<String, Object> p);

    /** 일정 수정 */
    public void updateEvent(Long id, Map<String, Object> p);

    /** 일정 삭제 */
    public void deleteEvent(Long id);

    /** 단건 조회 */
    public ScheduleVO selectById(Long id);
}

package kr.or.ddit.admin.adminCalendar.mapper;

import java.util.List;
import java.util.Map;

import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;

import kr.or.ddit.vo.ScheduleVO;

@Mapper
public interface IScheduleMapper {
	public List<ScheduleVO> selectScheduleList(Long id);

	public int insertEvent(@Param("p") Map<String,Object> p);
	public int updateEvent(@Param("id") Long id, @Param("p") Map<String,Object> p);
	public int deleteEvent(@Param("id") Long id);
	public ScheduleVO selectById(@Param("id") Long id);
	public Long currval();

}
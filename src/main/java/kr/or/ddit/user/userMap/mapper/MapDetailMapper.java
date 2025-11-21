package kr.or.ddit.user.userMap.mapper;

import java.util.List;
import org.apache.ibatis.annotations.Mapper;
import kr.or.ddit.vo.MapDetailVO;
import kr.or.ddit.vo.PharmTimeVO;

@Mapper
public interface MapDetailMapper {
    MapDetailVO selectDetail(Integer bcncNo);
    List<PharmTimeVO> selectTimes(Integer bcncNo);
}

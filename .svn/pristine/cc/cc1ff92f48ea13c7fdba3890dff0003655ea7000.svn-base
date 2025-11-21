// src/main/java/kr/or/ddit/pharmacist/pharmPoint/mapper/IPharmPointMapper.java
package kr.or.ddit.pharmacist.pharmPoint.mapper;

import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;

@Mapper
public interface IPharmPointMapper {
	
	int findBcncNoByUserNo(@Param("userNo") int userNo);

    int insertPointHistoryCharge(@Param("bcncNo") int bcncNo,
                                 @Param("changePoint") long changePoint,
                                 @Param("remark") String remark,
                                 @Param("bcncOrderNo") Integer bcncOrderNo, // null 가능
                                 @Param("rtngudNo") Integer rtngudNo);      // null 가능

    int increaseBcncPoint(@Param("bcncNo") int bcncNo,
                          @Param("delta") long delta);
    int selectCurrentPoint(int userNo);
    
}

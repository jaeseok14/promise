package kr.or.ddit.user.userInfo.mapper;

import kr.or.ddit.user.userInfo.vo.UserSimpleVO;
import kr.or.ddit.user.userInfo.vo.UserAdresVO;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;

@Mapper
public interface UserInfoMapper {

    UserSimpleVO selectUserMe(@Param("userNo") Long userNo);

    // 선택된 배송지(없으면 null)
    UserAdresVO selectSelectedAddress(@Param("userNo") Long userNo);

    // 사용자의 주소록 중 최근 1건(없으면 null)
    UserAdresVO selectAnyAddress(@Param("userNo") Long userNo);

    // 주소록이 비었을 때 MBER 기반 fallback
    UserAdresVO selectMemberFallback(@Param("userNo") Long userNo);
}

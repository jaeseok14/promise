// src/main/java/kr/or/ddit/user/userAddr/mapper/UserAddrMapper.java
package kr.or.ddit.user.userAddr.mapper;

import java.util.List;

import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;

import kr.or.ddit.user.userAddr.vo.UserAddrVO;

@Mapper
public interface UserAddrMapper {
    List<UserAddrVO> getAddresses(@Param("userNo") int userNo);

    int insertDefaultAddress(@Param("userNo") int userNo);

    int insertAddress(UserAddrVO vo);

    int clearDefault(@Param("userNo") int userNo);

    int setDefault(@Param("userNo") int userNo, @Param("userAdresNo") int userAdresNo);
    
    int deleteAddress(@Param("userNo") int userNo, @Param("userAdresNo") int userAdresNo);

    String isDefault(@Param("userNo") int userNo, @Param("userAdresNo") int userAdresNo);

    Integer findDefaultCandidate(@Param("userNo") int userNo);
}

// src/main/java/kr/or/ddit/user/shop/mapper/FileMapper.java
package kr.or.ddit.user.shop.mapper;

import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;
import kr.or.ddit.user.shop.vo.FileInfoVO;

import java.util.List;

@Mapper
public interface FileMapper {
    FileInfoVO selectFirstFile(@Param("fileGroupNo") Long fileGroupNo);
    List<FileInfoVO> selectFiles(@Param("fileGroupNo") Long fileGroupNo);
}

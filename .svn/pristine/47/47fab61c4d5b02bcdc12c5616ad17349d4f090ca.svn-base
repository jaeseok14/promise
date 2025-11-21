// src/main/java/kr/or/ddit/user/shop/service/FilesService.java
package kr.or.ddit.user.shop.service;

import java.util.List;

import org.springframework.stereotype.Service;
import lombok.RequiredArgsConstructor;
import kr.or.ddit.user.shop.mapper.FileMapper;
import kr.or.ddit.user.shop.vo.FileInfoVO;

@Service
@RequiredArgsConstructor
public class FilesService implements FilesServiceImpl {

    private final FileMapper fileMapper;

    @Override
    public FileInfoVO getFirstFile(Long fileGroupNo) {
        if (fileGroupNo == null) return null;
        return fileMapper.selectFirstFile(fileGroupNo);
    }

    @Override
    public List<FileInfoVO> getFiles(Long fileGroupNo) {
        if (fileGroupNo == null) return List.of();
        return fileMapper.selectFiles(fileGroupNo);
    }
}

package kr.or.ddit.user.userMap.service;

import org.springframework.stereotype.Service;
import lombok.RequiredArgsConstructor;
import kr.or.ddit.user.userMap.mapper.MapReportMapper;
import kr.or.ddit.vo.SingoVO;

@Service
@RequiredArgsConstructor
public class MapReportServiceImpl implements MapReportService {
    private final MapReportMapper mapper;
    @Override
    public int saveReport(SingoVO vo) { return mapper.insertReport(vo); }
}

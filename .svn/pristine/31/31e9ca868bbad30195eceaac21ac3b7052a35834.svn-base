package kr.or.ddit.user.userMap.service;

import java.util.List;
import org.springframework.stereotype.Service;
import lombok.RequiredArgsConstructor;
import kr.or.ddit.user.userMap.mapper.MapDetailMapper;
import kr.or.ddit.vo.MapDetailVO;
import kr.or.ddit.vo.PharmTimeVO;

@Service
@RequiredArgsConstructor
public class MapDetailServiceImpl implements MapDetailService {
    private final MapDetailMapper mapper;

    @Override
    public MapDetailVO getDetail(Integer bcncNo) {
        MapDetailVO vo = mapper.selectDetail(bcncNo);
        if (vo == null) return null;

        List<PharmTimeVO> times = mapper.selectTimes(bcncNo);
        vo.setBsnTimeList(times);

        // 선택: 서버에서도 openYn 계산 (프론트 fallback 있어도 무방)
        vo.setOpenYn(calcOpenYn(times) ? "Y" : "N");
        return vo;
    }

    // === util ===
    private boolean calcOpenYn(List<PharmTimeVO> list) {
        if (list == null || list.isEmpty()) return false;
        int dow = java.time.LocalDate.now().getDayOfWeek().getValue(); // 월1..일7
        PharmTimeVO today = list.stream()
            .filter(v -> dayToIdx(v.getDay()) == dow).findFirst().orElse(null);
        if (today == null) return false;
        if (!"Y".equalsIgnoreCase(nz(today.getCeckYn()))) return false;

        Integer b = toHHmm(today.getBeginTime());
        Integer c = toHHmm(today.getClosTime());
        if (b == null || c == null) return false;

        int now = java.time.LocalTime.now().getHour()*100 + java.time.LocalTime.now().getMinute();
        return b <= now && now < c;
    }
    private static String nz(String s){ return s==null?"":s; }
    private static int dayToIdx(String v){
        if (v==null) return -1; String s=v.trim();
        switch (s){ case "월":return 1; case "화":return 2; case "수":return 3; case "목":return 4; case "금":return 5; case "토":return 6; case "일":return 7; }
        try { int n=Integer.parseInt(s); if (1<=n&&n<=7) return n; } catch(Exception ignore){}
        return -1;
    }
    private static Integer toHHmm(String s){
        if (s==null) return null;
        String n=s.replaceAll("[^0-9]","");
        if (n.length()==1) n="0"+n+"00";
        else if (n.length()==2) n=n+"00";
        else if (n.length()==3) n="0"+n;
        if (n.length()<4) return null;
        try { return Integer.parseInt(n.substring(0,4)); } catch(Exception e){ return null; }
    }
}

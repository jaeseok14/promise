async function getWrhousListByPrductNo({ prductNo }) {
    let queryParams = `?prductNo=${prductNo}`;
    try {
        const response = await fetch("/admin/delivery/api/wrhouses" + queryParams, {
            method: "GET",
        });
        if (!response.ok) {
            const result = await response.json();
            console.log('result : ', result);
            throw new Error("네트워크에 문제가 있습니다.");
        }
        result = await response.json();
        /* result : Map{
            status: "success",
            dataList:[
                {
                    wrhousNo,
                    wrhousNm,
                    wrhousBassAdres
                }
            ]
        }
        */
        if (result.status == "success") {
            return result.dataList;
        } else {
            console.log("목록 조회 여부 :", result.status);
            throw new Error("창고 목록 조회에 실패했습니다.");
        }
    } catch (error) {
        console.error(error);
        console.log(error.message);
    }
}
async function getInvntryListByWrhousNo({ prductNo, wrhousNo }) {
    let queryParams = `?prductNo=${prductNo}&wrhousNo=${wrhousNo}`;
    try {
        if (!wrhousNo) throw new Error("창고번호가 없습니다.");
        const response = await fetch("/admin/delivery/api/invntries" + queryParams, {
            method: "GET",
        });
        const result = await response.json();
        if (!response.ok) {
            console.log('result : ', result);
            throw new Error("네트워크에 문제가 있습니다.");
        }
        /* result : Map{
            status: "success",
            dataList:[
                {
                    lotNo,
                    invntryUseTmlmtDe,
                    invntryQy
                }
            ]
        }
        */
        if (result.status == "success") {
            return result.dataList;
        } else {
            console.log("목록 조회 여부 :", result.status);
            throw new Error("재고 목록 조회에 실패했습니다.");
        }
    } catch (error) {
        console.error(error);
        console.log(error.message);
        return null;
    }
}
/** 가장 빠른 유효기간 순으로 출고수량이 할당된 재고목록 조회
 * @param prductNo 의약품 제품번호,
 * @param requiredQy 의약품 출고 요청 수량
 * @returns dataList:[
                {
                    allocQy,
                    cstdyMth: 0,
                    invntryQy,
                    invntryUseTmlmtDe,
                    lotNo,
                    prductNo : null,
                    sectorSn : 0,
                    wrhousNm,
                    wrhousNo,
                    wrhousngDt : null,
                    wrhousngNo : 0
                }
            ]|null
 */
async function getInvntryListByDlivyQyForEarliestExpiry({ prductNo, requiredQy }) {
    let queryParams = `?prductNo=${prductNo}&requiredQy=${requiredQy}`;
    try {
        const response = await fetch("/admin/delivery/api/getInvntryListByDlivyQyForEarliestExpiry" + queryParams, {
            method: "GET",
        });
        const result = await response.json();
        if (!response.ok) {
            console.log('result : ', result);
            throw new Error("네트워크에 문제가 있습니다.");
        }
        /* result : Map{
            status: "success",
            dataList:[
                {
                    allocQy,
                    cstdyMth: 0,
                    invntryQy,
                    invntryUseTmlmtDe,
                    lotNo,
                    prductNo : null,
                    sectorSn : 0,
                    wrhousNm,
                    wrhousNo,
                    wrhousngDt : null,
                    wrhousngNo : 0
                }
            ]
        }
        */
        if (result.status == "success") {
            console.log("API_Service.getInvntryListByDlivyQyForEarliestExpiry() result.dataList : ");
            console.log(result.dataList);
            return result.dataList;
        } else {
            console.log("목록 조회 여부 :", result.status);
            throw new Error("재고 목록 조회에 실패했습니다.");
        }
    } catch (error) {
        console.error(error);
        console.log(error.message);
        return null;
    }
}

async function updateDlivy(jsonData) {
    try {
        const response = await fetch("/admin/delivery/api/updateDlivy", {
            method: "PUT",
            headers: {
                [csrfHeaderName]: csrfToken,
                "Content-Type": "application/json;charset=utf-8",
            },
            body: JSON.stringify(jsonData),
        });
        const result = await response.json();
        if (!response.ok) {
            console.log('result : ', result);
            throw new Error("네트워크에 문제가 있습니다.");
        }
        /* result : Map{
            status: "success",
        }
        */
        if (result.status == "success") {
            console.log("API_Service.updateDlivy() 요청 성공");
            return result.status;
        } else {
            console.log("수정 여부 :", result.status);
            console.log(result);
            throw new Error(result.error);
        }
    } catch (error) {
        console.error(error);
        console.log(error.message);
        return null;
    }
}
async function updateDlvySttus(jsonData) {
    try {
        const response = await fetch("/admin/delivery/api/updateDlvySttus", {
            method: "PUT",
            headers: {
                [csrfHeaderName]: csrfToken,
                "Content-Type": "application/json;charset=utf-8",
            },
            body: JSON.stringify(jsonData),
        });
        const result = await response.json();
        if (!response.ok) {
            console.log('result : ', result);
            throw new Error("네트워크에 문제가 있습니다.");
        }
        /* result : Map{
            status: "success",
        }
        */
        if (result.status == "success") {
            console.log("API_Service.updateDlvySttus() 요청 성공");
            return result.status;
        } else {
            console.log("수정 여부 :", result.status);
            console.log(result);
            throw new Error(result.error);
        }
    } catch (error) {
        console.error(error);
        console.log(error.message);
        return null;
    }
}
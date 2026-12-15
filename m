Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797347987;
	b=SiG/4AQoksyqYY9LnpjC93fJbR6C2Z48YybVZi1gWtjXJ01L7IPY2kGPdXruTepDa8rf
	 ufgYauxt7N5ht3ZAdpfwYLM8o2mkoTYd82yTW2cD/oksxXJF0Hw5rwUKLszfV1CbxfHKn
	 9Vl8bzvKvFL2btc6RZCuDHTaCpw/LdQZyX3KWK6W+gs3oG+KIE3R+Sr+cOh1Yb4pr6Soe
	 uHUXBagwp7rzurm4BxX0mv57iIZOFmhS2hmidhDtITEHr754ToogNbO33H/ePgmNb1egy
	 iBxWT23LzCxfVI0zpVSDVJHvvfDqUivVd7FB1lTog/aN9NCMrCHO4/wl0yZB+adQrlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347987;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=jECvWgn1nIxw83dMP8qWK6nUkzk0rt1vBLMxpOvCgSc=;
	b=PsvrD5Z3u77dknKnnPmxfpKEutGglgsu8h5NaarccpFQik6O32/TdF8rvNkmGIbAPGH4
	 P9aEYUGDjS0Dt9eYZWjd23ONG2ubm6nbk0NgCmiAG/pgT1VqwP2T1afLmQ4ipAAG8hAXs
	 f7VkDAffmyREuUNVB/ngyFidB6FbHIcU9hOP4lqt9D6MJLrhNgjupm1zg6CkAiTshpzrn
	 nAW+xetgXV/cwnvWUYKdInGRQDGK2YQzYkt/gEahIWlIwy5RfH4dqYTjRoAfSIx/Ikupf
	 mIjDVbZKQQlTqcVrfE+u8F538i5n9MlZK93NON9oZjPRy/JbdBLNOatDRPqUNfZEmTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AUlteEN3;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Wumy62CJ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F0BA606A321
	for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 15:19:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F0BA606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AUlteEN3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Wumy62CJ
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1SaD351319
	for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 15:19:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=jECvWgn1nIxw83dMP8qWK6
	nUkzk0rt1vBLMxpOvCgSc=; b=AUlteEN3cgnvsBUYNmSBvF12rDlkBlbP+1WiXw
	zboNL32gbkRIYTD77ygs62qk/Q2zakVlg9zAH1WUVrUkBAEJMYYqHn4XpoIMtK9E
	vNNlTpsehf1Nyui6GixfVZcT8ysLjWfXjWsW5UlEKD3tChoYC5LBwOm/zMUc0VTk
	PJuw1zZa9EcviA1zfICfNzVXX+OQRM2huiXGgdgzoiB3YM97hv/Ac0MBDKR0PmGB
	huCZ3biArt7+ciggq056srnAen2vFfxHOWIpYcpsQhbZXjEONjlekw0oD+5Uwbt5
	UcUTmrzcPav0k37HDfugIVQqV1Oiqi//CMKMZjnPpzEB9NFA==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com [209.85.221.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr6gv2xp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 15:19:45 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id 71dfb90a1353d-5f04c3c2d61so254453e0c.1
        for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 07:19:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797347985; x=1797952785; darn=lists.linux.dev;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=jECvWgn1nIxw83dMP8qWK6nUkzk0rt1vBLMxpOvCgSc=;
        b=Wumy62CJcoaF21wGcjWr7WHCRnhUz3hL0Zg8Opsw8nhgYVRtzr1pgAd368z7zsnDhQ
         QcwJ1WEKBMhkrjFVzuQv1CkWhD68DD7alC23nVBuMlVokDuWn02rv8eDSUnMAHHoUCBF
         tiV5ylESwpui8pAzKAMFKZ2W5HGXng17sdKQJa7cw/rbkC6CZ0YgFchVemxBWncwl6fN
         VEWfmM2RPpMS+TElSRqVFBahwYvUWHEHiYalF6H8XaturMY3DjcWd+FBpZhahniX4Blv
         59inAovvwX07A9FYsTnItnqy70R2uUeaQKcZcCnFSn8eR3hgOfkfjKGG6ehUZkSNrdWb
         LgRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797347985; x=1797952785;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=jECvWgn1nIxw83dMP8qWK6nUkzk0rt1vBLMxpOvCgSc=;
        b=TwaJPdcn5RVI2HDKVlnnJa0Zxp8GkqPkM1j7RBkwsCWlaqxACOaXn4ZlMauWXZzqRw
         X0b30D65niLSbyjL/bqztpIectKN89d9S9FCxrJOwwPtPDN94QdK5bTAEl76sX+H2ugu
         2yIwWxwyt94ioSRme0oDU9jpU3lhMlrYVjTqfMTpizm6KVhjANXfQYpeO4AaDVF4RavP
         CqAVhReW/v7OqDttB/EACRvcc1XvFmodv5/K1D86NEV3806abEaczTubYxgyiWZ2bEof
         V9evHo0VGCYXhEYL6BY2KkQCkKHdMEks1B5E9KW+1xt2oP1umr2xx0CAnthlh5gC1R0H
         Q2xw==
X-Forwarded-Encrypted: i=1; AL+hErFul4QD2Y+HLCIqANVf9TAhXdK977wURh8LNAWsisYVS9wfm2VpMPb/oe3WXFmJEM8Ndzg=@lists.linux.dev
X-Gm-Message-State: AB4q+uEgsnP7E2Ee8LQ4122gfuiWeEs7d48jW6EkWH0siggri3ozisyu
	fiGmVzpoW5WFqod4ftLb17C0FpdvpIY3Plw2GBVGbuF0rCw2zELje4kWlHkwQ4XMmTg1rrTEsRY
	3inWUOKNnsiA2pfHcqKS5ddslVBg03c76MLUoKJ/zV03RPn6Ql4DW7UE=
X-Gm-Gg: AZFdTZfO31O7OA1u/MAbYXYQ93eSCue9MDBJKkntIaW3tTSpKqEBM/SHeN6K3fST8sD
	6tGQpKMiF0p4jb20nlz6k9MTRI142bjKzdyCbxjs51u7jVhMaIPy4LftaxoNnlISFX/fsQ1TebO
	QpoBhOs79pRGwmoKcOZXsDqLcJc4AwKV4psQfX4nCAJb/oKLmzgAJSrvWpmStaz5jzGU0iUBp+Z
	OLEj6iD9DznPa8oJ++SYadmOYYWYYZevDbnmgJ9t2rsh0TmYXR0Di/ZylQDV60sDEe9tjpn0v1K
	YFKiU6aD2DPPNDF4k2h12linUDqltIAztKtuKef2FtAlisgnWBalUM9J/MHx8obvlkPp9QTO0d8
	AkCGi5Qi9NVVoGav+Opm9s+tD1JR3Ms9+CJy1sioVmbXt5gBrHxsC99JnvwZvnnLfaQSj6XEErv
	zt5WbQ5tf6ZDAz/NNqlgT2YwcoJISlJu+4/RlSko1wDHx5/QApoSi5QdhMSTPaz3jSOFeCt2e/b
	g==
X-Received: by 2002:a05:6122:4895:b0:5f0:1113:fa02 with SMTP id 71dfb90a1353d-5f180241c92mr4895521e0c.23.1797347984631;
        Tue, 15 Dec 2026 07:19:44 -0800 (PST)
X-Received: by 2002:a05:6122:4895:b0:5f0:1113:fa02 with SMTP id 71dfb90a1353d-5f180241c92mr4895497e0c.23.1797347984243;
        Tue, 15 Dec 2026 07:19:44 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e8f592bsm3992759f8f.25.2026.12.15.07.19.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:19:43 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 16:19:41 +0100
Subject: [PATCH] dt-bindings: mfd: qcom,tcsr: document the Seca TCSR
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-seca-tcsr-v1-1-80a26802d220@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAIxaIWsC/2WNQQ6CMBBFr9J07ZAWAYEY4z0Mi1IHbWKLdAohI
 d7dAu7cTPJ+/ry/cEJvkHjNFu5xMmR6F0EeGNdP5R4I5h6ZpyItZCpzINQKgiYPmaiqmGHXFiW
 P/bfHzsyb69bs7HEYozLsIW8VIejeWhNq5nAO8NNm679FIrUN1uz8v6c1RD04ZREmCQJUKkWBu
 eyOp/LaEyXDqF6rPYnnwpvP5wvRSdHu3gAAAA==
X-Change-ID: 20261215-seca-tcsr-4099612efb68
To: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev,
        devicetree@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1427;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=vWPe6GgNxVDcOh1g1zdoVhPTyM9YawhPjslUfbldwJ4=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrIVqO+4mkjSr/Yl41j/IDotYfHZKUSQDDdh0ii
 8lg5OORRm6JAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCayFajgAKCRAFnS7L/zaE
 wyvED/0TyFDWYQ2nAwdsHIOtnsqN8d+6xcyXtqHLree10AZ84YgxBPeq0LgB+Gkiyn805hqnH7H
 EU2A7ID+/rPc7xS0Lf2FZ9COn2tsrCmPWcMt//DGLGKcVPycJupPJBgUrRxQ80wFHKxK+DUBWu2
 SWpwmVgx+s2RvVZ8rEwpacYpCgrU0bpfVAqVKNU3FSUiTnGvL5LwPHxPIKXKfJReK/pGqK93mxo
 8ZCh0Az+apsAqd9UsNfM3xw9wh89hQPcsH6E/odmVVbVCSOVqpAlOAHIDM+iThagdM+uJJDAK0/
 /O9DgpejxAltDvX/WK9Jg89BkhNcqwvWxCKHKp1hoi9Hh2mnogeKiEYtQLWInO2avK22mZ5iPS4
 tfEY85wYvLfyCMOCrM2oxb1l93pi7BNWdGiyYirTVaY9vy7pb4lOfBTkdN0fnbduQLcj/EfQPml
 wYa3h5GQGBp9Wsfa18yidB445VOn5AIr3wxrdJPdxF8qm+1I0SP+F3jONaQ9Jfi2e3UstMRLUVG
 bfj7PRVsYsPKBVSdYP7b/URMJ4NjLJyflDAZvC8V500SBqVNLwQ04d6S2AYGCDMWKMhXIqNRRJ9
 QfEq1RhUqUbh5FXUwrqSV5P6gUHMPG1P2WCnz1LXwnuRYT0GkAgDFBbydrPwXU41rMmCtAL468o
 fYCltpL1iRVJtlA==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfX5ox8qz5LpeDG
 uNygdv0tG26uFrxdgrLeBbhFFlZYDTmbExbQ95KvR4NOvCgBXwmhyVVTo/M8Dpuok6CHrDUtane
 wuYJSlg8QRwiWSSp4Yg8EYS0uXF6vVk=
X-Proofpoint-ORIG-GUID: fSmcKdD3OXAPgcbmZH9nJN6SR7h2kCEF
X-Proofpoint-GUID: fSmcKdD3OXAPgcbmZH9nJN6SR7h2kCEF
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfX+6LTOki+lW/N
 0PEUMjDCG5RaaGuS5kBjkox/pHYy/iVlwf0J+mYZYd0aP44kiEURqKJ+BgaS06U4CKRFSKTj83x
 ATMQHH9xbnt7eTTYonFa+b4ti/L/AB2V1KtCmI/H7KnILEsaMfyWkC7Hb+Dgl0cN8oVExxgCvGl
 ++mah8ugys/oPPN+qha2XoSiKVDbp5GL3k5gtj30mlntPhDg3ZXw1lSJropfy3S8rgNpi58rTJG
 e9HJ3GZbr2L0S9eQRo5CBedxgwPZ5St9JlQhBVNOt7js6xJMnS1V5ad13HCOSI+lQHqqP1zFqpn
 D8WZoRCKh77JUDZxDeXREqQwz94D16zFLywkQkV1pEfnfksgvfFxMzIB+MZqJwWpQaJ1VRyVzWP
 +fecJbZ4gl0cEx6TqxrFkjqNcCndLiY8YA+Acw2UDQPiI9s/km7kxRTZmFzN9wB9TdcH97GWAEe
 smKDZk2pe26+1miqOsg==
X-Authority-Analysis: v=2.4 cv=QsbLTlyd c=1 sm=1 tr=0 ts=6b215a91 cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=YfGN1eLOjXHYBZ4ghuwA:9 a=QEXdDO2ut3YA:10
 a=vmgOmaN-Xu0dpDh8OwbV:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 malwarescore=0 phishscore=0 bulkscore=0
 priorityscore=1501 spamscore=0 adultscore=0 impostorscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150060

Document the TCSR register block on the Qualcomm Seca SoC.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
This depends on the series fixing the compatible for the Seca TCSR Clock
Controller[1].

[1] https://lore.kernel.org/all/20261215-seca-tcsrcc-fix-name-v1-0-a2106e51f378@oss.qualcomm.com/
---
 Documentation/devicetree/bindings/mfd/qcom,tcsr.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/mfd/qcom,tcsr.yaml b/Documentation/devicetree/bindings/mfd/qcom,tcsr.yaml
index e8a681b5e6ad735e67dae93cb6678730f9ac621e..9bcbeb7a932060166bb48804cfcdb06d634104e5 100644
--- a/Documentation/devicetree/bindings/mfd/qcom,tcsr.yaml
+++ b/Documentation/devicetree/bindings/mfd/qcom,tcsr.yaml
@@ -37,6 +37,7 @@ properties:
           - qcom,sdx55-tcsr
           - qcom,sdx65-tcsr
           - qcom,sdx75-tcsr
+          - qcom,seca-tcsr
           - qcom,shikra-tcsr
           - qcom,sm4450-tcsr
           - qcom,sm6115-tcsr

---
base-commit: 5fa7aeef795f0a0e9803b0413b57983709ceff5b
change-id: 20261215-seca-tcsr-4099612efb68
prerequisite-message-id: <20261215-seca-tcsrcc-fix-name-v1-0-a2106e51f378@oss.qualcomm.com>
prerequisite-patch-id: 43e87e951b0b4336389ad19103cb14b36b054f6c
prerequisite-patch-id: 68428bd91eb89b4e776c10b9d8327fc94cd04132

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>


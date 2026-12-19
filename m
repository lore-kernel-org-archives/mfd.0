Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797678785;
	b=TyOdpEfEd/zHXHc1r8PdVdewfmME8R9LaRw3EtSMuOorvtnqLYTH9BMK6AAtW5HqkPRl
	 9PGROkyCKphrqdYtET4T2V2wjlacYxo+B96yMA7Cz/nBOleeModRWKKfgGH1oRDi8zX+6
	 mUEqhCM+/YfcRMTV04h9zkPN/z3/05YxUusek2plxlgw3Qis3k0GP/YQsrxOmjf4Ivzxf
	 us027GrhK8G8vugAQXUZAPEX7fA9VtgOqXOxyYTR9cGZyjKDv+PgIhZHYyoQzpdQxzOTu
	 T/Rw5ThLDZ3wImgqfVoYwxvUvFJNK8RuN9mFlCiHJwiN4kMLZYSSd/tGsnhm7OUYjtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797678785;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=jrpghuRHpLFGAEjuRWRV5fkCEbsFrefWlgjOLUHhWd0=;
	b=Ih6y/RLEtgSGd7hLxbmxIgSf1/4Jx8K2WkOLnSoayY9VSLhdtSI7sYohp3r2sv/ORdzG
	 wg9RPq+4MfVFdcjJXbtPeC/POuKs7n9posoVrYvLlfp9LnrDidpAHoI50Jd4SetV8UTw1
	 fTpQo53mzxZRjHQq88JtQWG394MzA6ZPvrZm3RxgvYSRObGixh/ck0syfJpFkFIGflGhc
	 5ekPYLTE/2xEdSCWmOe5wKlYgGaMlanRyv+CWJwkH7pCkeQrC/Nm9GADtsMfg1KSJIN6J
	 sH8LVH8wPv3+00I9wO1EmEmK5aoQLFUafAK8s77fNChEIpj4ePOG0pTsgoVwg/AdQzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CssqdbBH;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XTrQ2JkD;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32D1B606A336
	for <mfd@lists.linux.dev>; Sat, 19 Dec 2026 11:13:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32D1B606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CssqdbBH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XTrQ2JkD
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6u75j3004811
	for <mfd@lists.linux.dev>; Sat, 19 Dec 2026 11:13:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=jrpghuRHpLFGAEjuRWRV5f
	kCEbsFrefWlgjOLUHhWd0=; b=CssqdbBHS3wptOd33XgpQ2yHsLFbZXD0XP2FR9
	sNYjEIrBSUjtouZ23jBqYDa4cvD/oBbRDtPGIN+s71DQ0f4sVKqUbrxgIvVkSqy1
	ISjbi3eQF05WLxnuAtADkWkQgKChU44avUneqWL/Bmh5GAGRx0WXiGYn0kCPVZld
	oTSuLSlOS7giu6EyNSS9EzZD9hT4SajQzf9tsmgiREXpgYlQQ5fnRg/9Bh9GFfyw
	YUrDF5dEzMyrivzlX3PtyuObsuGqol7VWKZd6FblXEM4+d2DWYfxg21XCDO9xeKW
	cPTGySvCsaqgnzhBvi8ckCHvUzBWtjzMCtnb/u54oGVjgatg==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnk79rjap-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Sat, 19 Dec 2026 11:13:04 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94b075c37beso728363485a.1
        for <mfd@lists.linux.dev>; Sat, 19 Dec 2026 03:13:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797678783; x=1798283583; darn=lists.linux.dev;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=jrpghuRHpLFGAEjuRWRV5fkCEbsFrefWlgjOLUHhWd0=;
        b=XTrQ2JkDpA5p/EZ/5cQoBBvOX5Y4IDg/IXx+n4a4939V0WEXdb51MJGP9hX6loASax
         2WOFIMJ4j83iJ2SkL1beOgzTKD2rOm2XqWGLdVqAMwquIQr4QrWwgCMOuwllZPDJ0iDZ
         64W54Pk5P1XFtA9ZzM4TCPCBXcOzFW+PMcoojYqoiafLkF3nA1Rk3pidj+bF9DzJTqsa
         tACsEMcjcNlKnCyEdPtcaZxvcBZKB3zjGkbT/KB9RFZ/ofKrsTWjj072PNl0Zv4RXtLO
         g5ak9K3ONZ4Mlu5zyeF5+HegvuSxJJK/aIUzdaWPKs+FNUwibOzUUrU6Dkxr+32rexqb
         xh4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797678783; x=1798283583;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=jrpghuRHpLFGAEjuRWRV5fkCEbsFrefWlgjOLUHhWd0=;
        b=B33PN629RyUShMrEHXZf9PyRJB3ijKYGZ+JhgNz7tJpd0NwNN9ZDJ06vy3xsv2TihS
         kmvUVUJpmYSWR9w0iK2c0c0CIobuLuWItRWnN7Xknl+2cGH9+CfQMBsZzTZBelNxlJav
         Z1losh6CiYowMjLsReL59F1Nf3BQTPj1FGCH5odt8WUFeltnf3dlsQ78h58nCo8H9I2P
         2hk4mpykSYkwhRMB6gg9LHh9PVGAyKux4i7rJfbL2UKYn2jsarpavuEQgklAREuUN9Oy
         OP9/wmMPsHn5HKFy2MWY5I2+PO/8n3wBe1TBd2svwf3h/+R7CHEM3A+bEktCUPmOV43/
         u8PA==
X-Forwarded-Encrypted: i=1; AL+hErF/k/nz3BVdQg/RVij8k99RbqFq34ACIuN15vG0uZuhIRlBkxsi/8ZD3K7MQ2typumsX0g=@lists.linux.dev
X-Gm-Message-State: AB4q+uGlpbnjpXoRaKQDwrQbIQ7tSRoaNbrV6GQyacTs6rBje6N5eQL8
	n3giPkHcQE5GZcbxi6mrme+pas4grpLgZ7Od3fXQyeIgA7fEuJfnLXskomLF+ypuHyjUevrklLk
	y2sGcfNgzfapEI8ItVnk+QCO5sflAg/ZywufFT0bxmzGd0n8DO9NxZHg=
X-Gm-Gg: AZFdTZdOs42Bx5gQDfk3bwzBtMnFA9Qrg4XptbGse8GuTRf8bcHEm7/GRZ5NNkqnYBI
	N5tB2qpbzPE/wKGtoVMcloyfoVPlM2vP0oS2M4sY3x5Y+ZGXdFEClu8KXw9ZCZIn/2idK8C2dr1
	wutgXuaIHxuM0Y5vkkTe6Qe5P1/QOzfQmftlNrj91m/DGQIUO+UXXLY9VyZtW/KNj+8rzZ9/U8+
	i24OWBiImaUz/3jvWloPhnNCLvS3UPamL7o8yefA9clFIgplSg/vG8VCioLCYu6SWujZEbDhv5V
	9nHATT/oUPWYG8OVFvUsWmC4lfTiC8mBDStrpcyEX6S/ed69KDKl5uW1FjwilPznq66LCoNIfdc
	hU9dmakJnf2LNWTlkNmfcvRoNh4bg95P2bmMfwVCMzlqas7Rtkx6XIz6yXrfe9/Hnod43VM03mo
	2gx1eAe1GReQz6+9RyEv1E7jAoYtcXOcEM4+wVaXfTpbkccG7lq7LE44yeCRPGmR08fMwn/QHO
X-Received: by 2002:a05:620a:4552:b0:94b:5af:31ff with SMTP id af79cd13be357-951d99b0babmr233064985a.10.1797678783148;
        Sat, 19 Dec 2026 03:13:03 -0800 (PST)
X-Received: by 2002:a05:620a:4552:b0:94b:5af:31ff with SMTP id af79cd13be357-951d99b0babmr233058885a.10.1797678782432;
        Sat, 19 Dec 2026 03:13:02 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b27d11bsm4625791fa.20.2026.12.19.03.13.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:13:01 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Subject: [PATCH v4 0/6] arm64: qcom: enable display card support on SM8150
 HDK
Date: Sat, 19 Dec 2026 13:12:56 +0200
Message-Id: <20261219-sm8150-display-card-v4-0-693ea967f968@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIALhmJmsC/3XPTW7DIBAF4KtYrEvE8GfIKveousB4aKjiOAHbS
 hT57sFOpHbhbpCeNHzz5kEypoiZ7KsHSTjFHPtzCfKjIv7ozt9IY1sy4YxrYCBp7gwoRtuYLyd
 3p96llqIUiKphxmsg5eclYYi3Vf38euU8Nj/oh4V6TyS8jmXd8BojjctIfd91cdhXtTa2gM7Ug
 DYoo31goIOsFZg6CCcgaKmaliz6MeahT/f1hAlW7N1WbbadgDKqPEjLjcfA7aHPeXcd3WlZvyv
 Pyk78L2W3KV6o0o4ppg0Gr/6hxC/Fod6mRKHA+nImBO4CblDzPD8B89tIC7EBAAA=
X-Change-ID: 20261014-sm8150-display-card-e43ee5b08c61
To: Lee Jones <lee@kernel.org>, Daniel Thompson <danielt@kernel.org>,
        Jingoo Han <jingoohan1@gmail.com>, Helge Deller <deller@gmx.de>,
        Kiran Gunda <quic_kgunda@quicinc.com>,
        Subbaraman Narayanamurthy <quic_subbaram@quicinc.com>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Dmitry Baryshkov <lumag@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linux-fbdev@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, mfd@lists.linux.dev,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3201;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=+f2cymKOvt446m7tAqlX/gp3Zv0zeOfkNhJnVcl4PrY=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJma5A24QBQsCxfLJTtaOlAO38X52A7GO305mz
 wBKFUAiGEWJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayZmuQAKCRCLPIo+Aiko
 1XYQB/wPkRjEEaF31E+SF1GjM1ii26isRwxol9W59MboME0Ht8V0X4+FNsv+EKpgYOl3jTqU1Jk
 7Xzxy/GnBLFFYnlHBz/LIH7sCXk7b3XfdJXh/Qz0cAGPyaBunLvAmcHX42i0BhCUps8biKVU3x9
 BfxEHY3/la5Gnj9uBFxIFnCkTSE1rNL2/HfHLTZ3I/gEKS37TtVb8GGHaSl7TWi6o4vdhxhqn6P
 XLTSak+9cq1cQZFes8mAjMsuBEM5ve/baALXvLOfhgmdNSSgJtphVyPmQilejC+muz1fcuCMDyn
 Y53LOf0caFCXWnZkeiEkUoCVaLcnMCt6RVTo7wG4ZbW11Fub
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NCBTYWx0ZWRfX9c5nrWq8gfhM
 2R84w3X/uyGsVvd6fWO9uA73sAJdQEbHjxfL7i9LGoIi9nzmUqd0xqegs2pM/b1U9fG6biH3ECl
 k7B22TVp0cJFc7MskaffRed60sbUVzM=
X-Proofpoint-GUID: R6784V-cd49qJmumFrmtQ_1tH02daeZI
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NCBTYWx0ZWRfX+zeV6/eqpGK7
 4HTQWcOaWxEPQqDWTGrD8iscA4fI8XZbnjRh11+N6ERFDzK9SiAZQzDS8+mdD+RDyL/kzYj6hDl
 9g7t0eaX8pYIU2bFnV1PRGM0ZdnxkioTCzFVatTf4oLh4Zjwwoh5o/aq202E9cGeRCQNh58pHU6
 5A1BHwvGzSSzxGtq3m8ekS7nzqEgFd39dtr6++z3X7TNY44UMyAbhWTFVP07ztV2J7C4yHQOkHL
 sDjcy7u6DKyXbftq40T5DlMD+nt4/SJIRaV8dkOTZ9/d8wfcWfo+LTURuy4xLE87pQ1LQWWOeWn
 uqCo/ypI3Kf36JyjDjZzcg0IjlHpPmyc/9EyCibFLTyLFD7O/qKpvKWdADQA9Pdm84WmNXaedPa
 tu5xoXX0GOnei0EZKEEHaaBqws2R2ZdLQKdT0M/tgzMru+0PsZofdLEMcqHzXeX5S3xc9Noc7dQ
 5c0bQSGidPuAWh8drVg==
X-Authority-Analysis: v=2.4 cv=ULJIjyfy c=1 sm=1 tr=0 ts=6b2666c0 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=bC-a23v3AAAA:8
 a=EUspDBNiAAAA:8 a=bhf0sn73Kcn6o7N_j20A:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-ORIG-GUID: R6784V-cd49qJmumFrmtQ_1tH02daeZI
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 bulkscore=0 suspectscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 adultscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190044

The Qualcomm SM8150 HDK can be equipped with an optional display card
having the same panel as the display card for SDM845 HDK, supported by
the NT36850 driver now in linux-next. Enable display card support on
this HDK.

The patches go through different trees:
- the WLED fix through the backlight tree;
- the MFD binding references the LCDB schema applied to the regulator
  tree (487f55870c60 in linux-next). It can either go through the
  regulator tree with the MFD maintainer's ack, or through the MFD tree
  once the LCDB binding is in v7.5-rc1;
- the DTS patches through the Qualcomm tree, the PM8150L one after the
  LCDB binding has landed. The FSA4480 address fix is independent.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
Changes in v4:
- WLED: read the brightness before the WLED5 setup, dropped Konrad's
  Reviewed-by as the patch changed (Sashiko)
- Dropped the LCDB short-circuit fix from the series, it is posted
  separately (Mark)
- Link to v3: https://patch.msgid.link/20261217-sm8150-display-card-v3-0-19c16f1f2afe@oss.qualcomm.com

Changes in v3:
- Rebased on next-20261216, dropped LCDB binding and driver patches,
  applied to the regulator tree.
- Fixed WLED5 string detection leaving the module lit at probe (Sashiko)
- Dropped stale review tags from the WLED patch (Konrad)
- Added fix for the LCDB short-circuit restart window and count
  (Konrad, Sashiko)
- Described the merge path of the MFD binding and DTS (Krzysztof)
- Link to v2: https://patch.msgid.link/20261019-sm8150-display-card-v2-0-86c05068efc5@oss.qualcomm.com

Changes in v2:
- Dropped WLED patch, duplicating one of the applied patches (Konrad)
- Rework the WLED auto-calibration patch, also dropping the reviews.
- Tighten voltages in LCDB example (Konrad) and in the DTSO.
- Renamed the node to regulator@ (Krzysztof)
- In LCDB driver, fixed handling of pull-down on disable, fixed caching
  of the state, added REGULATOR_EVENT_FAIL and fixesd short-circuit
  recovery (Sashiko)
- Link to v1: https://patch.msgid.link/20261015-sm8150-display-card-v1-0-5c14928cef29@oss.qualcomm.com

---
Dmitry Baryshkov (6):
      backlight: qcom-wled: fix string detection brightness on WLED5
      dt-bindings: mfd: qcom,spmi-pmic: add LCDB
      arm64: dts: qcom: pm8150l: add LCDB regulators
      arm64: dts: qcom: sm8150-hdk: fix FSA4480 address
      arm64: dts: qcom: sm8150: add MDSS reset
      arm64: dts: qcom: sm8150-hdk: add display card overlay

 .../devicetree/bindings/mfd/qcom,spmi-pmic.yaml    |   4 +
 arch/arm64/boot/dts/qcom/Makefile                  |   4 +
 arch/arm64/boot/dts/qcom/pm8150l.dtsi              |  14 +++
 .../boot/dts/qcom/sm8150-hdk-display-card.dtso     | 113 +++++++++++++++++++++
 arch/arm64/boot/dts/qcom/sm8150-hdk.dts            |   4 +-
 arch/arm64/boot/dts/qcom/sm8150.dtsi               |   1 +
 drivers/video/backlight/qcom-wled.c                |  65 ++++++------
 7 files changed, 170 insertions(+), 35 deletions(-)
---
base-commit: 7689e5ba871e9f586cf016f475187f3a31f645bd
change-id: 20261014-sm8150-display-card-e43ee5b08c61

Best regards,
--  
With best wishes
Dmitry


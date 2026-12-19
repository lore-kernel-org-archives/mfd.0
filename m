Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797678796;
	b=VqOq12hxqtq0TUDEixH/TB5GvHUs04tjahGoex64Ik8YBS5efgdbYzmlglOlmZgOuxkZ
	 E6NA+8T3ZIGWfq2T1tBIl622yNPo3E/4/JDYECp2APoC7OETzzzaTXgxZWAOotnyalVQV
	 w+127xC2vpLCKFBLWLndztVtfKiNBWZDPLf3nGk64360PIsqFDNNxMDn0icZhq6vH7wiB
	 CAJFXMHve5IhUdCjbBBYkSdhI0Bq1SnY+wG65tufzU9bYfCBZ6I5C6CwnbGnJNUfLLePb
	 1ESENZ5xrb3hDtytGzBfuRDkilYQTSicS5xb0R0V9PG2jAfGx9TeWOtF9j23LlA1sZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797678796;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=i/sHknYxxXnjjy9MhhbD9ScgbTSDqH9c58l1yUFHZf4=;
	b=PT2rUDh+HC5EidrGeJyk214CrASxYlZI7KVm+9L1Uc4ytOjHqLDkiJSqElRTSZxnHocP
	 PVbaRb+Mkp42dd9ZX0p4UxETA8sQE2kwX1oyY3PXWfHc0mWWFMBEtOtO8A/FFsb2iRuOE
	 zr/HbHrZGge3AH5jS5vJTaZUeI+kgmbOPkcoxls9UkQx+awuuiRaAmgIzYuIjkp6e94G5
	 c+J0cjOTjmCii4Gjsaw6V2MfZ1YHNjN02OTpJUeUpCglT5SUyYxmF6qrNAYFQxaHP78JG
	 r8Nq1lJ9M+euAqZ02mBS9jKoFEXW+t8NCl7NQwHEIIEDz+c/xoHy9YnMN6EAFq1QoZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YVM3Ely0;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TslYjPMf;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9AB4606A69D
	for <mfd@lists.linux.dev>; Sat, 19 Dec 2026 11:13:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9AB4606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YVM3Ely0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TslYjPMf
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6uAIG2716636
	for <mfd@lists.linux.dev>; Sat, 19 Dec 2026 11:13:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	i/sHknYxxXnjjy9MhhbD9ScgbTSDqH9c58l1yUFHZf4=; b=YVM3Ely0eyWpt+kJ
	U7Fhl+VVq4V6Ea9TduVd6zQGAPazvTzBKxreNQFD+Y4kPFHRhOBi0yk7co3wz4DY
	MyKzh25tr17wmU7aOOQndZl4lasZ99fB0vjA4Jw7Ze1YHjpwd6rqFWm6HMAYqmjg
	zFG7Z0LA7xhbIgBfydxq53DAdN0ZfUzpp0QyZB6YdChxJtm+l7Y2Rxh7QY7IGju0
	883P00zbQyFHLfO3FRSC0/57ZlqMjai5FYN4TSqHjfuB61bZjtkIIiSnB8vEtssN
	qs32Hfg3sUUoF5Vq9WqF3vgGGhPhdL/WWr5tNmami/M2H4S2JlmPeAyFm89a7w+o
	xXaRLw==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnjpf8nnc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Sat, 19 Dec 2026 11:13:15 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-95266775625so25979985a.2
        for <mfd@lists.linux.dev>; Sat, 19 Dec 2026 03:13:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797678794; x=1798283594; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i/sHknYxxXnjjy9MhhbD9ScgbTSDqH9c58l1yUFHZf4=;
        b=TslYjPMfn2z9pELHdtRJj+UieKSFgx6llP+gD5ztq4kxLukgjMqPeovli6kixTEAH0
         ZMKJIcYsviFOP1zRlKUU0dX5c9ijY330U2NW4y/JD5uoc5VLqgBRAMulkJYdspWrM2UJ
         njGLdwVo3a9e4Xpz/2vtLEg9UT/oJe4dXZt/cUAL5X2T9WTWyphW/WHX3yHvLmJlluj4
         JwM4M6KSE32OtaTYnctJk0old8rQkDvd2T4O1MNDKEXM3j8uu7Nkudo24vqi9TBn6EAc
         4pZCHiea2/iLrmTvMY+TMPCpidXRfctIvZdjXX8KErZ9LBPu+RXRpNneK88t2YA3xSMc
         G8Dw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797678794; x=1798283594;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i/sHknYxxXnjjy9MhhbD9ScgbTSDqH9c58l1yUFHZf4=;
        b=Hl8aKZtWqcUbjEFkxCqhBYrGPpGAcA+5y4SQ0oExDhONc32V7XKEEMvElpktuKScAO
         G6HfkpE3L4Wbut5BHjqyz7qo3/OsV6m9LkFsw4g2jZ4boGBS5QrlLDqDbVoOXpMgKQxP
         Lwcy92PykWMBa1EV+eraHqEXSJzHM3QLW7XYKSb8zmmBEqKlZ2fkRDZE3HkEMVK5SFph
         BoEQBJoBheNqY6kz7LhwRrAyUn38FLlUadICvPol1frrN6xwye/iXK8Z2uQTMAyigRex
         50sTwChX3zGI9o3Q6slhYtnoYq5ZAIW8x1srimYSlWjWxXOHmAMEM6NTLbYHwHX52Asi
         i6Uw==
X-Forwarded-Encrypted: i=1; AL+hErHUbK+NnHtodNEfYJNbUrEWVmWzWwvIbTeJqk2TO9mAPQligfB+Oxq7sOuDcqsD5WFJAtQ=@lists.linux.dev
X-Gm-Message-State: AB4q+uHDIRgg+7NMroD+cDjdfhyD/BSOPncNZ1Ape7un36DYpweBAYeh
	s41Xm8NcqIqvYc+2HV3936z77LBipw6LpopDtDco3oBZbkZsWyyN+u/QegnizQ+UsdTvupFa7Zo
	AWeWHvB2DE4W4/ODOm2hqHwqMrR1FPTIB0Rl65+DaPro1wCJtgt2XiOI=
X-Gm-Gg: AZFdTZecwJUGFQnuRN8DXip4FbFafGKyed3600f9GWf4samizvqsw1g0YlyqiifMh61
	sU3i41LnL7NhUf9HRnT1PeaNab100+UqWnT/I/4qGTHztCIpqs8KCv/jIbNDA/QribITn3KVIDW
	JR7PK6oNxQ/bkkygofwptRbGNeBJSzHZNyupOWNDL4fNYohGnjG8o9AqOBqeUV80iJ4NkGlxL+F
	MThkKy9lrP3+WvekOxMgaZdOZDJUCSEKsa6W57l5Uti0DfCL2SbXP6B+9uvce7mpAyWuLvF32sF
	nohZDdgZbovphBqtVEMfDSP9Jyt3TDmyKMW60eNdMqhofevpFzCw+2LV8gICi1DbVrYFYRKGNXv
	2+TsoKOZvi3jekp7BuzwKRzauaYGWjwDIItcPt62tBF3xglVfr1Xi1nBccFKz7D65wSe7mF0u01
	KwOll1TuHFYfA1AndeOfnBOq6dLSVhLOdeX5UnmHagjhs2OdgVHcAaYbcU32x5Nh/kLnRCBfzV
X-Received: by 2002:a05:620a:410f:b0:950:a0b:878e with SMTP id af79cd13be357-951da0ba350mr229418085a.11.1797678794041;
        Sat, 19 Dec 2026 03:13:14 -0800 (PST)
X-Received: by 2002:a05:620a:410f:b0:950:a0b:878e with SMTP id af79cd13be357-951da0ba350mr229412385a.11.1797678793466;
        Sat, 19 Dec 2026 03:13:13 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b27d11bsm4625791fa.20.2026.12.19.03.13.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:13:10 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 13:12:59 +0200
Subject: [PATCH v4 3/6] arm64: dts: qcom: pm8150l: add LCDB regulators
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
Message-Id: <20261219-sm8150-display-card-v4-3-693ea967f968@oss.qualcomm.com>
References: <20261219-sm8150-display-card-v4-0-693ea967f968@oss.qualcomm.com>
In-Reply-To: <20261219-sm8150-display-card-v4-0-693ea967f968@oss.qualcomm.com>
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
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1022;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=vFZdnIVDELGQorrLXqxIgOkdgfdot0pm1EFYHmCBaeo=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJma6gW5NBu1KMH4Ck2im4QexwzC77D/OLMzoj
 GkNfUxYP/eJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayZmugAKCRCLPIo+Aiko
 1bjnCACLK4nYebqzLGvUTJrfDxstNFvUGpC7lBv6FiCOLaSEO7zO6nNkg7wxJLZKFxLCeCF6NU7
 72OmuRZ/bnCiocCO59GGwD6cK4Ivz8cqS8Cq5Q1mRuu27GmINbec5tklZmR8w4p4PnAm/FEAEvf
 6QQ5ajqa8iEIFggoOKh3wIz6788XQRgjuzGzHqamkc4vcEbiVOI4OJgoa7QJcoJtNwV4u7nsd8O
 /N3LwoTeBsdvbknkF77awWoLjqf6HFIqj8TeHJRN2+AvlKjOe6GTeXf//QuS1Z1oI1s/32vocdd
 EmW2hc1zzkjQ9OcB5V9ZJuYJ1y+JM1qT1SUAE7f2juAlzAWQ
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: eEhbJ8BwHaRMRybNVNmpslWmz-MPS8gB
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NCBTYWx0ZWRfX/CGBjTEMfITY
 NSMjXHYAX+GbYJiwlj5VkURwF0UQ2hN5n708P+lj998d7P1XAh1v31y/IxqeqcJAykIiFyBUlGQ
 3awaby+M/T9rgB+5+HCglz9aswOzXa0=
X-Proofpoint-GUID: eEhbJ8BwHaRMRybNVNmpslWmz-MPS8gB
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NCBTYWx0ZWRfX6o7ooMYJmRsz
 G1CpGokDHZLcGzhKn3+tDvHB3wDxl/Hie+dAfwqWASSYj52cF0OP54nM32u6TGLR62FIV9KMmUM
 35hGCtFHBUxREHy/3hPrKv5Y38TBBBhspOO3NLVJjuK5GboPnHacYPRhp7r5fhp5LKlPlqllGV+
 9UPQyqh2VjlVZmRlBRadVa46O+L8HzwP6r3Rr7MLS8y8qATF/NEasVM/7yMHPavK3SB1WPhxcZY
 4De8aGmVLcR0qwIvRitythrcuLDJYC+XLE4ZuFM/STikOOMRx0nsAa515aVVca3szq5wpyqioHh
 Zb9ZthD1S7QWY84SPcL479+pwZLPpJVK5iZH0Ka1v9atGDeoheA/nw+kCXRE2q8P/froi+/cQ/T
 TZCTp/edXIPWU9VX8Fr0rKQnuZf4uoXK0SYdI/bDUvg3D71Kh5IIki6qZI1y2zCRx40/YEd+SdQ
 SCFNc1AmB0dPnL8RikA==
X-Authority-Analysis: v=2.4 cv=J/o/fwnS c=1 sm=1 tr=0 ts=6b2666cb cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=iSqtJsaWCaQ-tE2kz_kA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 spamscore=0 bulkscore=0 phishscore=0
 suspectscore=0 lowpriorityscore=0 impostorscore=0 adultscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190044

Describe the LCDB block providing the LCD bias rails. Leave empty
regulator nodes, forcing board files to provide correct voltage.

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/pm8150l.dtsi | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/pm8150l.dtsi b/arch/arm64/boot/dts/qcom/pm8150l.dtsi
index 3911d6d0d2e2..8d2136d165b1 100644
--- a/arch/arm64/boot/dts/qcom/pm8150l.dtsi
+++ b/arch/arm64/boot/dts/qcom/pm8150l.dtsi
@@ -141,5 +141,19 @@ pm8150l_wled: leds@d800 {
 
 			status = "disabled";
 		};
+
+		pm8150l_lcdb: regulator@ec00 {
+			compatible = "qcom,pm8150l-lcdb";
+			reg = <0xec00>;
+			interrupts = <0x5 0xec 0x1 IRQ_TYPE_EDGE_RISING>;
+
+			status = "disabled";
+
+			pm8150l_lcdb_ldo: ldo {
+			};
+
+			pm8150l_lcdb_ncp: ncp {
+			};
+		};
 	};
 };

-- 
2.47.3


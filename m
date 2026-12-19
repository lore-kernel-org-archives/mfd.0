Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797678809;
	b=aGIEiYuVj6KSVBYoIrOSDBUcXGU7pR8xXqDlpl53ARTkOi846NAQepcjTwm2JREUoMsG
	 NHKlJlSIQBLyecSuxZxSC18ojdUvPtlT3NzICydgVZOb1t+6MhmxEWDdKZH2KHPecSova
	 QNeKgA5MdtjOOHG4wfl28CDlZW2KItFsZ38FoEz4r9L8VbFcuNVVt8khplV20k4YTaDAN
	 VwpRySLtsFhV6JAnW17WkVpGVb/LBekmBaqPcjwU2T1jvhbFwrVH7blEV702PjVXxK4NA
	 F9cgEO8OXvMe/rvpjM7JVtQRN3jqsV1+oYgw0/vrjPmDajFT0aLAYWWYPfHUzWZhoVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797678809;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ddEJb1bYGWqOeOO+Km8ExuOcOAaZ1szoxMx4sHtfEAw=;
	b=TRVuIHIfx/Pvj+2NQV63guAjNW0fel75X3jievup8XOtt1+IDhkh5GPoOYeM6iJtGjVf
	 4Fu3xwS67SA1hlL4h+uj3eOms3GZlGFc8NJxV05cVFpWykAMoEn2AiljTvjSZIA/B8zF1
	 umA5P7LDa8FFBUYTuxjCP9LeOmXPjWbdnb3Hgqf6pSVYA59imA3OS/0/Mgu3dCWcDlS/y
	 bpVOaN93+APC5Twjg9vFVMh6f5a4RQzs89CP1z89iJRja6dLEfSoqrmZCtkslM+sUrX7k
	 WRf3kXHM4OANeWmSJPCIb4eLQJb1Z0WZYI8mPE3UET3gPUH7RHlEsrFajSYj6XN9ClA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Ok+jIe/Y";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FMo2mqt6;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9079A606A338
	for <mfd@lists.linux.dev>; Sat, 19 Dec 2026 11:13:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9079A606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ok+jIe/Y;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FMo2mqt6
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6u2Xw2071729
	for <mfd@lists.linux.dev>; Sat, 19 Dec 2026 11:13:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ddEJb1bYGWqOeOO+Km8ExuOcOAaZ1szoxMx4sHtfEAw=; b=Ok+jIe/YTuCcLJsA
	gXWM2upAofl05nKLMCv4eJPB+UGX6CTHvhpdsnq0pTzswirR50LG9ggKjmrgRsi6
	n8oWXoPV8L95CdNHFqNTLeXatdWLli7IaZOqxRVa5aCLgcReQZq9x8VdETl7zSJG
	EGsLp56BalAkKYnSj6NFKtkCiMsaxJZvy3mYziMoT+T9Opee4eAwRyx+SlG32abQ
	+rjZN1XuCmP1xK0N3IX1DwLK1LHYVsFMbsNSOOrQFRE2DLJnLYn6hXUbTlwLeu5u
	pf2eEViD7YRw9vfOi9vr3UE7SmRLZy1912PrOa6SUf17uUjlnFFxJN3LLioec0Gc
	V1WNYw==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnk3k0mhk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Sat, 19 Dec 2026 11:13:27 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-949b0d322fbso450411585a.3
        for <mfd@lists.linux.dev>; Sat, 19 Dec 2026 03:13:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797678807; x=1798283607; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ddEJb1bYGWqOeOO+Km8ExuOcOAaZ1szoxMx4sHtfEAw=;
        b=FMo2mqt6va+5QqfEW1eC11tg5EA64b0KSUudfTz0uz+P+zaBin0OhFrCfMAYV2kt31
         Wn/6lJxDdySa/wqAtwurZ8RRO1x8ccqMIb0cDDtndoZ0mr6ZQkzxXgb094eqXyXt0iQC
         B2atJ8FXNS56hq63lYuekNczd7hBzXlwGIxACG/KG9N8XU3XIw3QOim32XfnhdZMPXXp
         iDzI5NMuxj9EtduxPlbCOt7zegtbYiVp3UGfcz99R0X6cGqEIvOn77V0hxn3GgmHDb0h
         imuHfVcxNPJ98ZvaV6G+6Hce76dz5zP0iR+BLHMKqTUNCeGkSgGrljfxOBqn+7Qx0A3D
         pUvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797678807; x=1798283607;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ddEJb1bYGWqOeOO+Km8ExuOcOAaZ1szoxMx4sHtfEAw=;
        b=tYVUrmg/dnLfWzZqTxylt8tBj2rmyun38B9geTD97/9uhAjfDEPS1N5vyNHA/bmcmT
         9DIwxPYuSdB5EVXxQZ6XC8BOnRFGijB52Vf+3NDfwuOwTSmQfqwR+OpkiGDEXIJCVoMU
         ovrtKysawJ97KLHChR1iONrkPf8o7+imR2vKM2fJ/OLxT5SZan2jnR9Mgjl2bqPurRta
         uEVbvcR4l/Xw9sTd9rVeEuDhEBXIRTpIXxXChJD09xg17igod3a4xLO3oCHYPSDi1mBD
         YyfzU29Uvk3JL7HJngeB/6dmAXrdpQF2SV1YxIzh3KFNl6IDm3bfH9FERQ5imPnEz/wx
         mGUw==
X-Forwarded-Encrypted: i=1; AL+hErEXug/izFsDzsov6yGp3742NVot5WV9bIWKIi89sPhaxU6Gl4T+FpQHdZ5F8JROTqMHNLA=@lists.linux.dev
X-Gm-Message-State: AB4q+uG4wrkzn/O4/9VQJaz+8PL5fh9f2bzaqEp4qVY74VB+GaC1XR6P
	MVLp0SgJQzV/b8sfUo/LZchJztgJ9l2qC95UHkgXrSxqEBwSM0VdSSrIqWXbgARdrLdau+UCQAH
	NxUq8Zfju+indISpHuxtrKprgoMKpFMvmN0R8AaDwDeVf1F99q9uqc+c=
X-Gm-Gg: AZFdTZeW8eFni79X0zQI1r3jw5sSHJzBFDXlw7lNHi8fiAWevPvy1jirqgTdURf21Nu
	1S732iWSnhzLXgIhyIIPAJmufWkPeK0sugEgxiH8M219ZsXh6PHw/LQBSsY9Fa9Ae1vqDxb/L89
	Ud/UC+MaOMVgdrgcr1bwWUe7UH64CpCNApgvE5z4rU9mt27IwKVjFb4e7Agz4EIKVJ+cBmqYeE1
	6d0BB6dU6TsQ3t+/ftmZxYHKgaxPrKSJE5qErV+iF1Chj5/jroCDsrWUxeQt5YqHVNufmDTVfWJ
	rnBuH8P3ZN4Mke0kLwW9pbyJ4317CtyD35uZ1JrUYmqerpESY1B92GjJjFsrmw8AFiEB3Rb2EH8
	R/DiBaUweAdjrxDMgtE/xDQqKraereO9AH+B+tFllOOa62Ux+h77/H52s40X16X8ea/jXlr+55l
	utx5USMhjK5rK7N+oHyyQJUc73jj71qqy8yDoSSuXaX/nQPYIw+AzKI4JPIB0k/597xr4mC6Fl
X-Received: by 2002:a05:620a:294d:b0:94c:9c51:c9cc with SMTP id af79cd13be357-9520c3223d9mr150405185a.71.1797678806808;
        Sat, 19 Dec 2026 03:13:26 -0800 (PST)
X-Received: by 2002:a05:620a:294d:b0:94c:9c51:c9cc with SMTP id af79cd13be357-9520c3223d9mr150357985a.71.1797678797583;
        Sat, 19 Dec 2026 03:13:17 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b27d11bsm4625791fa.20.2026.12.19.03.13.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:13:15 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 13:13:01 +0200
Subject: [PATCH v4 5/6] arm64: dts: qcom: sm8150: add MDSS reset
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
Message-Id: <20261219-sm8150-display-card-v4-5-693ea967f968@oss.qualcomm.com>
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
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=922;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=7Ha6ZUJgTdpjTWQV/iyxV1r5GbJunwW8JqkvzZYGBsc=;
 b=owGbwMvMwMXYbdNlx6SpcZXxtFoSQ7Za2h5tMY25nVsWrjrOtqebcYv3TZ+DR/rD2Dnkcx++a
 8l6+GFLJ6MxCwMjF4OsmCKLT0HL1JhNyWEfdkythxnEygQyhYGLUwAmIuPJ/j9ioqPI6QQ2Nftf
 T6yiV2s7XHljxvcg+1jCfRUud/fyKIu+G0kzDa+9DF2quX7xQYmlrF0Flq9vTPNn11uqeLCO5dq
 q+aovQx6kh6TfX7IrVPw+kx3/v/tct356LFFhS9PznmCh9pZ19sd1nBPXBYkkax49sFwswkymtL
 UiL9A51pJPWyBiBrOUuPDHDPvjf2LCMhaF3BXc1Ft0ro9LS0950zfZY9I5JSozr35I9NtqUbRjc
 vppBz5fn6gLzypTF88z945x7bp4TOR4ycx7ri/3cHVPPv7XN+7SD78lESfiRKKq49a+XqJ8W3/p
 XqYz6u5hgYx8gjqhbtGGn12XTn9deaVQ5ZblzmORrf91AA==
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NCBTYWx0ZWRfX5srevMwzxGsH
 +rYti70/RzDSNVAin3p3rbikPJGz2tzUFBKouFZb4OxD+zCRphcu7tZw3eGY1Agy0I2LbIrGHco
 Vs57AAidhnGvrNXtfQNuQpacDLkCElE=
X-Authority-Analysis: v=2.4 cv=c7Q+0h9l c=1 sm=1 tr=0 ts=6b2666d7 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=Bz10KyuN3JYNdhx7gBUA:9 a=QEXdDO2ut3YA:10 a=zgiPjhLxNE0A:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-ORIG-GUID: yf_vMy9XffbCCOSdWX3cDuun6dEsqTJ3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NCBTYWx0ZWRfX4OxAtnEHXvjd
 lcoaKXc2mTSI3d4QHqmJc58XSOLBrfCyQmjE+3j1qycNfgdSXIsZ9TFQMPAeNzAFF5VyFglkILO
 JNH9ckAHa7359gEJ2Njp2KwRsbNTZetfxVDzI4j8EpZi/IG3dQLJjuZ8xCfKqWe+YPfIH2ZnBHd
 k+Un07IdNvdIAOjPm86VFvRyIZ2NGnF2LomGl+jGjG1Na7XWq0waoOxHHYkwQoKTEOu+VaedT52
 M1LRcS/x3D6p2rGWQEt+pVTXy4e8lXHptUMK+SXy+IGkK2Ujy4q3fhY6pWxyjkJrDMTqLOxqG/Q
 0J3PDFliBXN7yC5UtanRbJRAqn3pQtUOIhjOBVdmqHv0XR0r4w4zp+sxo7z4TCGZYYZ47/PRsX+
 AySn5ek3x8S3qOQI4nu6BykTPRNWHQskWH6A9S0etGltb6sIWBYqEYkIM/mdYZsR8JLIf1Tv+vu
 BbcUfpUbVEl40hpO1tw==
X-Proofpoint-GUID: yf_vMy9XffbCCOSdWX3cDuun6dEsqTJ3
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 clxscore=1015 suspectscore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190044

The bootloader can leave the display running, as it does on the SM8150
HDK with the display card attached. Describe the MDSS reset so that the
driver can bring the hardware into a known state before using it.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sm8150.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8150.dtsi b/arch/arm64/boot/dts/qcom/sm8150.dtsi
index 5bf385abb1e6..d33846b7ace7 100644
--- a/arch/arm64/boot/dts/qcom/sm8150.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8150.dtsi
@@ -3832,6 +3832,7 @@ mdss: display-subsystem@ae00000 {
 
 			iommus = <&apps_smmu 0x800 0x420>;
 
+			resets = <&dispcc DISP_CC_MDSS_CORE_BCR>;
 			status = "disabled";
 
 			#address-cells = <2>;

-- 
2.47.3


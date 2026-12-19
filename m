Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797678797;
	b=fLPgft1lJJtuS/fsHhP8oIkeWVC+EGYGPqESoCbbxuG8hxrHTxdFDNz9ywpULySh4+uS
	 TvQ/D1mwqploqOAbWl3WIjyr4yVT1hSQW3t5zb4M/g+8Acmvjjo2fgPQVTbc0SUiEz/Ze
	 TukGa9Z9ETwUlnCN9t+COiQRN+mSTCfOE6k5fjhTyr2EjrUxCTX5V+DcR9jd6hRshsukP
	 nwAXwSU8yEFqUvDE84679wsk3d0aAW/qAjM4AHj6Tyf0jpR1oq1zR3zVUzQfnlk3jFYAp
	 mvn3+js2yru3IJSFYvYLGOCqbemqFfyyHfbn9sXI+5gO6IyyuVVNrfKIgJlnoWYXO5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797678797;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=PAZG6GIxOz0jPuC4jtoCaFcPu4e23c/gW0ukXUJZkiw=;
	b=j0oPHXdVzIfgiKyxABjzexunMbvfm/5tDhW4TkN/ZJJxqDNdWauHp/qBXBEwH5lnKXUm
	 4UCkSC61oJbHyl5uraInlOGSe9YOvlnfvCsYIrvvUJtSE1/zG/8K8D1pxnUTLNkBnotax
	 3h/+Y8fN2uv0z+NaKD0DTDn+N3B3nP922p769j/QAdJ1GtMdAoDsFG2JJgrt//hVQq6En
	 ZNH+M14sxVnJhK6RFcLKFsvA4xLKo3xUDXk5h+GgN9K4jWTO13Z1O9zAXN2OkKtNYB08k
	 3wnOSGflM2SLW9QxKmdY+v0ZwSWBkxrSf3Kk8/C7DTMi+YtDyvpvWDwVK4rrqgWva8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jP+5XXS9;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=a7YvFcUL;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57456606A6AF
	for <mfd@lists.linux.dev>; Sat, 19 Dec 2026 11:13:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57456606A6AF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jP+5XXS9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=a7YvFcUL
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6u6sZ955004
	for <mfd@lists.linux.dev>; Sat, 19 Dec 2026 11:13:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	PAZG6GIxOz0jPuC4jtoCaFcPu4e23c/gW0ukXUJZkiw=; b=jP+5XXS9ocE09oUR
	146tL0XLyanBHUs8O9dVFq6UqPFQjMdLHTYb+zbyKPzPKCBPcpZPvpcf9W93cQ7V
	1FagA5nPlbBxuwdGRXg+FGcZKimIn+f2KAKCnX7RaKuS3ZmaRcSJTfahJbBFzJRN
	hEs07BdzqbTXkHjrcOynecIQXEuhlCtPl5enG6ksJFzPLE8nq6CPTgcohY3Jox9G
	lFTbsFqGeHbSxO7GU/hTw83OLdLct3qfATjfkYLw+NVeBRDowqWBfpEOaK0aveJe
	ZGSIeld2pkUrtCtjYISzyInfUvjtTmLF4/cSW4ERxeuZv7YHSEQlWuVvLii0JfPO
	FyAOLw==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnh8hrw6m-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Sat, 19 Dec 2026 11:13:16 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94cf0da7f56so683967285a.0
        for <mfd@lists.linux.dev>; Sat, 19 Dec 2026 03:13:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797678795; x=1798283595; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PAZG6GIxOz0jPuC4jtoCaFcPu4e23c/gW0ukXUJZkiw=;
        b=a7YvFcUL/l5nhGR/ENp4MS9BqwYCsZpja3zYXUy/0g/KKuenK0gd0hvThE1UiNJtlX
         XHh0JuMoH6oi9wgT2L33J+hBaG0elEnUCzmwAB9qyqXVk3OFF1vgQ1a9IdCVGXxentWw
         qT5nc06ZIUxLOshR8xbn4yzeOlgF+2NJcIhVxjMWEVw7ADi4S0NQ1hlyauMffmtMWRtm
         sMiGGSU7Poug7uAKrmzqI3rGpSIg6xqv2KmEwujJ2uvwT+2UInLcgT50kxkR9U27SxrF
         IIJv3TXu2vyq5F0R1l5p5gQNzlnamr8jPHVU3ofbxqDlXQwZkOuzaqSALPes2Q3dl8wx
         4lUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797678795; x=1798283595;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PAZG6GIxOz0jPuC4jtoCaFcPu4e23c/gW0ukXUJZkiw=;
        b=hmcfReRphlbal2knW/bixecoKFBQiInkgmYDcf4l/vSJ0tCsjXt7aS26EdAu0fp0eY
         OpYRZ8q8YDY/WuKuNjATYqH3yxXyeYYBwL+RLdxPDYmt61zuJtZme7/yZTFmaWcGvKMN
         zwWXI64UEFnvcETNID2+LJ5+f3tbJf90vr9ydNzx04e2qOXISPYCBVnmDZDQAR16osyU
         jeWgaZZNKoT3+WBUp5oLf/V+by6NvD1lEeFXQgjnB5V48a641RwCteW/rpiqrKSTlwQZ
         rejj1Z06wSQe4BJKUnAnPawn6Wmnx5DU5VRe6W64z88Ma9EqGwyarSwJxOkLQcmABPZx
         bAcQ==
X-Forwarded-Encrypted: i=1; AL+hErH3e7maJBWDVbraUUIlZ9JpbVR6ACT08LIl0PPM+NN4r8yIDetc2gvqiGu1/rIP4xfZnHI=@lists.linux.dev
X-Gm-Message-State: AB4q+uGZOZ37VW3UFWKnUevr3xXW8ueu0C/nG/twxqhzvgow0aeq9SND
	BPVWKBhPDIXT/sOhaAoHOZvcIb4rLPPvHgA2R/KqkvxHK9SBZZLMpLUHzNKC1D+UnpCkt7gU2Nv
	+yIyQ1U5V7lkdve6UXlhLp2MqoQ4wmwR+HsLtqpr6G8NHbVXy8CMqHpY=
X-Gm-Gg: AZFdTZdKLlL+Eb4P9V809XY/Wk1ebeOtZp+bdkPnLspKvE4zM1lcGWFLcVzn3FOvCCQ
	84epUw9g+bDnyKRuyJdVbQQWsrFun/NrFBlHKRE+WvUmv4IiJsqm5fUUUOZF0Ae3XnsJAKORJh/
	Tv9/g/w+0W44AOCH6YDXNjj/HLHJ2eNZjSf2UNafIBssqKLOzGMQ+xjZj4BTB0NH26e3Qu9DAkc
	KQtAly3aMAJoBPQVlqrzUmcbTVnk/iHP3wzmHVI9Yp7OtXzBgPJ/igWKD8VMeeauuGPxYmgig6N
	uUipyUXp5Jcw4TPyRMJm4ZE93D+s/4Qa1eJ8IhYWPCfXE/L9QDblKw0N0HVjSIUcT9I0PTtW8Jh
	OFrDS7IXp7Hle1oLZ10gwvxQdi/L53R4K/sHxkDDM4kOUXm2LC2hy2sZDyjvKd1IEjSzyBU4p3m
	MLiqEg+VRUneL+/uMfBNitUh//jHF6N+jCQtrjkrMgHOqYb03mSyg3P49pfMNfFRccaJNJW6k3
X-Received: by 2002:a05:620a:230a:20b0:94c:abda:7256 with SMTP id af79cd13be357-951de278c73mr159715285a.50.1797678795412;
        Sat, 19 Dec 2026 03:13:15 -0800 (PST)
X-Received: by 2002:a05:620a:230a:20b0:94c:abda:7256 with SMTP id af79cd13be357-951de278c73mr159711885a.50.1797678794976;
        Sat, 19 Dec 2026 03:13:14 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b27d11bsm4625791fa.20.2026.12.19.03.13.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:13:13 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 13:13:00 +0200
Subject: [PATCH v4 4/6] arm64: dts: qcom: sm8150-hdk: fix FSA4480 address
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
Message-Id: <20261219-sm8150-display-card-v4-4-693ea967f968@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1089;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=ECTUFgtUqudJY5qusYbII7NG0G1SrokUzlAf+SstO7Q=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJma7/X94c9OUPZz3MQVLvZ+yNHECngcIKQXwl
 bizArU6tleJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayZmuwAKCRCLPIo+Aiko
 1dc+CACmZ7nkOEFdo0/RLieGsb0l+vDTY2OabMcsQvWD2e6MyYkja/O+RRZQpZl/UptdFWZ7IxO
 ZWadK9mu9sKKutX+pnwtbO83Ug6nYGkDmyX1QXPrJaSSLREKnM1TGIeowMQWnUX8+cMZgu5jycl
 RCuiYWeE1/g1Gcv7anGh3t1hNKhKdLTJ9Qg5t3d1KmsQBa4TLtYvzWcCWFbqv9vYiiK0FFmEttZ
 8KPo48o/WbW9xPV39ptTUS8sYAkHy/4F6IUlMnCVG3EqZIEUozL0d7hyiYFH8DJdar6k00G7YLH
 mofTqsoVKMeGWJH1k6SxERGRCHTxHpkubPQpWvNIWi1w7gmH
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: 1jRp6krjtV0Itv4XOipJkE9CVUZed4U1
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NCBTYWx0ZWRfXysKf1nfHuPS1
 aqdXMljURCpMY02ZwFR1i4MalstUFZdVRd1NZa0XBFgfVECUa2m4l5TRKY905qiyfSRP2AzNSm9
 T9MUEqpIgeCDcCsacPnqKq+JEdTMkn8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NCBTYWx0ZWRfXw8535QBn69dY
 +HwFpKLJXsxVZY2jpnsRN4ozdVPkLU39u1fNr5R/k+UT13i+jLAZBkMATbg+bgIm05KpoJSXDDH
 eqYF3blBW2aHS0nGzWOk6voC0b+tga1eCh8BbUG86oV1Bgc1LVF4XTYplIzFHq4kXYXQ2XiVPYv
 HnWNwW/+0npl7/fk9qbYiykZmuJy1Oi/ZhWMofsoOAUXXxZYSCL8UXZ4Yfmu1YU7Vm7fZV1q0f8
 /DDEEt5N3K43s8y/DZuInOqaemoZUyay6emEUAADd/1QKGoyH33LkAo/Wna54BmeK/NJJEuCamC
 lR4vQvwehKIgU+VHOCj64BQT+mrvpp1VrC4W32A+h6cNrgYIi/ZTt63khZ2euVILggIxdLvq13W
 oW7Xkf0Vci2BbieqZjzB6Csu6VKN20UipzwLFca1df+0HL0+jYoWSfKB4EXlf42odhQf690ZBYK
 0RRgXkXp0u8cUuFD/Jg==
X-Authority-Analysis: v=2.4 cv=c7w+0h9l c=1 sm=1 tr=0 ts=6b2666cc cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=a8YgrFIUZnlsYaPg6kkA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-ORIG-GUID: 1jRp6krjtV0Itv4XOipJkE9CVUZed4U1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 bulkscore=0 spamscore=0 suspectscore=0
 impostorscore=0 phishscore=0 priorityscore=1501 malwarescore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190044

The FSA4480 on the SM8150 HDK responds at 0x43 rather than 0x42. With
the wrong address the mux driver fails to probe, the Type-C controller
and the DisplayPort controller keep waiting for it and the display
subsystem never binds.

Fixes: ba712fd55c7b ("arm64: dts: qcom: sm8150-hdk: enable DisplayPort and USB-C altmode")
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sm8150-hdk.dts | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/sm8150-hdk.dts b/arch/arm64/boot/dts/qcom/sm8150-hdk.dts
index cdced5c848d3..8f4ea981bb89 100644
--- a/arch/arm64/boot/dts/qcom/sm8150-hdk.dts
+++ b/arch/arm64/boot/dts/qcom/sm8150-hdk.dts
@@ -434,9 +434,9 @@ &i2c4 {
 
 	status = "okay";
 
-	typec-mux@42 {
+	typec-mux@43 {
 		compatible = "fcs,fsa4480";
-		reg = <0x42>;
+		reg = <0x43>;
 
 		interrupts-extended = <&tlmm 152 IRQ_TYPE_LEVEL_LOW>;
 

-- 
2.47.3


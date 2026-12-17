Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797502161;
	b=FZFRX6KFrfAOH9Qcu7SBqcNDU6ZF9sNjxSkVqsdL7kEZhSC8IVWn1J8HAxDccD5V/CHr
	 TPcBmfpxAqQIByAdHOUxEyzRc1Y9DHGzGlF8dVkrGDHIsP74BfedTyV32f1MhZ7ha5L4X
	 tjCh3S0JWvTbCLHn+8P/kN0eoFwLW82xQZnL+5TTJecgFD5ec6kCF8mjKZykGrJ/DClx2
	 o2Qw/DAHMssNVSddkTP3JAQvaKVrv30mqyNmxQlJ5abZxtCh9iQ1vi37Y4iQLQYKfCyUM
	 Z+BTT6S5aI+5vHFch/PzoTp1NjknnuLlgK52txpoQyiOIUm6dEutyb/DQ1YChZDpVhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797502161;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=i/sHknYxxXnjjy9MhhbD9ScgbTSDqH9c58l1yUFHZf4=;
	b=vXsozDjeVVlRMWKO4fM+GxXxWuJlocwptQIOxAiuBdrpXlUrvDbH3+qriuELXK2uus2i
	 n9baWO5Zqv0vEHQ86zxmdbNVv1q8CHG5hclfQSSV+Pc/7YX+Lql60Aj5jGuf/T8crn56j
	 sOCPvGbUoWzlACU/skZNuHUxhhvUIMnEPfJFLXwSeVKpJMeO0DGnA4YCiaBmExFAKte1E
	 1gt0xPaB0K/hGOT3Vlg2paNdWY1FKru6nA5vxTTg/hczhguqUw0Uepg0srEzvIEFZT4TU
	 ILTihMUjkvifwVCVzBoXFzrimQCMOtjLOOLKMIGKsWN0idzrg6LPG+9S1Cz7Gv4D+Pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cnUF08H4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TcxLLLnu;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39558606A68C
	for <mfd@lists.linux.dev>; Thu, 17 Dec 2026 10:09:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39558606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cnUF08H4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TcxLLLnu
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7cVYa508786
	for <mfd@lists.linux.dev>; Thu, 17 Dec 2026 10:09:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	i/sHknYxxXnjjy9MhhbD9ScgbTSDqH9c58l1yUFHZf4=; b=cnUF08H4CGCwvpDW
	7ucm76GWFWEKpE/LCvE/mYX3qJM6FrB3qa68LF74oEJWfMqK9NJhmETFJAOYAwKQ
	kJg27GIUYQUM1Ajs9OZODyFp36lj4ykcBSVx5wOxOgZqoZ+JUkUk7s+hvVELhDQs
	iXtab7gRcD7aHSL/eY15Tjai9yUAl+oblt98TvEva6aBcN6FlaYDsLRZwINELk/V
	PpANbwsccdNus/6daliwTCLUCW6WOOSOa8JuKOH2jhxp4aGUVfY57d+dPCMd+lOE
	nxCVBk3e9fd+GjF8LPdGemKt+N4tx4yp0F6XxBbFB5gJSMjThRYZmg2bRUsHoBx3
	Fgd2+w==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm0nn33da-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Thu, 17 Dec 2026 10:09:20 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94d50bd21f9so125781685a.1
        for <mfd@lists.linux.dev>; Thu, 17 Dec 2026 02:09:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797502159; x=1798106959; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i/sHknYxxXnjjy9MhhbD9ScgbTSDqH9c58l1yUFHZf4=;
        b=TcxLLLnuPptuoCa+AAtcG/C4MTizIVFtNy1/0CATeeoo+yAh19VSeHgQBlwJEL8dkG
         TTdZ13C62oo4UgUW35rSdKQ9lYJFTbUEYKn7uX3i0zWr6Vnjcd8yFNvnnaFtZQkr1hvo
         EOIAQXSP12HP0XI9xq4avuKgmBe2DTxgPI2k2OfHEoZ/EFIjuxecABCorVtDxSEjj8vQ
         hPW0JXwPJ2sZvamTx0WFpQgsdyy68y/PMbVertH0oDz2gwsD9iYCTrPIfOkcSNKXHmPm
         +YZbFQgheQSlpTLe6qKr8ig7Kd95PJVCSMj77u6eI138pGRZLPBd8jCPMuiqmAztCMZ5
         U2Aw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797502159; x=1798106959;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i/sHknYxxXnjjy9MhhbD9ScgbTSDqH9c58l1yUFHZf4=;
        b=hb+OyuHzogmQfi2dQbnfrxMETMYH7ac7uVtW1kPwvWcvcCccXGBd3diEQcGXvHVB8Y
         d4a+uYFIsfBKSQV6W4ZufijAb+1SNhF4l4MsIIS0zczp+B5Vamjkz34E56aZwTvX4iUt
         Et+sspu5W16zLu0poenaUqQGm9frAnwMBbVRsh9ws16Nu9hsoqXgB4iLYXEu6WcmwMRH
         II0/MZFgR6C/M/cMK/o0xQQgrxjKqzn7F2GnKaNrqyYyvEiWjsNKqzjkCbMkCqMyDcnh
         CpVzhmQAyMKXTIbNj1kM0R+3j/LTRMnUJ05oMABqLwTMO0dQ0U4O/iluqs3HK3gi8EKr
         3sMA==
X-Forwarded-Encrypted: i=1; AL+hErF0G6JQz8Xdk4R4Efum9MoJ4oi7YEtG9sZhj57iaqvq0IRnz7AjzCVk/q2UAfu3IFtARnk=@lists.linux.dev
X-Gm-Message-State: AB4q+uHhsB3H0S79Diqi57X3o7K2PpGjU+2wK9y7z1j0K5NZyH6+POce
	mKYf/ksBm645TKpxybkK6IBfDKT04eh6x9Fssu6gQIY6F6tDVKJoWZn0nCExRoWVlaltXMtjLxE
	Ccm40RysW+57fcq8vquSK4TjClE4105bxee0JV0cO6rGZiQdfsQ49vq8=
X-Gm-Gg: AZFdTZczrjj5EMfmo2CQzShJrToooy7RQvEGo7+FXnBplcFp9NVC5yaVNhHyIlR5d9K
	UEp7wo/CKKoZxtdXRuRPn4OC0Jisvs5Eshh7YBK3hEWTWKpEms9GBjlEDcQ5HXuIVnJeT9yYQR3
	GHrwRLtFYM+ygwOpgskc94Eb6obLXlIuUxH9pA5WPc27YvWf6qlWHvVfeK4BK9IMYVG07G0XKyE
	jfhxhki2t8WM+2L4292S0FTL8Gjld0cr4cMYkDj3MmYQy0MfOtk20f4xE0Y4JptCssF7nrV/X7J
	wTyKYvuxPT/uDnNxRd4OPvj9xn9NIUKK4cO4zQHLCcQuPJzVcHVtBe7flEHzq4+WCoQA1U4Edrz
	ws+xVTlr7mLvLdNF8+3gF2GkDKNxU11tjPCIyllCg241RNsOEe2ngDxTGmQbMDNOISZe+8KUjlJ
	hu1BobEmWndG/XtzTjkqlGHeheUwVVgKfPvj1YK6c4HOKfbM/ukrO6t9yUSKdXD6sW7cAt5eCp
X-Received: by 2002:a05:620a:c4b:b0:94d:81c9:82c4 with SMTP id af79cd13be357-94f116212f9mr201486185a.26.1797502159369;
        Thu, 17 Dec 2026 02:09:19 -0800 (PST)
X-Received: by 2002:a05:620a:c4b:b0:94d:81c9:82c4 with SMTP id af79cd13be357-94f116212f9mr201483885a.26.1797502158947;
        Thu, 17 Dec 2026 02:09:18 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9de3a15e7sm11926671fa.14.2026.12.17.02.09.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:09:17 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 12:09:00 +0200
Subject: [PATCH v3 4/7] arm64: dts: qcom: pm8150l: add LCDB regulators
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
Message-Id: <20261217-sm8150-display-card-v3-4-19c16f1f2afe@oss.qualcomm.com>
References: <20261217-sm8150-display-card-v3-0-19c16f1f2afe@oss.qualcomm.com>
In-Reply-To: <20261217-sm8150-display-card-v3-0-19c16f1f2afe@oss.qualcomm.com>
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
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1022;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=vFZdnIVDELGQorrLXqxIgOkdgfdot0pm1EFYHmCBaeo=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrI7TCKYl3GKQvCdYtLCR3YZ4Uz6FOPo8HxrO2W
 c7+BzBBR5qJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayO0wgAKCRCLPIo+Aiko
 1fYSB/0es67vtOcHQGvqacL6JbuST5kYU0ffguMuqhc9ZeDcUGi10Qy/75qNXSjJXm64Rb9Yt7g
 eqRHeFy9rhnqcWqiNXj0FSPrOHrF7fpj2+WLb44fYbtQim8lu8XwA8bvPRvmFNkYcajQmKev4tq
 RpolwKR+g2jsA4zf8Vn8AXh5WYcEJWdwhsdkM03qDf3dzPHnQwiNF4kzkHcSbuAvL2asvREAiTi
 kZa4zfD3Hlr2jcH1HA9VpjL0P/JIurahUXo95NcCPIY43kdvy00jaVe2TfDiJqIFJ0k0Hh0nhrd
 K0EbCQoUf9F0kqSxzUALEyfe0oMV2wiKciJFwqOJWxTP6RgG
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: 2c07cTKfbYSWwQnSO4l7DVfu1PSIT223
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0MCBTYWx0ZWRfX0dEAVqYuX6NP
 3AL/m9YylQvmhUHvgIIhmt5X/P+CYRPBWmjq5T++YkKtstrCMpwTc7YQ4Ez+M1IIj5e/H2WX6B8
 x15X6LYsFjWmhBdYRMCxPgR9Y5cyc4lFq9ZSXcBlKvpo5abkoi+e1ELq33XV0UhMncKP+mqMwQh
 F3AfqsWzFeAnqePRDMeOflP2SLojkCOPyRzVzbWl89t7Z9K91gdj7xUgdEU6KCjvvm8E11HdQ81
 3EFVVOOOlfW8yDFCm/Vk3NKeFEhV+7rphMG0Ii9Yr34/mI5u1AwELaHOBNJLJD/Wq4arW2NQP0B
 AYUEQqhujywoQdwOQt499bl1StZS7IdJe4wyWqTjcJ6xJ5bINvrihnRM0X/9ODHUmT6seJsEo9o
 KrQDYv64au8/UFms1K1t60lucoHqL2J77ANharMttLoOtEzE1BniSnpeb32T+E2XMXYu8GVBLMV
 NgTItyOPs7735ynHVJg==
X-Proofpoint-GUID: 2c07cTKfbYSWwQnSO4l7DVfu1PSIT223
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0MCBTYWx0ZWRfX2I3FKdJppRaK
 88CUm8WMZydGps81kTUfeW4y36xuTg/f0VsVbD3UlZNu/zzVKLof5+yBnDyVmB7XIhB9zlK4HAS
 Gsddkex7QJeK8ybSKh2eGsC0QLImrE4=
X-Authority-Analysis: v=2.4 cv=a9KlZkSF c=1 sm=1 tr=0 ts=6b23b4d0 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=iSqtJsaWCaQ-tE2kz_kA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 impostorscore=0 adultscore=0
 suspectscore=0 malwarescore=0 bulkscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170040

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


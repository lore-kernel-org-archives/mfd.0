Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798649606;
	b=z0JSHudKgYnhEQfgjrNxCG5f6wNnvM6BHDW885oH5pETyCQZMP6NLoQKo0fA4uq3M6Bb
	 vu/TH0gcA7vgGoOdShpWwrl0S/4fOy0QyVtDi//6hGGW14TLyOhfAWBJXQAioXSgKZaVr
	 ogLziljZVKpH4vrrs3w1Io1V6SUOKEaXCCVLs+VmXZPtnLSD/BcZ7QyL6T66jf1v699Wq
	 MJUPw/5zh4w9ZqBG3N1nyaFE46gnOs0koGMRngivKEhJngqyshjevGUWpD6rRTfODvxD3
	 1CRMKHkwkhnzQKy+R8Qh9K/I7CnwLyBDsYn28L55fDRNUL7bTSAfDP8xyH3MettdDzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798649606;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=CGW19kiMxZQiqBzNOM8ZLxf+nV6ZwlX3ar1KYXV/Qas=;
	b=KHgD4sOypXBE1oheB9O1iQ9OxNp0iW1YZoHoVam5qwshUxnP8gd8up1r5JuSD/wGKXRW
	 i64nFy/XW9KlysjqpRAWdANt21nz5kzVpaaGm9NiOoZGjDCASc59aiTi1FkUQhjOmcNCb
	 +fb4qRFQHvU/zuOPwasnABe1WLOtkYnnbEkPA6/SobO+q7Z5nTNqQbD9BObvZjM/STtoY
	 WAZpWrSO71EEgy1nxDpnkgLi1BrbOw6MuV+t+c+vTogDw2rmtb40BUAKBqWqnoFyOnE7O
	 JVFW969A37cHoSmfOOeyyz9e1iL3CZNEI9CXELlwS0+TUGmtZjsbXvDGzvCH2DkjQ8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VGrPyMhj;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=b9ysSZ7H;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54018606A68C
	for <mfd@lists.linux.dev>; Wed, 30 Dec 2026 16:53:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54018606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VGrPyMhj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=b9ysSZ7H
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BUGqE6I3416763
	for <mfd@lists.linux.dev>; Wed, 30 Dec 2026 16:53:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=CGW19kiMxZQ
	iqBzNOM8ZLxf+nV6ZwlX3ar1KYXV/Qas=; b=VGrPyMhjXAoJAtWtUeP9CvAraAK
	gf46gx/IN1Nfiod31NWD87uQUYJTwgMoXEt3BQbKixSjI2Y7CXULQFxbIXWC/Bt+
	NNZycDkNYSHntpNibhfXlszZMA0nu29BoaCmolHmSGcmz29wvMoRabDGDQZb7rhX
	DOPpO1sBkj2H64KMbm9FzW3JY0GQJnLdFAuMSRdUcbAtWycHh8yZt0QbAJDDHl9v
	t1pRCa0Uv1eblAKSJdpFZ7VAf5Wy5323CooArWHY9WLJTpT6YXmnHuyiV00q/aGc
	Te9kFoflsQrfRvFoGazldOespNqRxR1++C54Fy2/NkAbqSWLdO/iKsXZxXg==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvwv5hf7q-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Wed, 30 Dec 2026 16:53:25 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8f2ea96a96bso677465b3a.1
        for <mfd@lists.linux.dev>; Wed, 30 Dec 2026 08:53:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798649604; x=1799254404; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CGW19kiMxZQiqBzNOM8ZLxf+nV6ZwlX3ar1KYXV/Qas=;
        b=b9ysSZ7HTO6pdPM+xgSSx/k1una7B2hj6AeQax+DAYvzZ9VGQHtgk9TnPTfpyM9qlD
         aqP3hE9xGEpBemKkhBnj/Jm2IMKpouhXjEbl+ZobAEK3YCsaQ7IszqPPOywv+M0vU6Nm
         CL/A4X/lsm9mOFcNAYb8FCfra5oD/6QhL3WLZLVwi616u+iPqKE3rv2gnA9RX7wyXzrm
         xUqQOq1hgiiewKWkie59iD5tksQ9crqJXinGOCzNvuCut6i7mYJyjpf0VnUvK7xf5AH8
         yQfo+JdXdKn7KMS9os8Tgq3lnhcVvclnTOLJnul9h6VYIIoQ9H/GTXWi4eHy1rvjlYnV
         VGnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798649604; x=1799254404;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CGW19kiMxZQiqBzNOM8ZLxf+nV6ZwlX3ar1KYXV/Qas=;
        b=IGYpz+NMEPFlfEDkXWd2okxqkUm58FywSsGoYZFAUhVJHnDJQtbvnuNO9S7txAmlws
         zRGg7MCLJJTV7f/IKBOE6FmOjlrEvVQy2T9SSMlXGORfoZfuNAzvl3hkK37tGkm8OvdW
         rxGqxtKapEPj4WsJ6VRMfA2P0iIrDNgxKoh67mtiChC4izxFWr5O40mQ6MQ5Yy0Hh2m6
         yKo3t3ock4rs6bBrtb0LnAR088/GhKsRocHk72yyklsdOe7dUzxBBvb71UpWDXEUfxia
         NkHTFhkpUMGMH971vDpp7oA+b5rlcLXlRWpdMveoXbbw/uZWmKCHgqGDHKea28p73ECc
         wwPA==
X-Forwarded-Encrypted: i=1; AL+hErHdJZUt/gLZUFE5nsJWiJg9W73JQI197ECw9N2Aam06/V3AUD41ezf/AcSdNdk8lwpq+XA=@lists.linux.dev
X-Gm-Message-State: AB4q+uFlgnRkfswFgtGN9oxh4HjmWQA+tc9ugRipmVqL67MyVYYMZ4ps
	BIsZDkroj38nJJjQMTznTyRZqxA+DyYyFjJQ9CGFIDEf2G6nOCjx9rAzTBrZEM35Mmj+D2T/5mD
	3Pqb1cUJ04A7y+aDM4i11A1NBbSI8FudOJvo4ZJBNnRo4JNFPPxnMrU4=
X-Gm-Gg: AZFdTZelhQMvBitLQuOqNx78jhxqrtimN7U9FOClI617M/H1luTLHor3Qd9vwx3zba2
	hxzunQ/pIjs4X7kY25gV4UvTJL83Tvk+KtUyUC6Qa4Zge46mbzzT/g9ddi7s9fE+hnLLwk/gCqb
	rBpw4FIOG3n2qtzsKYiZ7qI8WWOzXiK0Tr3M1+Dag2MHLLtLYQY4dzn0k1c5BRwqgUnUjm136MV
	Z7SlwAH08Bv1uDkZy0CRWcCQD9MLl70tXV63yWya32GhEz9PM8bbaM5lhevwqFX59JmQfbTb9TX
	jLpriFIuV9T0UWtwNFlC9hzxtrhjXcFEEXmcJSKMLbSbPTeIY99ATgXaZLCIdwr+2fpoTINdAxi
	2NpMepjDGPJ1cfJQlrd5mpTjBrQZsZPY0+yQDL8mf9RMKaKHmOwv+lG3GLenfjNd7RQ7CFYIqbl
	R7NnfKTSJkIueGuPguTmXK5nptKwUhxLMw74TRto1W7Pd9zQbrhv29C87Y7HHFhaffEuvbmXosl
	Js=
X-Received: by 2002:a05:6a00:1254:b0:8e0:647e:110d with SMTP id d2e1a72fcca58-8f26fc01d9amr17729602b3a.17.1798649604101;
        Wed, 30 Dec 2026 08:53:24 -0800 (PST)
X-Received: by 2002:a05:6a00:1254:b0:8e0:647e:110d with SMTP id d2e1a72fcca58-8f26fc01d9amr17729575b3a.17.1798649603526;
        Wed, 30 Dec 2026 08:53:23 -0800 (PST)
Received: from hu-rsargar-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623aa64sm24854615b3a.10.2026.12.30.08.53.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 08:53:23 -0800 (PST)
From: Ram Sargar <ram.sargar@oss.qualcomm.com>
To: devicetree@vger.kernel.org, Bjorn Andersson <andersson@kernel.org>,
        linux-arm-msm@vger.kernel.org
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Jassi Brar <jassisinghbrar@gmail.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Ricardo Salveti <ricardo.salveti@oss.qualcomm.com>,
        Komal Bajaj <komal.bajaj@oss.qualcomm.com>, mfd@lists.linux.dev,
        linux-kernel@vger.kernel.org
Subject: [PATCH 7/8] arm64: dts: qcom: monaco: Extend TCSR register range
Date: Wed, 30 Dec 2026 22:22:38 +0530
Message-Id: <20261230165239.3626774-8-ram.sargar@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261230165239.3626774-1-ram.sargar@oss.qualcomm.com>
References: <20261230165239.3626774-1-ram.sargar@oss.qualcomm.com>
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: Hmwo9PXnGpBmu_z4xnWT_n8XZPKd9q-i
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA2NSBTYWx0ZWRfX8xIJ96v2h3Yh
 soXvnWmioWoEWeAl8d+jIPrcQfor4B6CGAlMGAZ+JWMBjWZSHDhBb0K2q7oB4Fg6GwIMDQQSdga
 cd6AEQyjA20prUMhHpRJ2L9FC6G8Meo=
X-Proofpoint-ORIG-GUID: Hmwo9PXnGpBmu_z4xnWT_n8XZPKd9q-i
X-Authority-Analysis: v=2.4 cv=Gq/XaU1C c=1 sm=1 tr=0 ts=6b353705 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=NwvaWw7O6pXfF_AsCtUA:9 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA2NSBTYWx0ZWRfX2tMhMsYPp6O3
 +L5OeMnOZDIggGlra7dG+BFecaVrX556IhJB5Zs1AETmIxmo69zFK6r/5AUFsHKZ+piqMeaLo+n
 ehp6KhL45W0Uh47wNkF8iryFrN8iorpJu/OM+SqAGaSa9h6lD1aAMIWTNYjgyFFoMvZiVHpRYSv
 y7aBYDzUtxAuG9Vll5/IueAepqPFEtHvxB+B84JUxzhRbNGiC80jyGGEXh7pxFztrFa67VmcleR
 1PXaAyiP0T/6eUhufiCqvB3OT/mBEquz+F6ns3f+QIHFyh8m3moGjvpnNbzv1x6JBHJvxKT3mON
 0YIWl48QgrjuuotGHukVfBWQPJ0McgRUmlI/L9lknKhV1MPxib1JYJ7OL+qTnjTGE/72CoLvXM2
 I5/InfCd/4PwI8eIJlN3FjlgYWEi5Ud5oP3nAFrdrh38WRVoSH5pjRdvv2Znr+Ig0S6ACP7fYIt
 /V+yN0jC8YY9CcnQEGQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_04,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 impostorscore=0 clxscore=1015 phishscore=0
 suspectscore=0 malwarescore=0 spamscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300065

The TCSR hardware on monaco includes request and response
registers used for milestone communication between the HLOS
and other subsystems.

Extend the existing TCSR syscon register range from 0x30000
to 0x40000 bytes to cover these additional registers.

Signed-off-by: Ram Sargar <ram.sargar@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/monaco.dtsi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/qcom/monaco.dtsi b/arch/arm64/boot/dts/qcom/monaco.dtsi
index 074915ed2dc6..a5423d1be517 100644
--- a/arch/arm64/boot/dts/qcom/monaco.dtsi
+++ b/arch/arm64/boot/dts/qcom/monaco.dtsi
@@ -2838,7 +2838,7 @@ tcsr_mutex: hwlock@1f40000 {
 
 		tcsr: syscon@1fc0000 {
 			compatible = "qcom,qcs8300-tcsr", "syscon";
-			reg = <0x0 0x1fc0000 0x0 0x30000>;
+			reg = <0x0 0x1fc0000 0x0 0x40000>;
 		};
 
 		remoteproc_adsp: remoteproc@3000000 {
-- 
2.34.1


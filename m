Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798649611;
	b=Kcn6Fzj0YclE1rFF/gX7lQhP0ru6lmhqwWbIKLZkQkYE401ukW/ZwFAf7eISQg8Ub0PK
	 8v1XVEvv7mLSvotIjCNVHor7NzSbnv06N+JkwE5Cra08wcOcKqSufLeammmdn1gkaJxxC
	 74uMiDw3Qs0CyTt8xNTbbgb9Y8THe52ulnnXE1WFzgOa6QMzYJBBZaT0zuqQ++b3yPKrR
	 7orK/RMeULrOOUPqtJblodzqi+4tMFMuq2SHdASi7V3MpblcVg5a2AAMU7kz32qNfPElr
	 IXyxZkV5KqptYwE0FFcYunDLJsd1TcCREoiTUJ0C8rID8Bms9M773Qsd4ZYgtI9dreg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798649611;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=wixJSAWsXpL3oGxi58/JaHDZkddykJmwGF8xAROVGM8=;
	b=yc7Nj649YWIblllYK3e0jAk9mYrNZY6Z6y1vWBWi9uP047qkth74mjD2FL6CX+DOK8Jj
	 HetJAXGrG7OoBVPgPbjOXABRbVY1L55mzgTy4P0ZqHClJYoUmf6XLsPUBsFGBlQp2AkSe
	 gKQuxlxQNoSg0aHw/VSJY1DhUHhHwiXm0TXv0CGqfnTJXGqpRQVoXaCSzWaQU5iCvn6TV
	 Wl5446TjjmS3KoSKDFbe3RPdZ34rdufJlgLtgEvGw6PnZe94AjgVlHMGvOStJ7NPNer8Q
	 vxi6Bc51cZSpLDsWkE3h4djhybnKLRPxQd+iyWf7A59q7nHm1uN/eoLXZZTUZyLiZlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="dXh/DhYK";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RU8RHXme;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57D33606A687
	for <mfd@lists.linux.dev>; Wed, 30 Dec 2026 16:53:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57D33606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dXh/DhYK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RU8RHXme
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BUGqFaM2832130
	for <mfd@lists.linux.dev>; Wed, 30 Dec 2026 16:53:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=wixJSAWsXpL
	3oGxi58/JaHDZkddykJmwGF8xAROVGM8=; b=dXh/DhYKH0fUER7Pjv96kMF6KEG
	e4ZUJdBMuSlQr+gpbm+J32uDUMk0AlxY61hFhsx3L8JcRYziV8FT71328qwZZOgx
	KEuTSHvVwOSAl1Q5ulP5rO0Y0u+ybi0BCaWZnaM4s5mVfcGJG+S9O6A/6asohT6N
	8yN7h52VVTW1mOLuBvlLavJTwQ0VQLb2rhazHN8WALmqIDRtvM7Iua0mKPjLA/r7
	VXcma9Y7LWMxsbj1qPCsmBzDyWKD/oFrB14h8EsNUHuYFUB3XXc2kP1OSubFMSw2
	1OcJo4JZaXntL7pjwxt/ZkScDF+2tsFMg4iXcngcWAlGxusDHCk76syr+7A==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvsa42am6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Wed, 30 Dec 2026 16:53:30 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f72c98ec39so70973395ad.1
        for <mfd@lists.linux.dev>; Wed, 30 Dec 2026 08:53:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798649609; x=1799254409; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wixJSAWsXpL3oGxi58/JaHDZkddykJmwGF8xAROVGM8=;
        b=RU8RHXmez0Fs8AY+B2348p/OdbvMkfJVbjRthGdbxbMh4TOHmrqKfh3ZZYK0mg5D2K
         om2mQNDJyRxKrkzthvrOVFpdnyJ8iJaEELCEA0lDa30LSjDO3gtx/Tv0FqHMkpA0d6mb
         O4QDjLJs7fH9icl18Tl179kDnTwtJ2hvTNP3n3B5f/3YUb9P7yYv9i9TqZkncOIsZqPJ
         tvhb3g+GhxVZJbtEF+S4UCe0LZxS8iOevSYlcqQwLIDXmrBuzYmQciUzetR4IdjgmdxA
         lN3/SUURN6FEFBTIAIta2lIo2LJpc99mla/PmsNl2lZOUGiTMKAsGF/EuzD90FxgHFyi
         4EFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798649609; x=1799254409;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wixJSAWsXpL3oGxi58/JaHDZkddykJmwGF8xAROVGM8=;
        b=PN0+1kQWiTxGBmZcEEox5+YRtfXY3eVy0KxidhelN7l/vxAej9uwp5B2Q9jjYsdLl5
         FR3htlPQ9VNxccgrzNR4dhszRrQvJtdw6clINKyQ2mM+iMCoij0FibVcg93zkbxxJOfH
         eBu0B9bfKKPvOu4I2SMjZWuaxMtALoV6AyqpWEnzrA+s1vLZLA0fsWO7oqA9Y3jCSOEo
         Wo/tbeACUK+5fF4IKlKoAALseZY/yxW99mD7wwgKZXnmDZECeZ8DVMc8dJEbf2LMGiAY
         Gm17JpTnitfq+FFLA5S/NHc63V0syb1a1pMSZbleJ+O/JeLrDWRERWZKu32BdztSxjBS
         L8Rw==
X-Forwarded-Encrypted: i=1; AL+hErGWRnk1DMKmrpRQed7YME4GzV4fcXgOEjlezfWPG76EvvPOXY/aWWrD7FvMb9fEXmEfL60=@lists.linux.dev
X-Gm-Message-State: AB4q+uHBNj1l2BVUmPFu9wQdZBKWCOhIKg/YPfNPZnw2x70fBNYxR6aq
	xdxqd+LOU/hbhkEm0e2P1hkZiejCoR37hIBPSs5kNKoBaRd5vGEH4q/qZmKpEkcgaPC3WdFAZ2a
	G/mO+nWyBFYtttJD+bQ8sYV4Y8xr/iciTGbJVt/8EMYiTQh5iXZcWIkE=
X-Gm-Gg: AZFdTZeAh9hhVxPxMFyVXwOonTM/yA7IXkOpYwOBFjisfHR8NXzG0YRgXonDMFHW7gF
	EJCGR46m/YwSV6pOUa8M0NZVyHybUHtMhPAvglxVayxMGoHyAnvvxZ0yO42JiwKYPUiivwIw2Da
	zWAjI5IgUV8uXWVftzUFD+29dg5q5pDlVzRYadKYC0vWGHjHkXUWvotyR8qq+SYJ0Vphg53uxMB
	niolBe+hwhCdgfD25V0U5FbDlD+E/JlhJNvxVviI3uZ3//828WkShqoNt8L0lhVaq9HlSupgyqh
	Bfn9G97BUxR8TXOSqbUxnbsTouvZ8Fw6LoqoTxJIC7e764csUs2WzcUZfEjtQH8Lg6KfJPnNCEZ
	vWs5T3X7vY7qBRjnORdlAN4T7xZMAYvkiR3gKXPXD2ZogBfM8Z1dG4+XMaEQfGqyw9w7OEdoC08
	ah5PSnJJY5sE1CAw6Fa7yg8ayZPrZpAtRta7PFa5TZTOcxSDRnd1rOlStTmFI9n9uJz3KUP9x+1
	tk=
X-Received: by 2002:a17:902:e54d:b0:2f7:5d3d:43c6 with SMTP id d9443c01a7336-2f77210a41emr239448295ad.4.1798649609357;
        Wed, 30 Dec 2026 08:53:29 -0800 (PST)
X-Received: by 2002:a17:902:e54d:b0:2f7:5d3d:43c6 with SMTP id d9443c01a7336-2f77210a41emr239447985ad.4.1798649608866;
        Wed, 30 Dec 2026 08:53:28 -0800 (PST)
Received: from hu-rsargar-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623aa64sm24854615b3a.10.2026.12.30.08.53.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 08:53:28 -0800 (PST)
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
Subject: [PATCH 8/8] arm64: dts: qcom: monaco: Add APSS shared interrupt unit
Date: Wed, 30 Dec 2026 22:22:39 +0530
Message-Id: <20261230165239.3626774-9-ram.sargar@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA2NSBTYWx0ZWRfX4imCKbSDTH0l
 8ok5DaJuUEAyWGNh4kvEIPCcN1vOewlWWMf3eRwYZLy/5GYUtj6Y1Q6FWeSsdsoz8J3qw4du5m8
 hfY5F0+EEsvMvZooDeNRxw+gPkCA9vTWa0H41yFqTiYwHJi6nlGHiE1dds7uf9N5oruS6KXZ1Cy
 GfH9gOYw5v8iVG43YmqxeGIwZy620iQDnYAAhZcjNkSWtsmfy8DqJJXIFlzk68qE6IbihaMZ6JO
 ib2BiY8xe8UGeOrkCyGrXZgbmjy4lc3LcPSayfo8s9UQR+WQzbmN1yxuZQAMzi4A9ZDY0w90nIi
 GuOv80w6B4gUVnxJm3Nr1dIF5TkXm82YDsdeqEMHFrVLXGrLLFCtbYWJq2/wM2N6jThNlnp+BfN
 NLCJqA6QzozCDDyIhlPk25b7Hu3ZpBYgJTOHNDBn3jTdcg8YW4Av1N36AhKoXLzJk95HNz0mj+i
 0XDHa/kJXM8PxtVoqsA==
X-Proofpoint-ORIG-GUID: GvQH8Lsf_7Z0Juj5XI3Nd62oyRjR5lhA
X-Authority-Analysis: v=2.4 cv=GN2dgeNK c=1 sm=1 tr=0 ts=6b35370a cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=QiB73tGq6AciPErsXrEA:9 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA2NSBTYWx0ZWRfX2/7hfut74HbM
 KWI8RpoP0ZQWZ0vj0XMxEWwFWhX33v0BIimwbuIavRKOqcYpGUaJHrwTr/36yNg5Hr5lCGnzUa6
 mzUh6B81qw/7Ql7NdZXk9raes3RVtyM=
X-Proofpoint-GUID: GvQH8Lsf_7Z0Juj5XI3Nd62oyRjR5lhA
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_04,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 clxscore=1015 spamscore=0 phishscore=0
 impostorscore=0 lowpriorityscore=0 malwarescore=0 suspectscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300065

The monaco SoC includes an APSS Shared Memory Interrupt
Notification Unit providing doorbell notification registers
for communication with other subsystems.

Add the corresponding Device Tree node to describe the
hardware block and its register resources.

Signed-off-by: Ram Sargar <ram.sargar@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/monaco.dtsi | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/monaco.dtsi b/arch/arm64/boot/dts/qcom/monaco.dtsi
index a5423d1be517..7463ac7f29b8 100644
--- a/arch/arm64/boot/dts/qcom/monaco.dtsi
+++ b/arch/arm64/boot/dts/qcom/monaco.dtsi
@@ -7507,6 +7507,11 @@ intc: interrupt-controller@17a00000 {
 			#address-cells = <0>;
 		};
 
+		apsshm_shared_intu: syscon@17c00000 {
+			compatible = "qcom,qcs8300-apsshm-shared-intu", "syscon";
+			reg = <0x0 0x17c00000 0x0 0x38>;
+		};
+
 		watchdog@17c10000 {
 			compatible = "qcom,apss-wdt-qcs8300", "qcom,kpss-wdt";
 			reg = <0x0 0x17c10000 0x0 0x1000>;
-- 
2.34.1


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798649580;
	b=qFd0r6puGbNG6Jc8IDjY2/SU43PHVUFIZfiYOgxfJjzFUJUgNT0ZLV0gfCxArfF1hM0m
	 09uYd9zmcsuGCMcLiSEB5U0+O3tS2t+B2ftpq3fFWOyGuY9/7woImwBoBS+l+VF0AuxjY
	 IRpdHOjVBj8p6ObS67/nQdOwh4/0vE/JU2k9+sdrq2B+GOJFH90uH1/ghuZyiMqDYZbPF
	 zt9AhK4aCGOAudLq5BrKg3C26RGHzA62+Ph1cxGfcJpwxtdb25Sg0wn53c2P9xcc9SwMu
	 DU9RqAjE/cMemoQQGhDem9XEmF657L9A/bl+l/YrKuNhGGw8qc1n+BeqI6lA2aWc9YA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798649580;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=mzGvZKLS0DmYN9qJOyT58+eIMGhD0zi0KXA9TEXugBI=;
	b=EoCizBTb/BtaNQae+9yNyhE0x/3JWOJyknnBOX0ds28KB8qgH9he/Z468O279A4VS5lh
	 uq6STndCBdKZRNzT0XqtAIoenp1Fbs4MttiFHD3mOJhinaPP6aqt0bqZrJTDgwkXEgruI
	 hHI6EyQhyUmw0zLyYGOut1h8M/x2XEwZglM9NErZl2dydSztd5nkF0GDiD33scg2+BBYu
	 O0XPwz5QURlUsH8cXDrLS4TzeuRUaUQFMBZxXDffUyrp93kLjGJI/RV+2LY4RQgIk6gPU
	 tqhDCSQlY4uI31H7HqrS53KbvDs53j6OGx5kkBiiCG4UG42KDOvZKUEz6WpRinTksBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WwWmRb8C;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Hfp0365/";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC6DD606A68B
	for <mfd@lists.linux.dev>; Wed, 30 Dec 2026 16:52:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC6DD606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WwWmRb8C;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Hfp0365/
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BUGqFnr3416893
	for <mfd@lists.linux.dev>; Wed, 30 Dec 2026 16:52:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=mzGvZKLS0Dm
	YN9qJOyT58+eIMGhD0zi0KXA9TEXugBI=; b=WwWmRb8CxJrAksP5iZGt05O1ht7
	VH07wC7TjRcTKARyQaXygnCrul6pKN93pRS97GHbK5DMfisLLG2SKM4FYoAo8UT8
	x7UEQEtLaL48UMuhySarRihfD6zGPA54AGRGBDuetQwwfGmBU9PlwtqBEx6n3+OW
	KT7iLnfROEAbUBHmt2QHOTJM5Bo0LGKA1qgsAzqW9ThxbXvO4MMViP3/i8VJXsUj
	Co+HbgmiIL4BHLhzhU47Z5iGLbTWPFduE1ixhJicgVVVRr33Mfan6a0ml9mF9N0g
	WhuG6qLd71Q3iA+1VScwxYqjLaCMlXFlp4tx2jbmTwKMZ6QZdkGLo+6Q3NQ==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvwv5hf5c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Wed, 30 Dec 2026 16:52:58 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e410e4b8adso5839547b3a.3
        for <mfd@lists.linux.dev>; Wed, 30 Dec 2026 08:52:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798649578; x=1799254378; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mzGvZKLS0DmYN9qJOyT58+eIMGhD0zi0KXA9TEXugBI=;
        b=Hfp0365/rbCpQkhDj6OxbKwZFNOPn7p+8fVfXSwMYJvI69lbFua8nBh9PlJGK9wZrj
         rdjl0x+ZFfCvcdlbcntYVOHUUBN+/72NMmkDXLRmWnPskE1WOfML0opVm6hlkbSqJNDO
         uuJmtz6DzCXQCe6FtTQzvuwxFnlIW4XC9miBnwP8e7Cqoso6j74kZe35HEhlrKoy1cpm
         9VYwX1BaBsmJyFBp6JwKDYYyiAAnxmsqWCSY8/EitInflBRQGsNSK4SzT363szhmILp6
         o5Qvxk0XzlHQsJcsyHNZhRFw+gNKRVlkOGqBmPmKYpYrchCULxSXyABBSboInXSiKU71
         Geew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798649578; x=1799254378;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mzGvZKLS0DmYN9qJOyT58+eIMGhD0zi0KXA9TEXugBI=;
        b=hj/ImLQQNbPuzbh7rUH3ZkeGdIyr/9Xfr+G1eE0P2oSTDCHg2+3ojnQVmr/Jj4FCTv
         eBQMlqSDNJO+CPKZ1Ql5H3u3f13ERMTSqSlOwE+xJkz0TJwjy9aDLKm2FIf3+pcGOtkx
         L/yBqbfX+Pjca8WpJXXpR+QY4ofr4zTKfgQOg4OjaGfm+QfBu0SHov+OgKwMaqDegcDJ
         KOUvFlC2a7g8r/UZdiv1rrY7bDA/HJkcU+VllGWhDjyJk5cegEHnoqc9HmDURrs2pKrr
         EIyuZqJS1Navnmu0e1nlvPb4GLASrxeJRF0IcXXpHm5Agzj5SLmIunzz3a73WNorXvXu
         HmPg==
X-Forwarded-Encrypted: i=1; AL+hErEf9zFMuI8Ha/12AaHxxIubizWCGf7xP+VIUxho5+Pt5oXBSj4rPSiFBkdDZYx+RR6jN9Y=@lists.linux.dev
X-Gm-Message-State: AB4q+uHqUZiOvfPRsHX/yWwfiHlvJblEpkFMgdbFvchqKlIGz0ffVVpI
	fuw/5sSKUPe2atVKYj1alLTOrr0w7GmXnDbWAGdZ+PewzHjWuPNrL2U2vwwkZDAvdEsOIsWtcdo
	obioULbCv6npHqsUoFlNrsbXXBjQPNMoDTHfqYTCqbVuDvVWOluKSO4A=
X-Gm-Gg: AZFdTZcwJsMXwhaxCp1nGfkaftDSw2yEoPCJp87i7zWiz//ErKbnzBo1hQaG3JvN//C
	7NrgG7LF7J83aas+Q0IeZL5d+JwvpIcLbAuJL5Rz0uYHQIq1yv7S+viIU5po5l9kpYEVf3SoG/K
	Logcs72P+87L8Njh0uOOj7KeKLdZ89xMzPB2iow6LjRs/0B5Okzew3PHkEtqu3EfeNby5NL2Xbm
	Y/TuqsQiQ1UHiZZ3wgyDthLM4IUVw+E4k00FgbpyeIrjDP192odKXxyd3bWGPf3f9bjBcjLdOxD
	lx81E+VV0XcMtq1nnhHgbJ36oL7jMflRYN+qAgKPvQ5dxAxxBjXho+GaDLgQ0yXVvyj/YAgQbdK
	fdw7/GORpbZKM9v8q5fzjEEWBQJ1ZenYU+dRfRJQOUdH4pBHCKkuO4L3w4gE7LJmzVqBenH4+TZ
	vpbif9aMCp80v6Ly52xsYGXsLp9TaYaSUYQ/cMYTa0pkbYizO59tbMKFldaKkhTwqKSnZmVh0CJ
	ug=
X-Received: by 2002:a05:6a00:21c2:b0:8e9:301c:89c9 with SMTP id d2e1a72fcca58-8f274c10189mr20034063b3a.7.1798649577644;
        Wed, 30 Dec 2026 08:52:57 -0800 (PST)
X-Received: by 2002:a05:6a00:21c2:b0:8e9:301c:89c9 with SMTP id d2e1a72fcca58-8f274c10189mr20034045b3a.7.1798649577163;
        Wed, 30 Dec 2026 08:52:57 -0800 (PST)
Received: from hu-rsargar-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623aa64sm24854615b3a.10.2026.12.30.08.52.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 08:52:56 -0800 (PST)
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
Subject: [PATCH 2/8] dt-bindings: mailbox: qcom-ipcc: Add RTSS client IDs
Date: Wed, 30 Dec 2026 22:22:33 +0530
Message-Id: <20261230165239.3626774-3-ram.sargar@oss.qualcomm.com>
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
X-Proofpoint-GUID: 979wkV8CyKkaBKeTDy9oXWtrV6mHkOxj
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA2NSBTYWx0ZWRfX8mf+Qo29PXr0
 s8jg2z9iooS4i/HZxyu78CaO3krtTpTJvPLEMAF2t1nuPqVjKMW+bXXd/uDBWqTo9HdlsHRfCUd
 LBqadZ2X/haS0GHtckSe3/R/qFM61As=
X-Proofpoint-ORIG-GUID: 979wkV8CyKkaBKeTDy9oXWtrV6mHkOxj
X-Authority-Analysis: v=2.4 cv=Gq/XaU1C c=1 sm=1 tr=0 ts=6b3536ea cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=_CERGKnfinuD59yQKzQA:9 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA2NSBTYWx0ZWRfX2cy9pKhSYCvk
 MPgW7++oyHgJ2qwGtHtRvqj4chfu2h91J8RwF2mdqoU+qcSvkyHYOhqJCowCOqq1AvZcx7KXUp6
 hPyV4KYc2ripyQfuzYESZkFpQqKfAzQCrh3F7ufADmDOLGPB4zCYaHEe+m4XktiNkHATO8p6DYd
 YwEVazbPxG6bP6JnkZtZcO+cjxCMg4nF0kP6QVMtMOGGSsigxZ+SNRC6Rl0yF8P0YnlQ2ypcGDr
 0MXfGFD3y7nfnlACVzZvk9H3vnOIjLYAyLAnQCfrsozESJjXSMvgjjY1ppOysHaKveMeYS4/YF1
 sPeC8ZHDmLVs7SMsb9rw+s7RVkd1Lq6G/tkPtUFUt43upWXE91rStYwHiH4V9FtEnTWeJROHTa8
 ig7ZrrB4YW79q2HPHv0K0sCdBbJKVUaGW1XHwvvZcc3x6z8mBPSAP4zHRL+bYIol1/5PDCNZQYN
 bysl1H5iXFpJQlw5mCg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_04,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 impostorscore=0 clxscore=1015 phishscore=0
 suspectscore=0 malwarescore=0 spamscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300065

Add IPCC client IDs associated with the Real-Time
Subsystem (RTSS) cores on the lemans and monaco platforms.

These identifiers represent the RTSS communication endpoints
exposed through the SoC IPCC hardware.

Signed-off-by: Ram Sargar <ram.sargar@oss.qualcomm.com>
---
 include/dt-bindings/mailbox/qcom-ipcc.h | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/include/dt-bindings/mailbox/qcom-ipcc.h b/include/dt-bindings/mailbox/qcom-ipcc.h
index fd85a79381b3..b9f358a9b7ae 100644
--- a/include/dt-bindings/mailbox/qcom-ipcc.h
+++ b/include/dt-bindings/mailbox/qcom-ipcc.h
@@ -33,6 +33,10 @@
 #define IPCC_CLIENT_NSP1		18
 #define IPCC_CLIENT_TME			23
 #define IPCC_CLIENT_WPSS		24
+#define IPCC_CLIENT_RTSS0		27
+#define IPCC_CLIENT_RTSS1		28
+#define IPCC_CLIENT_RTSS2		29
+#define IPCC_CLIENT_RTSS3		30
 #define IPCC_CLIENT_GPDSP0		31
 #define IPCC_CLIENT_GPDSP1		32
 
-- 
2.34.1


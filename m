Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797951206;
	b=IDKIOXPIWsbFIWY69bd67fnsCVvjVJxvfOB0DosqlqRnMNQQvXBzo3M4F+y+icM5R8WQ
	 nLtHL1HH3aBiBeDsJTyKxVglBjXHThZZx3E7KRcZbEzxJ0JknKVYaGJJoU4ieTxpCs/L/
	 duB314H55r2i4mt6JWwd3wfbkXZnnIY9lnCwFgOvkK3w1WeuwINyK/46gS68Wfjnu1vz9
	 KyhgdbcaIzbY+C5vghQSn1mmh8VLRA94pY4aMUSn4T3GKfpIRBkOCyLJPFpUgn4gsSNYl
	 sY9Ha3MPR1NwrAFUn61XGxhkOEMsZcZlso7NZntcDiG4gRfF+jWqfL6TnTkcFjp4K7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797951206;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=IJ+TNmiYT8YvAdQWZJXADRu8RsAed/jdJLwfG/HL9iE=;
	b=Fb+jkZ68CYJA2MggrDjSVki2nj8TcHDcoE1IiQosw3NhGaDELqFGi5J4JQcoGdRnNnb9
	 saGW6cxfExuvpVFwkih42KP4CQmhLhb4F0aeA4rf6FugcIkYz8JwjyxSpGjyJS21PE+Fn
	 VxxNk6FWyzaVgcIHiJ8GqjvyDM44+UbQ9OLB2tc/sFHSXdX4mhHrqHOBaf46OONnSZWbF
	 OfpIvX4wwtqpsvA2nrY2gu12nJ6+bHNCiKWonCQjOpHeMz9J61Emb36GrkDciDcU90MxD
	 VhHMjVNGCPJGBVXyUHgL4XSZmvto9vNnTqscpbT2UieooeLa0Ph7ACBRJ8YFJvldLrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=A+4JoxN0;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="G/GrTtvg";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1ADF5606A691
	for <mfd@lists.linux.dev>; Tue, 22 Dec 2026 14:53:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1ADF5606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=A+4JoxN0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=G/GrTtvg
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMELV0D2665139
	for <mfd@lists.linux.dev>; Tue, 22 Dec 2026 14:53:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=IJ+TNmiYT8YvAdQWZJXADRu8
	RsAed/jdJLwfG/HL9iE=; b=A+4JoxN0O9WqPCh5Moupqt6mGRcFchwQXJreyrZW
	9SOo6DMq9vtY7vXyYrAGbylMyN7RrxWExoC1ZDU6b8G9gesUS7i03MJZ7ZNrPZoW
	7meC6CpnVQQAMNWCNzVBDgFDg/b8ukgwTeFYs7LaI0ZHr/AUvKnsUZnNjZMAWJ6H
	JedxHmksdspa41MLTS+/JVKkHscAa0N1WNVk3OcCDY6+js/2C0Y8PbHIly3g6VRd
	4bJliJUyk5yC7JITWNhx95M0/0QcS/BpRWGG3JmDFcN6FJ3bAQqb/5qoQXBg9yen
	klfHIdLUfMCzpTVwT4YVvYQvBn19mMyv7BB98+d7qWjL9Q==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqr308njj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Tue, 22 Dec 2026 14:53:25 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94d50bd21f9so158284885a.1
        for <mfd@lists.linux.dev>; Tue, 22 Dec 2026 06:53:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797951204; x=1798556004; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IJ+TNmiYT8YvAdQWZJXADRu8RsAed/jdJLwfG/HL9iE=;
        b=G/GrTtvgdxg30vx82if48D52RHy7I0CxyChLHd5s58Ip/2F+2T/uY10aHs8Lgea54G
         oEnokvbFsucq1oA4Q9oH3hrnB8lL60mG5sW4Zj6JKC4duymFlqF4Johx4WiNZ6SSN5WQ
         56BBmlHxNOIQvxfLPBMYRl+l8fr90YwXTmqKeIgY3Tj0ZukadbbiTlBcKAoFGVS8M5I3
         xpXnAjYx8ox7vN/uumKugA6P3lwMYpYd4d655tf86ljKUR2fywTNCfSLwvfDgkq6c9Nf
         7gQJWhVPJYlGiOeDR1S6+Uz3YKrMfSuKJlaYUCpkrhpeFdytm13I04tIHODxqpqlbUqs
         nhgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797951204; x=1798556004;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IJ+TNmiYT8YvAdQWZJXADRu8RsAed/jdJLwfG/HL9iE=;
        b=UtrZTi2S1Nlld4RDuyJuy8WZOT/r0EmdhuuI0e1+qpCMFG2a2JiV20zBGdDXOme8xT
         SjVuIx6WJtc5AKKV8PCuq/uWnMzn7QEN4QuE4SFC338XoC7z0Lqr3X3ihTCikiRyIylK
         iRI9gy9m6shbhLzWTbEgBh+vWETJ+Rdv+okDLe56FwXvdEp2wfR3Zd7PLBNLSb79ygtX
         xzBO0D++oT3dQZ1cfY5rhQ6E2xILgtrDPIrY4ryggny//zd4SYgHfHngzMhmyfCV/K8X
         cCZ1GxTXR7toR/TFTbV+eiHw4u+82LUuowQG3x29N5Dt0c8YaJ6u6+eQ3LTOTdxqv4js
         wxcQ==
X-Forwarded-Encrypted: i=1; AL+hErHPJSB3QwKu5t/+9wJqS1kXAEkFMIVQcptyNWorIcp3W9TPYR2JNIW/mXhRxl6ExZXPGUY=@lists.linux.dev
X-Gm-Message-State: AB4q+uGQLSJNRFrtphWPt+g+Mj1hzaEssI7rRnDkVR/EXt/lEMatJrbh
	/3WGdRD81y+ip6WtFK+SRYxkVy2EH7EY02UfqrXtlX7BtxyuJIaAhqS/j+1jX/TNZXFfqtJKmKh
	2fVrTkteHHWgwShU/OsFC+WIxMn+GB/svfLiTaT68OvoUDQ8HcQsimus=
X-Gm-Gg: AZFdTZeN3tjh5hZsr5+pBOj55FyX7cIswwbeVHYhTgQJmxKQ0z3u7HNp2+2cVN18IxC
	qwZeg/9ls2yN7SsACJYtTy7HrNvrmVbO8yLVvA/9mmQ1aUrW6g072hJa0J55Q1IoDUfEZm187va
	2LDpRb8a2S0cVfRxTOp3EV3clgdppiYPNQO3mB89fEwXg25VO/nLXSeIkC2ZePLZr4f9GhbZ+Zb
	AtcdvLZxfKKYG1hQScBw0222JOMgupBqweBvagdCkW+lYsGiP4KAT2AQCUwUh0SA47gAAa5Tokl
	jusBQt1VqDyteasKrhM1FmYOWN2fhIX4ywZGEBzxj62OQwkz779Zk3yunX/MRtDdRM7w9oNB/H3
	pILWodlinJj4LBUJUHN9yFSmJ35TCmMVKlb4hvcB0zMISTUYFXorhoX2epjUbtPlIw+QiLE+4kE
	h245nXGe0wEJmcoDHURSwh8b1tfiKS+nRgSFTezCnrpY1i5MfW6OP/3F/pJWhjNnt9ekVpm+7T
X-Received: by 2002:a05:620a:4506:b0:952:a916:a06f with SMTP id af79cd13be357-9562c00417amr396874285a.22.1797951204350;
        Tue, 22 Dec 2026 06:53:24 -0800 (PST)
X-Received: by 2002:a05:620a:4506:b0:952:a916:a06f with SMTP id af79cd13be357-9562c00417amr396867385a.22.1797951203846;
        Tue, 22 Dec 2026 06:53:23 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c591da08d2sm1241272e87.19.2026.12.22.06.53.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 06:53:22 -0800 (PST)
Date: Tue, 22 Dec 2026 16:53:20 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Luca Weiss <luca.weiss@fairphone.com>
Cc: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Luca Ceresoli <luca.ceresoli@bootlin.com>,
        Robert Foss <rfoss@kernel.org>,
        Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
        Jernej Skrabec <jernej.skrabec@gmail.com>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev,
        devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 6/8] arm64: dts: qcom: sm7225-fairphone-fp4: Add
 Pixelworks PX8618 bridge
Message-ID: <q7y4qzjnmtl5eopwskgzhrlwfvumr2igw3pmcyi3s247eu5qt5@6zwix2rxd5lx>
References: <20261222-px8618-v2-0-5b8052d07339@fairphone.com>
 <20261222-px8618-v2-6-5b8052d07339@fairphone.com>
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261222-px8618-v2-6-5b8052d07339@fairphone.com>
X-Proofpoint-ORIG-GUID: xqL3XVKVEqfQYb46nm46qMNHsfaXzDi1
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA0MyBTYWx0ZWRfX1O1KxoNeS7zX
 DpwWcihoEbMpDXFvDlTezhFR7kGrLulattwVPZacDg8p271puvypDqfT13oVEoLkEqZIuf0UOlD
 T9eFIwI2Gpy8PDWWUQ45VMyH95Dzdzg=
X-Proofpoint-GUID: xqL3XVKVEqfQYb46nm46qMNHsfaXzDi1
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA0MyBTYWx0ZWRfX/N8u5kIOzH6Q
 POPPEPXWWFzxebCHHb7lAtDY397WznNjB0+ymkOUzg5xsrT3CwwDsfIGD1K2kUrsloOmPF+bAFR
 dGDGUV1LSKygLMR0u50uUaNNlierpr7j/cDJupOuIf0Awykbix9gM5zixlkmyZHqlZm77WIrJWZ
 4tVW7Q072WOQSRvZCYYmXqsZCpcgVVIhetswj2j16PhFI19eQNfvuJ138QwXmQVXN8HQASOluYQ
 EAOT17GPXIT2Afe6JdA9WnnfX1234GODk5mR6GqGFJEuUmqOp6ehy9tn22DZUhW2QQQdWX1aHcs
 vVyiKrT+weaMQYjjt4ozeKvGzvMa4iSW1uTOf4nSLhJ+NKvcTak0OKPnUBEDVTFidBkJiNtixsh
 +zvxxOPff00RZF+jVcm+KBx3MqFRzu57Qw8DFmk6WLD9OldRlesIA3M7nwGcyqzAYn3OjmE3ptr
 L5NLG4mt9K9iVIaM13g==
X-Authority-Analysis: v=2.4 cv=CLu/zhrD c=1 sm=1 tr=0 ts=6b2a8ee5 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=6H0WHjuAAAAA:8
 a=EUspDBNiAAAA:8 a=09Yf6ZCghIuzbm9d4P8A:9 a=CjuIK1q_8ugA:10
 a=NFOGd7dJGGMPyQGDc5-O:22 a=Soq9LBFxuPC4vsCAQt-j:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 malwarescore=0 suspectscore=0 spamscore=0
 phishscore=0 adultscore=0 clxscore=1015 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220043

On Tue, Dec 22, 2026 at 03:32:21PM +0100, Luca Weiss wrote:
> Add the required regulator-fixed node, enable the PMK8350 clkdiv clock
> and hook up the Pixelworks PX8618 bridge, which sits between the SoC
> and the display panel.
> 
> Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
> ---
>  arch/arm64/boot/dts/qcom/sm7225-fairphone-fp4.dts | 104 +++++++++++++++++++++-
>  1 file changed, 101 insertions(+), 3 deletions(-)
> 

Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>


-- 
With best wishes
Dmitry

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797326603;
	b=NAJXWXggvoY0O/K/l/U9BUUPlYvNwuY7AHfdNtLCz21rrzirta4heTX02D9Wus5truGv
	 hKPHpb8DsiRzQZw9XpTq/ZRg8eqAwrt/Ds49iaiWKSQI7Q4xXUEgQxZOBhdvMAVTI+9Wu
	 DO5c/jScKy3/HhlHPlZc0Ob2ooEgjSa0AMzyWpp5oJhuUsvrqA4FPA5hQZbMEtmi1Vmwg
	 JGl4/TGHqltTxkBP+RBeU+DhofDXHOMJoqX00gSP0VsOKXPkbB/NGD2AM/TEq6XEXthvc
	 1db1trqhzH6o57zmoI3j04oik4MHd9EY0YavOLZZDsPvH9xY8fbFTjI7gN98MYei09g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797326603;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=YqVdZzkp8mXYw5+gyQCYceX7uXL1tHdW+A9V7KgomVA=;
	b=IQRbhWurTJKQkjFShzknV0/kfNqSIId6R2X1otxpl/1QQ3QlRQHmumKOqBPQ4/ZHrR8W
	 R7NDGzHZEiUJbtJfbxWpUGqvY6gm8vqjT0IpVpybfZESof/VHEwAC9LeHED1wzX8r0Ydu
	 HVg8gwpFGK70W9jEOWJB5RsU9Y9Y7IlCiWbM4TB56hUk+dVFUb4uBhPoP240Dr38lmcuX
	 FDOXvMlSjLWL3loD+96IKplCastRA9SF8oiX++3kAdciUiVnhXL4mOUKoVuLZixvLwXB3
	 KBdejF6NjvgrqKXRmNvoKECHIZOg9cB7zo+UIKXf/svIadL/CI1HaEWS3nIXX1sMwBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KGpKj+lo;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aT4LqyaI;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A18AC606A321
	for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 09:23:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A18AC606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KGpKj+lo;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aT4LqyaI
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF4tnwl1465274
	for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 09:23:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	YqVdZzkp8mXYw5+gyQCYceX7uXL1tHdW+A9V7KgomVA=; b=KGpKj+loEElJQSeD
	W0WyPJ6UK/kc3/KSy1Xd0IgY7HV+5L4NN6D8bkdk7CgY4e/06Pwri8kWZdLL0/2W
	PO1nEwrEdlKBi1wnxGGK0KRGAzMOGb0+i1BUmmJIpi9imonZmnhCre8QglySjfR7
	YGc/zxqimMFuse/67bGskhaq1X4KDyHfVY7pCKe9VcGCF/x5YU4tbZfS5kmbXAM6
	l3sQkpYw4A7IyIM84ciMH+wrItXICw9NdhePv/s5Q2i3mffIwq7TeG5mO20h4h92
	qLiwlisD3Y+uPYerI8KBTuCW9/hQ6dRdqqr6EgYPY6hydQikRWr1eb4TgFFzV1p2
	R/AUfQ==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjxy4114s-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 09:23:21 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55eafd730b4so670051cf.3
        for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 01:23:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797326601; x=1797931401; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YqVdZzkp8mXYw5+gyQCYceX7uXL1tHdW+A9V7KgomVA=;
        b=aT4LqyaIChy+xqKubYRQIjUqtcdtep33aAEFQVPjUGRZ1DjrMrS/Ni0xfebAteBQ80
         UkSQAW6+HEStu+dlUvQcctSb6MrU+/coL+fQb/X7iwi8hhfflfrhsrBSpgUPoAtf6X2I
         UXbAt2fCIWcgE1BCMa0RM/LHE+ZK0dmJtdDrhx/V+MtpA/gJVFAnqg4AsE6xRHLMY4wn
         HD2sABCyrVFhphNClYecHqlleaH3CV3pZRd32/2sEBkS3gnnzLX63IrcmF0EOL834chJ
         TAffUPtBKDK+8HaejmysNiwt9EZTcHwFpk2Aiy2lONcnIgJHeKDoUpqjFTmS5017Pl+j
         oosQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797326601; x=1797931401;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YqVdZzkp8mXYw5+gyQCYceX7uXL1tHdW+A9V7KgomVA=;
        b=RoTT56kfZFn8z1lZ55XoWnJYR0YcFf1dAd33d2KYDcNTRV782jfiPeCwQA9RKYmCD/
         ojdarwBxrdBLkMoYwWoMp9W5cBE0+8WLe3laDLgMH+a2wdVQNnXgXfGz13TqyCeJL7Ix
         835MGLofH2gTCeBepP5R4rf5aci967j2lRwWpjIvyE48cB98xntk4sIv4Je2gZrgPeZC
         lN8k8+x4fwdiWMzbhnaXeQ8r4BQ6IHO5fwADLp9M3WP806kMlWX52FLazAoh5e7aTLSK
         SudQW6+kJeCzfX+DsEm/yVG3u/6kq4PrGe50NPyICqaGTJBPEkg9qX54gsMHwk/TLYKe
         NeLg==
X-Forwarded-Encrypted: i=1; AL+hErFTqN9zs+UiAH6+ZCPyCr0HJjJILoahcWdpwRUu839ZoGJSQ65uIbMm8mpSJRq+LCTI2Ko=@lists.linux.dev
X-Gm-Message-State: APuU4Z/Epv1CXyXps8BXrJnx+Pg1EvV1wH3zRhE/tXnavmTof+g6UBO2
	RXPWWDC9ClnbkEJDGYC5WfLLYkC6Q080MIpqkH+j9JWZ420H7EpzOEhKiRH55nfr2kl7sXmZjFs
	uPOT0xnmNgSSzjcMS17Mjk/HktZ0cnVJlBSvk+MfLWTOh/LdD9abswek=
X-Gm-Gg: AZFdTZfQ/bLFYitLuaFCPX2OI3xLi6Iv7Svsp+HkwDGjctwZfmxDNSnAYcSlef8M8fJ
	JsdQIEs69IrUYw1evKQ12ite7MKhn2iqKG9Ngj89vIa1eHLs0Szjo8flDGgFiFsVkkBQT1patOn
	O/QCSYU/MR7+pjtWaI+0iKziUFxJ9tnOz7QTx1jF6mrD4xEYOSVs36dkt5o1HSdHLfLMynTfb+o
	FqAR3WTAu7BNnEN+6PwlrAE4+JbTD0o6p6EA3PjA6qPmLUxOvdK6P8kjeyt2HnWjAErCxfDkAHc
	CK5lLIlQ2vw2TWfU2Hf7xWQ9CkoIYcAO9wpkFNpBQKqsXMF0qHPnDzvgqfuutjXa9oGc2Hft/h+
	zOcN1GWgAFL4hbxe80rxa+g/NcKTX9cUzvW+sXpBM0gx97jAMw7sZRcJnE3Xwgo2shb5fkrA=
X-Received: by 2002:ac8:7655:0:b0:55e:af8b:e726 with SMTP id d75a77b69052e-5603022d7e6mr30376191cf.5.1797326600801;
        Tue, 15 Dec 2026 01:23:20 -0800 (PST)
X-Received: by 2002:ac8:7655:0:b0:55e:af8b:e726 with SMTP id d75a77b69052e-5603022d7e6mr30375781cf.5.1797326600227;
        Tue, 15 Dec 2026 01:23:20 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5657892d14sm36801866b.55.2026.12.15.01.23.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 01:23:19 -0800 (PST)
Message-ID: <f955a731-45e4-4bb8-8fb3-2ec5b04e676a@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 10:23:17 +0100
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 06/10] arm64: dts: qcom: sdm845-xiaomi-beryllium: Enable
 fuel gauge
To: david@ixit.cz, Sebastian Reichel <sre@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: Richard Acayan <mailingradian@gmail.com>,
        Alexey Minnekhanov <alexeymin@minlexx.ru>,
        linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        mfd@lists.linux.dev, phone-devel@vger.kernel.org
References: <20261209-qcom-ported-fuel-gauge-v1-0-44e9c345ec53@ixit.cz>
 <20261209-qcom-ported-fuel-gauge-v1-6-44e9c345ec53@ixit.cz>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261209-qcom-ported-fuel-gauge-v1-6-44e9c345ec53@ixit.cz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=c4Y+0h9l c=1 sm=1 tr=0 ts=6b21070a cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=69U_lPUpYA5-crLnOr4A:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-ORIG-GUID: P8tne8v5cfqYQOBm-8vAdnQqGjFdcfEa
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzNyBTYWx0ZWRfX+uaeNZDfM67d
 K+f5dU2eFtpdSeQsejgddqWX3nPJpyxVkIitj37yRkIxbERDz264u1tUG+Yvirmv3UHdffFkoLT
 jKwXSMlJqnewkncUYFjqPH/ckVLs6sMiQbxqCQuDMcArzDAmCNiWBVpq4ihAwTUzatIfDePTv1t
 DumhmpQJwGX6IgxHCwuhfqIo/m7+A+t82z2UyWDw5pikuEp9Km/qd0RQ3KRCEPZLYbPh7ShcsQ4
 HoZq2pt/K7BaP84z3Ne5AaQoKmt6vCwjNqXiqA5DYK5zUu71Emw2Hag6YWfWtW1U2Y/usuQDk7y
 to2Ng9/fCZWaYzMP2gc2Xv77qSxuW/OY4em4tSl3g+ws9opVC5Prn91Jq4SnsL1YGRsi0RjJ1gc
 Fy8uV2e00IN4zjQI2eYQiWlOAVcRMNl5HqXibD95NyFr3pAXAS4D/W2QtZIR3T8tD45MjUm/Cb9
 L2cMCn0uwBJyEf6b1dw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzNyBTYWx0ZWRfX6ea5vkek1eM4
 yxgu697vMm5dQUaVkPBWHwMNb7y3yjiUVpXazVEgAgX/vhuh2OczQOtfI5U79afpqsbf+wx2d2m
 n8ZguXdzccQnrXSC2sHbFX5d28UEbgQ=
X-Proofpoint-GUID: P8tne8v5cfqYQOBm-8vAdnQqGjFdcfEa
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 bulkscore=0 phishscore=0 priorityscore=1501
 adultscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150037

On 12/9/26 2:15 AM, David Heidelberg via B4 Relay wrote:
> From: David Heidelberg <david@ixit.cz>
> 
> Enable the PMI8998 fuel gauge on Xiaomi Pocophone F1 (beryllium),
> configure parallel SMB current sensing, and populate charge termination
> current and JEITA temperature ranges in the simple-battery node.
> 
> Signed-off-by: David Heidelberg <david@ixit.cz>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad

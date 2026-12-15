Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797326777;
	b=pgUaQJDZWiWQof5Y7JsVVhYo+I6CI3RGQaWtuh08I7JoXYY3XGa42yt9ummem0vsClPQ
	 wbrro2vTt+0GQNRtvI3dyuGDBwGeidA9ScBwxkyA3XNPE3ukALU3ZU3pv2YMi5yRmL01u
	 015um7vPEZAgzPvYQ+sa2AqeI15IeaweAZgCZxgDYJl31mKCIO03LeTjUIIiHAKk91IWp
	 1TOaVxv51KSLdOS1oaBxf0MOvzUvmoagGr6xITIt9QpD64lJ0vziVi36f/7wqwGQEHQQD
	 TOruiFDGrKCqFfoN0Wb3B5+2CkL+zy5VQZ5NkE53noblBhhTzTvyl16/5vOwGYMETRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797326777;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=BgH+iDCIVFicUr1QsaTojvuAasTEX7DHawKJGUprs3I=;
	b=uoId06NQ7Z0StvuYM1ChWztXrhFAgrvnhuy6Q5Y6S1lgdWcOeFHV0IPjPleIjHx8QG6p
	 lZNtdRzyxtdzwXik8dHGEACdeuNTwcDH9MluxnTotL44Z+n+fgxAsNyk8tJp7P2ralKIQ
	 mOmTw+pRs0hNMcLAym6aEuvYUd31K+GuZ2SSXedOKwzm600DIOK6LdibANm+PylzTyqVR
	 j5mORIUB6GFhmgs4Zw6lPzXP7RyDt+M5HlhsqN5kAQoriJYX+2LPazYC7ieU40f3UqboK
	 IhImsS0LW7dXN9TqR0AAqT2OjYpPQtyfVjFgkfxl/c5lD8Yf2aW3FlLY1ntNqKFslEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=E2n9lkm7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UICCpyxl;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52063606A698
	for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 09:26:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52063606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=E2n9lkm7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UICCpyxl
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF6nDUI1748462
	for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 09:26:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	BgH+iDCIVFicUr1QsaTojvuAasTEX7DHawKJGUprs3I=; b=E2n9lkm7+MYLS4nD
	q4y9z3N7nUkrl1m5S5pjwglzVBUjL4jMrzO3Tli0vN7N8Z9GiQkmqVorqQnvBbqI
	MhDkEsEAme4KoV5v9+j38Q/Lq9zOiZpP9wjFcNIFK0eX1O5WBguJ+7YvjX5jFCVP
	BurYwvXsLX/ZCi46lGiRnlmwhwB0lcM1iZ1SLk/r6q/bcAt6YkgTPbWthWDI5ewd
	AaQD3ejg2s9BslmpeFJJ2lbMuGu/JaKOXc1O6YNx/WfV5NKTDkpxX6mHCZT//+5z
	GpOVwDzrLMOagw9EPURdtP/pLkfz2ymwhGOtVSQ0VoYG4wYoFRkHNsQ0kvS28kKS
	FkIkRA==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk0ma0nv0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 09:26:16 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55eac84f7b7so1269331cf.1
        for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 01:26:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797326776; x=1797931576; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BgH+iDCIVFicUr1QsaTojvuAasTEX7DHawKJGUprs3I=;
        b=UICCpyxl/0CNmOmUc8MPeiCxdhDYTq+Q3mhYy2IedA6DwVPp9BWNzoTGxA8BqshftQ
         Qswhb4iuponKz3c/qFHF7qG+bSthaVfvsO1Q5T7dh4R0sBVqJyjhB9vitVWca0Rl0r9c
         AvOwgA7NAYqwbZCD2biTYv+c0SskvWAQMD56vHtSmYgXbyBQhUuCQ8V7jlTsHjrQY8pZ
         bQvs4IKB8pJGmCKhVX0wQLcBpxZbeyIhDWZHCbghv7PBQY7AvakC/rMI6flDbAvpWvbI
         rMcds6XNhNumrqWEuHwo9rW8vy9UmopQ4Ofcbf6MFmLYivLZuntkW2pW0SpLeDD2HPSx
         3mVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797326776; x=1797931576;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BgH+iDCIVFicUr1QsaTojvuAasTEX7DHawKJGUprs3I=;
        b=ImLXLzHFi4M+ipLYW65lLqZBhawFA7z42yOFExlnNUM2O+Aeer9DYjRsPzhdCe3MHl
         5f+sl8EuPemaAx73QRRvxfao1xRJUgXd3OkZ/w7vD2dDGjNJiPyKcLeOc4JxWo0T0eCq
         XV9XativEOpyg/Fwqbf0G0aSj6f1NXeVTlF4jgCWZxKiyuYQiWa/KhOaeWQVAc9KDtiA
         eq/IgA/BFVWd0C6Nmmf2nYJTWP0S6BaKzZawlfs0V/hLUum5RSykkn493EiRyP/ywerZ
         wxo+9IqeXyfWbaYYucWqHTPVGnYHzz5mKLWhTIBPg8QLV1moe4yr2kKj7R2SyTAceGMO
         jLsQ==
X-Forwarded-Encrypted: i=1; AL+hErF8M4oXC/bjAptTkz1YRl3Gzb9uovqW4XunVhjElnRdARjAGdXiPdBjbwY1vqA3izl0Zw8=@lists.linux.dev
X-Gm-Message-State: APuU4Z/znOdCyGIo2KvukXqoljelvU74Oed0X7etzyA3B0C76QJg9Pxa
	MCP4iEqAEMxEi4orqBZ99QgPzLvW6YFzs7WFutbh5BiwdCoexf2IS+GvItatiTnlz7P8BS2frq2
	x15W2X7VWhdd95qODDQHjsppxnge9DRKy7M/92nwNIVsumWnnMhzeVN8=
X-Gm-Gg: AZFdTZdU6BMR95eQMrm55ptXtzZ6l67Yh9VmJBuFAnaQQjB/HyF3petc6NuucDVqnlz
	uJlmyU6uJ2EqxV9P+CSdnEH3wSl7WvsJUhYu9wKfLYkkhyCU+266Z5CnDlgdVloD0shjJd2Q5/N
	Uc58pw9Qiz6KufHN0utDpvrevjLsFaHKasFDJlctj/NCpvHJz5+7+whbUZf+XYLsirpQhhFeWMp
	YVZ9+19Rl4o3MxS5tnLb23QPK9uRxXraguF9hMx3UnU5gTkBiZwlfxc3+3qKLqQKDAsJPcEcxxa
	GtEZtNbwKpmPQG68uf5nKLSXEkRjCwxElHqdFocW6DnHl7s/YL3K08Tn8Z5T2lpNnhuvW8n4XRK
	6DzpOCESC4+FC5Sx22oZ4iCD0m43aRGs871+Z+DOYP/UhJ60XZ2ZwLO6b5c5yQJBt212uNKY=
X-Received: by 2002:a05:622a:a7ce:b0:55e:d23e:834f with SMTP id d75a77b69052e-56030290345mr31895551cf.4.1797326775732;
        Tue, 15 Dec 2026 01:26:15 -0800 (PST)
X-Received: by 2002:a05:622a:a7ce:b0:55e:d23e:834f with SMTP id d75a77b69052e-56030290345mr31895041cf.4.1797326775083;
        Tue, 15 Dec 2026 01:26:15 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c565783ed40sm36128166b.38.2026.12.15.01.26.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 01:26:14 -0800 (PST)
Message-ID: <8a1293b2-5088-4390-ad2c-7f62f6173f42@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 10:26:12 +0100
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
Subject: Re: [PATCH 08/10] arm64: dts: qcom: sdm845-lg-judyln: Enable fuel
 gauge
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
 <20261209-qcom-ported-fuel-gauge-v1-8-44e9c345ec53@ixit.cz>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261209-qcom-ported-fuel-gauge-v1-8-44e9c345ec53@ixit.cz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzNyBTYWx0ZWRfX672xgJaKG9Dw
 hoEyxe6Afkmr/QCuerOZiznVELmsgWCcFni23e5oiQUELrnldSl3XB2N4eOINuzydq6QIa+W4+9
 MhfMziHLxsB3uKS1iyJ197JHq1+QFpw=
X-Proofpoint-GUID: TdR17Mi2cC1m9HksdHn57ygIkTtNlqC1
X-Authority-Analysis: v=2.4 cv=Qu/LTlyd c=1 sm=1 tr=0 ts=6b2107b8 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=H5PGPPoHJ4rsCDFBmSgA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzNyBTYWx0ZWRfX9NyUBdTpMIMz
 qYTkK8vh5Evz4PIlpiwrDQYFQYNNcsh+MgcqNDinPksjO0mSGJpvf0rwNRY1ydsmZGy9g6AAa3m
 4x0YujGxilLzsv1xFxXvZ5yZ1jEpNCPWe8+VNtSuIWh/NQQPALLzT1XAxurLIjRmXzwW/NYFQdt
 bCFtbzzjf7QYTmO7+vsJYMOrRTY9TgjaJov020HjPOBRhCl0d0FwJ4iyjR7N7lRuAcEnei63w9D
 zw7m29hpHL1igSEoGB4BJpf8IkLHEdVOrstyGExs7m0ocvBDI1K7gN6lUyuCr8SH0xcHKHWYbyo
 ncEFCOHGYTQ0htKztblmdM9rYq+/6ys19CXFf8TiarNIjpPUvNuRvow905sXP/VCFQr1ohu9JGe
 E0D1yJ3jxXHtW0pJjbuw5B27gaOI32vYpnwvd7iIx2Ip5yQo/lpSTa7p6BfgQ6pTV1jfaly78BC
 mxBFCvYg3BT97zY+4BQ==
X-Proofpoint-ORIG-GUID: TdR17Mi2cC1m9HksdHn57ygIkTtNlqC1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 suspectscore=0 malwarescore=0 priorityscore=1501
 adultscore=0 impostorscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150037

On 12/9/26 2:15 AM, David Heidelberg via B4 Relay wrote:
> From: David Heidelberg <david@ixit.cz>
> 
> Enable the PMI8998 fuel gauge on LG G7 ThinQ (judyln) and configure
> single-charger BATFET current sensing matching the board hardware.
> 
> Signed-off-by: David Heidelberg <david@ixit.cz>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad

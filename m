Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796643220;
	b=D+vnodaMCDJ1aNbCCx6qtur+c3Fmkj1xhfq8if4RwF1JSIaJkeeN4hYHQLEARmOKZBpA
	 Q9ppJLKfKThOFvB4BuCC0xnkbRtabX8q5l1jYm+I/MMuKFrJcXUzd6EKLFjrA9pwOF4qm
	 HD8kV7DyXJcIs5n5H7mgb4lDaozedbBSMwKbMDyA2UvfN+a1ekFotElgDqShFjujHEUkE
	 Lib4vqtuoXsupN6QR4EXEDppBAGa8og8BVQNDv0gZd2lFIQps5x4ItpM/YTwJ7cVPh9UC
	 NuLjaFWib/nnuTxsYEA/Ww9Cuipa5KC8YiGvSpa4v49liSSZ7GHZhtV+G3wTWUfQ27A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796643220;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=aGIxWuqdeM55Wf0XhHxMgd58qxsH2WSyBJCTi0f1vZs=;
	b=x3fcqQrssANTgH7lrvmkL4vE4YMaq783SLDhls7QjrI4JwvCNYw7Ykn3HNWYad9MgKsc
	 sfpCuMwKRoVRADIYThuele/n0c4CeE/YNJ9TYrH6n5+Lhbpz9RXvKXTTVAvrIyNvqPvPJ
	 kojxTaeroeuTJyb/2YtYFpo7GFgITnzv/1oXxd8ApkJDRi4bwvor3beNy70oJ/n72JceJ
	 qEUOB+F1B5V1xPisa8fAICocNR/x/I/9uZo68s9Y1oTHbBTmy52DTcpFraKRYlcCuz304
	 sgo2y0502fioU08RYPbnnl46VahncaNyOXsOCQxoQtZEUk51Kq8SOEdultQQ0oA0AQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eNvruQNn;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GJdQYyp9;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEAF3606A330
	for <mfd@lists.linux.dev>; Mon,  7 Dec 2026 11:33:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEAF3606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eNvruQNn;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GJdQYyp9
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7APw9F1528286
	for <mfd@lists.linux.dev>; Mon, 7 Dec 2026 11:33:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	aGIxWuqdeM55Wf0XhHxMgd58qxsH2WSyBJCTi0f1vZs=; b=eNvruQNn8fJqOVkA
	3S1KPT9ZiliqWnX7IUXwTXi9IkbwPI2ku1vXtDqFz09foEpeg5jLNtKM0CdK92h9
	1/BBVqA3+JU8cF9IE3NUYndqZ2/ZUv6uqEkLRv8mmiT5R1GBi0MkMx2fc00uE+Tt
	ZPR/T/gvu++io62BR+0Mb0PP0+t+dS9btW27FyFiWLmfYlAQ4sh4mBoMCKSCDFJL
	/29lu+pZ7wdl8j7E5Od4DVSkfBdp8vD1M6n8z1RLuyastFDtD1DjJ93GrL9jKAjV
	AbNPrm4all+3/k9HwLDAF1RKo6a6+mlB3nCHKGtB4juR+YFJR5TOy0/Ny1myuArt
	BLfJDA==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdtqsg9kj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Mon, 07 Dec 2026 11:33:39 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-943fffbc5dbso53619185a.0
        for <mfd@lists.linux.dev>; Mon, 07 Dec 2026 03:33:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796643218; x=1797248018; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aGIxWuqdeM55Wf0XhHxMgd58qxsH2WSyBJCTi0f1vZs=;
        b=GJdQYyp9QEU89sB9fhERohe8igbyeSQ15sHVpsbomfPCCfe1sFre7RqRUa2n/0MzV/
         vXqiUWgoWFwfi0+8xzHK+WpVgLm226RMUEPcKbkyx+pnnluB8zCGUlX5o+9qzdQwtGDC
         FYK+/i5AJzy5j/aqJf3RLGgeVv/UPvx+OQQi8iBuweHazZdUMRTz7QfDL187BPuvFSs7
         SvXflYAPB1rTXf3AFay/Fjze6jafELdwY5GBh2jcKlXgGSIwKscAfi2AdERms0opRUlR
         wYT3LpPRja7r+53D3yiP14FfUj2gtOLEj33tHhSlAgEaRYYWSz1rKCmkVXA/uGxWS4Zi
         uT9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796643218; x=1797248018;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aGIxWuqdeM55Wf0XhHxMgd58qxsH2WSyBJCTi0f1vZs=;
        b=qzTXGnDq4tgkSFXhDaMm8UydgHAWJTecNnADWMda/vHtM5/eW+XYaBcXZUQ15Vlj+s
         6vMI9mddUNwdm86Kb9ZOkrTO5wZfj4bDdmc8Bz4N2rhSOvQowRaThb0R+V8S5IR9EsFT
         TaNslSz20+ULFeq0Jlj6Wz7gxCHuiuf+P2uWSN74OXz4il1oPmQ4q9PcyOqthNxiHdoN
         IuMgmf8li5t5dThkMWNADvgxshKdpZfGiqDI602ll/YppDA+0ruWIuUYjoQdFdhFUHP1
         k7+VsS2WtaByONRYDc4tWzD4TcUKqJHCiNkaiH9rP4wed6f8nvh0wb6ar+vGFU/Ua6GW
         hxZQ==
X-Forwarded-Encrypted: i=1; AL+hErHBNeAFOrmRmp0u98MT479jdWDFHGhlRVN3WNAMcmSOm20YfPX4joZH8tczoQfqoB8PmuU=@lists.linux.dev
X-Gm-Message-State: APuU4Z+6jjEgfKswSobb6mtnCtOCek5FBK3MO/IylDJgK8ukwJTJxbDV
	4xlAMc4vdy7qTGWoB4APSlRfaFVVhU1WmbizdSV2eQlVTgH9h7sM6TOKe5Y8SOtmgGIiJGxDu82
	RrYXH081UL0QafDS8RZw+MATatXE63gHp6zo8dwjBgeY8cdH0Z+OoV70=
X-Gm-Gg: AZFdTZcau5xHFOAsRU2DORT0/Rd1dqt3oocaXKwAo5Mo03JhckT82YOCHA6r9DDsF7+
	lFmllrqSc/UrcN/WFc69gkW3NPiXfJ9XLGRCktHIErDX2ZQgkXQ7B1+3BpjMOP0qdiKbX9ySAVB
	GyI74i1VXyYrRGLRikEm61J3gYpbbbmQ2TXmG8wHFeNiz7h7jlY7xkwp10a99k2AC/TutUMYgc3
	6eI9DACyXYMCKk9D5q4VdTXHJOwQq0ejGuFNgz6xjOydHM/paIXerR/x9fcktJ++hRrGbftMPAa
	U/e3QtaoXn1s4/qUIgT+xiSo7B1AAsDwtLvDQZHe6ktUqrPVvqQvrCfIMxYEZxKbNrLaTBMo4Ky
	t+vddtS9OSC1qbQxYJ8dmuOB5LwrVMHIObXNNzWAGHfdU8yf0sBbSPx0PqHYUSIrAEW+UAg==
X-Received: by 2002:a05:620a:1207:b0:949:7642:6de7 with SMTP id af79cd13be357-94a8e256de7mr1242455185a.2.1796643218083;
        Mon, 07 Dec 2026 03:33:38 -0800 (PST)
X-Received: by 2002:a05:620a:1207:b0:949:7642:6de7 with SMTP id af79cd13be357-94a8e256de7mr1242451085a.2.1796643217575;
        Mon, 07 Dec 2026 03:33:37 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbc00d2b2sm3215434a12.35.2026.12.07.03.33.35
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 03:33:36 -0800 (PST)
Message-ID: <b3a4293f-6591-4f6a-af66-86c4aedc3982@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 12:33:34 +0100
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
Subject: Re: [PATCH 2/2] arm64: dts: qcom: sc8180x: describe SCM download mode
 register
To: Val Packett <val@packett.cool>, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Lee Jones <lee@kernel.org>, linux-arm-msm@vger.kernel.org,
        mfd@lists.linux.dev, devicetree@vger.kernel.org
References: <20261207085040.152124-1-val@packett.cool>
 <20261207085040.152124-2-val@packett.cool>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261207085040.152124-2-val@packett.cool>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzNSBTYWx0ZWRfX7y7W1QMm/Me3
 bXH/bxBH/ZuI6mOhKSHkwe4+QsD38IodMRfpY7959dSnUs4A2hJ3WGu8AE9wJe3LzltXh1uVLip
 d8/i0jDsE5pFO7yGtBCzjTmaYLbBAKg=
X-Authority-Analysis: v=2.4 cv=SJfXx+vH c=1 sm=1 tr=0 ts=6b169993 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=Ndna4s4E9l7qq7QC7AYA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-ORIG-GUID: y7aGS2GpJxqpR_9AY5PcHC1YEq6q0Hg-
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzNSBTYWx0ZWRfX6D9WjCBilSD3
 BDYE6Ywv7SyNmhvSW7XXnIPA24WTyFcKVY4iuFtDNPWYaZh0X11Qs6heLNVI8waAmSdiSlUZ6xV
 mubi+yFXV30v0WWV6tEt2Tppvm0tOvHCRlmcN+LOFFbGImVZO2zKRc94UcnHdUMdIL9yzBs/pbL
 IkNPcuS87xVJ+88yCqoXLFC0beAHW/sObQ8cqR59BG9Gok6ZB/3d3dJ+FPHHUT8LJLVo/MWli50
 WKaYK8ESphJA2aJvVi3/6qeF7Dr0osf6oQvwT2QrMEDuEwvgZjqCEZowBM9FrlIgC3WM80RMJ9d
 R8ui4jyWCF0mZoVQUZ8J+olBnYEyQldD2p2wGRD0975h8CcwhWYRg/T6eG1LCBt+h0/a5gzqz8M
 VDmwGYHJhYryhpR6zMUL/hTwkkA0SBtZ9RFRF/V5o86tiFCGitGdkdysby456kx8KYvJLRp/aq+
 puXnggvKyK5zem6Vjdw==
X-Proofpoint-GUID: y7aGS2GpJxqpR_9AY5PcHC1YEq6q0Hg-
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 bulkscore=0 impostorscore=0 suspectscore=0
 adultscore=0 malwarescore=0 lowpriorityscore=0 phishscore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070035

On 12/7/26 9:50 AM, Val Packett wrote:
> The SC8180X SCM node did not describe the TCSR download-mode register.
> Without it, the SCM driver falls back to a firmware call and the
> mode cookie may remain set across a warm reset.
> 
> Describe the TCSR window and point qcom,dload-mode at offset 0x13000,
> matching the layout used by the similar SM8150 SoC since commit
> ab6a07a8de6f ("arm64: dts: qcom: sm8150: describe download mode register").
> 
> Signed-off-by: Val Packett <val@packett.cool>
> ---
> 
> I never had the reboot-to-crashdump issue on Surface Pro X so I might just
> be cargo-culting things here but this seems potentially more correct and
> doesn't harm anything (remoteprocs work etc.)

This is usually disabled for unfused devices (although OEMs are free
to enable it if they so desire, I think..) - you'd need to add
qcom_scm.download_mode=full to your cmdline to allow that provided
your device allows it

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad

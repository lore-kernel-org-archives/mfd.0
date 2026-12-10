Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796920492;
	b=TUPb2Nc/yKc552o7uXprb9BwV2DpQVo8DQ1pTNNKYwIubcQq98jiT4hN3nK4z7w2QZRE
	 xh+oJ0MDSYgeQ3/1C+cj9iSNH0gXp7F9TaHw8qz5JQnJFXIgwxUUEGCNyKXqApMGKWNFQ
	 uIngad96/PAovQ0h8DVs3WkPs6ZWUh4ZmzJ6dcyozBVa78Kh8ZmHnGC93E5WLcZWSp2H8
	 i8JdO53Si7kkfYcAN1sa38CXY5UBtk+X4PsaiBob0c3Sxcqzzwt5B54230Q9pUEGK2+Um
	 bcp4xbWXrfGafOLUiHCuj5KqCqvHrn5l0z2R/PELLWvqp0coBTYX6wMfv5jKvMfQEOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796920492;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=b31kPojZbptlsyuflnpHYSEKFUOL4dVhfwjKdY1/SfI=;
	b=4Jzv09cotu8xo34u/Byc+AotVC1CZGYjKpHYTmT8baEHLzV6tdoatxCbecue8FKC4mS9
	 MP21jpt87tRVP2gM9XcCWSit6c27tsXG0RJ2GR8P4RYhdxqJlGA6WaxjV78zxYOmqK4qR
	 LCC8Lo5Xn6dKreL3TPrb2CEGp6xDso/diLG9CWu4FBwSnGmsh+s/ruZJT665ZsZDQ8O+g
	 4zc/Y0JaIrfXu9Gyrkq7hScQCk4Tb7LI60vcWpyExkTN7pOo1HmfmR8xC/cObLZk2Wsop
	 L/kc5/iz6V7waFcqu0xqEzDHi425Lw/N8JWwP2a2suxp+em7i8mAs7oXJZR64VDXKcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Cd7qruH3;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fJgrpQxC;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4543F606A325
	for <mfd@lists.linux.dev>; Thu, 10 Dec 2026 16:34:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4543F606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Cd7qruH3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fJgrpQxC
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BACo3Os3900655
	for <mfd@lists.linux.dev>; Thu, 10 Dec 2026 16:34:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	b31kPojZbptlsyuflnpHYSEKFUOL4dVhfwjKdY1/SfI=; b=Cd7qruH32Rgyh7Vk
	FYpJhWNtqQazHi3XsLvmacteu8kqnE4TK4ra+X/eeKTwF31yaK9J6rZgz+nTHcIy
	TdvL+SSp+gqvE8fY3eSVA2BnI2SAwBy8IfIceM8txXHH9lHFqP2eK7KfWOfOFoq4
	zsS45eBcJOpTNXi/O3rm4daXhVEnhUFA+ej/97L3JZPyW105Hl0dVp9hgCr+yOZ8
	iYbKBnP36DE0V+NBT2Lawkjt+rE4fpj5xzJu6HMP78fYuyeyD88LiyNVXTvJLf2L
	1Khb7hEmd63EbJFh55rhS1DkA3qswAkPsGgzRXddco59ISFuw6d/21yTWjtq5qTB
	yw8o3Q==
Received: from mail-vk1-f198.google.com (mail-vk1-f198.google.com [209.85.221.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqqjjbbn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Thu, 10 Dec 2026 16:34:51 +0000 (GMT)
Received: by mail-vk1-f198.google.com with SMTP id 71dfb90a1353d-5f04d6b4736so155112e0c.2
        for <mfd@lists.linux.dev>; Thu, 10 Dec 2026 08:34:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796920490; x=1797525290; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=b31kPojZbptlsyuflnpHYSEKFUOL4dVhfwjKdY1/SfI=;
        b=fJgrpQxCAi/m3rjHSNtNlC0u5j0PEN+i3FlxLD6PCGnd/gKkeJN+NBlqE/XrpzYKhV
         qXd7V8/q3G6ZuyAQ1axgSo5GagrN9BfNjhMxao5zpmFmnLPVh2jRa4Q6VdslNXvkDy5P
         UbuzMN1jEQnMGDiArbLpr/DqcvtMjgGTQBJ1vDr6p+0PCJq7jHx+r/CEjDoqxL65GG8k
         /jAmQ/nYeDhk9y3uKnPW8malEE9/IP/A3m4h9ViTESBW8AK7RpFns6lK3dwCtDncYAa6
         fTzCQ51oc9kS58rC2fArTLnaAtb1tiPZwQe2Ikx2yjeVPMqLKJ/wmBCR3MkC/Gh6pyyT
         YKyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796920490; x=1797525290;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b31kPojZbptlsyuflnpHYSEKFUOL4dVhfwjKdY1/SfI=;
        b=f4yYJdOkPVPECiW3ydrMeN6a0qvRGdH5GvFk+YIoH5lLpN88qEqHdX6Deb5qH4uAM0
         LqRV+sMORwKBHgwN4pxv/cdZLryQfkEZ+lolSBbl1sGmy3f7+H13GpunA1Jg9/ETiaX+
         xvCUcLObOgK757lk07YPld1TL0q56RDODozzzND17t5UO/fnIyn5EfC52rXn7Wwkik/2
         cjfG0v+8lbWAUbDCrDElsdxWzb+2m175dwPEPozuxG/ZP3zW9zq/0FqTisD8tmj1A7AQ
         2pmYRlVCscp+edByS6ySGwzdkFwjOGOEOHVS4/JvNIIqpKR7jqXheqvib+yt6BMeZc1i
         LOlQ==
X-Forwarded-Encrypted: i=1; AL+hErFDitRQmz9GbwhypMRokfN0eDzf58QG/XVHUA9NrQzYg82EHTpbr+4wd9Awxy4QVnDdwmQ=@lists.linux.dev
X-Gm-Message-State: AB4q+uG+wMVwOFnNbwTDowaIuDmrcpUKOH7sgfHvJQ97w1cXAUAkTcwh
	9qcrNWukLjiiyO1kytqsdjONEBh0yjxx1DKeh8z8h3fAQ6lb/xoWp+xSsIDOu9QYiuhvtbDhbh0
	zVdk0ckfhgM5aUCnaqgQmJ24jyD1Vv4I3MFw3CXwhY43D6MfReWCd8o0=
X-Gm-Gg: AZFdTZd30MV/w6sJDX4rqs1GV9Yx+/yog//UMCz7d8x/zHZ0sOVWQR2SATTxQjA1nBq
	yvy8vVlD5tlgZijW6YuDwXQ4IUcnJGNhM84xIocDorhfGpUQlDGc5cVuLkiZ2m5ShySZZyy5N2X
	NwEZC8AhHAGrSnabvn3Xgde5DlPjh/QEVjSYeeUBNxa1f4tu/GHSCt4ROion3JrLawLSkI4jKU6
	aUZm9ID5dCDiqvVRnt+VeZx4UApov2E6ua/4V8vxuns2u/Xjvku/5tiryH6xLs4anliXGZZxCDI
	41ZqZIHOAVBeWMxC0t7lWUrFIcmjbjLVwerSWa8doB1gnq2An1M16lj4TpcHekpg8wZYlKCqyEV
	NnqOugX17mS32pjqZUxZ+LMDWQjrlO5WeeHCo5pqGpiejy6yzyMAJwjIRGeYff1jGugyQTkI=
X-Received: by 2002:a67:f5c5:0:b0:7d8:b9aa:c850 with SMTP id ada2fe7eead31-7db4fd14f8emr3778855137.0.1796920490432;
        Thu, 10 Dec 2026 08:34:50 -0800 (PST)
X-Received: by 2002:a67:f5c5:0:b0:7d8:b9aa:c850 with SMTP id ada2fe7eead31-7db4fd14f8emr3778783137.0.1796920489664;
        Thu, 10 Dec 2026 08:34:49 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c504a453c0sm2214e87.61.2026.12.10.08.34.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 08:34:48 -0800 (PST)
Message-ID: <84732817-81f1-4bac-b06f-64ee021d5f5b@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 17:34:44 +0100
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
Subject: Re: [PATCH v2 6/7] ASoC: qcom: sm8250: Set the SLIMbus channel map of
 a CS47L35
To: fabricioakio@gmail.com, Liam Girdwood <lgirdwood@gmail.com>,
        Mark Brown <broonie@kernel.org>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>,
        Charles Keepax
 <ckeepax@opensource.cirrus.com>,
        Richard Fitzgerald <rf@opensource.cirrus.com>,
        Rob Herring
 <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, patches@opensource.cirrus.com,
        Lee Jones <lee@kernel.org>, David Rhodes <david.rhodes@cirrus.com>,
        Srinivas Kandagatla <srini@kernel.org>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, mfd@lists.linux.dev,
        linux-arm-msm@vger.kernel.org
References: <20261210-madera-slimbus-v2-0-dab7c9fbcab1@gmail.com>
 <20261210-madera-slimbus-v2-6-dab7c9fbcab1@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261210-madera-slimbus-v2-6-dab7c9fbcab1@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: uui_16mUvOr8xLmwQi2Yxrt602stXnGq
X-Proofpoint-ORIG-GUID: uui_16mUvOr8xLmwQi2Yxrt602stXnGq
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2NSBTYWx0ZWRfX1B/TFV/yJSEM
 MD3VPrJIeQKcFkh2f+sGRRnYdxR1+NQB9TypHatbdtzzV6fyQdELhU90C4/TUmKroncI8oFgzNy
 mwVPs/aG7sVL5gWNLh52p0I1zXgprKU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2NSBTYWx0ZWRfX5Hc71qjhjDQF
 Df0JCe6WgnHomXzphmrPwoTVIENGmDkXslcMGJbr0WxkE1kYbcDI6V7xhd3WShOLdT4gMuMpNXP
 Vg1GFbcWY407MBp/p9g/3s3CHdZcyt9j+CUe7QTNzkMo2bCCk/lj3D2TOzSMlhwHiT9de4whmI0
 +cCTeU+8BHnThNH+hllFRMAvnA3WZUXx9EOXNlsIrKDexaVvqHkThocbC6QdF9wzeUbiF84lrpq
 u8P7O4lGZbusiZz5CVojC85qwJYRY0AhMBZTunuPHfQVWKuKDyAp+vv7F5mzPcyTxZUukym/SHF
 aMTu/G+EiDEBM/sUtZfArH8Ydz0YBi1Q3cxE6Zkp/Dc6rUXDuuDLUTYoclXUhFe0ShIpAuCj1mV
 a/VzIBRldlBfVfXtyEPOq3ig2x8A6YGSXCbGMpno8K4HEboryp5ZWvrHTgITmvDf5Vfz3O0ZOSS
 b3PCCOMDq9Cwd1wgCSg==
X-Authority-Analysis: v=2.4 cv=aqsnmiZV c=1 sm=1 tr=0 ts=6b1ad4ab cx=c_pps
 a=1Os3MKEOqt8YzSjcPV0cFA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=pGLkceISAAAA:8 a=FOIhp0Z3fCaOPVzacNEA:9 a=QEXdDO2ut3YA:10
 a=hhpmQAJR8DioWGSBphRh:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 suspectscore=0 impostorscore=0 malwarescore=0
 priorityscore=1501 spamscore=0 lowpriorityscore=0 bulkscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100065

On 12/10/26 5:32 PM, Fabricio Akio via B4 Relay wrote:
> From: Fabricio Akio <fabricioakio@gmail.com>
> 
> The CS47L35's two SLIMbus DAIs carry no channel numbers of their own.
> Give them the numbers the DSP's SLIMbus ports are then given, the vendor
> kernel's: receive 144 and 145 and transmit 128 to 131 for the first DAI,
> receive 146 and 147 and transmit 132 and 133 for the second.

Are there any defines for that?

Konrad

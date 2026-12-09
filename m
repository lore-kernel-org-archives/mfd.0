Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796833811;
	b=IckyFr2GjXpwMXRfZ1OAOAIHXeFAJBqE8BpWDJ4I/wCzlxlgrfZ6xUAuqhGwNwaG8gsg
	 GF9tkF7UkeJzNquPdWjpABXGiUlo3SFEHz8WD/lxAzIV+sWiojUD6rBkBQQmgMPeUT9On
	 8rXQyNis9avaNUPbwBeThM9+VIlSsm+txTUwcSsIW8pH4+SqEUszmaVOJmIS810Fw9Sz/
	 03sP59D1h73dC6L/W0xpKKahG0aoWtzDM46v4nj2UDYb+SG7V9W1BSkhnn2E+4bGTI61B
	 Z3hb6+39xnCyefVULcf/6oV3EwsBPWwd88KgXiTf1P6o3f46g3Dokn+G8i4i1sB3hDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796833811;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=3bQlxaJK7tbzcjei5slJ7PBtbSX5mqDGF5M5nzRss+M=;
	b=qtFG1eh1d2m+iAqe73z7fKHqfUbAzeLmwu1hxevkEI6bj+PIPATNIwwxzlPQM9ztQq+y
	 JHUf/9N5VwF/WTEflymObTSBS4TxOjUPtr+9yBUEyy4sH6SgLAUPpjmut75/2tIg5Evb7
	 NavB3vzHtRWGlZyMmbuiBNyRbJViMYKh8Yrb1bE2FsCxQg49rFCs7BjVmLIEi0op5IWWt
	 snDUBq5uou0Ac8mtBUbPvrU9xWqLfwN17VXHj3y+vHjsFGVtbG6RodouacT8NoP0dSev5
	 c+Tp5Zl6GKbBBAXrh/06jJl2pqgEhxKvYJwyIBFlq5aRvKdyDMwzjSHo6xlQnOk1HYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="PQb86/C5";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="gArH/pwq";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D881606A681
	for <mfd@lists.linux.dev>; Wed,  9 Dec 2026 16:30:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D881606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PQb86/C5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gArH/pwq
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9Fs5rg2584159
	for <mfd@lists.linux.dev>; Wed, 9 Dec 2026 16:30:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	3bQlxaJK7tbzcjei5slJ7PBtbSX5mqDGF5M5nzRss+M=; b=PQb86/C5gZgFcGbL
	I/G398FD46qrO+Iqv7YlUoJIIkpRaJHU8OkRB4fNpQMqI8V/w/eRghxHx882mDHi
	1gE/ve9KpUfzA57PwkViK/MFQ7zw/Rw6au+5yiDtWmaVsKNDuL5UBBRDRQgO4I+O
	On6V/zFGh5InX3Obbr9RXhcJWvPRmUGdwf2LUp7ub1F1bi6YMP+RJjoYYf8jEWaG
	imOgOTCSNEZi1wJav2IusDfOnngcT2rS/PuDC1GPyXcWlhrWWOwhKMDBb0JuHMTF
	6hPC2w3RQn1X5tItZpAa5BsPrHAeCzYRm3cFyxn2Ahwr2Gc2IawtTSh8uBcJvKBs
	kenNPw==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jerercevn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Wed, 09 Dec 2026 16:30:07 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7d2b1f60da7so53906137.0
        for <mfd@lists.linux.dev>; Wed, 09 Dec 2026 08:30:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796833806; x=1797438606; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3bQlxaJK7tbzcjei5slJ7PBtbSX5mqDGF5M5nzRss+M=;
        b=gArH/pwqBuPVfLIEfp1TwMCFwBObK7dBGphInzN4yTH7mqwt1ACZdiK5dUkYrsOUQo
         f9vWGexyMceMwqbBby5ht8vVJIw3ksxxecIHnWHskrvYa1Wt81YLsaxdWDuqE6DIjjaU
         ccQw/eWccNdlvHif3a1XDPk0ker8P8IGd4krhhgDfMRyEisbxpct1axjW0WoLa+2Uiwj
         1gtZF7Dr0c3QfZykGwoMweSF5MGaUUUB6Ue6+yOjgzA/bq/dyQ/tkiU9rh8C/88OwUq+
         TBevjxr/CHUf7YV1RcNmDkByAWAY1RPsnG0eghWUmdzw1IRKNm8u3l+jHgQcdANGxwf0
         uYYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796833806; x=1797438606;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3bQlxaJK7tbzcjei5slJ7PBtbSX5mqDGF5M5nzRss+M=;
        b=lNDwTX3UEt+kTI/Xj1WV+8a32vKYAYzyLwJkhWOTmLpYOsdfChCZyJjepO0xfxUzjr
         4kugQENFiys/IJYHJVcAGQ4ansH9FOBmmhsmYH14SSdqKk5nvM/9nywuKgwqqLpN9AWX
         Ob48cglGt4xt0ehKj4Z9n2R9s+l/jaqdaYuWYmUP1oHOtE8ttCUiWp74KOEMH7CcoX49
         E4i9FXtgVbJTx1OKV6JppVGjKDo7RYfI9KmCqW3pO/xlvt2EUpC4GopQvwPW7dUSr8mH
         Xj3BXt5nGYSsp4/4nZolcDImWOISbF4B+BImlmfPyx/PWJzJBgRAxpLuaubcvnUcL0JG
         9cvQ==
X-Forwarded-Encrypted: i=1; AL+hErGa+um2K8oqR8dhUrxiv+WVhha+ApJxaTD9LfIIjztLNcZJ5lEr9nu9IP92Y+R14eOOXm8=@lists.linux.dev
X-Gm-Message-State: AB4q+uHWD/1fm+B7I5ApB9MVfDk6I3xNxou0dyv4562ctLwn+BvFxKS7
	GWqkW8/q5SXDHy3LuW4ddB3ija+/XLHeCtpvGdhAyhD1CEX+XrfiWw1CLlKTchcZS3UyvQVNetk
	fqVRrqTmLd5SwDnMCQ3N3FFlc8bghAH3NWRmZW2ftrHmnN/z2GJyAutM=
X-Gm-Gg: AZFdTZeIoqAxjNL73SWO68KFWvUJnz5fblNuV60LL0ulZff3+W+IVq0oCXZ0RUamvst
	3n6J8igatSFz8K6boUYsJLGZaiTjQ5xoE/SsUZjhTekdVv1SQKnKIeLoW1bzEmsAr0w15WO/uis
	dYRT/9Lje57Let3Yx9TI/Xikd/ZF6MM2rN48vBVWUP7Cdaiu4pW257UfAeC4eQzrZWmAst1UxFM
	QGrvCOy38tRtrM09QHMydJrgGjePvL7Y45WJRXuYhbi3xs8jfVg9ZU/A5iSmWVmwjZ51/0GRq+y
	CymJEpV525FE8yu27MYyuF0YEGL8vp8LR3aCdkATS8cBeYAp9mUtCVSdcKG+DrMfrpxKUJUtNea
	zPuz6TFy8JAKZwKlG0Ntdi9pHtr0ZnYqFsaV2o9cpZat2IrD6STwFjLIsvCncA76M7V+q6g==
X-Received: by 2002:a05:6122:290e:b0:5f0:4bdf:8088 with SMTP id 71dfb90a1353d-5f0566112bbmr1188284e0c.2.1796833806317;
        Wed, 09 Dec 2026 08:30:06 -0800 (PST)
X-Received: by 2002:a05:6122:290e:b0:5f0:4bdf:8088 with SMTP id 71dfb90a1353d-5f0566112bbmr1188251e0c.2.1796833805903;
        Wed, 09 Dec 2026 08:30:05 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bf7e82sm93382866b.38.2026.12.09.08.30.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 08:30:05 -0800 (PST)
Message-ID: <ae7229d7-4ba3-4bf9-a0cd-cede853ececa@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 17:30:02 +0100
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
Subject: Re: [PATCH v2 2/2] power: supply: qcom_smbx: Add PM4125 SMBLite
 charger support
To: Raj Aryan <raj.aryan@oss.qualcomm.com>,
        Sebastian Reichel
 <sre@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Casey Connolly <casey.connolly@linaro.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Lee Jones <lee@kernel.org>, Stephen Boyd <sboyd@kernel.org>
Cc: linux-pm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        mfd@lists.linux.dev, Rakesh Kota <rakesh.kota@oss.qualcomm.com>
References: <20261126-smblite-charger-for-pm4125-v2-0-20656509518b@oss.qualcomm.com>
 <20261126-smblite-charger-for-pm4125-v2-2-20656509518b@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261126-smblite-charger-for-pm4125-v2-2-20656509518b@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA2MSBTYWx0ZWRfX8Kv8euFJgs19
 YcidR+JWoTTY5M4FvdpdYjkVI68NR+UJEtZgWGcMZrT9tNtuu9r0R9OGFpZjlVlVLStzINUGoU0
 MvQXU48Eg18dWROax84LPRduJ+l1NW6HD1AfP9fWu+h1RoFjfU6YF7oTH+JJCa1gmmF6GBObaBw
 cXNAb+F1RylI00dc8GiLrJCk7xz8586aTYoeVt9bf0YnLYyVdeour2RQyvhXG37eoAiZx7jNHjX
 bTYUKClODY0G6P1bupO+7ku3vJu1dRVdCWzCMpyK042j95ihFiGEin7PUy4+XFL3fVSW7ipYuNA
 7VXXwol662z9+bwO1/RauFiPihUKfiY599PpA8mQIjVYtEA5H0oyr9WJYRF96nJNZ0K/lasShf+
 P83zJZITk+DQMPHF+TLA+ua7dSsa/qm7KAvnL88gD5JvuugyoW5V1cch8anvEUDeteJLBSKbEkM
 mWdlNOhOewydrXlbvrw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA2MSBTYWx0ZWRfX8aGGzAdWs3EX
 pavtWp4MpTyVANbJxXmFhn7LabAKjJOpdQZvuXd6Ggeu1a63cbaEewCxO5GldTeAZBR3l54CzdE
 MjP/uZtLQJYbam9QNghaYyqmF6Ddwms=
X-Proofpoint-ORIG-GUID: LaK5XZHw_zBbqN9puKlFulBXsU_wqcyd
X-Authority-Analysis: v=2.4 cv=Nt1E4MdJ c=1 sm=1 tr=0 ts=6b19820f cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=8NlciCWQKlyw1jTXcS8A:9 a=QEXdDO2ut3YA:10
 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-GUID: LaK5XZHw_zBbqN9puKlFulBXsU_wqcyd
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 priorityscore=1501 malwarescore=0 phishscore=0 adultscore=0
 spamscore=0 clxscore=1015 bulkscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090061

On 11/26/26 12:00 PM, Raj Aryan wrote:
> PM4125 uses the SMBLite charger IP, a reduced-feature variant of SMB2.
> While both use the same SPMI bus and driver model, they differ in register
> layout, status reporting, recharge mode and JEITA configuration. Extend
> qcom_smbx to handle these differences so PM4125 can use the existing
> charger driver. Select register bases and handling based on chip->type,
> allowing SMB2 and SMBLite to share one driver and power-supply class
> device.
> 
> Signed-off-by: Raj Aryan <raj.aryan@oss.qualcomm.com>
> Signed-off-by: Rakesh Kota <rakesh.kota@oss.qualcomm.com>

This tag chain is invalid - are you missing a co-developed-by
(signifying pair programming)?

Your (sender's) s-o-b should additionally be last in the chain

[...]


> +/* PMIC IP types */
> +enum smb_type {
> +	SMB2,		/* PMI8998, PM660 - SMB2 IP */
> +	SMBLITE,	/* PM4125 - SMBLite IP */

Avoid tabs other than for indentation, please

[...]

> +/* ================================================================
> + * SMBLite specific registers and base addresses
> + * Source: downstream smblite-reg.h (qpnp-smblite driver)
> + * ================================================================
> + */

Please follow the kernel coding style.

> +/* SMBLite peripheral base addresses (PM4125) */



> +#define SMBLITE_CHGR_BASE			0x1000
> +#define SMBLITE_DCDC_BASE			0x1100
> +#define SMBLITE_BATIF_BASE			0x1200
> +#define SMBLITE_USBIN_BASE			0x1300
> +/* 0x1500 (typec) belongs to the qcom,pm4125-typec peripheral, not this driver */
> +#define SMBLITE_MISC_BASE			0x1600

Do not hardcode silicon-specific bases into the driver

[...]

> +/*
> + * chg_base + 0x60 = CHGR_TERM_CFG_REG (termination current config).
> + * SMBLite has NO pre-charge current register at this offset.
> + * Do NOT write pre-charge current to 0x60.

The last line is at best unnecessary

[...]
> +	/*
> +	 * SMBLite vendor bring-up register writes.
> +	 * These are undocumented initialisation values derived from the
> +	 * downstream qpnp-smblite driver.  They are SMBLITE-only.
> +	 *
> +	 * Float voltage is NOT written here: smb_probe() programs it from
> +	 * the battery-info (or leaves the hardware default untouched if no
> +	 * battery info is available), so an unconditional write here would
> +	 * clobber that "preserve hardware setting" fallback.
> +	 *
> +	 * Charging is NOT enabled here either: smb_probe() enables it only
> +	 * after the float voltage step above has run, matching the
> +	 * downstream qpnp-smblite ordering (fv_votable before clearing
> +	 * chg_disable_votable).
> +	 *
> +	 * IBAT_STATUS/VFLT_STATUS (chg_base + 0x0A/0x0B) are read-only
> +	 * hardware status registers downstream -- there is nothing to
> +	 * configure there, so they are not written.
> +	 */

Use AI responsibly, no one is going to review this mess

[...]
> +	if (strcmp(pmic_name, "pm4125") == 0) {

Huge "no", use match data

Please analyze whether keeping smblite in a separate driver would
be better, there's a huge amount of diffs here

Konrad

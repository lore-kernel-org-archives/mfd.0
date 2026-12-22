Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797950746;
	b=VFFYwe75/KGIpkdF3feZJ+zqZHxn2rs1bZww6iArMqVxwiKzy88xetko/+q26cz5dIMv
	 aO1FeXTOF9AVrIVBnPprtxvuCPC8b5mD8UKmFYYoIemzXm3kvBPTuuhBoWyAD59vnHm/F
	 3qpA5OOygZGO6sfztih8WihKHy9UAg8JnjRktGvGHaaXyomoRKBVDJ/OSirUjJnkoTxw2
	 8anQukL7iMzvnnUp8LcGDygdeX2BGcteS+L44UhnqthsLJPAukNJc8aHJd2CTGfVQiO2r
	 Nc6lG7LhfQ4uRJ9sPQPhW0vaHDGc/851yntLGudJqaGLhKoZPMpZu3o/xDXAdyCwOyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797950746;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=LtZvMTaAH1w1Yzr94NiTasUXAxOp49LWoH0evL8B3fs=;
	b=uJq58wDrUZtVj5FpaKV5wBqoPekHGhZY7xZ9L6QQ/AZaMr+2sBWpyttU7oJppp2n685i
	 ovIId7jvRSG4SR9ExOV7yJtsxE6Rm812UF2qoHOfcR5kqBERjLpxZbw0VhlXj8UPJBlVN
	 y/v69bk9aV550bbf5JZbnLJ1Mo0Clf0Z0AKnxFrI1mNWI1hHZT6Ggcn0NT785Cl1zcHCd
	 NjUDjg4F2Ym71zJ71nWh5uxoxgFF/dpIwff1dos2A8ubQAgpZDGeHyZsUYNpfqdYHdUqr
	 Np59nZv8uoN3zkwrfuuc+kBdUXJzioHzeAFLP7rXriVdqXF/+sIaOb7yyzL62Dn8LsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dSKajSAk;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kFKNw2jj;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56FD9606A338
	for <mfd@lists.linux.dev>; Tue, 22 Dec 2026 14:45:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56FD9606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dSKajSAk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kFKNw2jj
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMELNuv2350552
	for <mfd@lists.linux.dev>; Tue, 22 Dec 2026 14:45:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=LtZvMTaAH1w1Yzr94NiTasUX
	AxOp49LWoH0evL8B3fs=; b=dSKajSAkE1yV3ZncSKDw4OSABYyFLQmmoBAitG1v
	yXd2yTMhOD0TepKeDCRZQXSyF/Zw1UVmWJA+5wdU1SOBpgRWT+Eg9dGANm6qXBah
	hFa9nwdSxhTBiorBLLlXtNbq2a/5d+XECeoSaEYELyzpDRYZkz5RQpQnpWuP7S/1
	atcVZg104bOPVceGytga4zQkihyv304n5LqGSWCsT9ZBP6Vr9ZnLaRrtq7BBAvoq
	ufsT8gACd20dcq03j+ekQ1S5EwC5/gnC4Nkw+CzSLfQJgFeH8m+Hg84hW9AwzLvr
	5CBwFd6cCdUM8WrkgiZVsvVZAeb8Jd8+u/rlwAXTthc4Gw==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqbtnk6b4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Tue, 22 Dec 2026 14:45:44 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-953c4593936so159170785a.0
        for <mfd@lists.linux.dev>; Tue, 22 Dec 2026 06:45:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797950744; x=1798555544; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LtZvMTaAH1w1Yzr94NiTasUXAxOp49LWoH0evL8B3fs=;
        b=kFKNw2jjSWTN6YoEgSgI5OdirX946kP+RWDPMJlKl6SmFZrAtFun3sZiE639YyRXFh
         LT0eD1R1igub3I+920o59A4tT7+A6q2hBXu3Dqy5jNdfXSWLzZaxLuBIm5dgS/vP7SyA
         LbPYZYVytGPfoBFeu/WLIeCiPTfjiLUf/uQ+39YG12SjHMJMr21IZYt1mAZO2JzeCTjS
         bxSOtb0lKBZZMavO4GUF4obvPO1JZDlG6eIZW1nOD6fPkznyB8NddEcHCYeEUwSwqj0T
         Q7/u/cmlMlR3dVFQUMOWQDgRDrMl9n0C9BQsqF/QBPHbW7HHGs99Cbo4xeeGWM3Mhg02
         xGFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797950744; x=1798555544;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LtZvMTaAH1w1Yzr94NiTasUXAxOp49LWoH0evL8B3fs=;
        b=CtmXCOSfGVCyt0bmNpkCO15BtfU9sAh7G04l4B7L0OoyOy3nrXpLqi4trMDbmO0MTf
         TXOlTqtMgRLJNbqemKH4L3HwKIhwLQKxZsAGgXtWcZq7ujVmNybQWoVNo1HLXXGIybLA
         Gn/PV9nMFfRueo1xZ30n2LtU8UybkTfs6Y3ywfbOme5gcd5fwyv+y94qdA+ApcDpKziW
         PIY/o04iHh8oPJx8W88pbF4lMyKnAOl49iw9htCqBWZ6f1IfobUFv5Ltit9keIQhWk9H
         Zim+YbuEsZcJ/nwR77k3Xwl3XVdXIN3FE5fQ/3lnu4P0+Ve8y3crJCchFWOOm9H0GGmO
         80Yg==
X-Forwarded-Encrypted: i=1; AL+hErEg1IkUwEIOBb6oofiPnb36FTiS9rPSnXhm9/fzUhO6DFEizNgDsfy8uikBKGosmoFT0Eg=@lists.linux.dev
X-Gm-Message-State: AB4q+uF7/nVkpxc+kaJ4bkEXYXGSwJgJ5+EnCdam3XGqGzRvqUJcrsrd
	TVPqh7TDW4/ypvH43s5DQyKiGl3DI6UqLOmYrAeNyyo8OGl+AcoAFRkR0NXTZiacmewFqjecmS1
	+tcmjItqNtS7MGH4f65AzABtBiaUVfHvFR9F8af8+Hyok1spSbkUXgOI=
X-Gm-Gg: AZFdTZfmi5m7S4nBCWWeTPVhc0SgeOCsuwCBNxC7eSrmjhPgoIGYl0e6im75JyCKzFJ
	zmzqI1vucwApY6BEgZZ5fV32fedbyePlpe6adqLUlW2nNWX0kEmP122VSzfBpzX/rCbPDhEMjgI
	JCWG28ClEQYSHZog2lR+8pyqUdLis+ylOdUBpBxKTxoIeB/pVn3cn//ItOzrsZE6lmY6LoFUR9q
	rYAN+X1sR0zC+qdJo60pPVn0ZG/irKVOCh0qDKRRTQLu+Do8ZC+Bw8pmHYmPNA7rihQQ6eBw9Xf
	o2aTPWb3MwU1ICMdpmzB5hqhNu16EzIGzFP7LEUmilMu8RLGshnrxedL18Zf5fu0E2rjI7IImIY
	C02Erb2fcSKNYwGP95bxaXrc7QhnQyZDHkBHI1sh3HW/hys32UxTOe3gdXJsNxF7c7/tnFrCX0A
	mgSrgTiBFaOP4H+0DCFmnnVeKBfwTPChpWSELbjIuv/DofJDTxASqidb8SR5ClEgM/c5BR6zPG
X-Received: by 2002:a05:620a:1a23:b0:952:3d23:56dc with SMTP id af79cd13be357-9562b268fcemr424300285a.14.1797950743519;
        Tue, 22 Dec 2026 06:45:43 -0800 (PST)
X-Received: by 2002:a05:620a:1a23:b0:952:3d23:56dc with SMTP id af79cd13be357-9562b268fcemr424291185a.14.1797950742986;
        Tue, 22 Dec 2026 06:45:42 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57ea1a5b6sm2105501e87.73.2026.12.22.06.45.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 06:45:41 -0800 (PST)
Date: Tue, 22 Dec 2026 16:45:39 +0200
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
Subject: Re: [PATCH v2 2/8] arm64: dts: qcom: pmk8350: Add clkdiv node
Message-ID: <jv5lreg3r2t33uw35aneojnid6vuh4hmtwz7hp6ekpyqfm6td4@jvz7oc76zdp2>
References: <20261222-px8618-v2-0-5b8052d07339@fairphone.com>
 <20261222-px8618-v2-2-5b8052d07339@fairphone.com>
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
In-Reply-To: <20261222-px8618-v2-2-5b8052d07339@fairphone.com>
X-Proofpoint-ORIG-GUID: DcGBD4DObwnnlEXJPAtaBs0BZJRlvRAG
X-Authority-Analysis: v=2.4 cv=UNxIjyfy c=1 sm=1 tr=0 ts=6b2a8d18 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=6H0WHjuAAAAA:8
 a=EUspDBNiAAAA:8 a=V7AilBcXzoWRsOkWEVQA:9 a=CjuIK1q_8ugA:10
 a=IoWCM6iH3mJn3m4BftBB:22 a=Soq9LBFxuPC4vsCAQt-j:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA0MiBTYWx0ZWRfX0vLJkuhp6bSP
 17pWUzjQvQ4itWUlrLCJxB7eyMgtWLexTtcmAZFafoO6fPdzxLNSB3Dy8zLJ8QtX5E7U0g6CHRp
 ga0T1PR2sMQTa+kkU3uyUNwmmCEBSjU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA0MiBTYWx0ZWRfX6k6Yfkfx8PWP
 RgeyZmhF20LE36bSYIQBqyd9TNx1KW+ToSbXxNoMGR08Rl5ATYAPEok/PgGZo4tfZ/GflzM7gNE
 WGDbg292mw7SdkwkxUCRgBsbexaTJ6dcpY7iDogOG3kqcE9behlaM/DjKtELIrvF1oLeYZbZcCB
 0MTS4HO4RsqO8RsTp4Xwqa00PxvSeuLQmpaBJhaa5s9Y0UTM3LUs3NSw0JpDiHYrYVex38/YRdJ
 A0ALsvRc8ueVArCtZYZ9jHNsEp68H3oBt0KKmSJS2BPPP70ggoG/2/dstyLR9LMzQ640visD5bq
 3ZDhqGVDfBHgQdVc/KUH2XPH3lXU5vRwH3+oFSrQLzgaktn4nFqd+ZbTLccXlR6u2S6q65+P3uF
 o2Wgh2b7xWzByIf+LfEIjMDQOAa4t54R5Q9Q+bNn1EMIM/FmwUkUVHdF7ohUutbylELQysQuMyf
 ++7nds8Bs4BDpG4Fl4Q==
X-Proofpoint-GUID: DcGBD4DObwnnlEXJPAtaBs0BZJRlvRAG
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 priorityscore=1501 suspectscore=0
 impostorscore=0 bulkscore=0 spamscore=0 malwarescore=0 clxscore=1015
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220042

On Tue, Dec 22, 2026 at 03:32:17PM +0100, Luca Weiss wrote:
> Add a node for the DIV_CLK1 block found on the PMK8350. This clock
> output can be muxed on GPIO_01 (special function 1) or GPIO_03 (special
> function 2).
> 
> Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
> ---
>  arch/arm64/boot/dts/qcom/pmk8350.dtsi | 12 ++++++++++++
>  1 file changed, 12 insertions(+)
> 

Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>


-- 
With best wishes
Dmitry

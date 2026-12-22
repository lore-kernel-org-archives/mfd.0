Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797951103;
	b=V9GPGx6IoDtNhMS5DERuDSe7P381AZDKKYfjvPaBnC/U2vax8K5Sk7zBR2rFsaGkCfG3
	 nlunEuHNPwAqEqjCMJ4ddl84yelrHNpwsuvo/VUEGdaLBU0o1Yod+M8wcHo2WiMqrmIqB
	 VJTq/C6Fgnwk0vxGDk4+Y/Ha2iPwmF23UIFEFO09/GIK561RaVjKSiZluvbAjlD7JMF3a
	 94XBtb5SJJj3O2JKA3Oab0le/GnCMHn+aOEbrB+tgetUgHcXTx7LBFKqvnNvhova8PP8O
	 tsQQqgd5TSdW2CKhx2QnsvWEDEkRXn/WOVTaVRWpxe96wBSqziNgfEFv9joqOjuUiRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797951103;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=4f54Tg8M8EdTUknAnL/K6VLg5WoczKywe1E4rtUG5Vw=;
	b=WPcWUCPfYORLZFcWYRL3L2zVE2QpdiH8T5MBeWZeEKC4+Trwbdxvt/R91PJafe4w1BmK
	 OFbFwMuFE/f/IaV+NdeH1tWtBYoQkTAGT4S7cpncbwh27evq050acjL9TBUM74GZqTFKK
	 4FHvS06WuVYlefEFwxrd5VhzAONDs2fOBt7f0afLHcuxPx5ukPfdTlm89tQPyartgpg7q
	 /i00eaP10kkd0HChcgW8z1yIOSY0OEWfkFOIUc0iI4LCTpHYSDIrcAKDC0sqy3wx1ozN7
	 EkMqypBpIQuslXNvkuiIWb46uQZbQVu0i6wdvQDob6+fag6qC0rO6bzzufJHaovsscA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="iV/PtiNt";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Kut6Qc5v;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E08EF606A336
	for <mfd@lists.linux.dev>; Tue, 22 Dec 2026 14:51:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E08EF606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iV/PtiNt;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Kut6Qc5v
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMELNhY2664980
	for <mfd@lists.linux.dev>; Tue, 22 Dec 2026 14:51:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=4f54Tg8M8EdTUknAnL/K6VLg
	5WoczKywe1E4rtUG5Vw=; b=iV/PtiNtNghCQao7Fc8Mqql2BCLqh7O+ZUdAnV88
	WPMccy/Qixw+/kNqEhg6Pqkqjyo4vQkjCpwyUyo7iHJpnZCK4jZivK3BnKOCHnW6
	CqLLmEMQH/p2Di0KdzTQG2ptIgCtZx3oMQMZq9gdN4WZHaSAdsb9zR/aeqGQvToD
	OV8usGCf7eihLEPKAmJJHWNJ9Y+mn3QLwpxR1R0WtDkZKtAj6wg6ydkv8uiLQc3o
	S5Tg0hzIRRQV7ru7WAdK1NIifxFgLk9+wyXRzH8cQW4Xmak/kp+VpnMQWSjqmXBb
	384jPOBxA+i4MUXQplnzGYNfYUlqICg8pMa8AjbIoArdLQ==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqr308nca-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mfd@lists.linux.dev>; Tue, 22 Dec 2026 14:51:42 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-9545d18b186so218307385a.2
        for <mfd@lists.linux.dev>; Tue, 22 Dec 2026 06:51:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797951101; x=1798555901; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4f54Tg8M8EdTUknAnL/K6VLg5WoczKywe1E4rtUG5Vw=;
        b=Kut6Qc5vzognclQV/GjRRYsCavHpXKRTa5TGrs/XMmYxKyEGdBw4Am8l2tKQ4pJvj9
         5VvC6wCG0GXumzl1gacSasAAh8Ag/vRVtqXkM7Pq40yOVk+cIeIWQfv6opCUd8doBcap
         69iBT1OtekA907iC32sqwbumufSFr3RMSJ+DPrbFyXeTswnAZcI/Zbi7mRMW621Suigk
         4D+eZIWWUlK+0reUU++r+kHVZnfiICBE1GGbZYVF2tRPjlgxboCxQUfmBu2R90pV/3Vc
         9C0ChPal1f2CP12NUzxiK7SNY2n1s5bm6RVyhQxmtP3p/K/mVZcfhHvT2CpP/jp7bnw+
         DowQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797951101; x=1798555901;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4f54Tg8M8EdTUknAnL/K6VLg5WoczKywe1E4rtUG5Vw=;
        b=I/No1e6hUb2ER8L2rtiUSlm3qwCDbCllrBXgV5ni7tuPwsHiC0I13WBYEiXt89BcyL
         29/f9LMdrOflGZqVcizEomDFkd98OhgL60XLiXZZfqmZNNpYOvEJdEX/sTUMyyfmMaGY
         IHp297wL6DJJKiDQ1qLXgPUDo2vL+ZAJxl4umMRH2E4BFEnH678hc3kVfxIlDUm6IevY
         JTl/ZjJA36MestN/IVFsCPJTsjUvmaqILtqG2a8Q2nsH11bcpGvQZ4Frz03IH3i+Vff1
         2/S2suZKhqSEAwwKTUpNUt6VJTVTKO7GUGwX0dLX0n9uL6lmrwKZPTXZohvZE7tOOf0v
         OmmA==
X-Forwarded-Encrypted: i=1; AL+hErHvxxweg2eX+GD4XVWwr67PcCtHKxxNjlbmqo3pop+eX1Eof4oXQbLT7CFgl2XZh+VLvGA=@lists.linux.dev
X-Gm-Message-State: AB4q+uFUh6gviUWBT3341S/nS8sWdXEXiA0wTxMUd9JIWRYjKi3fk8NG
	CkGWaHRY36MgnFhdPSUmUk9CrQkQsZHYGGVJbtdTM5+aIAyJ1+RHvL6bhJMlliI9sjTuoyYqrzH
	IJwiGBrSXxQxwkpawIlNqIUZPS1ZUh7oMUBrRo6jOoYbHyhap08+7WPI=
X-Gm-Gg: AZFdTZckQXWcksN5YnewIgZB7xJn6LerCbTWgUB9NAW+7Nt+OvPCTdShOAtyOciJI61
	6OQq7kfv8hzjKxcL4M5V2xHRSPYGVJ0jdxIoNPUTBLHIe4VPvMxcTSE42/Dqs3weUGdLROdxd2R
	1F5KdCzXXp9veOZb/MhIoqTnsVqJ6OlerEo+XSuxweEDuLuCMhbzXsvD3Fu1FSZc5HOMkj/yXgh
	OET/qQnQrJUVONAoWTUxW/Xrr9mF9n/r+TptHCXDpNiCbpBMdL2v+Fcx4lYxGmHUGy5QnRfr1dO
	xJYGllI2SxO6kWygLdom1R89xZnHjg02nnLpPnl3KXW/Kg15gsRf26gne3H+V2JkjSXAFD3+pzz
	pHRT8YZVNt8wY5FLk1KppsxxwUFYTWKC7gpYSRKxObxAMPi477DuSe0cfMZNXZCJR9aezuw2Byb
	X/LmKuR29qbGatnkP74XalKvg87w/hjAHyn1QFs8WsOFgFJm3oLg7xq6UhKMXYdvFZkN4esBDa
X-Received: by 2002:a05:620a:a7ce:10b0:93c:7040:bf7b with SMTP id af79cd13be357-95627c1ed46mr283486685a.9.1797951101016;
        Tue, 22 Dec 2026 06:51:41 -0800 (PST)
X-Received: by 2002:a05:620a:a7ce:10b0:93c:7040:bf7b with SMTP id af79cd13be357-95627c1ed46mr283480485a.9.1797951100440;
        Tue, 22 Dec 2026 06:51:40 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e8d66c3sm1992211e87.7.2026.12.22.06.51.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 06:51:39 -0800 (PST)
Date: Tue, 22 Dec 2026 16:51:37 +0200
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
Subject: Re: [PATCH v2 5/8] drm/bridge: Add Pixelworks PX8618 bridge driver
Message-ID: <iahijfcpvnsszhovbcptezwluxd6w3eyo4rpmejbfin7oshw6w@4lxl5ksvnehe>
References: <20261222-px8618-v2-0-5b8052d07339@fairphone.com>
 <20261222-px8618-v2-5-5b8052d07339@fairphone.com>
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
In-Reply-To: <20261222-px8618-v2-5-5b8052d07339@fairphone.com>
X-Proofpoint-ORIG-GUID: CwBIS9A2BMBpWPKp2aSAEEwuhB1Sy0mX
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA0MyBTYWx0ZWRfX5nbPu/8fI5Pg
 bw0OMMzqoefCkI8WmOqfXkHArOTtIR9Yk63yQSjdnaiBEw3WV8o0m8B95Se4XBDWy4m+9yu8CyT
 1q4bj/qDnQ02OCFddTK59IVpKu1V6Wo=
X-Proofpoint-GUID: CwBIS9A2BMBpWPKp2aSAEEwuhB1Sy0mX
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA0MyBTYWx0ZWRfXw06sT4WX26FT
 DsLXUkFpu3EyrI5j3H8u3k8ENIxuMgivH27iQd6sM+nXGUcf7OQRVBXJCZCdKR0oO9Pd7MWSaB/
 Rb/Pwlxe4//pJ+4o1cS45Ounq8H9F3M44C7EjUi4cbuLA2T7bJ9RJVbso2f72bn9ZeOSIRizY2M
 xxPxZeMR4OdHRQLBh4qlVrFsN5kNWXAr5KbEhAfgMtMEmMCjlV6YWHP2mSUtJCGikOPlhgl4RlN
 abqk3IemIWZbpFcMdZFbvI8gRylCt42wEuAn0m5k/C3PIh7VsB+PdKlzzZbhowrJkqwfy6sirvh
 6UiEarY2Gsr9zi8hrJdqvGsKEKUxo/Uzw5NkhunvR9g2Az3FPMXeSWoD2Wa7PmEzN/o4mOCjRHP
 ZF3Q82rWcy+eM4P2ZBRILuZWcM+xRshdx52YQiDQKE728H2QE+/qLMvI+I/B0eooJqUfW1FVaeq
 3EB0T+ucr9HmIQq504A==
X-Authority-Analysis: v=2.4 cv=CLu/zhrD c=1 sm=1 tr=0 ts=6b2a8e7e cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=6H0WHjuAAAAA:8
 a=CevhCPv49VB_4WOXI44A:9 a=CjuIK1q_8ugA:10 a=IoWCM6iH3mJn3m4BftBB:22
 a=Soq9LBFxuPC4vsCAQt-j:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 malwarescore=0 suspectscore=0 spamscore=0
 phishscore=0 adultscore=0 clxscore=1015 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220043

On Tue, Dec 22, 2026 at 03:32:20PM +0100, Luca Weiss wrote:
> Add a driver for the Pixelworks PX8618 IC, which sits between the SoC
> and the display panel. It can support lots of functionality for various
> kinds of 'display enhancements' and can be controlled via a one-wire
> protocol (via the 'wakeup' GPIO) and via I2C for different
> functionality.
> 
> The basic version of the driver makes sure the resources are managed and
> the chip gets enabled and disabled properly when the display panel is
> turned on and off, to make sure the IC doesn't use power unnecessarily
> while the panel is off. The chip gets kept in Analog Bypass (ABYP) mode
> without further configuration.
> 
> Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
> ---
>  drivers/gpu/drm/bridge/Kconfig             |   8 +
>  drivers/gpu/drm/bridge/Makefile            |   1 +
>  drivers/gpu/drm/bridge/pixelworks-px8618.c | 227 +++++++++++++++++++++++++++++
>  3 files changed, 236 insertions(+)
> 
> diff --git a/drivers/gpu/drm/bridge/Kconfig b/drivers/gpu/drm/bridge/Kconfig
> index 43f4e0cc9bd2..e970614e523f 100644
> --- a/drivers/gpu/drm/bridge/Kconfig
> +++ b/drivers/gpu/drm/bridge/Kconfig
> @@ -297,6 +297,14 @@ config DRM_PARADE_PS8640
>  	  The PS8640 is a high-performance and low-power
>  	  MIPI DSI to eDP converter
>  
> +config DRM_PIXELWORKS_PX8618
> +	tristate "Pixelworks PX8618 DSI bridge"
> +	depends on I2C
> +	depends on OF
> +	select DRM_KMS_HELPER
> +	help
> +	  Pixelworks PX8618 DSI bridge chip driver.
> +
>  config DRM_SAMSUNG_DSIM
>  	tristate "Samsung MIPI DSIM bridge driver"
>  	depends on COMMON_CLK
> diff --git a/drivers/gpu/drm/bridge/Makefile b/drivers/gpu/drm/bridge/Makefile
> index 15cc821d85b7..597c443da235 100644
> --- a/drivers/gpu/drm/bridge/Makefile
> +++ b/drivers/gpu/drm/bridge/Makefile
> @@ -25,6 +25,7 @@ obj-$(CONFIG_DRM_NXP_PTN3460) += nxp-ptn3460.o
>  obj-$(CONFIG_DRM_OF_DISPLAY_MODE_BRIDGE) += of-display-mode-bridge.o
>  obj-$(CONFIG_DRM_PARADE_PS8622) += parade-ps8622.o
>  obj-$(CONFIG_DRM_PARADE_PS8640) += parade-ps8640.o
> +obj-$(CONFIG_DRM_PIXELWORKS_PX8618) += pixelworks-px8618.o
>  obj-$(CONFIG_DRM_SAMSUNG_DSIM) += samsung-dsim.o
>  obj-$(CONFIG_DRM_SIL_SII8620) += sil-sii8620.o
>  obj-$(CONFIG_DRM_SII902X) += sii902x.o
> diff --git a/drivers/gpu/drm/bridge/pixelworks-px8618.c b/drivers/gpu/drm/bridge/pixelworks-px8618.c
> new file mode 100644
> index 000000000000..eb0ca8941a83
> --- /dev/null
> +++ b/drivers/gpu/drm/bridge/pixelworks-px8618.c
> @@ -0,0 +1,227 @@
> +// SPDX-License-Identifier: GPL-2.0
> +/*
> + * Copyright (c) 2026, Luca Weiss <luca.weiss@fairphone.com>
> + */
> +
> +#include <linux/cleanup.h>
> +#include <linux/clk.h>
> +#include <linux/delay.h>
> +#include <linux/err.h>
> +#include <linux/gpio/consumer.h>
> +#include <linux/i2c.h>
> +#include <linux/iopoll.h>
> +#include <linux/module.h>
> +#include <linux/of.h>
> +#include <linux/regulator/consumer.h>
> +
> +#include <drm/drm_atomic_state_helper.h>
> +#include <drm/drm_bridge.h>
> +
> +struct px8618_bridge {
> +	struct drm_bridge bridge;
> +	struct device *dev;
> +	struct gpio_desc *reset_gpio;
> +	struct gpio_desc *wakeup_gpio; /* For 1-wire GPIO control */
> +	struct gpio_desc *ready_gpio;
> +	struct regulator *vdd;
> +	struct clk *xin_clk;
> +	bool enabled;
> +};
> +
> +static struct px8618_bridge *bridge_to_px8618_bridge(struct drm_bridge *bridge)
> +{
> +	return container_of(bridge, struct px8618_bridge, bridge);
> +}
> +
> +static int px8618_bridge_attach(struct drm_bridge *bridge,
> +				struct drm_encoder *encoder,
> +				enum drm_bridge_attach_flags flags)
> +{
> +	if (!(flags & DRM_BRIDGE_ATTACH_NO_CONNECTOR))
> +		return -EINVAL;
> +
> +	struct drm_bridge *next_bridge __free(drm_bridge_put) =
> +		of_drm_get_bridge_by_endpoint(bridge->of_node, 1, 0);
> +	if (IS_ERR(next_bridge))
> +		return PTR_ERR(next_bridge);

Should it be using bridge->next_bridge for storing the bridge?

> +
> +	return drm_bridge_attach(encoder, next_bridge, bridge,
> +				 DRM_BRIDGE_ATTACH_NO_CONNECTOR);
> +}
> +
> 

-- 
With best wishes
Dmitry

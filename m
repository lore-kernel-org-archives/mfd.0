Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797497303;
	b=hUs569GTek4GVwUf+WMit0ixN92mKMZNzf2q7Mz42MpSzA7iHEXIGWtR6K3JPsIsN+BV
	 7N1stvFjiRPTxaQq3891xMCPysjgKoTAr3ruIcTSUfzTluD3E/qWBt1vOO0xhfYre8yld
	 mSz3yJe/NgWa7Ma+k13ymcB6bMsDxNzOub1LUCcgs/yDyBNmYbDEDZfVw6l66KaO3Y3LT
	 L7mbp6cTMBJluTtAplB/83ZYbO68rXv8A1DZEhIfwRvUys7puSM16kqCLHjlyOMCPlCKg
	 sdk+1nlucpDqTYALHiYvQkSQ7DRQOjEHgIxFBYCtUmXQ6HiCwkdp+ef34mPSzNhwszg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797497303;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:
	 References:Content-Language:Autocrypt:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=m6m3I7My5pkPTQ/BMm5rh/mnXYnbCluUCQGBrpHQWzc=;
	b=aFjNOH+YJsl6CUPOnvtywuHLlHDWgCJ2kzgyw5/adCGSrM+1gwYobwzyhslyhsjH+TNr
	 mvC+dr0dz4Z29sk1qSneyE2hdzZblHl9ICwjFvLUhM58pmvB5Q+tAetnsLhw2/5HrBGHs
	 ey9NEvJCFgLLfIM7/efZ5aQvfz/tAoTtDo1N9E1OrvMQ04HTBFMkH4t4k4RiX6Bd5DYwC
	 YwwwF0OEjZP5SX7qKoOIl0xKPbl3J/6Ck3Dp7acUwRXtXIzRC9Q5isfg2iwJMDeuo5Ggy
	 MjUmnP33oS2BMicMKX71zN6GJJWAmruXmTJUE68Ugu110+DJ2Lr0wOqkZ5Cdbn5Lcew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=XPPPtIsr;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7529B606A688
	for <mfd@lists.linux.dev>; Thu, 17 Dec 2026 08:48:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7529B606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=XPPPtIsr
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4cf418d85bbso251441f8f.2
        for <mfd@lists.linux.dev>; Thu, 17 Dec 2026 00:48:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797497302; x=1798102102; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m6m3I7My5pkPTQ/BMm5rh/mnXYnbCluUCQGBrpHQWzc=;
        b=XPPPtIsrCcWdatMHalEB+srPBAU7daaDl3210DD2fY7Bn6dnft1fyhny5X+SgwisSu
         IAkXm49X3YS0sIofVvWrfQBLkpPEpyEQcd9ml/oQb6lKrSc3Cq6ZZSVwM6eM+o+z/DJL
         2Xng0THUG86pTE47+gto+0X8gJWoA/LcbUNI2BBAcUlvS/9p4w94+HnRy3BGHFvw846I
         TmUt6cUco65Id4M78NS5c6oSSvaWjQI+z1ELIwdbteOjkXihc19JWp6gbfqYpmbVhxZM
         PArtnLm3Xpdaia7TcX+9L2IxD5vrGqk+D9BF+/DcKAcH3x+TeY02Ei2TASQyzzgTG8rf
         XLMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797497302; x=1798102102;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=m6m3I7My5pkPTQ/BMm5rh/mnXYnbCluUCQGBrpHQWzc=;
        b=alamdmZrp8uZTfJRgpBsYFoj3at4CGpGrwhPoJoGu15dHYtAneleXqWHC4PXkhKlPc
         DeVf/7L3QjJRBAkwia6+H7WLfF/GBWiTvbWiD96e9m4VIoZoebZtidm/3sr1jOaaOqsU
         xXBRiyBQ/yBCHQW6E5rVPfEAoiQ/ul1Ywcza7SBmozaC78n+Q8G3fGG6HC69mgSAhHAG
         7q8o0/K5/MhCWpug2p99dt5/pHogNOoogIBCEwXIcBM5T87Ezobvyen8S20bDsfgjki9
         ZAHEqecfevHIIMVyQ+jHt07KKM+d2F1BJ84CI+7ZUyXj35/xokaNAi79EFA19WCV1frb
         xDcQ==
X-Forwarded-Encrypted: i=1; AL+hErEh8B0VF+h/Q3zzdbbMGrvaAFuRC4HVe1t9PEpQhySkSDB3mSYI/aZX2rjYgh6thSN4mcE=@lists.linux.dev
X-Gm-Message-State: AB4q+uH2IIf0MhiYY47RUWyG0efmMgvPC9euKKVi3fsxNCBOHd3x3NDm
	KMrviwnue8C4icq9m2YxJeYBtnLIXYhhDUDy7ftR4mBP+mi5ik74SmyMcW+/OWzMgVc=
X-Gm-Gg: AZFdTZfX51GO5t/Qo1jQmPAAu1PT0uSdNnEKvWgeFjkQY6uL1lGBRhwzcXvSQtkD/tn
	ax3Biy+zAkyPB5dzvu4fli7KkTz/WaVt18vMrpwvL6y2kbNCjM6Ji2Dpa4dIPrHANfDsSyUw3fQ
	TmrZ7JmiRkq45gDBZGQ7xV0cj6P9F3LwsvUzzTGXSJj9ENgKpqHpqdQNSuSh8R6hsh2K7XS7UDY
	00uI+PmsoqErPcyJvdPr0zEnIIUQd79gmZWg+wVAmdk/2mDOhk0dTrvmRBuUXzP18c7AaUaKJBL
	q9i6ybEm4eAdIk9egSiEIW5iq7LfSmuPhXroPw6eNq8VmcYQsC83TsuNHfRxykCyft/L38fLg8w
	3GA5XtgLI2n26EIbvnxdnf5wy0w9ftRL/m1KrU+G3TvIlihaLNR8ctblvXmqfdXY1RbS0ByAJOi
	HQFAD0AXnzXqDmHSvjSsRMzTWNpBDFFf+fqypJW7c6UQxawxDj5U2RzZE+mycTtsiuNNAk6EIVh
	hOHHOHpYQW3HsJkl/an4b+PupQR6aleP8S+UCugjh3T6YtmRPcqaS2awaYmuDTqN9vtbKL/VCNf
	v9fBzTJ21p+VFv7mpbAtqxCyHUPL5vOnJoESrfU6vcF4uEpv2LFugFBMQFus3H5ZgmXQUujBUXy
	JuSNW5qZ8+y67Zo+kLgB90qeW3czwkA==
X-Received: by 2002:a5d:6f01:0:b0:492:b1c5:6db4 with SMTP id ffacd0b85a97d-4ec1cdfaac6mr1738184f8f.26.1797497301728;
        Thu, 17 Dec 2026 00:48:21 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:67fa:886d:f506:99b3? ([2a01:e0a:106d:1080:67fa:886d:f506:99b3])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e7f7sm11091815f8f.9.2026.12.17.00.48.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 00:48:21 -0800 (PST)
Message-ID: <3c37af9a-220e-4fc5-8db5-e8a228dc0e1d@linaro.org>
Date: Thu, 17 Dec 2026 09:48:20 +0100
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
From: Neil Armstrong <neil.armstrong@linaro.org>
Reply-To: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [RFC PATCH 00/22] Amlogic T7: display (VPU and HDMI TX) and Mali
 GPU
To: Lucas Tanure <tanure@linux.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>, Stephen Boyd <sboyd@kernel.org>,
 Brian Masney <bmasney+clk@redhat.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Maarten Lankhorst
 <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Lee Jones <lee@kernel.org>,
 Kevin Hilman <khilman@baylibre.com>, Vinod Koul <vkoul@kernel.org>,
 Ulf Hansson <ulfh@kernel.org>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
 Manivannan Sadhasivam <mani@kernel.org>,
 Xianwei Zhao <xianwei.zhao@amlogic.com>, Jian Hu <jian.hu@amlogic.com>,
 Jianxin Pan <jianxin.pan@amlogic.com>,
 Ronald Claveau <linux-kernel-dev@aliel.fr>,
 linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org,
 devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
 mfd@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
 linux-phy@lists.infradead.org, linux-kernel@vger.kernel.org,
 linux-pm@vger.kernel.org
References: <20261213100421.907799-1-tanure@linux.com>
 <3ed07d9e-b424-4cd8-ab21-1bfcce408b88@linaro.org>
 <20261216154650.1406363-1-tanure@linux.com>
Content-Language: en-US, fr
Autocrypt: addr=neil.armstrong@linaro.org; keydata=
 xsBNBE1ZBs8BCAD78xVLsXPwV/2qQx2FaO/7mhWL0Qodw8UcQJnkrWmgTFRobtTWxuRx8WWP
 GTjuhvbleoQ5Cxjr+v+1ARGCH46MxFP5DwauzPekwJUD5QKZlaw/bURTLmS2id5wWi3lqVH4
 BVF2WzvGyyeV1o4RTCYDnZ9VLLylJ9bneEaIs/7cjCEbipGGFlfIML3sfqnIvMAxIMZrvcl9
 qPV2k+KQ7q+aXavU5W+yLNn7QtXUB530Zlk/d2ETgzQ5FLYYnUDAaRl+8JUTjc0CNOTpCeik
 80TZcE6f8M76Xa6yU8VcNko94Ck7iB4vj70q76P/J7kt98hklrr85/3NU3oti3nrIHmHABEB
 AAHNKk5laWwgQXJtc3Ryb25nIDxuZWlsLmFybXN0cm9uZ0BsaW5hcm8ub3JnPsLAkQQTAQoA
 OwIbIwULCQgHAwUVCgkICwUWAgMBAAIeAQIXgBYhBInsPQWERiF0UPIoSBaat7Gkz/iuBQJk
 Q5wSAhkBAAoJEBaat7Gkz/iuyhMIANiD94qDtUTJRfEW6GwXmtKWwl/mvqQtaTtZID2dos04
 YqBbshiJbejgVJjy+HODcNUIKBB3PSLaln4ltdsV73SBcwUNdzebfKspAQunCM22Mn6FBIxQ
 GizsMLcP/0FX4en9NaKGfK6ZdKK6kN1GR9YffMJd2P08EO8mHowmSRe/ExAODhAs9W7XXExw
 UNCY4pVJyRPpEhv373vvff60bHxc1k/FF9WaPscMt7hlkbFLUs85kHtQAmr8pV5Hy9ezsSRa
 GzJmiVclkPc2BY592IGBXRDQ38urXeM4nfhhvqA50b/nAEXc6FzqgXqDkEIwR66/Gbp0t3+r
 yQzpKRyQif3OwE0ETVkGzwEIALyKDN/OGURaHBVzwjgYq+ZtifvekdrSNl8TIDH8g1xicBYp
 QTbPn6bbSZbdvfeQPNCcD4/EhXZuhQXMcoJsQQQnO4vwVULmPGgtGf8PVc7dxKOeta+qUh6+
 SRh3vIcAUFHDT3f/Zdspz+e2E0hPV2hiSvICLk11qO6cyJE13zeNFoeY3ggrKY+IzbFomIZY
 4yG6xI99NIPEVE9lNBXBKIlewIyVlkOaYvJWSV+p5gdJXOvScNN1epm5YHmf9aE2ZjnqZGoM
 Mtsyw18YoX9BqMFInxqYQQ3j/HpVgTSvmo5ea5qQDDUaCsaTf8UeDcwYOtgI8iL4oHcsGtUX
 oUk33HEAEQEAAcLAXwQYAQIACQUCTVkGzwIbDAAKCRAWmrexpM/4rrXiB/sGbkQ6itMrAIfn
 M7IbRuiSZS1unlySUVYu3SD6YBYnNi3G5EpbwfBNuT3H8//rVvtOFK4OD8cRYkxXRQmTvqa3
 3eDIHu/zr1HMKErm+2SD6PO9umRef8V82o2oaCLvf4WeIssFjwB0b6a12opuRP7yo3E3gTCS
 KmbUuLv1CtxKQF+fUV1cVaTPMyT25Od+RC1K+iOR0F54oUJvJeq7fUzbn/KdlhA8XPGzwGRy
 4zcsPWvwnXgfe5tk680fEKZVwOZKIEuJC3v+/yZpQzDvGYJvbyix0lHnrCzq43WefRHI5XTT
 QbM0WUIBIcGmq38+OgUsMYu4NzLu7uZFAcmp6h8g
Organization: Linaro
In-Reply-To: <20261216154650.1406363-1-tanure@linux.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/16/26 16:46, Lucas Tanure wrote:
> Hi Neil,
> 
> On 12/14/26 09:51, Neil Armstrong wrote:
>> It would be better to reuse the current drm/meson by making it more
>> modular, try to move the current GX/G12 code into callbacks and implement
>> the T7 with this.
> 
> OK, I will do that. I compared the registers: of the 81 VPU registers in
> the T7 driver that meson_registers.h also defines, 79 have the same
> address as on G12A. Only the two OSD scaler control registers moved. So
> most of the T7 VPU code is already in drm/meson, and the T7 part becomes
> small: the encoder routing through the secure monitor, the per-OSD
> colour matrix, the OSD blend and scaler setup, and the video clocks
> through CCF.
> 
> My plan:
> 1. A refactor with no functional change: a per-SoC ops structure in the
>     match data replaces the meson_vpu_is_compatible() checks in the
>     plane, CRTC, VIU, VPP and HDMI encoder code. I can test G12 on a VIM3
>     (G12B). I have no GX board, so I would need help to test GXBB, GXL
>     and GXM.
> 2. T7 VPU support as one more set of callbacks.

Great plan

> 
> I would base this on Ronald's CCF series, because it also changes
> meson_drv.c, meson_vclk.c and the VPU binding. Is that fine with you, or
> should I wait until it is merged?

Sync with Ronald, it's fine to rebase on pending patches

> 
>> Separate nodes, as today for GX/G12.
> 
> OK. The T7 HDMI transmitter becomes its own node and a drm_bridge driver
> (DRM_BRIDGE_OP_HDMI), linked to VPU port 1 and to an hdmi-connector
> node. The HDMI PLL and video clock setup stays on the VPU side, as
> meson_encoder_hdmi does today.
> 
> Other changes for the next version:
> - The T7 HDMI TX PHY has its own register block in the analog control
>    area, accessed by MMIO, so I would keep it as a separate PHY driver.
>    If you and Martin prefer it inside phy-meson-hdmi-tx.c once Ronald's
>    series lands, I can move it there.

OK for a separate phy if it doesn't duplicate too much code

> - The clock patches (HDMI PLL fix, video, VPU and HDMI TX clocks) go to
>    their own series. My vid-pll-div patch does the same as Ronald's
>    03/18, so I drop it and use his.
> - The cursor plane comes later, as a separate patch.

I merged a patchset adding OSD2 for G12 on drm-misc-nect which can be used as cursor plane,
base your code on this tree.

Neil

> 
> Thanks,
> Lucas


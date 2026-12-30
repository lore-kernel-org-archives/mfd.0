Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798631886;
	b=VksfgqLhBdF1UrsOD2RQK6T8F8kY05owi9rIdCbry06nDWWvmZq6u/R4I7Ldvc8WuRML
	 3GsqyaD0rWD0WIufXcgi1bm8LAeoKnC71WF3Re+phOnzcIMb5ks5UfSDyCrJkvZzY0jDb
	 JlPQHdZs0ZSlTxzRZulZhonucxIPqiDC5rfaRdoN4sMWVr4FfSKWQ/N04XUZSI3kSwy8X
	 gdRndizrUfg4NIWUI736WiO8QNIdKvx4c1Olle0h/4YHW35TLZvjXp5c7vhzbyyNnS3gT
	 EvSVK+SxTcMinbaspT3MMv3mFcOuy03vUW4qy9O5q0Fm47ErGKJcE29pSxTtbre2lbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798631886;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=BUbvGlGrAsD+w4B0hahqwHgGfZfP36z+zM9/kYY4KGo=;
	b=AkXpcTm4rR5olMayclfqChBO8gETR8jXmOi+epLmpY/a++uHG+YM7xZmECPRnMBqj4Ge
	 t5ENApq1p4EKXfokA2hzaB3NVuksSeabxe6Fx1mvQtHvyK75tOv7E8GfFRTOAdYdXlsDj
	 0779zFFy3Yqyhm/DEH3rw/RIm5V34kgYbD3q9+Av4ciVkJYPqQyjdiYaQ1nwBCc98a23x
	 TCNzQfAY+LU23TP3RwUYapv/2SiF/81ZqftSQlCchy2KbPSeH8DK6YabL1BxUWw7itttu
	 Bq7Rp2Uknp/66p3Tf3Vxc9L8OrxFL+yaFbeHad94O1Pawxj9q/yxvgyqyR35Q+6quww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hCqaik0P;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58E9F606A682
	for <mfd@lists.linux.dev>; Wed, 30 Dec 2026 11:58:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58E9F606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hCqaik0P
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8f2f4266d5dso12150b3a.2
        for <mfd@lists.linux.dev>; Wed, 30 Dec 2026 03:58:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798631885; x=1799236685; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BUbvGlGrAsD+w4B0hahqwHgGfZfP36z+zM9/kYY4KGo=;
        b=hCqaik0P45+wvYufha7peXjbIyDXRRUw09ZT9NGPcnqKEmDsTKSeLNx5aSF023Q2Nm
         Ze7dH5bwC5bfIqCwPj6Lhx/ImzmSGMRDPOUiUHhHv7rRlFlLQNS1LgPaHces+WeFeO+N
         tlFqzNt6kXmNyqgrd++zXjT+cvy0YOsDVsZOldpAxvEhjIpgMuKjii139rGnuBSpztfB
         GyGN1jLNKSKr6nQre0f2hcex783yj6rXeO8x21ooybUmVRYq3fso9HASMobMbv1cxllj
         l47LME2LkqLa0Hvo++Wtl4V22gi3BonZhR74SNoP6H/L/VaRC70FKvaXmFogAr6zqWrm
         1brw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798631885; x=1799236685;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BUbvGlGrAsD+w4B0hahqwHgGfZfP36z+zM9/kYY4KGo=;
        b=kFUfLQb9pK1vJy2fPsvjw8zCcjPHePcydvupRCThUQNS9dDT/N6vyvvsvBavhGQuEq
         BrwYCX2Ry+pQnv9zydFsRD65zSeHEEsLlGaiUeHVIcoLyzGPM6dfjg68XPm8TnrjXkaf
         BsPeyXSNZ8RhYV2LNrW8g7Yx8MD4TaRXtHQoSk65tN8OTTzlZ0/oAwx/IqTiYb7Bhc5V
         QKMt85nlB0ZXVRx9dup6UnwXlEO0Y+q0BKLdgk9mJF2lGaQu22MSVDQDZ8dqD3ZnRF0A
         ++xwKfyph/eU9tR9fNAQJNqJnQ98fa8X0xdv5xss3GA0Q3/Cl2x91pNnCf1DUvlRMsOz
         91QQ==
X-Gm-Message-State: AB4q+uHAUPMyHss8HLK+FhglC3JVDkChNIX0u5ZjPnbT/jDo1XMLzVFg
	LpSDoonvqMvVDPYo2yDukN/esp47RO95mBqmdOdFhbprHH1S9MyaQN9x
X-Gm-Gg: AZFdTZfTnW+Zd71AxtDEa63rqM3T1J3a77fZNyZXF7DVVVnurS9VH0JfPxnAnopcOtv
	zYrdzoIyksfAujuOIrC1Xkz3doq4CHd0tXVCyWuFyWWDOzZWm2eNWsq55KMQ3+7iHbucpPIj3AZ
	lAFZPfmCuBIdwhpe5Jjw6O5bg1Xgw7YmgakLF+Anm+vjWoGtp8ObhKyx6ciAnTbz5Yn2Yhr0Osp
	dk8cLn/SPOubBAdNlx+Gt8Aq2x5lKoz/8zlLxH78SDuXPH3VhFVGlqIwktcJGQblVnN11jCNA5y
	Ad7kxCBXjaRvNCtT1EnyDCzl06j76+FYPWC324rY9vpYMVyiqNmiNEvGWhhunEMBGQPqOgkk2yT
	LTN3NdDEoIjEOlmwoywKmMROUxWS2hEYlUsOBRWFuR9eXpqu2Hh41dav2CZeODxVL3XA0IKVMlG
	UKRUpdNvBPqF/px6b5PVQljUge5kLeGv2JwZdNs5/ZzF7ndL9fMCCiBkku5cQQWWctLtdAaKbn5
	7iCdqfuB1e69JZGefdxSyS+mEQw0RDNlsErLSI2fSSacYK22HYuz3hdPa3rzHjm19afOxMNhtuj
	7i/530EbS/9NBbvqZDHQ2gyIof5uUtsQPzsnGq6gO+1DHlP2
X-Received: by 2002:a05:6a00:94f2:b0:8f2:2bc5:3ec9 with SMTP id d2e1a72fcca58-8f274c64f74mr21946645b3a.15.1798631884527;
        Wed, 30 Dec 2026 03:58:04 -0800 (PST)
Received: from localhost ([2001:19f0:8000:4ce8:5400:7ff:fe0e:e6b2])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246098215sm24789645b3a.8.2026.12.30.03.58.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 03:58:04 -0800 (PST)
Date: Wed, 30 Dec 2026 19:57:27 +0800
From: Inochi Amaoto <inochiama@gmail.com>
To: Shuwei Wu <shuwei.wu@mailbox.org>, Inochi Amaoto <inochiama@gmail.com>, 
	Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Chen Wang <chen.wang@linux.dev>, Mauro Carvalho Chehab <mchehab@kernel.org>, 
	Philipp Zabel <p.zabel@pengutronix.de>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>
Cc: mfd@lists.linux.dev, devicetree@vger.kernel.org, 
	sophgo@lists.linux.dev, linux-media@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-riscv@lists.infradead.org
Subject: Re: [PATCH 2/7] dt-bindings: media: Add Sophgo SG2000 MIPI CSI-2
 receiver
Message-ID: <azTwk1M-XmHQinjb@inochi.infowork>
References: <20261228-sg2000-camera-v1-0-f5e7c5b5377e@mailbox.org>
 <20261228-sg2000-camera-v1-2-f5e7c5b5377e@mailbox.org>
 <azG7gB-h3DXsCGtY@inochi.infowork>
 <DNY1KJN3AJ3Q.BZDSK6204H@mailbox.org>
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
In-Reply-To: <DNY1KJN3AJ3Q.BZDSK6204H@mailbox.org>

On Wed, Dec 30, 2026 at 07:47:43PM +0800, Shuwei Wu wrote:
> Hi Inochi,
> 
> On Mon Dec 28, 2026 at 9:32 AM CST, Inochi Amaoto wrote:
> > On Mon, Dec 28, 2026 at 09:24:57AM +0800, Shuwei Wu wrote:
> >> Add Devicetree binding for the Sophgo SG2000 dual-MAC MIPI CSI-2
> >> receiver sharing a six-lane D-PHY.
> >> 
> >> Signed-off-by: Shuwei Wu <shuwei.wu@mailbox.org>
> >> ---
> >>  .../bindings/media/sophgo,sg2000-csi2.yaml         | 220 +++++++++++++++++++++
> >>  1 file changed, 220 insertions(+)
> >> 
> >> diff --git a/Documentation/devicetree/bindings/media/sophgo,sg2000-csi2.yaml b/Documentation/devicetree/bindings/media/sophgo,sg2000-csi2.yaml
> >> new file mode 100644
> >> index 000000000000..ad99a71934d1
> >> --- /dev/null
> >> +++ b/Documentation/devicetree/bindings/media/sophgo,sg2000-csi2.yaml
> >> @@ -0,0 +1,220 @@
> >> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> >> +%YAML 1.2
> >> +---
> >> +$id: http://devicetree.org/schemas/media/sophgo,sg2000-csi2.yaml#
> >> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> >> +
> >> +title: Sophgo SG2000 MIPI CSI-2 receiver
> >> +
> >> +maintainers:
> >> +  - Shuwei Wu <shuwei.wu@mailbox.org>
> >> +
> >> +description:
> >> +  MIPI CSI-2 receiver for Sophgo SG2000 SoCs with two MACs sharing a
> >> +  six-lane D-PHY. It operates either in unified 1C4D mode on MAC 0 or
> >> +  in split 1C2D+1C2D mode across MAC 0 and MAC 1.
> >> +
> >> +properties:
> >> +  compatible:
> >> +    const: sophgo,sg2000-csi2
> >> +
> >> +  reg:
> >> +    maxItems: 3
> >> +
> >> +  reg-names:
> >> +    items:
> >> +      - const: mac0
> >> +      - const: mac1
> >> +      - const: dphy
> >
> >
> > NAK on this design.
> >
> > The mac and the the phy must be spilt into separated devices.
> >
> > IIRC the mac can be also seperated. Using the same device abstraction
> > of the vendor code is discouraged. This will make the binding and
> > the driver unmaintainable for newer devices.
> 
> Thanks for pointing this out.
> 
> I will seperate them in the next version.
> 

Before you do something further, I want to ensure whether you understand
the vendor codew fully? or just rewrite them with LLM? 

Even for me, I  can hardly understand the vendor code because of limited
documents. If you just do the rewrite with LLM without any document.
Please stop doing this and try to submit the thing you can ensure. 

My LLM scan told me that there are multiple behavior can not be ensured,
especially in the CSI device. So I am very curious about how do you
write this driver.

Regards,
Inochi

> >
> > Regards,
> > Inochi
> >
> >> +
> >> +  clocks:
> >> +    maxItems: 7
> >> +
> >> +  clock-names:
> >> +    items:
> >> +      - const: sys
> >> +      - const: be
> >> +      - const: mac0
> >> +      - const: mac1
> >> +      - const: rx0
> >> +      - const: rx1
> >> +      - const: cfg
> >> +
> >> +  resets:
> >> +    maxItems: 2
> >> +
> >> +  reset-names:
> >> +    items:
> >> +      - const: vip
> >> +      - const: cam0
> >> +
> >> +  sophgo,vip-syscon:
> >> +    $ref: /schemas/types.yaml#/definitions/phandle
> >> +    description:
> >> +      VIP system controller providing the per-MAC reset controls.
> >> +
> >> +  ports:
> >> +    $ref: /schemas/graph.yaml#/properties/ports
> >> +
> >> +    properties:
> >> +      port@0:
> >> +        $ref: /schemas/graph.yaml#/$defs/port-base
> >> +        unevaluatedProperties: false
> >> +        description: MIPI CSI-2 input port for MAC 0.
> >> +
> >> +        properties:
> >> +          endpoint:
> >> +            $ref: video-interfaces.yaml#
> >> +            unevaluatedProperties: false
> >> +
> >> +            properties:
> >> +              bus-type:
> >> +                const: 4 # MEDIA_BUS_TYPE_CSI2_DPHY
> >> +
> >> +              clock-lanes:
> >> +                maximum: 5
> >> +
> >> +              data-lanes:
> >> +                oneOf:
> >> +                  - minItems: 1
> >> +                    maxItems: 2
> >> +                  - minItems: 4
> >> +                    maxItems: 4
> >> +                items:
> >> +                  maximum: 5
> >> +
> >> +              lane-polarities:
> >> +                oneOf:
> >> +                  - minItems: 2
> >> +                    maxItems: 3
> >> +                  - minItems: 5
> >> +                    maxItems: 5
> >> +
> >> +            required:
> >> +              - clock-lanes
> >> +              - data-lanes
> >> +
> >> +      port@1:
> >> +        $ref: /schemas/graph.yaml#/$defs/port-base
> >> +        unevaluatedProperties: false
> >> +        description: MIPI CSI-2 input port for MAC 1.
> >> +
> >> +        properties:
> >> +          endpoint:
> >> +            $ref: video-interfaces.yaml#
> >> +            unevaluatedProperties: false
> >> +
> >> +            properties:
> >> +              bus-type:
> >> +                const: 4 # MEDIA_BUS_TYPE_CSI2_DPHY
> >> +
> >> +              clock-lanes:
> >> +                minimum: 3
> >> +                maximum: 5
> >> +
> >> +              data-lanes:
> >> +                minItems: 1
> >> +                maxItems: 2
> >> +                items:
> >> +                  minimum: 3
> >> +                  maximum: 5
> >> +
> >> +              lane-polarities:
> >> +                minItems: 2
> >> +                maxItems: 3
> >> +
> >> +            required:
> >> +              - clock-lanes
> >> +              - data-lanes
> >> +
> >> +      port@2:
> >> +        $ref: /schemas/graph.yaml#/properties/port
> >> +        description: Video output from MAC 0 to ISP.
> >> +
> >> +      port@3:
> >> +        $ref: /schemas/graph.yaml#/properties/port
> >> +        description: Video output from MAC 1 to ISP.
> >> +
> >> +    required:
> >> +      - port@2
> >> +      - port@3
> >> +
> >> +required:
> >> +  - compatible
> >> +  - reg
> >> +  - reg-names
> >> +  - clocks
> >> +  - clock-names
> >> +  - resets
> >> +  - reset-names
> >> +  - sophgo,vip-syscon
> >> +  - ports
> >> +
> >> +additionalProperties: false
> >> +
> >> +examples:
> >> +  - |
> >> +    #include <dt-bindings/clock/sophgo,cv1800.h>
> >> +    #include <dt-bindings/media/video-interfaces.h>
> >> +
> >> +    csi@a0c2000 {
> >> +        compatible = "sophgo,sg2000-csi2";
> >> +        reg = <0x0a0c2000 0x1000>,
> >> +              <0x0a0c4000 0x1000>,
> >> +              <0x0a0d0000 0x1000>;
> >> +        reg-names = "mac0", "mac1", "dphy";
> >> +        clocks = <&clk CLK_SRC_VIP_SYS_2>,
> >> +                 <&clk CLK_CSI_BE_VIP>,
> >> +                 <&clk CLK_CSI_MAC0_VIP>,
> >> +                 <&clk CLK_CSI_MAC1_VIP>,
> >> +                 <&clk CLK_CSI0_RX_VIP>,
> >> +                 <&clk CLK_CSI1_RX_VIP>,
> >> +                 <&clk CLK_CFG_REG_VIP>;
> >> +        clock-names = "sys", "be", "mac0", "mac1", "rx0", "rx1", "cfg";
> >> +        resets = <&rst 6>, <&rst 99>;
> >> +        reset-names = "vip", "cam0";
> >> +        sophgo,vip-syscon = <&vip_sys>;
> >> +
> >> +        ports {
> >> +            #address-cells = <1>;
> >> +            #size-cells = <0>;
> >> +
> >> +            port@0 {
> >> +                reg = <0>;
> >> +
> >> +                endpoint {
> >> +                    bus-type = <MEDIA_BUS_TYPE_CSI2_DPHY>;
> >> +                    clock-lanes = <2>;
> >> +                    data-lanes = <0 1>;
> >> +                    remote-endpoint = <&sensor0_out>;
> >> +                };
> >> +            };
> >> +
> >> +            port@1 {
> >> +                reg = <1>;
> >> +
> >> +                endpoint {
> >> +                    bus-type = <MEDIA_BUS_TYPE_CSI2_DPHY>;
> >> +                    clock-lanes = <5>;
> >> +                    data-lanes = <3 4>;
> >> +                    remote-endpoint = <&sensor1_out>;
> >> +                };
> >> +            };
> >> +
> >> +            port@2 {
> >> +                reg = <2>;
> >> +
> >> +                endpoint {
> >> +                    remote-endpoint = <&isp_in0>;
> >> +                };
> >> +            };
> >> +
> >> +            port@3 {
> >> +                reg = <3>;
> >> +
> >> +                endpoint {
> >> +                    remote-endpoint = <&isp_in1>;
> >> +                };
> >> +            };
> >> +        };
> >> +    };
> >> 
> >> -- 
> >> 2.55.0
> >> 
> 
> -- 
> Best regards,
> Shuwei Wu

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798421783;
	b=KPywdsxsEv57+Z+k55136y4V2D4MrpD3BLU06Yw+DJnux9+aG6YFadTJ4yhp2yKmdqy5
	 rW2Ogqv5rQciWgc6lU9CqGqxqbq9qiND6d6bcPiyjLwd9pgPTTiRJsHqPLEDrcoVVJ4hw
	 yP2xzkggc4if18K6vqeEU+VOKV2DOilK9H6xm9xLhoxdu0K4AT6QtkP3D+nIKp9xjmOgW
	 Y7rlHN8cdj25r8Bw8KTGeNdGVnF3JjADVYkheZTvywok0tmzUfPS+CGtz5Du0VVYrwIMB
	 G2Yp+Ch3BvPUoHydEi2LAGFWt9BO7siFOyYdgslV4CyETYCtrWwNieYHY4ORhv/b+mQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798421783;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=PtdoAIWJAg8oFs2F1J5JTozz6Xri2V/EP+u/5eWDD3o=;
	b=H1rp3mGI7VMeGrU96LEzwTTN9+/Q0+V9yf1s3bPih09nB1IkkqIcuVO+b8rFPI7MKJTj
	 TsUvgBuytLbHQnZFaVPmBs/oePG/gEn2AZ75Fp0rVSKKLhuQx1mPDEVWhhVjJKE1nkQg6
	 2pFECAM0qzLtRqZxfBzjzyu/chOQE9Hw/5HI6j+nXxTHREtuuGKhakA8ajSMpYgYc6SaF
	 utCkYKqXAzoIBPavXUYH055mLuFnw2FhM/hIFAX1YhOdNXd7zS1AC0Nt7SbheeqAZOFd1
	 em5U7U2LFyJ3dyOaOjl26uIWElVpBEcj/VLzFQq/zV6mJJK1PAzreaq+rQ1GPPSKGeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="bSQ5/ye3";
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0398C606A32A
	for <mfd@lists.linux.dev>; Mon, 28 Dec 2026 01:36:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0398C606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bSQ5/ye3
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8f22973cad1so2292545b3a.2
        for <mfd@lists.linux.dev>; Sun, 27 Dec 2026 17:36:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798421782; x=1799026582; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PtdoAIWJAg8oFs2F1J5JTozz6Xri2V/EP+u/5eWDD3o=;
        b=bSQ5/ye3CYzoc6/AEHDnJ+csChu2uyc6F7rGPeb4Am5S5tTKFfJ6TXsRPRPYLevxto
         +srUhmVER5mn44moAfizEz5NyUeiqD0mMcl6Q9NsLzshXatbDWWjdxfeGgzXzPvy0dka
         ncCz4WmCf29eRJ+2apLCw4HgzTjZ2WSuc+xF4kCm5efnq+TKeib+sKi2Vhc8ecDqc0FH
         CkmiqLZbR2dm584haJiOLl4FifZgpNzeMjTzOxPL6Un5uTb16DoqEUwL5oAOiFnzaSNd
         By4Nf00IHn0chjPVbrpb2ArI5bSK6CEDSIIg5g9trEsf2OHkr3/mI5ZJvjUw22SIyjum
         i2+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798421782; x=1799026582;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PtdoAIWJAg8oFs2F1J5JTozz6Xri2V/EP+u/5eWDD3o=;
        b=KAxmSmMAoBtCdVX/p6In+/v1Up2QkmlUwFFfsljzdA6cCqQSfLFl7aqr3dhiQPu+QC
         AdPx9bZOL5UkrmC5rjtDINdADm+9GdXEktOmkUyHP8sCQwqMoyYrmzWxFGiX8FqvIjRm
         F74jLgw3ZhPy/tRcHQIBgPWt8OqOpoedLLB2d0ThoSuUjoUWkEwb9U65KIrhzA5rXlX7
         3WI5cFScBM5vErgDXVYXrML1O20oQwS577EWMkbzT8SOPGw9TI70YvagUyCgC7nbk4nK
         WtEKStfV7Ro/VQsUJQObLmmoS3YB4zod1dzWK4Tz62SMUzX5s0wERfWITImoAyiAv0RT
         926Q==
X-Gm-Message-State: AB4q+uG4rqwKhFD8lcS8xEKrGfo15eohjWt7sMdXNAJKzzEs30kojrAA
	nKl9zaml/VU7B6OtIxoBR3dvabYgvPQF+I+ZsREdZmoov18KOTEgNanU
X-Gm-Gg: AZFdTZerLoERY8Tr0Guoz77vsagohVjYBAe8Q2N+s/2loJqhCEzbTXWNxnLs7Gs1tYf
	AoCEOrXEB40MX0qfEDvBn1Q2gcUnsa/axq2bb/ZByMAWAI8tH5Y6h7ktswltJLckuAVk/+B5ynp
	xtrLJAVHnMGZqdBA6ktUUPlxb6gkkWL/vmyKU0ufV/DaydVCFORVAhclRF6gt5EPvzY+JFdGl8F
	F23G6SBU4wIRJANYWqf7jeOr/vJYq0a+Oyi1KwxDcPji/NLaciN7AqZYuV8lOQh83df1KZjiy48
	c3BqDCWkSAxrmukN/CuTgsKXIDdLWbafMYGx9vcHpnOm3oHGUegaMC5NmFHyBY/ZIxGcZ797rgv
	N+DeE6gYlfCGBWC58CILXpZ0z91KoyiDO5omN7XrOKCjxoZNW3fvEeLi9LxVond9QWrZmNIAt/Z
	z0vB1wKH1DIfNgSKoHwAYM18gQZhAf6AuIw0rIH/PnUdpiETP3yGWgw4aB/MCPuNpC2VmOifCbu
	v1ZRs+RKDr3EnZMcv0h2bTQi/1YZ0/xW7zIMrpOaoGX2oFaqNY4NjHsyhzMDL77bOnbbDCJVYpj
	a7LMbn6x5UCkSg5rEnRecRXwtr4mZxVxxil4R12bjEYAIWA0
X-Received: by 2002:a05:6a00:238b:b0:8df:dd76:648 with SMTP id d2e1a72fcca58-8f274dfc5c8mr15159721b3a.52.1798421782301;
        Sun, 27 Dec 2026 17:36:22 -0800 (PST)
Received: from localhost ([2001:19f0:8000:4ce8:5400:7ff:fe0e:e6b2])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24628ee1esm18818315b3a.47.2026.12.27.17.36.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 17:36:21 -0800 (PST)
Date: Mon, 28 Dec 2026 09:35:49 +0800
From: Inochi Amaoto <inochiama@gmail.com>
To: Shuwei Wu <shuwei.wu@mailbox.org>, Lee Jones <lee@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Chen Wang <chen.wang@linux.dev>, 
	Inochi Amaoto <inochiama@gmail.com>, Mauro Carvalho Chehab <mchehab@kernel.org>, 
	Philipp Zabel <p.zabel@pengutronix.de>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>
Cc: mfd@lists.linux.dev, devicetree@vger.kernel.org, 
	sophgo@lists.linux.dev, linux-media@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-riscv@lists.infradead.org
Subject: Re: [PATCH 3/7] dt-bindings: media: Add Sophgo SG2000 ISP
Message-ID: <azG8XqWf0WR9D-B_@inochi.infowork>
References: <20261228-sg2000-camera-v1-0-f5e7c5b5377e@mailbox.org>
 <20261228-sg2000-camera-v1-3-f5e7c5b5377e@mailbox.org>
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
In-Reply-To: <20261228-sg2000-camera-v1-3-f5e7c5b5377e@mailbox.org>

On Mon, Dec 28, 2026 at 09:24:58AM +0800, Shuwei Wu wrote:
> Add Devicetree binding for the Sophgo SG2000 ISP, which receives video
> streams from the two CSI-2 MACs and writes RAW frames to memory.
> 
> Signed-off-by: Shuwei Wu <shuwei.wu@mailbox.org>
> ---
>  .../bindings/media/sophgo,sg2000-isp.yaml          | 101 +++++++++++++++++++++
>  1 file changed, 101 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/media/sophgo,sg2000-isp.yaml b/Documentation/devicetree/bindings/media/sophgo,sg2000-isp.yaml
> new file mode 100644
> index 000000000000..bdafd7707c88
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/media/sophgo,sg2000-isp.yaml
> @@ -0,0 +1,101 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/media/sophgo,sg2000-isp.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: Sophgo SG2000 Image Signal Processing Unit
> +
> +maintainers:
> +  - Shuwei Wu <shuwei.wu@mailbox.org>
> +
> +description:
> +  The Sophgo SG2000 ISP is a RAW image processing and capture unit.
> +
> +properties:
> +  compatible:
> +    const: sophgo,sg2000-isp
> +
> +  reg:
> +    maxItems: 1
> +

NAK on this binding and patch 5 too, the same reason for the requirement
to split the device into small, maintainable device. Submitting vendor
design directly is not accepted as it can be maintained across different
sophgo IPs.

Regards,
Inochi

> +  clocks:
> +    maxItems: 4
> +
> +  clock-names:
> +    items:
> +      - const: sys
> +      - const: raw
> +      - const: top
> +      - const: cfg
> +
> +  interrupts:
> +    maxItems: 1
> +
> +  resets:
> +    maxItems: 1
> +
> +  ports:
> +    $ref: /schemas/graph.yaml#/properties/ports
> +
> +    properties:
> +      port@0:
> +        $ref: /schemas/graph.yaml#/properties/port
> +        description: Video input from CSI-2 MAC 0.
> +
> +      port@1:
> +        $ref: /schemas/graph.yaml#/properties/port
> +        description: Video input from CSI-2 MAC 1.
> +
> +    required:
> +      - port@0
> +      - port@1
> +
> +required:
> +  - compatible
> +  - reg
> +  - clocks
> +  - clock-names
> +  - interrupts
> +  - resets
> +  - ports
> +
> +additionalProperties: false
> +
> +examples:
> +  - |
> +    #include <dt-bindings/clock/sophgo,cv1800.h>
> +    #include <dt-bindings/interrupt-controller/irq.h>
> +
> +    isp@a000000 {
> +        compatible = "sophgo,sg2000-isp";
> +        reg = <0x0a000000 0x80000>;
> +        clocks = <&clk CLK_SRC_VIP_SYS_0>,
> +                 <&clk CLK_RAW_VIP>,
> +                 <&clk CLK_ISP_TOP_VIP>,
> +                 <&clk CLK_CFG_REG_VIP>;
> +        clock-names = "sys", "raw", "top", "cfg";
> +        interrupts = <24 IRQ_TYPE_LEVEL_HIGH>;
> +        resets = <&rst 6>;
> +
> +        ports {
> +            #address-cells = <1>;
> +            #size-cells = <0>;
> +
> +            port@0 {
> +                reg = <0>;
> +
> +                endpoint {
> +                    remote-endpoint = <&csi2_out0>;
> +                };
> +            };
> +
> +            port@1 {
> +                reg = <1>;
> +
> +                endpoint {
> +                    remote-endpoint = <&csi2_out1>;
> +                };
> +            };
> +        };
> +    };
> 
> -- 
> 2.55.0
> 

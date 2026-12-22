Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797951585;
	b=UxvpePMQqy8hAF6YxWjwov8EQZ5p6dOoflZRAgg204wxGBDzdyKPn0tX2gWSj6kQCfwI
	 xDriITnFZVu+ldjr5RGR7Jwacor+VsGp3dp5B3t84w9McgRTlIT6XTNwIwcmoqKRNV4/j
	 RNUrwBY/RCM9yCZSxwQzbx3goHKZSfOE4ACDen/QT/kST5w/8qUgv+rceWVkDPtenl4C1
	 1r/ecuObs68v+1sAwr+v2KKU8s+ljfMZY+YfJFsKONB0sIQbc3ouZqXGlqsiESMPYPORj
	 2msdbo4ERct+TIJVY0Z11RJMXvsmISD9R52SLF4H9jGT6tDVx5df0/X4hTB0PSqvl7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797951585;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=jpCUhxOOf5q2tJ9/PZ41z9ovjgDPrXs9knrAabdi1jM=;
	b=nC5UFFkkckBbtAFUA/DtijVXdQmZD5ZOGl4ul3u9w+zN9f+qyYYSRqFXROwtUo93kEXz
	 agZ135YanbB95c1f6ir+yxzEFiXGri02frErxzUmwOC2bXVo9raAoQr/PhEGkQWW0d0ST
	 Q93ls9vtZOdj1y+m8ItIouKnktQepOh5p/PVyb4lhfuAIPJ/xk3gVbYL4RPUDN735fbAb
	 xooXCKy+zcbQnYmJWhzkiPWhS6FKYNLuT8vvOc5R+ScpmcahnOUV8ZGDKP4AtZZrJid8/
	 eYX9gk92IVSHvqgmvVC3rZ3uGi1vJanfvb/R5mHyyBAM92kfJr9a0VeXhFoZoXmWXsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=CljeIYJA;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B5A3606A337
	for <mfd@lists.linux.dev>; Tue, 22 Dec 2026 14:59:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B5A3606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=CljeIYJA
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c521de65d01so138076966b.1
        for <mfd@lists.linux.dev>; Tue, 22 Dec 2026 06:59:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1797951582; x=1798556382; darn=lists.linux.dev;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=jpCUhxOOf5q2tJ9/PZ41z9ovjgDPrXs9knrAabdi1jM=;
        b=CljeIYJAJequa4gNGSOS7UogtxwY9M8Tm404MCV7e2ov/JxC/Bq0bArYS+w4TIOLoi
         wFq1Lw+iXxqZ1O7aypgDLkceHtt6G5V1nSrcbwnGci6z8aXZ6IdGJDpjxiGGIxbaurbB
         tV52wSaKmNXQryZ5sgQtwLMpa2m4xJRLFcIBx+OGMEXPKEsYf3nsckC31cdZNmvulXu+
         49oom7gC6zuIIc8a1F6P90vJmWzUTJIBXtY7vr2Pvssd8JIScs9BHPGG0+7RqhtjxqHw
         CCMdCfmAWpv6v/psq8pCOMQv0mE4LXZbiDm5b3BPC3E1dp8Awj3YY+Sp73itVfjSI00b
         XDYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797951582; x=1798556382;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jpCUhxOOf5q2tJ9/PZ41z9ovjgDPrXs9knrAabdi1jM=;
        b=1GAU4CrX2TpGoDBAhKoJrfLyMplC3wtJjVqyzBCvWrwLYIr2FVgwtjiIf6GAHBqb8v
         mEcm++O2Pvy25DaW/EOhnDeeFnQxDKrVzYP4uefgNCFHzTqshaAa19tuA7/DYcGAJ8NB
         pZ69Zhz/7N12iiqIJOaIHch7uyLERXH9C74Bj37xHAuvV1/M5vtwOIEH8uS9i1Y8/xfN
         ZmSjaC4SlHqjKHhUk8L0lWxMHvrjpAue/yhtbPOigMUgZd8PM9MkpvkdQb2+021bx9SW
         mVOOrkmqC0h5lYX/UJiOw8kVCsgMJh21CmvSWcjQhmqHsPa8LPDwIWpWSN+5dzIJMGu7
         lenw==
X-Forwarded-Encrypted: i=1; AL+hErGF484fac5/c5VG6MyBXQuGkeZg6sBTXLSlD9wf52L/KP9k93ODDMAEdH3FUFjnGPBBaqc=@lists.linux.dev
X-Gm-Message-State: AB4q+uG+Uc8wxoTeOhZwHA4FNA72VarHeAOcqV9b4Ocsv9YsRWbFzw5/
	bnYPozQK9/NUFXtAjJa+zaTBoX1FxAFTMaztEOcHkl+eo8mqx67sI4+9V6si1nCJMH4=
X-Gm-Gg: AZFdTZegzwrB6rMUiPfGmwz1QroHjyQquP1hw9TbHUerHujRuu4x+wPGN0CYEHvFVW0
	SXciS54MXjyrIF9ayt17Vmb9aMcol5sm7GmcqQdqVzNBocSUHRkld/dSSUVw7aUfNU191wlvJhj
	BtjKlk3UeJte12Yh/UCRksxvUMLeWFMksJkW0q+ewh4Uh8FCBNW9Ec8t4oIEJw74pMjnTThExtC
	rM8CjgJaHUFaELtS8T9ULzfuI2d1AHs6WJcxhdxOWuo1v8moBIrMtMXQL1k/JG+civr9Vgircwf
	y/Oq1eu9rYrk+DJZTWvKaEDzjV+stKdovT9u+x8tDxR+rJkFQLSPQ1952FlAtxNY29F7vGV5n4v
	gz7K1Oj+jfr4W6cn77/yioAfMZm5G6PCKw/22/F2qpWEFVlK85M4n8rTXgJjsPS/dEpZaNOC9gf
	Ckh5XNkXQ38eSmqruXxo5/GISP1A0rcI0KFYrc0VXhW5J+p/RX7eh/iwUSfHDPt8CmXIjVmWlvW
	u6RfsH2A85hRjyahFyprBl8Oh+FzVTHsySMaxYVgMwkFNySU9Sww89700irO/0kpSPTmBwFDMci
	gYz6Gqq26XKq+Nl2/QjyLi+ksa+x7uTHlAxz00nopXWKAfqjZu+1gK4TfwxFfJt7BmkOjAXfzNu
	8c8jBN8x9cOG93QFAypA=
X-Received: by 2002:a17:907:3fa0:b0:c55:cec3:2258 with SMTP id a640c23a62f3a-c59ea82c1dcmr160789166b.33.1797951582441;
        Tue, 22 Dec 2026 06:59:42 -0800 (PST)
Received: from localhost (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f3168sm254688566b.35.2026.12.22.06.59.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 06:59:42 -0800 (PST)
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 22 Dec 2026 15:59:41 +0100
Message-Id: <DNRCN5VBMAG8.53WSQU3GYK0M@fairphone.com>
Cc: "Lee Jones" <lee@kernel.org>, "Rob Herring" <robh@kernel.org>,
 "Krzysztof Kozlowski" <krzk+dt@kernel.org>, "Conor Dooley"
 <conor+dt@kernel.org>, "Stephen Boyd" <sboyd@kernel.org>, "Bjorn Andersson"
 <andersson@kernel.org>, "Konrad Dybcio" <konradybcio@kernel.org>, "Abel
 Vesa" <abelvesa@kernel.org>, "Neil Armstrong" <neil.armstrong@linaro.org>,
 "Dmitry Baryshkov" <lumag@kernel.org>, "Luca Ceresoli"
 <luca.ceresoli@bootlin.com>, "Robert Foss" <rfoss@kernel.org>, "Laurent
 Pinchart" <Laurent.pinchart@ideasonboard.com>, "Jernej Skrabec"
 <jernej.skrabec@gmail.com>, "Maarten Lankhorst"
 <maarten.lankhorst@linux.intel.com>, "Maxime Ripard" <mripard@kernel.org>,
 "Thomas Zimmermann" <tzimmermann@suse.de>, "David Airlie"
 <airlied@gmail.com>, "Simona Vetter" <simona@ffwll.ch>,
 <~postmarketos/upstreaming@lists.sr.ht>, <phone-devel@vger.kernel.org>,
 <linux-arm-msm@vger.kernel.org>, <mfd@lists.linux.dev>,
 <devicetree@vger.kernel.org>, <dri-devel@lists.freedesktop.org>,
 <linux-kernel@vger.kernel.org>, "Krzysztof Kozlowski"
 <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: [PATCH v2 4/8] dt-bindings: display: bridge: Document
 Pixelworks PX8618
From: "Luca Weiss" <luca.weiss@fairphone.com>
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>, "Luca Weiss"
 <luca.weiss@fairphone.com>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3-dirty
References: <20261222-px8618-v2-0-5b8052d07339@fairphone.com>
 <20261222-px8618-v2-4-5b8052d07339@fairphone.com>
 <ubhgzec7lanq6kuwfcsz3pwb63rhytnf54nz5xvhr5gulfwhnz@jdhv6yu2hzfz>
In-Reply-To: <ubhgzec7lanq6kuwfcsz3pwb63rhytnf54nz5xvhr5gulfwhnz@jdhv6yu2hzfz>

Hi Dmitry,

On Tue Dec 22, 2026 at 3:47 PM CET, Dmitry Baryshkov wrote:
> On Tue, Dec 22, 2026 at 03:32:19PM +0100, Luca Weiss wrote:
>> The PX8618 is an IC that sits between the SoC and the panel to provide
>> adaptive tone and brightness, color accuracy and HDR upscaling.
>>=20
>> Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
>> Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
>> ---
>>  .../bindings/display/bridge/pixelworks,px8618.yaml | 118 ++++++++++++++=
+++++++
>>  1 file changed, 118 insertions(+)
>>=20
>> diff --git a/Documentation/devicetree/bindings/display/bridge/pixelworks=
,px8618.yaml b/Documentation/devicetree/bindings/display/bridge/pixelworks,=
px8618.yaml
>> new file mode 100644
>> index 000000000000..34334fcb9896
>> --- /dev/null
>> +++ b/Documentation/devicetree/bindings/display/bridge/pixelworks,px8618=
.yaml
>> @@ -0,0 +1,118 @@
>> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
>> +%YAML 1.2
>> +---
>> +$id: http://devicetree.org/schemas/display/bridge/pixelworks,px8618.yam=
l#
>> +$schema: http://devicetree.org/meta-schemas/core.yaml#
>> +
>> +title: Pixelworks PX8618 DSI bridge
>> +
>> +maintainers:
>> +  - Luca Weiss <luca.weiss@fairphone.com>
>> +
>> +description:
>> +  The PX8618 is an IC that sits between the SoC and the panel to provid=
e
>> +  adaptive tone and brightness, color accuracy and HDR upscaling.
>> +
>> +properties:
>> +  compatible:
>> +    enum:
>> +      - pixelworks,px8618
>> +
>> +  reg:
>> +    maxItems: 1
>> +
>> +  clocks:
>> +    maxItems: 1
>> +    description: Clock connected to XIN pin.
>> +
>> +  reset-gpios:
>> +    maxItems: 1
>> +    description: GPIO connected to active low RESET pin.
>> +
>> +  wakeup-gpios:
>> +    maxItems: 1
>> +    description: GPIO connected to active high WAKEUP pin.
>
> You mentioned that it's a 1-Wire. Is the actual W1? Do you have an idea
> how to plumb those together?

From what I understand, if you pulse this gpio N times, you send a
specific command to it.

These are the commands from downstream:

IRIS_POWER_UP_SYS, (1 pulse)
IRIS_ENTER_ANALOG_BYPASS, (2 pulses)
IRIS_EXIT_ANALOG_BYPASS, (3 pulses)
IRIS_POWER_DOWN_SYS, (you get it...)
IRIS_RESET_SYS,
IRIS_FORCE_ENTER_ANALOG_BYPASS,
IRIS_FORCE_EXIT_ANALOG_BYPASS,
IRIS_POWER_UP_MIPI,
IRIS_POWER_DOWN_MIPI,

I haven't quite wrapped my mind around when I2C control is used, and
when this GPIO pulsing is used, but I'm honestly not too interested in
this, since probably all of the fancy things this chip can do, can
anyways not be mapped to upstream DRM interfaces, I assume. Downstream
is using custom ioctls with custom user space hacked into the Android
HALs.

My motivation for this driver (& series) is purely that this chip
consumes quite some power when it's left on, so we need to power it down
to conserve power when the screen is off.

>
>> +
>> +  ready-gpios:
>> +    maxItems: 1
>> +    description: GPIO connected to active high READY pin.
>> +
>> +  vdd-supply:
>> +    description: Regulator for 1.8V power.
>> +
>> +  ports:
>> +    $ref: /schemas/graph.yaml#/properties/ports
>> +
>> +    properties:
>> +      port@0:
>> +        $ref: /schemas/graph.yaml#/properties/port
>> +        description:
>> +          MIPI DSI input port
>> +
>> +      port@1:
>> +        $ref: /schemas/graph.yaml#/properties/port
>> +        description:
>> +          MIPI DSI output port
>> +
>> +    required:
>> +      - port@0
>> +      - port@1
>> +
>> +required:
>> +  - compatible
>> +  - reg
>> +  - clocks
>> +  - reset-gpios
>> +  - wakeup-gpios
>> +  - ready-gpios
>> +  - vdd-supply
>> +  - ports
>> +
>> +additionalProperties: false
>> +
>> +examples:
>> +  - |
>> +    #include <dt-bindings/gpio/gpio.h>
>> +
>> +    i2c {
>> +        #address-cells =3D <1>;
>> +        #size-cells =3D <0>;
>> +
>> +        bridge@26 {
>> +            compatible =3D "pixelworks,px8618";
>> +            reg =3D <0x26>;
>> +
>> +            clocks =3D <&pmk8350_clkdiv1 1>;
>> +            assigned-clocks =3D <&pmk8350_clkdiv1 1>;
>> +            assigned-clock-rates =3D <19200000>;
>> +
>> +            reset-gpios =3D <&tlmm 40 GPIO_ACTIVE_LOW>;
>> +            wakeup-gpios =3D <&tlmm 43 GPIO_ACTIVE_HIGH>;
>> +            ready-gpios =3D <&tlmm 47 GPIO_ACTIVE_HIGH>;
>> +
>> +            vdd-supply =3D <&vreg_px8618_1p8>;
>> +
>> +            ports {
>> +                #address-cells =3D <1>;
>> +                #size-cells =3D <0>;
>> +
>> +                port@0 {
>> +                    reg =3D <0>;
>> +
>> +                    endpoint {
>> +                        remote-endpoint =3D <&dsi0_out>;
>> +                    };
>> +                };
>> +
>> +                port@1 {
>> +                    reg =3D <1>;
>> +
>> +                    endpoint {
>> +                        remote-endpoint =3D <&panel_in>;
>> +                    };
>> +                };
>> +            };
>> +        };
>> +    };
>> +
>> +...
>>=20
>> --=20
>> 2.56.1
>>=20



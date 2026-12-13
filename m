Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797164732;
	b=br1OHrcqAde203fUu2ce6qJvcuzct2sgiJ2rkTHP5DS0QEg3nSyZ6fx8HJuYt7HYaiq4
	 As6agJ5cIA+sheYfnN/cgTr8OEp1SQVmZx496T+EGhR7OC1+519/p6Od4Ch2A1p4tZTUO
	 vrYl4ugrP+IKvNwM6qjE5PBD9/CZNKLr5dHE9oD9MKJ2XWkH5PlzHO3Q/72fVtjgpPfbf
	 3DoUBgNc59gSPLuyeNQ4kZjkBJ/eoOtCza4J7m5O9i0XD9AsKuPqqo/bIcWFM3hMxYH+0
	 1rB3TYjv3BEFFLUsLdkqpRw5yKAsXZQ0ynKzSsmbKAcHunsyR64pTKBEEFUcXZbELPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797164732;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=Pqx/FsNG0zZF8o1pIVc47tQQygBdbL4+2rfIooo9Y8o=;
	b=PKmmbbI+CLpyNDPwPfkSQsvxo4C8jd6KxP/2JdwlsnIohLCj2ksJ2d4XVEruGKsjVbo9
	 IcOqHAmZJ413lgtNTBi3+2scMPlWiFH9G3uOuCzytLWHTtUjmEWIVXh3RpqZ0Qbhfo9ZZ
	 MaYXfIFWi3JQ6WrbJhPsuhjk9p3QqrYE5tSdzCfwHE6u7LPGZO6e/3Qsz/wnAPc22Rzjm
	 8RY1U0Gku3LFkJ0x53WTDDm05jXPf5v5BdbKhiAiF+r+HcL4WNOurZ2DTtPFvjWU6AFI7
	 U6NrUm3GozoLZV3wNCS4FM4ngd9TaBqlnTUhV1LxaIUjW02+5T2VycwArrv9fzFM+fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=On6JaZBr;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8B89606A31D
	for <mfd@lists.linux.dev>; Sun, 13 Dec 2026 12:25:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8B89606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=On6JaZBr
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4a68190a2a7so2040913f8f.1
        for <mfd@lists.linux.dev>; Sun, 13 Dec 2026 04:25:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797164729; x=1797769529; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Pqx/FsNG0zZF8o1pIVc47tQQygBdbL4+2rfIooo9Y8o=;
        b=On6JaZBrnVjClGRGxDHP53CknXkOqQm9LmB+a38SWtQWO4VYH70biSLYA6UiutfZ+n
         qxu/EzvqtCQptzRJHMzGr2Ia0bk62zI7SPw348JHdv52erg2eIx0SWM9DkM7IruqP8QH
         LFDHmAzLPwvqTPuuh3OKz/ZoLxLqwIh04To/wJAtakn01r2uUr/UTbOj+H+TBMFllaKC
         hyZQQ40Mbl82d3ULy9zvhYf1ApnzG/1byZkg3PBZ5E0HGHyhTaCSHRH+8a/byOvUhUOK
         BhmHNAKLgFRU4Zgd4bwvpZsmceS5wBZVXnbUFjpqMrHbERu87WNp/9R/HTfiFQz4z2oB
         sQbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797164729; x=1797769529;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Pqx/FsNG0zZF8o1pIVc47tQQygBdbL4+2rfIooo9Y8o=;
        b=wD/WLQSBmJquf5uibJNA/Rxx+U9m4PhTLXie6P8aUHkK6T261kWenPGMseq2K3q3A1
         V+QqVKNesVCbjpqa99Jx+13oDjOZI1jhQsn1s7wGnqsBn+q55MQkgFc70aYWeMrNMnIg
         JWibzMb/v4+2ttCeyTaxGdx+acaUjtHZ68M1WF3UWzTSTvxEJh3aLr5Wr6r7htqVS4G2
         SMBrfpP/GX24djXOEp1BJAmUKZCDzgh4oP7KZB73ZNXCMW+zfyqz+WRACUEYfMLVXGXn
         zahXjEYvE1A23duwX373RbYV4JbAoSlP39guhDkYHwmqhKMNnezWk5JqMm8lRHMf4iok
         P9jw==
X-Forwarded-Encrypted: i=1; AL+hErEUmV+aTKG9mUQLg6zrR3hzFahEEDWhbN47P+9aGqpG1Rh1S3pBewFwE9hU9Prwd6c3vio=@lists.linux.dev
X-Gm-Message-State: AB4q+uF2tD1wsPTnHJ0TvS08EnAEEMdWa43dTj6vO8K1LC9hEKk7o6X+
	gwL3Xws6NgbJjo6N7NzYqJ7pBtiG0cxBZHzSaUVI5uST0Z0pWI1QpnWT11T1MVd1zjo=
X-Gm-Gg: AZFdTZfhQ0uzXir9+koj9noh/kksO2YZ5Urc2GeUwG+QUpi3cgPAtd1r9t5/Nm5XDxM
	JdHnwSv/FgZu2+ZEHxqLAyOGoKo809JHil6gJ/J5xNJxiuDb0kNqNfhk/H4f/z9pk42ei8pQx6K
	58lcbH2XMlloAUL4ryv8AOG92TwEa35O4aa9tSzILLGNpKMQ7vboplC1Dy5WwST2qGlHEl/wpnZ
	C9qqWtYOPE1ZPQOICTva8/WOqBR2N+HAkzsSvZlstf0HhDC3nc300KjH3qKB2EOY7qANvrpi7yC
	SgAceZ7XYFJka1/vE63c1WkROGDs0Xy7UD1/zWyoDgNXpyknGBdMsJMvw9jaunG4wRnyFBOyH2K
	X4b+MV7qS3qJuHaGA+Ko1ALPs9wXaXqtyX8iWgRU90PA32tEoRhgeg74gZhh79XI2gCgznyLevd
	lD0e3CCafk0+66tlKjuWnkIZe0xO+qVDg3acsWl2nX10SrefBOo6+LuGdQd6zhQUFnwpEI0kvSp
	QbqJXGBBmDiYU3WPRjH/vZpDBQdTx8GFeNdheSUY36/xec0tcGCxmYrGjvf38tM48Zz0+i0xJ5P
	QjC03h5ZWQu3NnPndzNOVSoWb2f/6fWOqnC/jj5T9lfolCpKHerAiE3M
X-Received: by 2002:a05:6000:1a8b:b0:48e:3697:708d with SMTP id ffacd0b85a97d-4e559c4f540mr5341044f8f.12.1797164728230;
        Sun, 13 Dec 2026 04:25:28 -0800 (PST)
Received: from localhost ([2a02:8071:6e30:8500:1d24:d58d:2b65:c291])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64a1518d3sm3679425f8f.8.2026.12.13.04.25.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 04:25:27 -0800 (PST)
Date: Sun, 13 Dec 2026 13:25:25 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Lucas Tanure <tanure@linux.com>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, 
	Jerome Brunet <jbrunet@baylibre.com>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, 
	Simona Vetter <simona@ffwll.ch>, Lee Jones <lee@kernel.org>, Kevin Hilman <khilman@baylibre.com>, 
	Vinod Koul <vkoul@kernel.org>, Ulf Hansson <ulfh@kernel.org>, 
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>, Manivannan Sadhasivam <mani@kernel.org>, 
	Xianwei Zhao <xianwei.zhao@amlogic.com>, Jian Hu <jian.hu@amlogic.com>, 
	Jianxin Pan <jianxin.pan@amlogic.com>, linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org, 
	devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, mfd@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, linux-phy@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-pm@vger.kernel.org
Subject: Re: [RFC PATCH 06/22] phy: amlogic: add the T7 HDMI TX PHY driver
Message-ID: <ax6ONbmI5eRNSnGH@monoceros>
References: <20261213100421.907799-1-tanure@linux.com>
 <20261213100421.907799-7-tanure@linux.com>
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="lbg3m7lby6zrtovo"
Content-Disposition: inline
In-Reply-To: <20261213100421.907799-7-tanure@linux.com>


--lbg3m7lby6zrtovo
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [RFC PATCH 06/22] phy: amlogic: add the T7 HDMI TX PHY driver
MIME-Version: 1.0

On Sun, Dec 13, 2026 at 10:04:05AM +0000, Lucas Tanure wrote:
> The T7 HDMI transmitter needs its PHY switched on before it sends TMDS
> data, and there is no driver for it. The PHY registers sit in the
> analog control block, next to the HDMI PLL registers.
>=20
> Add a PHY driver that switches the transmitter on and off. The register
> values are the ones the Amlogic vendor U-Boot uses for TMDS output up
> to 165 MHz.
>=20
> Signed-off-by: Lucas Tanure <tanure@linux.com>
> ---
>  drivers/phy/amlogic/Kconfig                |  14 +++
>  drivers/phy/amlogic/Makefile               |   1 +
>  drivers/phy/amlogic/phy-meson-t7-hdmi-tx.c | 132 +++++++++++++++++++++
>  3 files changed, 147 insertions(+)
>  create mode 100644 drivers/phy/amlogic/phy-meson-t7-hdmi-tx.c
>=20
> diff --git a/drivers/phy/amlogic/Kconfig b/drivers/phy/amlogic/Kconfig
> index ce7ba3eb2a8e..a5bb4485d69c 100644
> --- a/drivers/phy/amlogic/Kconfig
> +++ b/drivers/phy/amlogic/Kconfig
> @@ -12,6 +12,20 @@ config PHY_MESON8_HDMI_TX
>  	  Meson8b and Meson8m2 SoCs.
>  	  If unsure, say N.
> =20
> +config PHY_MESON_T7_HDMI_TX
> +	tristate "Amlogic T7 HDMI TX PHY driver"
> +	depends on ARCH_MESON || COMPILE_TEST
> +	depends on OF
> +	select GENERIC_PHY
> +	select REGMAP_MMIO
> +	help
> +	  Enable this to support the HDMI TX PHY found in the Amlogic T7
> +	  SoC. The PHY drives the TMDS lines of the HDMI output, and the
> +	  T7 display driver needs it to send a picture.
> +	  To compile this driver as a module, choose M here: the module
> +	  will be called phy-meson-t7-hdmi-tx.
> +	  If unsure, say N.
> +
>  config PHY_MESON8B_USB2
>  	tristate "Meson8, Meson8b, Meson8m2 and GXBB USB2 PHY driver"
>  	default ARCH_MESON
> diff --git a/drivers/phy/amlogic/Makefile b/drivers/phy/amlogic/Makefile
> index 91e3b9790c03..cade5cb44005 100644
> --- a/drivers/phy/amlogic/Makefile
> +++ b/drivers/phy/amlogic/Makefile
> @@ -1,5 +1,6 @@
>  # SPDX-License-Identifier: GPL-2.0-only
>  obj-$(CONFIG_PHY_MESON8_HDMI_TX)		+=3D phy-meson8-hdmi-tx.o
> +obj-$(CONFIG_PHY_MESON_T7_HDMI_TX)		+=3D phy-meson-t7-hdmi-tx.o
>  obj-$(CONFIG_PHY_MESON8B_USB2)			+=3D phy-meson8b-usb2.o
>  obj-$(CONFIG_PHY_MESON_GXL_USB2)		+=3D phy-meson-gxl-usb2.o
>  obj-$(CONFIG_PHY_MESON_G12A_USB2)		+=3D phy-meson-g12a-usb2.o
> diff --git a/drivers/phy/amlogic/phy-meson-t7-hdmi-tx.c b/drivers/phy/aml=
ogic/phy-meson-t7-hdmi-tx.c
> new file mode 100644
> index 000000000000..687823adb97e
> --- /dev/null
> +++ b/drivers/phy/amlogic/phy-meson-t7-hdmi-tx.c
> @@ -0,0 +1,132 @@
> +// SPDX-License-Identifier: GPL-2.0-or-later
> +
> +#include <linux/bits.h>
> +#include <linux/delay.h>
> +#include <linux/mod_devicetable.h>

Please don't include <linux/mod_devicetable.h>. I'm working on removing
it and <linux/platform_device.h> already gives you of_device_id without
introducing the unneeded build dependencies that
<linux/mod_devicetable.h> gives you.

Best regards
Uwe

--lbg3m7lby6zrtovo
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsejrEACgkQj4D7WH0S
/k7RGwf9HBM8jPCMEFpsgdejkdCEcaXMk/oo42rcKWg8XFLK/QYUen/QR5Zz8LYe
ha74Cu7d2ThLR2ttN36ZCnUHjE3DfIXK3aIOcWNKA3rtkIAvGdvMkhUwTGg5ugv3
tV8+CWEOZawELoKP3cZqN/AkeRXs4L3ESs19IpwqcFiMwfxaGwK+a5VaW99bMbDO
WA2uG03VoQhPWVXhHWUr35APretZA/fMkriTkjxUpzjxhzR0WSCYwzcIAmAzrBOD
eE4z3F8k49KkGbj3J5ilBRDP+LYNfCrz9J/CbRSDEwB4Z+8opaHmUhbcmLyLkQTn
WRMqzGpdst0rWd5R9zyp16Dp1JT85w==
=NW6g
-----END PGP SIGNATURE-----

--lbg3m7lby6zrtovo--

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796907038;
	b=3CNjivCPNXNgMS1JbMf41pwyjcnwqV2PsNxjSM1x6cX9/2ZREKzyNoDayK18g5Z/95C2
	 GURYc9iJbAVF0QA+3H/9wqJNDen8r5CGdF529Q6dn0LfVosvjZfsD3JH6vOro0O+VanUY
	 6JzZz2iLNKtwGdAAXTBXSJy2B2fKBXx3vIHE2ughRlmD26fmLww3ZPhsQCAQnFC/ySZ1i
	 GGJFEAqjkwqh+RgPg6YNwly0VxAR/rAgIwIyId96d3I5Ds3UZSxSwi7Cq2z7CvwfmTX5f
	 BP91skcVxVUhFd+q1yLNS/fFU1e44Q5uakR+wV0v21lmoMeNl3whA5xCATdWnV6Tj0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796907038;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=CAaV9NvUolrJzmp5ZMAqrim3+f1uZwuh86YFRqO+tt4=;
	b=QkN6+Jv8Xg/CrXVYX2UpTnpiJcuEN7m0Y3Bk+nhCtdc961VGGXiUzaDEvCWTOVeWDa69
	 cB2FpdTB+iAObes++bdcFUYAhctfGRazE4p29Kar/ICK7XUc/XCoKMB7NcVWjuq+AcxeM
	 tMVA8TI6O58vlE4THxvZP6A18kxrLgBROWFdi6CfrCFU2kx6enFZW9uT5rClnHBkIWxAH
	 BGwPTuoXX7txlDf2GSttma2NIVexhuhD9YfAiFUqfII/fHiqR2qopB1zjGsyEOK4uOSmW
	 RgpCPC1Tw5WwmgLl8hL3sN06JoOX28fc/z5b8Ra8dRHt/+9u1dmASQ5LmXsCMEyOHvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sq8SIIPC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FEA7606A327
	for <mfd@lists.linux.dev>; Thu, 10 Dec 2026 12:50:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sq8SIIPC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5CD351F00A15
	for <mfd@lists.linux.dev>; Thu, 10 Dec 2026 12:50:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796907038;
	bh=CAaV9NvUolrJzmp5ZMAqrim3+f1uZwuh86YFRqO+tt4=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Sq8SIIPCKjjxnkWiBhVmKL2ztB+OH1u4gJ/Xo3GienA2nHjqvLT94WpKkpqpRfxiz
	 SMkHilE60WZSPYkO5wVt3hdFBgiccW6pRTZB3cnR5tc+p23BqN1yXNCf5edoNCyKdX
	 T5pfmnyDLTPewpRtPhPJMEj5yt1NXYvKhbnH1t/OqXEkDJJr86J0aruDA6aETZi/Qr
	 qqVJpTap3BSHyKAYOY8KFGasLQejHZNdNj+nZkiRBbRRwmWpz8NtXNGDDhJoNduM3O
	 iQXkKn7QdSBPBqVDzcJNIS4NzHIrgtNR7fpxtWlxHhvXY21wAtYhLux2LZS+vy/atH
	 uVZgfeIBw6RZw==
Received: by mail-lf1-f44.google.com with SMTP id 2adb3069b0e04-5c39bb7bfc0so414795e87.3
        for <mfd@lists.linux.dev>; Thu, 10 Dec 2026 04:50:38 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGURZldUKYcYuyA/wuDasI9E8jVLXM0zkIi98f/E/M332yp/B87B6rp1z6ov2FhYQThB+o=@lists.linux.dev
X-Gm-Message-State: AB4q+uFhhvFXtGU73DVvx7IcLAy02ebpE4T4mNJQRIUkL0RlfzYqJHry
	HOPTNtNaX2DLCXapjqmmydYZ07vjV3lAY0orYm6uMScz1MsVrMCftwFup77NpG06jR+R9qHpgEk
	eNm12ProIlfUGv2Zb+j+09AuH8uWbDFM=
X-Received: by 2002:a05:6512:3a87:b0:5c3:a767:375a with SMTP id
 2adb3069b0e04-5c3b4bbf542mr1714716e87.42.1796907037176; Thu, 10 Dec 2026
 04:50:37 -0800 (PST)
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261204140732.31223-1-jszhang@kernel.org> <20261204140732.31223-4-jszhang@kernel.org>
In-Reply-To: <20261204140732.31223-4-jszhang@kernel.org>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 13:50:23 +0100
X-Gmail-Original-Message-ID: <CAD++jLnbvh4aLxcMOb6OGE7QBTOkGSipDE-PwkD20=C49JTx2A@mail.gmail.com>
X-Gm-Features: Aa3M54o0JMqyUNNXhgr_0GSKI7mY_kj7A_F0hAYBaIduv4HMA235MWpCAbfKhuo
Message-ID: <CAD++jLnbvh4aLxcMOb6OGE7QBTOkGSipDE-PwkD20=C49JTx2A@mail.gmail.com>
Subject: Re: [PATCH v4 03/13] pinctrl: berlin: enable module build support
To: Jisheng Zhang <jszhang@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Catalin Marinas <catalin.marinas@arm.com>, 
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Philipp Zabel <p.zabel@pengutronix.de>, Lee Jones <lee@kernel.org>, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-clk@vger.kernel.org, linux-gpio@vger.kernel.org, mfd@lists.linux.dev, 
	Richard GENOUD <richard.genoud@posteo.net>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Jisheng,

On Fri, Dec 4, 2026 at 3:28=E2=80=AFPM Jisheng Zhang <jszhang@kernel.org> w=
rote:

> For Android GKI + vendor_dlkm deployments, where vendor-specific
> drivers must be kept separate from the GKI vmlinux and loaded as
> modules from the vendor partition, we need to enable module build
> support for berlin pinctrl drivers.
>
> To acchive this goal:
>
> 1.Use devm_* APIs to alloc memory, so that we don't need to care free whe=
n
> unloading.
>
> 2.Export two symbols which will be used by SoC pinctrl drivers.
>
> 3.Add MODULE_LICENSE and MODULE_DESCRIPTION
>
> Signed-off-by: Jisheng Zhang <jszhang@kernel.org>

Okay

> diff --git a/drivers/pinctrl/berlin/berlin.h b/drivers/pinctrl/berlin/ber=
lin.h
> index 7e7096842eda..8ff70d682593 100644
> --- a/drivers/pinctrl/berlin/berlin.h
> +++ b/drivers/pinctrl/berlin/berlin.h
> @@ -20,6 +20,8 @@ struct berlin_desc_group {
>         u16                             offset;
>         u8                              bit_width;
>         u8                              lsb;
> +       u16                             conf_offset;
> +       u8                              conf_bits;
>         struct berlin_desc_function     *functions;
>  };
>
> @@ -28,6 +30,19 @@ struct berlin_pinctrl_desc {
>         unsigned                        ngroups;
>  };
>
> +#define BERLIN_PINCTRLCONF_GROUP(_name, _offset, _width, _lsb,         \
> +               _conf_offset, _conf_bits, ...)                          \
> +       {                                                               \
> +               .name =3D _name,                                         =
 \
> +               .offset =3D _offset,                                     =
 \
> +               .bit_width =3D _width,                                   =
 \
> +               .lsb =3D _lsb,                                           =
 \
> +               .conf_offset =3D _conf_offset,                           =
 \
> +               .conf_bits =3D _conf_bits,                               =
 \
> +               .functions =3D (struct berlin_desc_function[]){          =
 \
> +                       __VA_ARGS__, { } },                             \
> +       }

What does this change have to do with the patch topic?

It should be a separate patch or merged into another patch
I think.

Also look into Sashiko's comments but seems to me to
be fixed later in the series.

Yours,
Linus Walleij

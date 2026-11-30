Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796045336;
	b=xpB8SApjdMHeEIxNrwwKtnC3R0DIvlMrtlHS+dcieAsr//veJDzwD1En9DnMeWqwfpw3
	 j35520HQL/8Ky533OvhLnelSCRVTqkrDgcJSsZX7yYfAv49F7ZrBOCfuq+5hYh3EmPs7o
	 ylc3EZGw1hJkz3qoXr/8a/tlJZRUi+5IOR3Rkv5/68iAJzV3x3hc1zVQ/8Tpp5bYjqSbO
	 py5nPL21hFXcTtFOtLLGDiPn00G2/LywMkeGwiFc0XgaH2ZKCzetUcAf7UQf9pjkX3rAx
	 kHkwGTeCdvOFNqHfOxHCdBG/pb0k3bol9d5dIWLWG6bvbShD36V9+/KiGtU7sy/qOhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796045336;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=eCRImD1gjfvlI1mZgaspa4Zxr7EP7EAA4maMHkmPC9I=;
	b=u0g85vWr6LfOvRChl3Bzk9PpbG/Q3AbL7++xkiWWy9LmVIcurYEn4zH/Dvq2sSqppOnu
	 Xs2yEslQWgWJ0muElhO/SS+hbs909/KSMUvw5Htw44qJ+Aq7UxTlVqrBPYR1MJRtYkxvS
	 kR3wsl9kR8I1LJgalSExdzmMaElfbfKqzJ6kFxE5lVaiRSXaw5Wt/QTksib8UTQB1psKJ
	 ctgMq6Gv98RI5y/jqyH/zRLGvbb9hmnBzKQMMMxya7tJXzBdxEAOrs+ODM39cVbIyoV6S
	 Rz4PWLLsKYaWPhPnR65imHNOQZO+JP+u2PDIPBJlzStoN/u8IJ0/LbhzFpXoSUQdh1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mtcwf87c;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4F0D606A32C
	for <mfd@lists.linux.dev>; Mon, 30 Nov 2026 13:28:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4F0D606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mtcwf87c
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso842830f8f.0
        for <mfd@lists.linux.dev>; Mon, 30 Nov 2026 05:28:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796045334; x=1796650134; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eCRImD1gjfvlI1mZgaspa4Zxr7EP7EAA4maMHkmPC9I=;
        b=Mtcwf87cK/uzdWEbu4nmV1mHA2H3f1E91/xBGbDoJDPDkmcoKxp5ZRNDg66fNfE11+
         QoLCE/KWuIXJ/qYdHQT7XxJFRY+cTF1q3dci8tO05EtzWobhFBQ62ynwIMtH1iqKBdDx
         le6FA8P1789JvqwRuIaDKhfsicrVP/9DAcz+7OlweCmQB5OGWoMyD+7r7lnxfEMDQzb/
         vJBk0dD6DnKcxLUwXtWI56KIp2ewca0+LwBOaWU+Joa3d4ZW9rprh1Gv9O1lxvB5twWB
         gaAWYpZ3cUfN1c2QoHqRdC+tzex/8Z/9tvQ4hsi6gLtjaaE+DrgNnAg7ek73JBo1QQDZ
         yIPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796045334; x=1796650134;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eCRImD1gjfvlI1mZgaspa4Zxr7EP7EAA4maMHkmPC9I=;
        b=es7t4MdoAAh8Rj5TIBZst21pj4LcUIVr15argqGb8k3VHxL+TB7CnJfcBUNgH916W8
         KX0JKAQDxjov0Oswe+tFoI6fDjbg0KEPA4sXdgDSmkqghq63QrQkzcE25a6RgwVyRwZX
         PsnNShK23a4RrLGyc7GwNZ3+q5zs/+EH9qr3EqYj7xIC67mBQG8quogV9O8GG1GYm9UV
         aoBG8WLlLDKyqCEQ6qSeKCBICpPX1Ma186a2eCcl531vImY8mnxhMx7MvQO9TBclM0hl
         33YfRYxWb4diVfGwakDnSN0L/FL9ceFjtcJKIk8jRFJbHbZu54U6/ADqIMlxMnFN0jEZ
         XnOA==
X-Forwarded-Encrypted: i=1; AL+hErHUjurHyZyrd4GhJXfJv6CYJn/UeoO1UJNwqjUb8jdqDG9IBrIAQzOctk6sToZsxmcsYsM=@lists.linux.dev
X-Gm-Message-State: APuU4Z+K1LLFQCckyvJutt8lqOpibEYE4IXe79Ma/RM8zxhSZXK3I0QI
	Q9ab3QvKThNTiD+agNQNLFft9N2UJyxUbjbSZwC1P1SYRKpFcaYy5in6
X-Gm-Gg: AZFdTZdPOwXlZnB+O8VyY09B4hkjbe0G4AGyABLOslGicd/iORXzKVTDIhuQzKI4R+P
	4TalR6GBIoDsNCCIEG1HrD0YoH44j8tAj3YsXD7CcvhyKs1c7vsp8kJeVlyI0oHV7zuI5IQKCMC
	faExGL/8ZqHdE7z3LqeAsK0PZe85IJ2X04qdruCRcB1a0Iz+ewaR+7hf8KdjMsMMm57CdjcmXQW
	HgOzTEs1gBMD2GuGOAgeQ9oeQHQDF5BqoshWI+pAPG8YDP6rsvw83vjZkYNSwPuoiv9VeIe689A
	676wOGyE3EodwN1e3R5ca9nJlGnl16b+Zez9EMiiGJLb1wpqXiVISFnDEYXpQONZM83h+d4rw7k
	wbGYjwzsUxcE1n7PkAepjV9easdJtH3pR4ChgO5Z9pBCuV2zxNjUtIru/X8reQ3NXOpCId/gJxp
	zDK4EmVG3mhqZ/U96EZfs6z7cQNOlpDuRIuBZpSzefc8/USRG7Jm1xKd9ehF9Rl+OKI/Cmljmx2
	2HCFNfKmvsefhfw/jtupHCzp4tajx8BnWJhIY2d8hcu22h/ZeCyG9laMUfi2kmnzlxAWlx4CC9R
	05NVIEEO//wnx/KwVd1Q3yczOj6WXKelMCqUy+ghty3OQdwboRPfcFXA+7n3lpdZh3ht2gbMMq4
	NFsz4sVrmdRIxGpJUv32qvecVtsTa3LVzThHg
X-Received: by 2002:a05:6000:2c09:b0:4a6:4687:2cec with SMTP id ffacd0b85a97d-4abacfea516mr65317554f8f.5.1796045333674;
        Mon, 30 Nov 2026 05:28:53 -0800 (PST)
Received: from zkzkzk-uk ([2a02:c207:3013:3986::1])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a67f204sm80743750f8f.21.2026.11.30.05.28.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 05:28:53 -0800 (PST)
From: TriplEight <pisarevden@gmail.com>
To: Arnd Bergmann <arnd@kernel.org>
Cc: Lee Jones <lee@kernel.org>,
	Mark Brown <broonie@kernel.org>,
	Shengjiu Wang <shengjiu.wang@gmail.com>,
	Shengjiu Wang <shengjiu.wang@nxp.com>,
	Hans Verkuil <hverkuil+cisco@kernel.org>,
	Linus Walleij <linusw@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	mfd@lists.linux.dev,
	linux-media@vger.kernel.org,
	linux-sound@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 03/14] mfd: remove unused si476x driver
Date: Mon, 30 Nov 2026 14:28:47 +0100
Message-ID: <20261130132847.2982114-1-pisarevden@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20260909132153.1596191-4-arnd@kernel.org>
References: <20260909132153.1596191-4-arnd@kernel.org>
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Denis Pisarev<pisarevden@gmail.com>

On Wed, Sep 09, 2026 at 03:21:40PM +0200, Arnd Bergmann wrote:
> The si476x driver was added in linux-3.9 without devicetree
> support, and has always failed the probe function in the
> absence of a si476x_platform_data definition.

I tried to disprove this and could not for mainline, but I found an
out-of-tree user that I think should be on Cc before this goes in.

Mainline: on mfd/for-mfd-next (5a9a62afea20) si476x_core_probe()
still returns -EINVAL when dev_get_platdata() is NULL. There is no
of_match_table or fwnode parsing. A DT node with compatible "si4761"
would still bind through the i2c_device_id fallback, but probe then
fails on the missing platform data. No board file, .dts or defconfig
in the tree instantiates the device.

Out of tree: NXP's BSP kernel still ships it on the i.MX6 SABRE Auto
board, in both lf-6.12.y and lf-6.18.y of github.com/nxp-imx/linux-imx:

  - drivers/mfd/si476x-i2c.c is patched to log "Using default platform
    data." and fill in defaults instead of returning -EINVAL, and to
    set of_compatible = "si476x-codec" on the codec cell;
  - imx6qdl-sabreauto.dtsi has si4763@63 (compatible = "si4761") with
    a si476x-codec child, and a sound-fm node using
    "fsl,imx-audio-si476x";
  - imx_v7_defconfig has CONFIG_MFD_SI476X_CORE=y and
    CONFIG_RADIO_SI476X=y.

The fsl-asoc-card support that this patch removes was added for that
board (77f1ff751037, "The si476x codec is used for FM radio function
on i.MX6 auto board"). Shengjiu, does NXP still need FM radio on SABRE
Auto, and would you upstream the DT support? If not, I see no
technical reason to keep the driver in mainline, and NXP would carry
it downstream.

Two small things for the next revision:

  - Documentation/.renames.txt still has
    "media/v4l-drivers/si476x admin-guide/media/si476x". With the .rst
    gone, tools/docs/gen-redirects.py warns "target does not exist" on
    every docs build. a3fb9a5bf660 (smc91c92 removal) deleted its line
    in the same commit.
  - fsl,imx-audio-si476x remains in
    Documentation/devicetree/bindings/sound/fsl-asoc-card.yaml (the
    sashiko report). No in-tree .dts uses it, but the NXP BSP does.
    Do you want to drop it in this patch or in a follow-up, depending
    on the answer above?

The patch no longer applies to for-mfd-next because of f06fa446a04c
("mfd: si476x-i2c: Cancel RDS drainer work before freeing RDS FIFO")
and mainline changes since v7.3-rc2. The only conflicts are
modify/delete in radio-si476x.c, si476x-i2c.c, si476x-core.h and
sound/soc/codecs/si476x.c, and deleting the files resolves them.

The driver keeps getting fixes while this is pending, which will also
cause cross-tree conflicts:

  - broonie/sound for-7.5 has 7b2c273dbadf ("ASoC: codecs: si476x:
    Handle hw_params return value"). git merge-tree of the rebased
    removal with sound/for-7.5 (0dc77105b79d) gives one modify/delete
    conflict in sound/soc/codecs/si476x.c; fsl-asoc-card.c merges
    cleanly.
  - Uwe's "mfd: Use named initializers for arrays of *_device_data" v5
    and Jiale Yao's "mfd: si476x: queue polling work on freezable
    workqueue" (no reply yet) both touch si476x-i2c.c.
  - The docs/zh_CN media translation series (v4) adds "si476x" to its
    driver todo list.

Build testing (compile only, no hardware): ARM imx_v6_v7_defconfig
plus MFD_SI476X_CORE=m, RADIO_SI476X=m, SND_SOC_FSL_ASOC_CARD=m,
Debian arm-linux-gnueabihf-gcc 12.2, zImage + modules + dtbs:

  before: for-mfd-next 5a9a62afea20, builds si476x-core.ko,
          radio-si476x.ko, snd-soc-si476x.ko; 0 warnings
  after:  same + this patch (rebased), 0 warnings, no Kconfig
          unmet-dependency or modpost warnings

W=1 on fsl-asoc-card.o is clean before and after (audio_map_rx keeps
a user). I did not run dt_binding_check or htmldocs; the .renames.txt
warning comes from reading the script, not from a docs build log.

Thanks,
Denis Pisarev

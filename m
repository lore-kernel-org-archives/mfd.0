Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797079998;
	b=tbG0tiu+bvbtQzdUgP760pEB0ePbwyFz9D5BKfnji9Us8eGTvFs01kraQCaoGNH7ixVV
	 EA4OaMDgJwHketAmgwtItyRwIQrWz8x6+lSA+QCV2ayYwGHPFlWJOjik69e184wleG9G2
	 D3v+vkMSgQI2SezlTrfkBR+Xdxws/vsV8hFJLDvi/7cIH7cvC19057dK/iJtuf7a7NZ0Y
	 Y1GWwasu3HvrTWQKURGCYJC0d3890VxepoNHWGTz6AvXmW6aIA8pw5jqhDNnIUV58BRoE
	 5vkdq+DfhMOemtOfJbaDvsa1K7d5Yzuzro4Qhj5Rx+dEsMIIz4XEM/1XFLDq2VBQ+jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797079998;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NNnUoVtcdN893Rege3/j74jQ56h3jWw7cy3IdzjcMYs=;
	b=ynsefVF0yAQ0LitWLwhPhcNC/uGeoxrkg6pFnBpsw904mzNyS1WYsulSWYafr8Ddm2/4
	 mGggx5FZVVVRDicRjppLjcVozQCNW5wJhC1f38h37GdHjYMEl9KCNtL/GfUF8/XA2p6FU
	 Tdo2kNYmTLo5SSqQJtMCWdPK5nLMIP4PDdVkV1x/3XWSjwuqcpfrBkKLX+VZ6AgqCrJAY
	 ONI/q4DiFhiDZ89jTSDD8k4tYG57MoyyGsz4/hauda+WTS0QEZ4gB7E+aCBHQXc9Zbpnw
	 wOupilypsU4f+tOF3ZG1dsZM19hJBmdzE0IkIImJRnyIIoM4rtckHK1JxnwhCbNOnqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gOjkowyB;
	arc=none smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A1A3606A32C
	for <mfd@lists.linux.dev>; Sat, 12 Dec 2026 12:53:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A1A3606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gOjkowyB
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fffso2027882a12.3
        for <mfd@lists.linux.dev>; Sat, 12 Dec 2026 04:53:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797079997; x=1797684797; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=NNnUoVtcdN893Rege3/j74jQ56h3jWw7cy3IdzjcMYs=;
        b=gOjkowyBvgwX8J1HxRIu3NJ35d9BOMxhETDNTw5tKYhE7xIQsf44vT6qbGBlo3QIuX
         u7cP1XevpHenlJ/WZxXwaZ38hjUwiISWYFTHx9eBtRPHdJOseaZWh78bwSOnuGTelnpa
         yfyoIQKH1ob6kbOckk3td5rpxCX5xoHuhj36OQLyS6UC0y6/CedkvT4JlUSgUqH7iJFt
         zkUHZBGnEUn4CH6hfpYzcaFBi2KjjJ7C/cJ7LL3KjcDjZ0jHsm0AHzzJXBgjKX48r6Q1
         Abjc/pQFsrrBZQDO0f7W5K0Ks6t40bnQnyBaC51W7ME9OvgL21kOk3uxn0pZePZhYa5D
         cnRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797079997; x=1797684797;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NNnUoVtcdN893Rege3/j74jQ56h3jWw7cy3IdzjcMYs=;
        b=yxOb6UMEYdyXoEF1vBqFP3OD7Kmid5WaBvWtA/YZRmd5veltbl52fbKGoFAOajPJXx
         s7C5q5CpY/ZX6RGEXnlXY3dBHQSWngq9m/i4NhG5rQfFBag4mHsKaBJ/TAAFOqbd/liU
         dyuUcfi/F8MMZK/v06rmhqooM7WWeeylj1MoObpAYNK9Ct2KWwURAv4sUjOfVhgLyErA
         8uWb+nG9T/xScM0xbitZvw8UuxPvMVVI/EE9zf7DRNmChqNb9MG2I+qLAnw7G7vpldmW
         8C1KacIFTNbHxyHZNQsdc4L5xLung/kUS3IWAkDuIMc0vjIzEIa+NkOZNN4iH6NlVmXi
         fAwQ==
X-Forwarded-Encrypted: i=1; AL+hErEpTX7VZvWFVCiwPdyyso0u8JVdhNMU0KMs+f7Wn5788h4SPvw/vJfZ8huhFOZsqLVD6nY=@lists.linux.dev
X-Gm-Message-State: AB4q+uGCJuAtN/sssTCPQwQ56nd/ddK7RSVdqmepZX8KSiiev4rzL5mH
	9I6Z50Jo7G4+rwv6y1Af7p4GvAmogbEPz4NbEYY69puBO4sNCDqoMSP9
X-Gm-Gg: AZFdTZeYlu0del42avI64Gs/wQjSg8lPR1GbcN0S6/qxeY822wpfS0saOj6lrIna/tP
	TMUzaa5YLRID4QB/51ZzGZYyzdRxCitg5snPFANyThEqvA/tXr4zQ3RoTGCkwspLOZvnPjU5cyj
	iFyAxSZwOiLrAFWr0xIU6NlKONc4zzk6bNdetZYvTh6P0evqlXK7T7DC23xWlY9Gcxc2eDWy4G0
	KljF3bS/MYOkVAyBAzQMtlgV98OWwPfyZzmlQXttcfUA81+BUU8ZzjVnQ74GZMpuqNSTd70N9g2
	i53T6VD6ayIc/VkWQ/l9UeKYayZIQuIBp3eDs5gTcc38aPC9NhSVZAFCfQ3X5sr25cKNXCknBEA
	IoxrEurs/phbbH2cC7N6MmYSIG7ntEMB6HWmPh5UccziXCasL11oQ8d7t13ORvRy+HB5R+p2ZHU
	oGIZKNtitKntRs30OcqHls4+rqCUiHr5KF32kM9Ye9GfOcV+lZAXWNRrrul+KM5MIkwq5I/b68b
	hyAhBzfoC2aGXggR8eRl7Hpsp1wl56UOIyKIZltJgfs+D+qUQhoKHd+8sr1dnL2dQA4q/XT+/E+
	eVH4A2xnkKGAtLRq37uKPjQ/aYmSsb2G3MH3fvTW5bErOjU=
X-Received: by 2002:a05:6402:4596:b0:6bc:5423:2976 with SMTP id 4fb4d7f45d1cf-6c36887845amr704396a12.2.1797079996825;
        Sat, 12 Dec 2026 04:53:16 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c40dffd12csm91793a12.27.2026.12.12.04.53.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 04:53:16 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: linux-arm-kernel@lists.infradead.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>
Cc: Linus Walleij <linusw@kernel.org>,
	Jie Feng <hjf3108@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Lee Jones <lee@kernel.org>,
	Ray Jui <ray.jui@broadcom.com>,
	Scott Branden <scott.branden@broadcom.com>,
	Russell King <linux@armlinux.org.uk>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	mfd@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [PATCH v4 0/3] ARM: bcmbca: Add BCM47622 and ASUS RT-AX56U
Date: Sat, 12 Dec 2026 13:53:08 +0100
Message-ID: <20261212125311.1494299-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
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

This adds support for the ASUS RT-AX56U router (BCM6755, BCM47622
family), based on soc/next.

Working: serial, 4 CPUs, watchdog, NAND (read-only). Reboot needs
Linus' watchdog restart patch [1], it is applied in the watchdog tree.
I tested with it. The WAN port works with my netdev series, its node
comes later.

Changes since v3:
- bindings: add RT-AX56U to the BCM47622 entry, no own BCM6755 entry
  (William). Board compatible is now "asus,rt-ax56u", "brcm,bcm6755",
  "brcm,bcmbca". Dropped Conor's Ack on this patch because of this.
- dtsi: the watchdog is its own node at 0x480 like on the other BCMBCA
  SoCs, not a child of a TWD node (Linus, William). So the brcm,twd
  binding patch is dropped, the series has 3 patches now.
- dts: reserve the PMC firmware memory, CFE loads and starts it there
- dts: add author line

[1] https://lore.kernel.org/linux-watchdog/20261015-genexis-xg6846-watchdog-reset-v1-1-9577d65223d5@kernel.org/
v3: https://lore.kernel.org/all/20261209080629.24676-1-wafgo01@gmail.com/
v2: https://lore.kernel.org/all/20261206193528.136838-1-wafgo01@gmail.com/

Wadim Mueller (3):
  dt-bindings: arm: bcmbca: Add ASUS RT-AX56U
  ARM: dts: broadcom: bcm47622: Add watchdog and MDIO
  ARM: dts: broadcom: Add ASUS RT-AX56U

 .../bindings/arm/bcm/brcm,bcmbca.yaml         |   5 +-
 arch/arm/boot/dts/broadcom/Makefile           |   1 +
 arch/arm/boot/dts/broadcom/bcm47622.dtsi      |  13 ++
 .../dts/broadcom/bcm6755-asus-rt-ax56u.dts    | 150 ++++++++++++++++++
 4 files changed, 168 insertions(+), 1 deletion(-)
 create mode 100644 arch/arm/boot/dts/broadcom/bcm6755-asus-rt-ax56u.dts


base-commit: 7e987df82b4e02d4c742dfdf4185593cc0536302
-- 
2.56.1


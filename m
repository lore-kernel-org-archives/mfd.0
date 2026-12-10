Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914819;
	b=5Qu/5Q2NabTns5pMZvIOkjq3FtqokXuh/y7pISkb16lMf/vMq6axjSVB7TRlp3iu81jl
	 M0e1Z9c1phvCf1K8jL15Jyg1hjPAhvf4yPLOlTh2CRx0oO24L80TNhDBmzhdCkPWCdQhv
	 UjO9/l9a9yTtd7Pz1u8ZbzqYKRKkSbSjcLTlI/eiqW3Z35Wrb6IemHndukrTQ0S0CyIxV
	 WGuy1ls/a0opzpX0Z9CYTFq83/NbjK1Zd6QhSVQLQxo1gAOC4Pl5UlwLtioRtTvOsPHuR
	 3Przgy3hf8ExS8rFIFPBSMyzM4PfGb07+8ljP3vw2dUfXdgNlNZ+Wl77KpiR8u80zMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914819;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=sHIobdeydt8PgoghMbKPPgneSG7MJ0tgnE61eXHOxWc=;
	b=I4Qqz1Lx8tcsRjDQOGLpskqzRHgKQ4criXnuLG3dKFmPSutpMJ5GQuvnGaEjSByyzVEb
	 9iR4cfdp1k60xKYEGfTfA58hsYSgXRpYXZbSXLfhCYTvoWynEK+5BAEF4cZIW9zixcahR
	 rV+PpEUhMWPxBukuQn5O5y8Elw9oZ+FiRUnWxxzYjThEddauKBVrxxiKIFfWzKEP7vQRB
	 KI92pb4p81lrjX7RaAbB6iw+FabbaGLBSkeWye2qpXW1mIIw1DRL5wSk7mOUxjNNzKtm6
	 LJFqx3vedYw9UNiA7fpLOk4VPeZ+0jvCC4knNMKf233Jmfug0mjkR3Ti/ED2GDNoKeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BCYdWZGI;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6EF660A381A
	for <mfd@lists.linux.dev>; Thu, 10 Dec 2026 15:00:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6EF660A381A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BCYdWZGI
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b40f4d4b5dso323473a91.1
        for <mfd@lists.linux.dev>; Thu, 10 Dec 2026 07:00:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796914818; x=1797519618; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=sHIobdeydt8PgoghMbKPPgneSG7MJ0tgnE61eXHOxWc=;
        b=BCYdWZGImAI/y2jiB7FAJRwVaShjGKlkF6OBrQ4JRt/ycaGEwwpgoFUf3urgK7R7NL
         DcbhojvHms93XScQ4AHRhdC3IcoH9AfRjgrYxWWpv+arutpQNYzYB6RyFvrZwtVflxS1
         U3nPwVK9QzoLOzc/a+QVzuSC6+p6SJTyd6AZapV/96Mimx0/8GljO8ahDDCeBf7Ocjy2
         ZPJIB69CV0eHyliocqtfdf8EQdDiec/QI3Y24ZIF2D0qHPVYPaiPJbbY/++Kd5rB3hPG
         oCDWkaSOySW7kqtSo2RKhIUPuEfaTM6+/IwZkIOMxz7Y2m91W3rvSjnvDh6oI/Ybx1i/
         lX5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796914818; x=1797519618;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sHIobdeydt8PgoghMbKPPgneSG7MJ0tgnE61eXHOxWc=;
        b=Vb3cTxpaEMunp+aTUD5Oiw4m0QDaNrT6V5DlK6MZjIM+vEvDbwCXgzJQNA3BirdU3H
         h26Vpso2VsjIiq2M1W91vnip5P/EjiNJjWOL4tbpShTh/WdJmdnrJohnCk2zrAptiY83
         6XgKb9QAy2ICno6P2gE+6+1ZwZTu8qJXcwO4Ubh+mOmXf9wNriTZNjxapW3/kmbdE2bz
         zeEvLJzMzdR08Oy6m+08Gv83Jl3q+hPTkilgyOMyihXC2JeM/Xeb/QyhDwoDR5O7ylcl
         k4EhEbvSB08dS3fzqjEjhTBSZYSNsdQ34bDM49GfxTNN4HoKKXZni4r7692k6quOzSEP
         mg4A==
X-Gm-Message-State: AB4q+uFMbBiSlnLqKQuirmaD7is3CN3xegHmF/ciJKL+0RtEwNGsJcZ/
	MiBrciFjeroeK1Xn+SFPLyd6oZTBZ31NAp9oNXqlPAocZ6gwDYFn+23t
X-Gm-Gg: AZFdTZfQ8pu0YKdnkhPYUqo6ploqutUJnaBGQM7xlzpN3BqyrGiYH9XXbgs+pGnoqOM
	pKLkBiiMfHC4QfbePKNHrsPl1ARRLcK1ln+liSmyJHQ5KtFDJixTh1LRC1HupPkU7fI6X3Cmfsn
	bj25d0wsFiqg1mWIWNUJBRQxtFwBpkhzcGUEyFPN+DuRbqzwuUdLjdllNMMsKRrrugJ4MvWbMcN
	6Oeza0FomL1yU3ujDvL/Z1LYcBwAj3huVfbr6DOEDlP0UjyQXMFVDq1t8yvarf8EzqAMB0GrWF5
	cn7UNvpIJ/qCv0ihTnJE7ypE71G37yPFZ+upeHgFRdsp485Em/8AtN+J013kbCYIpyBZ/iYB5rd
	WWdchN7xzOpwJO90Op5UQqouIuVKPfvdZoZmDq43fo9EzHIGWCZt+fpdqVB7jy2jYtzez9uXpIW
	w4OyHeVvUPvGAcNwE1mYW1y7i71krSgCdk5GGcjA4ALDOgiJS+vW24JmadwnDNwHCo0AN5Uyv1m
	zEawC4QWiNY9OLD0nsxkaSSuLcrJSymas+kM3iHQlm4+U7sD7VmhHmKxsem7nDCnn2UPMm8jRmv
	K0GhfZL2IVrYul3J9+r9MeNE8DTVD01uYN1rItmIazhYqu7M24mSa+TQh/kkduJGkG6QctjiTYo
	S8OT+ZEto/qHM9jC/kr4/H++91JMq3dHeutU1LG0n
X-Received: by 2002:a17:90b:5646:b0:3b0:99f8:eba8 with SMTP id 98e67ed59e1d1-3b86f3b71famr6790900a91.66.1796914816624;
        Thu, 10 Dec 2026 07:00:16 -0800 (PST)
Received: from arch.localdomain (ec2-18-162-110-22.ap-east-1.compute.amazonaws.com. [18.162.110.22])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8a05273b4sm3782502a91.6.2026.12.10.07.00.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 07:00:16 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: mfd@lists.linux.dev,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>
Subject: [PATCH v2 0/8] mfd: bq257xx: Add support for the Southchip SC8886S
Date: Thu, 10 Dec 2026 22:59:55 +0800
Message-ID: <20261210150003.853955-1-jerrysteve1101@gmail.com>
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

The SC8886S is register-compatible with the TI BQ25703A battery charger,
though some registers differ. Its charge voltage DAC is 12 bits at 8 mV
per LSB instead of 11 bits at 16 mV, and its OTG voltage DAC has a wider
range with an extra range-select bit.

The first two patches add the Southchip vendor prefix and the DT binding.
Patch 3 adds the register and type definitions shared by the sub-drivers.
Patches 4 and 5 add the part-specific charger and regulator support.
Patch 6 adds the MFD support, including a manufacturer/device ID check so
the SC8886S can be told apart from the BQ25703A. The last two patches add
platform device ID tables so the sub-devices are auto-loaded.

Changes in v2:
- Report the OTG output voltage through .get_voltage instead of mapping
  it to a regulator selector.
- Keep the current OTG voltage range where possible, and order the range
  and DAC writes so changing it cannot overshoot VBUS.
- Document that raising the shared maximum voltage does not affect the
  other devices, as each supported compatible defines its own range.
- Add the Acked-by tags from Conor Dooley to the dt-bindings patches.
- Add Fixes and Cc: stable tags to the platform device ID table patches.
- Link to v1: https://lore.kernel.org/all/20261208150146.591931-1-jerrysteve1101@gmail.com/

Link: https://www.southchip.com/next/tool-file/0b4d6e2e-4867-4dde-bba7-4eb980a4929f?filename=SC8886S_datasheet_v1.2.0_en.pdf

Jun Yan (8):
  dt-bindings: vendor-prefixes: Add Southchip prefix
  dt-bindings: mfd: bq25703a: Add Southchip SC8886S
  mfd: bq257xx: Add SC8886S register and type definitions
  power: supply: bq257xx: Add SC8886S support
  regulator: bq257xx: Add SC8886S OTG voltage range support
  mfd: bq257xx: Add support for Southchip SC8886S
  power: supply: bq257xx: Add platform device ID table
  regulator: bq257xx: Add platform device ID table

 .../devicetree/bindings/mfd/ti,bq25703a.yaml  |  31 ++-
 .../devicetree/bindings/vendor-prefixes.yaml  |   2 +
 drivers/mfd/bq257xx.c                         |  42 ++++
 drivers/power/supply/bq257xx_charger.c        |  74 ++++++-
 drivers/regulator/bq257xx-regulator.c         | 183 +++++++++++++++++-
 include/linux/mfd/bq257xx.h                   |  23 +++
 6 files changed, 351 insertions(+), 4 deletions(-)


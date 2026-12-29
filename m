Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798524020;
	b=qpUaHdjjUQ772JtG0zxUhYygN1fsVHHG6fUiJI3y0IG7RSWRTQzmTtSZwmsdVnKEcIP3
	 /j1DzLg366UUmCmTMY/ml2qXB5u/blzeUtoAMOpAcsmLEXCu1qKc74Nny/9qffXdYefxn
	 zkuL/go6aja9C0Wtp8koohmKj4OQkbjvgti4ttz9fZWheaY3dIiJjk+J0EprfRidh2zDv
	 t5HFN1Eu3QKMD6RNnwCMBY8cMyFQHsclDwhtKXYaAdiy6yXlpxXsApjvfrtx2bc3RzAc/
	 QIkrMevSyOlBchWIHa2WeSBHvBuAonmG2QQre/ftzitdA1Hs4s4Weak9GC4ffLeNbuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798524020;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hBWuE1UTH0GlIqJFeLfL0x1eVBc3bUXvr9qN6iviy5M=;
	b=GHN7t1u9bmCia2qClC8adCnDmhE/8xAW10CBAAl82Mv8LG1a5fn2LA3S+Q6V57df0kiH
	 CQeug7wgtAZ4idAKuqroSPMQi+m/JMX5hR9/xkiY3u2MZo8m3VHrppSWinjOZINpqaKY3
	 zyLho0+iEqYZ8qsyXIEAEv9pfzzETmI1ZzoOiDBy+uBKqUe3iL3qVWm0EhBCRsKaEyo6e
	 l83dmRb01V4Vg0yY8KLDdNrDhzK0iW1TlOjLHouEm1EvenrDr/D+fIIfYx3cCCCldejf4
	 7ZMm2aMJPUc1TpCac/rC/XjGUSVF7Dk9x/bUVKFi6RZXbYqWxhumn8IZqVtjwbxT4wA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QsK9Si7j;
	arc=none smtp.remote-ip=209.85.161.53
Received: from mail-oo1-f53.google.com (mail-oo1-f53.google.com [209.85.161.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7521D606A330
	for <mfd@lists.linux.dev>; Tue, 29 Dec 2026 06:00:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7521D606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QsK9Si7j
Received: by mail-oo1-f53.google.com with SMTP id 006d021491bc7-73d0b393271so3360502eaf.1
        for <mfd@lists.linux.dev>; Mon, 28 Dec 2026 22:00:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798524019; x=1799128819; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hBWuE1UTH0GlIqJFeLfL0x1eVBc3bUXvr9qN6iviy5M=;
        b=QsK9Si7jznGPOn/lv7s0cK/GskWuIomr622AQfTJu/8ev5YVQ/9KTMedqZceqxx+tm
         m+nH0RnWTR+mSZSk0kPxUqbPJAl9tNQutOgxtzvwPqJlypUvy+YFRe8oUntZdZK8scqu
         qrpvxIrku8FFjupAXGcb++ZGB4Otb/VTbAaiOIsQg5ayecEiU3PSvYosnQzjOwvMAl3w
         Y7YXhNoLpMsS1TeRYAjv1DxXkcDvl4hBY2GJ+aDtq1nqCBmBDyE2SdMElJLUJk1TIO3T
         nHs5jvdm7e8i6tFG4ARD/i7FWS6ub4Jda1Nv0bkj8UNdpNuPDQyfgqkh2Tut3tR5qtAe
         zn+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798524019; x=1799128819;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hBWuE1UTH0GlIqJFeLfL0x1eVBc3bUXvr9qN6iviy5M=;
        b=oxL1CJJtgNDoEom2yZ5Tb+15QlG8eHvy7UQHkmsX7ozkgtwpzPGwN/x7Q728Jkz4Nv
         5KSuwnorSBY5vCHCADolMlFgDIsoVbnY4GOvHKRbx92TsibrcPcyPUHHKxENNzlqVa5d
         yNVq4VlxO3tiW7se/q4vfJSFXmD7fHh4kVG4Jvz7d3cHKbGMlPIUIs/Pi7tnAlAaVM5k
         70R1r/ncAKG1uDLa6Dn+SHl5oZ7LV4RLDefNE2XB7cSr8VLehWNTe+o2ndW9cKWfSjjQ
         XeLNl/+jJ/tEnGsoCo1E/yhnemkK105cXAf/j9xCzEd3phvw+STQk44fIYm588i05xFb
         wFkA==
X-Forwarded-Encrypted: i=1; AL+hErEZvyjWK3A9DSkwsW7rkhlYjdKl7HFmw9Do3UDwQsjc/nRTqPaQXzrLJvi6x8abrlx/2KE=@lists.linux.dev
X-Gm-Message-State: AB4q+uEIx6o/wRLxALuV1ZJH2d1OEW9cMKNhZYDDOEr6a/ifSZ6yX+H9
	3sl05EuE6MQfAsJK4grsWIHEnmv/fZr3W5hxeTIsQ82w9jxmSlF1P4Gn
X-Gm-Gg: AZFdTZfh2/Ky0rspbqy7ckU/N8eMYET6Xk8erUZmTBqWz6dT3PzN1Ne+ZDlP+rCmPcL
	E1IDznO1l7eECizZvm6NESBgLRM6XYmABXMz4bdA5FDnFqpyCIxywF9SlkIfC4ung5heORjaXg7
	2p1rhv4AK21BwdMnO6qfyQxnX9+a1tCsB6+WE3GcdRkD0J/6sK/jI/nzsB+v7501eeoTawVTlrW
	HBgDlNBtT6kmyYolsi5U77sCp6xLrgxFerZ4+kcCPEqQoZC2Jegkcpz+fz4NVklY9o4RxZxlNih
	5ZmhhXfZ2UEbEJ9ch2sNzCuxgm0xwivP5ii0LxRioS12ZkCk4nzDVMtqqTAbJQr8c/eOs7hJdwF
	5KaWN3THf6WRje6p2TfDVqyzlmZKX1WmDjqU7/dh6lE/QwItzCZkjergVWDVnBxXOpckJa3hzZ7
	VA/Lt5aiBP65lOnJEfUC8PgvZbDlV3oajLd1my+kRihviH1Dx3OXy+FD89/71e3ftCIibcpsu1d
	Z7taZ35+EhML0IAhN8Vfdfz1A2MyAmq31VIT/Q2/JU3guDYHAkMhhPr5QtClR5UNfsoUScB0R3f
	LyMmZOgp2UZTthpvGxy+6CkyDg5JUqZyFpZ5UiWzda4QQT5FFQsaFpkFrAU3OuTqa+yPa1dCB1G
	1Y/z9XNBOd2IhJX7ypjeDKHHoK/GQwoQU2e5gDSGwb2ntd2onwToFD/zRf2HWwC+lx1CQoa2bEn
	Rnl+M4krJ9rbNz
X-Received: by 2002:a05:6820:2906:b0:714:b1a7:fc04 with SMTP id 006d021491bc7-73ac8b1106fmr17490090eaf.86.1798524019400;
        Mon, 28 Dec 2026 22:00:19 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e60e175bbsm22719018eaf.2.2026.12.28.22.00.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 22:00:18 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Lee Jones <lee@kernel.org>,
	=?UTF-8?q?Jonathan=20Neusch=C3=A4fer?= <j.neuschaefer@gmx.net>
Cc: Linus Walleij <linusw@kernel.org>,
	Andreas Kemnade <andreas@kemnade.info>,
	linux-arm-kernel@lists.infradead.org,
	mfd@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH 0/4] mfd: Do not leave handlers installed after a failed probe
Date: Tue, 29 Dec 2026 05:56:20 +0000
Message-ID: <20261229060013.3907266-6-oss.patchbox@gmail.com>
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

Four MFD drivers return an error from probe() with a handler still
installed: an interrupt handler (tc3589x, db8500-prcmu) or the power-off
and restart handlers (ntxec, rn5t618). The handler then uses data that
devm has already freed, or code of an unloaded module.

The patches do not depend on each other.

An LLM helped write this letter and the reproduction tests, and run
the tests.

Patches 1, 3 and 4 were tested on next-20261221 with KASAN, on the QEMU
arm "virt" machine with test-only fake I2C devices. Patch 2 is
compile-tested only, because the driver needs a db8500 SoC. Nothing was
tested on real hardware.

Yuho Choi (4):
  mfd: tc3589x: Free the interrupt on probe failure and remove
  mfd: db8500-prcmu: Free the interrupt when the probe fails
  mfd: ntxec: Register the restart handler after the subdevices
  mfd: rn5t618: Set up the IRQ before the power-off and restart handlers

 drivers/mfd/db8500-prcmu.c |  9 ++++-----
 drivers/mfd/ntxec.c        | 18 ++++++++++--------
 drivers/mfd/rn5t618.c      |  6 +++++-
 drivers/mfd/tc3589x.c      | 11 +++++------
 4 files changed, 24 insertions(+), 20 deletions(-)


base-commit: c912c0c963de8cfd561de2f7711a06eb3a623f6c
-- 
2.56.1


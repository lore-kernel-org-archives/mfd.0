Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796318985;
	b=iGI4TZq3gcMEc2ShtYETQLhMm53Bo6I2Vo8YMbV0qVwqxOTe3cq+Um3bEgEF1ZAFzaG8
	 GDZjRj1gtylrNkrM3L7kLi2bfXQ32OzOo1gXMYLi54TjBDQzEfHv8ofiOObr2b0zs14tY
	 kmmMePdoPVZum3gQmnRkvfEv88gCedhmNbHvTiZZ5YheLbLAsGocYi+p9WQ6gQJAG69aG
	 4EEwvXeGKBAgBEXcTudW31CU++mM9AVTVWTl19modYFwsPrBeqjO2VRsZ7vLOtnswuwN/
	 ignodzePc4HQhYHJmhd8mXJUvDahQQIQYgyTV8HWxSD5cPEodpflhSnFbtGO1qlGyMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796318985;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NpTaSepXGDe6PW8eVUP0hIUnGK0mdwjSTjlfTuXDxEI=;
	b=LdKVLoRauP4+beNHwIWPCrXm2ZBpnCxpBsgSCA7aBbzp4TkFce/xtdhejcMHcgxaUgma
	 ku61hqvdMXOwMOC+uy5d+LWUWehpmp91FK6VBVjhAaaVzW+DJFf0k118HTVmlsiKu/XRd
	 xLvxUoUx4LnbhxJ64nZR7o8vecGJmJJDnWqyGnFKQuzyH7GIg6lQuYjRcoY39JJubhbJz
	 ydJVUqkw+H3dK1+mOvc7ugHUshjRe7baphJ9u3xs39kBlJDQQnWuNc8rVq4XOGYFqLQpg
	 WkoECIcbx9dxc8/5PxSk5hWhGRyRaFICyKdpVRFVfCPsiBkfwVV2E+/BPuy7C0Lh17g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yWE93atc;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB0C2606A322
	for <mfd@lists.linux.dev>; Thu,  3 Dec 2026 17:29:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB0C2606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yWE93atc
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f1b2d7ffa9so542865ad.3
        for <mfd@lists.linux.dev>; Thu, 03 Dec 2026 09:29:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796318984; x=1796923784; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=NpTaSepXGDe6PW8eVUP0hIUnGK0mdwjSTjlfTuXDxEI=;
        b=yWE93atc04iEQeB2etBuFx1jftKwqxh9wGfP3aLG9wGAYI36yO6vaDABZkv2zRsnki
         kcQopQKtneCjvTGNfj7VGmD5Q3GcKqu2V0e99RSNMDhpysiH4tGT0S+pzkeXG+LhDi0Y
         D/x5Zilv1jzD12PktUlSAs/endWK7WWxFl+bOk4cr80W7+fQ9TrrAp+XASQ86eFES7zk
         be0CyZ8wcMg2zfeYgMqVm61GfeKf60Sjy7E9PXh/9PtRzLq55ONSdVEUGqZ7Osgg5EHV
         HEYxs5Sbe3M0vejo2iZlFWTOmJecsho8SjD6pSrKJ0xLSOkobogcM98URDfh7A1FEW4w
         3RWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796318984; x=1796923784;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NpTaSepXGDe6PW8eVUP0hIUnGK0mdwjSTjlfTuXDxEI=;
        b=C8Uv35XWqEELweZnPRHhz+es6141QaWU/tfh3pjtDtMaFoo3wd13dKcbHLVuWYYeyz
         INk2B+RtbrKs9y+HHu3Hd2C11SH//rEJmewNlnYAjI6ZL+EbbFQxexo+s15IxZQcc1X4
         fD90yhWTTGNuD3Zm6ORtVPeobW0KMhqsjyubPJ0Br/JQzj19oYLppraj+yZfYFipEEw/
         rY2MT7LzCTaOqbkpqAVa2OCV5NTiHcJS4H1UO/6eZE2dzzXCJRidTHPYtCfTM0LGRPun
         ueQQSMlhwLN1d5k4bGYEFEPo3iDCvm8hkx95ZTTwQ6U3Q7qsLELVW5acxkboU/WV5OGw
         u62Q==
X-Forwarded-Encrypted: i=1; AL+hErEfWvMMaeDIfLYwdfBchGgACrIDsPkkSmRUXn9O+9pX40+lVRt7aXxXHabqiehpqMmSMDg=@lists.linux.dev
X-Gm-Message-State: APuU4Z9gtu2w/+js0acodrUOYxR+DdoCBakFunUnhlAkow8C37qwIBFl
	o8o8l4BuqhuHlxAaBXNOrVJ2HMZQSh83//MVuZtVh+iJ3OWWiUHYM04=
X-Gm-Gg: AZFdTZfrTHJA4+bQX41ukk7gmdbBchgKJv8YtzOtJibRrtLKzBmIj7JAaJgL8veTf/N
	MYvfmdO+mty4MfLgWPa90907Lfg/ka3mZZh7toASmYX+DCXoFn9ykbzqGWHxRB35c19cMJ2kDiF
	Uc/++ssQP4gMajA4LApfgfSNWJujaquvVPOtKSfhEsRuNbo7DWzi8HnFaeFi+lVemlqnV5L0oA7
	TdR1JYXoUlDPb0a2av3GfXGrrveTYi3SKqReM+EARchLXbS0AS28tGk2dSwXL6n7hVPjLJkIYN3
	TFh0cXMckxDjn85DoZ3opXHAjoMaFLbhCJ3O+T38lS1BjOuABO1d/Ngmdb21Auu+k8qnPb5QjTA
	u/AJ6AuQqXUi3wAsQvWiuGboSkqLpcQSzSxFKDtSFgJgYqQKSC46Bzi61s4idyxvwJeEJbDCQ2W
	gg0sNPb29u6Pn1tELUj3nkA3JQW26YKPOEicMSMIjD4MBEoGzUtV3byVo6JBDPqB/M/Z+TaGPPn
	WlXVC9qArlbSAaQAqzz28NToxsnJ49O79NaB4UeC7HyaZmFphjUOklkMDRF10m23EoneCIeFBaj
	w9Q7hKCYlLXjhAytC3z7tB/AWcqUfgPH7Hz1whrYTw==
X-Received: by 2002:a17:903:32c3:b0:2f0:6576:280f with SMTP id d9443c01a7336-2f065762a04mr508391665ad.19.1796318983870;
        Thu, 03 Dec 2026 09:29:43 -0800 (PST)
Received: from CONGTHANH ([2405:4802:703:8c30:8dda:609b:7346:d02d])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f0c1f42sm225040105ad.25.2026.12.03.09.29.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 09:29:42 -0800 (PST)
From: Nguyen Cong Thanh <congthanh.ml.2509@gmail.com>
To: Lee Jones <lee@kernel.org>,
	mfd@lists.linux.dev
Cc: Heiko Stuebner <heiko@sntech.de>,
	Peter Geis <pgwipeout@gmail.com>,
	Quentin Schulz <quentin.schulz@cherry.de>,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH] mfd: rk8xx-core: Leave a warm restart to the next handler
Date: Fri,  4 Dec 2026 00:29:34 +0700
Message-ID: <20261203172934.130136-1-congthanh.ml.2509@gmail.com>
X-Mailer: git-send-email 2.51.0.windows.2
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

On RK809 and RK817 the restart handler sets DEV_RST, which restarts the
PMIC. It is registered at SYS_OFF_PRIO_HIGH, ahead of the PSCI handler
(priority 129), and it runs whatever the reboot mode is.

On an RK3566 board with an RK809 this loses the log of a panic. After a
restart through this handler, by reboot or by SysRq b, /sys/fs/pstore
was empty, while the vendor kernel of the board, which restarts through
the firmware, kept its console log in the same ramoops region. Asking
for a warm restart after a panic with reboot=panic_warm does not change
that, as the handler does not look at the reboot mode.

Return NOTIFY_DONE for REBOOT_WARM, so that the next handler restarts
the system. The default mode, cold, and the other modes still restart
the PMIC.

The PMIC restart came with commit 56f216d8efbc ("mfd: rk808: Add reboot
support to rk808.c"), whose submission noted that psci-reset was not
reliable on RK356x at the time. This change keeps the PMIC as the
default and only leaves it when a warm restart is asked for.

Signed-off-by: Nguyen Cong Thanh <congthanh.ml.2509@gmail.com>
---
I used Claude to investigate the issue and draft the patch and commit
message, and Codex to review the patch.

RFC: Peter, Lee, should the driver leave a warm restart to the next
handler, given that on some boards the PMIC may be the only reliable
way to restart? The v3 notes of 56f216d8efbc said psci-reset on rk356x
was not reliable until the rk356x TF-A source was released. I have not
yet tried a warm restart on mainline TF-A: v2.16 implements SYSTEM_RESET
on rk3568 (CRU global soft reset) but not SYSTEM_RESET2, so a warm
request ends up as SYSTEM_RESET there.

REBOOT_SOFT, which the PSCI handler also turns into a warm reset when
SYSTEM_RESET2 is there, still goes through the PMIC here: only the mode
I tested changes.

Tested on v6.18.48 on an RK3566 board with an RK809, vendor BL31 v1.44,
PSCI 1.1, with an earlier version of this patch that also left
REBOOT_SOFT to the next handler (the cold and warm paths are the same
as here):

- reboot=panic_warm panic=10, panic with SysRq c, 18 times: the board
  came back 18/18. In the second run of 8, the next boot had the panic
  record (dmesg-ramoops-0) and console-ramoops-0 in pstore, 8/8. In the
  first run of 10, a bug in our userspace copy script lost the copies,
  so that run counts only for coming back.
- plain reboot (mode cold), 3 times: the board came back 3/3 and pstore
  was empty, as before.

Not measured: rail voltages, including the levels the regulators keep
across a warm restart, and which PSCI call the firmware received.
This exact version is build-tested only (arm64, W=1). It differs from
the version tested above only in no longer leaving REBOOT_SOFT to the
next handler and in the comment, so the warm and cold paths are the
ones tested.

 drivers/mfd/rk8xx-core.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/mfd/rk8xx-core.c b/drivers/mfd/rk8xx-core.c
index 058cd4ed6..c070d3337 100644
--- a/drivers/mfd/rk8xx-core.c
+++ b/drivers/mfd/rk8xx-core.c
@@ -716,6 +716,16 @@ static int rk808_restart(struct sys_off_data *data)
 	unsigned int reg, bit;
 	int ret;
 
+	/*
+	 * Restarting the PMIC is not a warm restart. A warm restart is asked
+	 * for to keep the memory content, for example the log of a panic in
+	 * a ramoops region with reboot=panic_warm, so leave it to the next
+	 * handler, such as the firmware's system reset. Every other mode
+	 * still restarts the PMIC.
+	 */
+	if (data->mode == REBOOT_WARM)
+		return NOTIFY_DONE;
+
 	switch (rk808->variant) {
 	case RK809_ID:
 	case RK817_ID:

base-commit: 93360adf279353f5518e4afdc79a67c256dd352a
-- 
2.34.1


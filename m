Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797942328;
	b=wYg4cCTzz7cOTM3X2A5uxUBRZeVkK6vTltVck32gzHrz0gCuQW7Y78oXpzWqEjtqCyLp
	 cEfs4c0CvcLjOyzCzfi4lXk2IoeAzfk4Z9Int0K9mXKWn2eK2NQDmC0Bf2apBpbnNNDjO
	 nB04aILOmmyrxTccuiw+ESzd3yMPFSMtnn9rrfvCc/PUShC7VDkJ26l9LRuOsGbcF3GJD
	 bPXueL8RYkEpbB24bSvzh/8PgABq5ujjdlEF0jKrDh+HJDyJLfUPbbtbsAjXLIcQKaPh+
	 7t1BVDPgWWLiTpQ4aZj1RvY7uYvgvgo4miZ9TW3B2W/VTSi8NaKGKYHDBK1jvCqfdzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797942328;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=bvjQ1z1ULZBYJePt3lqZz2yaa2HTSKCvEqjr2QcjdoM=;
	b=OKv8tbA5qo1vIC2jyEbpfql1LhAVsmPSOZmaa34ZwMI8NCFqYFTGg8mTvsARm0r30NfW
	 +GxdolOWZH4KnsehIx3tsrXViDVfPimsl1GmuxGezZq6402aInE2bUwDvIOsg/qUmbjU/
	 rZI+Y6TZWocYFlTuaMQhx5hvX+4IVXVJMP7N6VX2k3tgL+JZI3rvOQfO/EXYBmOv28+XI
	 VIyZBX2SEObSZX4xXq2X52tyM9sfcD0JwM88juf0q0wfloB1YotuiMiq39ZBIyFSygS1N
	 md32RA81k3qDhlEwSfKGEqYBmwKCqCXxvnQVsEj5Gy7SnGcCQKzSbslwcQRjuY08cGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=WjW8iH9u;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1EE4606A334
	for <mfd@lists.linux.dev>; Tue, 22 Dec 2026 12:25:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1EE4606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=WjW8iH9u
Received: from lgs.. (unknown [101.76.242.43])
	by smtp.qiye.163.com (Hmail) with ESMTP id 71d932c11;
	Tue, 22 Dec 2026 20:25:20 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: lee@kernel.org,
	sre@kernel.org
Cc: mfd@lists.linux.dev,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	dinghao.liu@sdu.edu.cn,
	guoshanqing@sdu.edu.cn
Subject: [PATCH v2 0/4] mfd: Release PMIC IRQ domains on teardown
Date: Tue, 22 Dec 2026 20:25:15 +0800
Message-ID: <20261222122519.1097131-1-liguangshuo@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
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
X-HM-Tid: 0aa29db69aab03a1kunme6171a6e141085
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaSh5CVkxJSk1LHU4aTx0eTVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9JVU9IWVdZFhoPEhUdFFlBWU9LSFVKS0hKTE
	1NVUpLS1VKQktLWQY+
DKIM-Signature: a=rsa-sha256;
	b=WjW8iH9unmW+1oDl8zpklVPfysVrNlLkHiMzOmCejx360akhio/rAGUj68cc4+nL9Z+ZO6av3Q424YSwIYypdAz05r1vclU0EKLgesgCJveuAcJJi5Yt+k9Kvv8R7nUHSsclTtfA0PdhwufRaOshhU3qdXu230UYoyEa/OIqyxg=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=bvjQ1z1ULZBYJePt3lqZz2yaa2HTSKCvEqjr2QcjdoM=;
	h=date:mime-version:subject:message-id:from;

The MAX8925, MAX8998 and 88PM860x MFD drivers can leave IRQ domains and
mappings registered after the underlying chip data is torn down on probe
failure or driver unbind.

Dispose of any mapped interrupts after child devices are removed and
before removing each IRQ domain. The 88PM860x battery managed IRQ fix is
split out into a preparatory patch so that child IRQs are released with
the battery device before PM8607 tears down its domain; patches 3 and 4
should therefore be applied in order.

Changes in v2:
- Declare new loop counters inside for() statements across the series.
- Check for a valid parent IRQ before allocating descriptors and
  creating legacy domains in max8925 and 88pm860x, and adjust the
  max8925_probe() hunk context to avoid checkpatch's indent warning.
- Downgrade the optional max8998->ono IRQ request failure log from
  dev_err() to dev_warn() (e.g. exynos4210-universal_c210 wires gpx2-7
  to both gpio-keys and max8998 ono).
- Split the 88pm860x_battery managed IRQ lifetime fix into its own
  preparatory patch ahead of the 88pm860x MFD teardown change, and
  clean up the PM8607 domain if requesting core_irq fails.

Compile-tested on x86_64 (COMPILE_TEST) with W=1.

Guangshuo Li (4):
  mfd: max8925: Release the IRQ domain on probe failure and removal
  mfd: max8998: Remove the IRQ domain on probe failure
  power: supply: 88pm860x_battery: Bind managed IRQs to the battery
    device
  mfd: 88pm860x: Release the PM8607 IRQ domain on removal

 drivers/mfd/88pm860x-core.c             | 33 +++++++++++++++++----
 drivers/mfd/max8925-core.c              | 38 +++++++++++++++++--------
 drivers/mfd/max8925-i2c.c               | 17 ++++++++---
 drivers/mfd/max8998-irq.c               | 24 ++++++++++++----
 drivers/mfd/max8998.c                   |  5 +++-
 drivers/power/supply/88pm860x_battery.c |  4 +--
 include/linux/mfd/88pm860x.h            |  1 +
 include/linux/mfd/max8925.h             |  1 +
 8 files changed, 93 insertions(+), 30 deletions(-)


base-commit: 64d0b2eb8742862beb59c400a33fafcf924f1165
-- 
2.43.0


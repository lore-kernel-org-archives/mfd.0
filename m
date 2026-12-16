Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797412252;
	b=F1XYYhvgGI0Ehdl4CFHivYcZaQQLPuuqGn/d4pVovGMyUMjPLo/FI61M6ah+vXuksn/0
	 bfGqgiLZQFaGm2PMSOsyh6rOMjbEnr8LMLRzyxqURF78Y2sZL3+uRCiFZZv51m4RnRCU4
	 GQj/Kc3yJ9cNFaBg+MyetgggeevIketD9a9jLmLJAB+/j2xm3033a0KsmZnB7eVodiVKr
	 tKe/AjvGO225Jj0/Lu4R5k7ELbAC+rKLXp4LXovfitXXktpYptOOVhqp8IUES09Dl6rGV
	 5EWf6Uam4JsY8G7oeVXGV5BaJiQCrwuRVWu3y2SNh0rCRT43W/4TVcLvtWCkLmmBr/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797412252;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AnCPN9rmZi9THDpdtZ8+6o+m1T3KmJ4LbdzAawRixN8=;
	b=eNe6zkyP8qmuCUHTadtUepKj5/+KrdcqkK4+ZTMWubezblxbckrhsH7vfzEtv34Z+oGp
	 foLbh3sQFILBUxgd54t6GX+iAwmmBsmtiOG9PmB1nTJ0aXWaM8DaM+qFCSRXNjwHhNdco
	 RwhWSplfw9BdtSqhh6YMhrbMin8nmlL4pGTL9TMmpDCQqM+uW0nyNQPh7UkB0XkYR5sJr
	 5S61GLPVHBsLr0DKoeSUgeFxtJTEqncOJz8hJaRhKP2whNVJNGTexzW3pPScoJyhBI9as
	 qpubcgwb0usBUxKVqQe5QBYO4RYCPtApYqKNtXB35iJcIo4SE94ZZrGS2NQTQROUgoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kjC7o+4b;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3294A606A31F
	for <mfd@lists.linux.dev>; Wed, 16 Dec 2026 09:10:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kjC7o+4b
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A8351F00936;
	Wed, 16 Dec 2026 09:10:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797412251;
	bh=AnCPN9rmZi9THDpdtZ8+6o+m1T3KmJ4LbdzAawRixN8=;
	h=From:To:Cc:Subject:Date;
	b=kjC7o+4bhJuq+8mhrIPfZKPOkADbUoT6t4HDwaWhZtV7OvUh89ahzPv/uZJfP3eyR
	 PJd//CjaaicywpoM2a4mFoRev0UnmZ3ColedPYxsnEIFvexBajMhUxul8FRvN6WqI/
	 uezD3vGNHBZrs419VRKcvounoZEBWYjuDcRAViaxm8dcERNd2Dq+XQ83S/XZfSGzpY
	 1mq+JboMY261NAVWsHwFwQx0mVT/FFwLEYHyzeR8nj+VhXcgn5OWuegVaj58RQ6RGQ
	 qGTdJ7awo+P6N/yqLd7siDecxAMy7m51HPpoB60FOm3LfnFxHFkr5utQ26Lz38c5QW
	 uI+2reHfZfMYA==
From: Geert Uytterhoeven <geert@kernel.org>
To: Lee Jones <lee@kernel.org>,
	=?UTF-8?q?J=C3=A9r=C3=A9mie=20Dautheribes?= <jeremie.dautheribes@bootlin.com>,
	Thomas Perrot <thomas.perrot@bootlin.com>
Cc: mfd@lists.linux.dev,
	Geert Uytterhoeven <geert+renesas@glider.be>
Subject: [PATCH] mfd: MFD_AAEON_MCU should depend on ARCH_MXC
Date: Wed, 16 Dec 2026 10:10:39 +0100
Message-ID: <a7f340c144fedd36e5cc13cf24d7096cc4404b3f.1797412161.git.geert+renesas@glider.be>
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

From: Geert Uytterhoeven <geert+renesas@glider.be>

The Aaeon SRG-IMX8P onboard microcontroller (MCU) is currently only
found in i.MX8M-based Standard RISC Gateways.  Hence add a dependency on
ARCH_MXC, to prevent asking the user about this functionality when
configuring a kernel without NXP i.MX SoC support.

Fixes: 001731afc45c1d8b ("mfd: aaeon: Add SRG-IMX8P MCU driver")
Signed-off-by: Geert Uytterhoeven <geert+renesas@glider.be>
---
 drivers/mfd/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/mfd/Kconfig b/drivers/mfd/Kconfig
index 86da51203dc138ba..1b9e207bf4048c21 100644
--- a/drivers/mfd/Kconfig
+++ b/drivers/mfd/Kconfig
@@ -57,6 +57,7 @@ config MFD_ALTERA_SYSMGR
 config MFD_AAEON_MCU
 	tristate "Aaeon SRG-IMX8P MCU Driver"
 	depends on I2C
+	depends on ARCH_MXC || COMPILE_TEST
 	select MFD_CORE
 	select REGMAP
 	help
-- 
2.43.0


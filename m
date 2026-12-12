Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065491;
	b=0JV0pmKrshA5bGVFK6cT7d5iHtp1Mpor+Y5HC6ri3IaIjguTZBcvXMSgc3G1vsfeVBgy
	 8YT1x3/GJFQ+NnYNqWkwr9TYjoGRvJdCGomw3hd5twgiP/S6eQSrj84R3vyZLsMANAqvI
	 VASfvfd2oJB+tyzXaPDsM8DkKcWcFHHT4k3AnKtSbFhctfJ1Wpv02EK55B2/1maeMlDV9
	 DH8AGYmxu7uD4wk+NvWG72sxwyYg4I5Q3NbUnEv8v+q6pS8vGVc6euvotvY3iENNuB40F
	 b7S/UIWfZOQjjNdSJOwBT6euT4bWE8IykZfy3J0RtN9zuZMYfE1o/mN4mCrF4wwF4pQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065491;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LkxkbbMt58oTYcQqV1pNmcgH30TTi6+268PrrY7gNCs=;
	b=UeYeE2bwxp3fSm9U9F/Cj3yeToRrJhxpvzbvBjDxweD7YSF6tz+V2pfRNuVva0q3zlBo
	 5D65YFdzYemV6BgUF4/0NhZklSl2T1kKXYNgYYve3aXy7NeG6TvttGd9O9Tflg0KaaL3u
	 2e30pfKUjAsrRXKs4ZJpjMGRqnuGL8rNx+YYunMjMTC5Ds4tJXHoWC0MpU8FcozN2XE7/
	 17KWDJhdSWOiguIxs6zuP7aWRUlQf8lKKUlkYMijDe+lonNBuJb+aU+TDAuqMoX7geB8u
	 /bxayZ038tfu2sbLe3IY4OFp5RazNXNiF3wPaMS/d6UPMR6GeGHm4XLvFNlYIzgID+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qnsvObqS;
	arc=none smtp.remote-ip=74.125.227.132
Received: from mail-pj2-f4.google.com (mail-pj2-f4.google.com [74.125.227.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 002C2606A31D
	for <mfd@lists.linux.dev>; Sat, 12 Dec 2026 08:51:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 002C2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qnsvObqS
Received: by mail-pj2-f4.google.com with SMTP id 98e67ed59e1d1-3b426133d98so583380a91.1
        for <mfd@lists.linux.dev>; Sat, 12 Dec 2026 00:51:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797065490; x=1797670290; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LkxkbbMt58oTYcQqV1pNmcgH30TTi6+268PrrY7gNCs=;
        b=qnsvObqStSG+nBfcnis7rxhuBZNs8jH9smbRbfwR39SxwVQ4LvMSotyjtGANbV4kpu
         9ACx3Q18ika0etUmo1wMxIqp0/tC4P0/VQaoF+Sa3DzF6K4ijig3FIBHks/crxMCYQJ/
         MisNWQyIVH4x/8/15Lb4AACyTkfwpb1WqZ8N6GGl1GCT0cTXF6OzcqtCtTjmLluqadJ6
         nm0Jr/MlSFE/E4Rl3PoHQYN/PeeDehsJ26k8s1Ta2N95u8BUJpcJC4pViiOxj2J5JA2H
         JDJjydq+UQmi7gA5ZwSN7LM3N5m9KfRsUQFQF1x9Tvg7+28t4QaGJJ7CayzfcVebICui
         P2Zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797065490; x=1797670290;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LkxkbbMt58oTYcQqV1pNmcgH30TTi6+268PrrY7gNCs=;
        b=r3YGq42r2sY47a2x+D31DT88v9Ai3K079XTWJ3/Al44d+qt+8FIrh6pRGvVN/3RUNi
         NI7irZoHEmSQzGFgfcblzMU7OzZ2FunQW/H5vWRyedbxZtfnTpIhwzESjQCf2/G+h5Gf
         IMS8Nd6A0FAq7dvoFbbbeOU3vD8R4W16e0ZjURw57MbK5PPeoaAvxHLq1INrupGBgeOO
         mpgMIOBe0SN0wqXBrCNFx2c3ewTEeCEZEFgC2Qzt+LAYMBxEXq9cRXsORZcL2VrvsRVd
         sJm5nCWVKGB6Czxj5dveKK3zlP19EkPOOQKQr7id7UK3gQ7wKkt3oVU29AU9w5ZkRs3e
         9W8Q==
X-Forwarded-Encrypted: i=1; AL+hErEaw3AJD02nxW1crXJ2r+CL7jGKDbbb6tOvEj7+JXSvwmuGP12XshXGKWNdqWvRvjPtiJk=@lists.linux.dev
X-Gm-Message-State: AB4q+uED+MqK0GHuEzyTWITDYM7ncJqa4QnzQSNxmfLfpVrwJWkX17bx
	mDh7f9l7OJCYWR9jbhYBt6UDWXcWjtzP8HWi5xXhhq844TPYpKObNv2A
X-Gm-Gg: AZFdTZdOhL3EV2FEKpsbotcIMpfkQLXxsvtIeYtI+SQwIvby+p8Aaf4miRQ2EIyuP8v
	v1zoe2KLwjl7bIje/BFv43E8zpU3ADOg5ifUJc/4cn+PqylhpwuiIv+xxHNkicq1Gt/FGlAhR3c
	/Y1IVHpUA3woe3vjoyZ/Z54ONM6IMGPmQmJC1vISvI5195l8Dz2p2lDx6yvolHMuPqDpPFxznWl
	XqOBcp9SJsnXgMyHswgBjC9kQTSamiMIOH7e6aDjTLJwrpozyXwu+p3+wXWBH36jvE8gwIVSTGa
	2f2mamdLARTRBFwKklLonaBOkbYHqiYMMCCMl5ggffmBCWkKmY5ZqOUoNAAQfh15Btz8OqKGacO
	TyYZfeJigMLUYuoiF2GY/L7QNhoZU/KikkC0mMHhF4x75SQz6brSjyAb2pBl5d+uKtTJjaLMTgk
	8X+oW33NsTClXAHxEDlpv2Rb72Ftzfc2CKqSO2VP/Ca/OuTv5AkwuDB9Uf+u/UFWY8Lr5gcbdjM
	6gweKkj5gYay3jbVpPWG6DtPUtBqWQtE0NiyAvLSComler3EOsljJjPBwwhqbjTBFeMqsT+eDMt
	3UJ4XdIyZCGkgy7L2XRxrR2SUKF1Quw3X9GGEcpnXVVGFrfp9wEmec+eJKv93g==
X-Received: by 2002:a17:90b:3f8f:b0:3b1:64d3:f308 with SMTP id 98e67ed59e1d1-3b8ea02d948mr223665a91.43.1797065490313;
        Sat, 12 Dec 2026 00:51:30 -0800 (PST)
Received: from shan-YTG-XXX.. ([23.151.104.235])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4ad4943ffsm1806125ad.6.2026.12.12.00.51.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 00:51:30 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: Mauro Carvalho Chehab <mchehab+huawei@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Lee Jones <lee@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-kernel@vger.kernel.org
Cc: Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	linux-rt-devel@lists.linux.dev,
	mfd@lists.linux.dev,
	baijiaju1990@gmail.com
Subject: [PATCH 0/3] Hi6421v600: Make IRQ chip access RT safe
Date: Sat, 12 Dec 2026 16:51:15 +0800
Message-ID: <20261212085118.67875-1-shanshanzhang711@gmail.com>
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

The Hi6421v600 PMIC IRQ chip callbacks run with the genirq interrupt
descriptor raw spinlock held.  A static-analysis report identified the
driver's private spinlock in that context, but source inspection shows
that the private lock is only the outermost problem: the parent regmap
and the Hisilicon SPMI controller also use sleeping spinlock_t locks on
PREEMPT_RT.

Convert the SPMI controller transfer lock to a raw spinlock, select a
raw lock for the PMIC's fast-io regmap, and replace the redundant
private driver lock in the IRQ chip with regmap_update_bits().  The
patches are ordered so the bus becomes atomic-safe before the regmap,
and the regmap becomes atomic-safe before the child IRQ chip relies on
it.

Base commit: c283b6cbdd9c ("Merge tag 'char-misc-7.4-rc7' of
git://git.kernel.org/pub/scm/linux/kernel/git/gregkh/char-misc")

ShanShanZhang (3):
  spmi: hisi-spmi-controller: Use raw spinlock
  mfd: hi6421-spmi-pmic: Use raw spinlock for regmap
  misc: hi6421v600-irq: Use regmap update bits

 drivers/mfd/hi6421-spmi-pmic.c      |  3 ++-
 drivers/misc/hi6421v600-irq.c       | 32 ++++-------------------------
 drivers/spmi/hisi-spmi-controller.c | 12 +++++------
 3 files changed, 12 insertions(+), 35 deletions(-)

-- 
2.43.0

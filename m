Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796839630;
	b=3wWUz4IWXTO53p7VoMP3V/7sxIb6xFsd8RR1BnGbUJGRyZxevxDfRF5nUh0RhKJKFmDc
	 K87PdL+wTxRdBd1QYLXU5Z1hhqBphaE+r3EiBdz0v9CW1qlh/wmQ6nNs1XUnzsRJKow+N
	 +rnwu0yA2F7Fss7/3mAe0DX1XnWal9ZUV4+M9QeY335JiWohSqvwh8NCjbZvvoyyO2677
	 94dzaTSxrmYl0CP4z165o4az/X/8jed7vKFNY/0b9VrpiFVhvmIjI665A0VuzwsUjDzsL
	 8a+9EJLTCYIWyhunScD2Jt3DG/DtIozQVRaNepKdFUMjGNLa2S29mMtcq+jupK+6oZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796839630;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zWUkZz/PHl4eAHj1RmRy3vmNBzoz01gHR+OYRIChoTc=;
	b=idJJaE/oJCPO/HRmTR6aSojfSGrLhi8w+4zsE/f6EQliUoK/hV8FOG6QNC9ReorNjMmv
	 2TQZgAH/DwRQEUig7JjiY9NedPPEqeS2mcXCmAmLTJj76P/jciIo2CHM3f6g4YdKoTCJg
	 dCaPyPC0gEvrpN/M80rtK3cUG6bLpizchM6/p5KHXQUNm8Ev0w29IPPwZD3InhGhDOWu4
	 IylB3hpeRvFgqiIOV1ROULtaBqTU4AQ/Gpql9m4mgyQQ8iHGz8RohTsk28xnCg9ZFFa38
	 r/o5GyQMXpmdAkoQMF+MK5qzCm9IfquodCtNnyF8mVlUtGmm10NgcUntcBYnqm0/MDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0b9rfNPz;
	arc=none smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA086606A31D
	for <mfd@lists.linux.dev>; Wed,  9 Dec 2026 18:07:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA086606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0b9rfNPz
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6ba1e22ff4dso1574839a12.2
        for <mfd@lists.linux.dev>; Wed, 09 Dec 2026 10:07:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796839628; x=1797444428; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zWUkZz/PHl4eAHj1RmRy3vmNBzoz01gHR+OYRIChoTc=;
        b=0b9rfNPz9ph42iJwgBl7IkjZfrIxZiIgJXxvQ+ELm5QrEs/+iHre/VZ08jCHpuNKtE
         pK0yB3Gn63zV2DMxM//t6v5KQy7ivZzH84A5+oZ45ox3YoUP6nbkzXVKTjU2Ixh3gMct
         uGHRKf//0o0KiA4JugI70ZGezU8D43ft9b7eH9lvPLRoKQmhsx9RYhFg+LG2dRijTQaq
         PalLfOfwt9tLHVxgLmUjaAtFyC2h1kIp+OVPYFtHCkzwXvUCasQTOwMbqvmWnOQ2Ibd9
         jRdyAn9xHg/ZFxJyZ4PE2FkBum28da5L6Msj+bPvE2SnVgWKa3BqrHB+XiIssYMmlXzk
         2giA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796839628; x=1797444428;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zWUkZz/PHl4eAHj1RmRy3vmNBzoz01gHR+OYRIChoTc=;
        b=NNIDnWRo1Mcq7ORGZqQdC/vAFJap8J2h6BZ0DMtX12SWzLLM4Rl8IGsiSqdjlTkWXY
         g9uYn1rJ+6OiDElAntg7CLdVkxbNGzFAj6ygjzR8c+lbBkWCvYzNtLJ1iZ0M52JF/WP9
         DPK30x0o8xwd8CERdl4vnsAIpefwTtnauNFrLH9Esj4aW8zUkIP/9BSaskn8bKN0Kt+c
         wiA0mktr83KgdplkVfjFj447w78kLcDCDEQ6Z/jKfmIJ1n2AvHHoLOrAS29yMlx1uYyT
         ARPZQd/GMGjxoP8NZhIz45tYs/UKdzB9oZMUR8dvv0oXTHjwH7Q50itoUeSMjglMRYdf
         +lWQ==
X-Forwarded-Encrypted: i=1; AL+hErH4tQMDQnNvHEWf2zTSHys2KUCaDKx/nB2UbFbRYfjtBiB8v8G9K7FA7/O1r1nKMNJWyUg=@lists.linux.dev
X-Gm-Message-State: AB4q+uGoIGL+T+33FIAUx7Jb5mUDe6V2KrluWkmWhnuR6t+pSL+1IzM/
	WFWtoXQY34VhitYUIaZZwAmDppeaIHhWhFr3ysOHDV4NOhyYzaoIxR6X
X-Gm-Gg: AZFdTZfbMOUeLhjySC95adZUp/tyv7wtBuLU/0qc5aDxf+vQjzHNZJHUlZ/cWsrV55R
	QTSg6NphoGyMWIvt5syemcTXBunFEVs6Z3O0uanNUBxhEju29jM7TRFFhOBLMX8NcIcIFuDw9sM
	95qdVLpB+MNYzreRtkxl8rlDLzq4bRS+gIukcNgZs60wZdiwJfpYJNd5GcB4WHzyQ+6Q4tvTqf7
	8fy7VOi37M3Z2rIZ5uxfoC1Zzt+oZEqRgFbnPMbFxSuG9LJ4wsYc1C4pg5aPge0diIH7Y3pStQq
	t4Eu8ndn9NfEWi2uvz1CufVoOdWSCstGGkGtT0jC1KXTfhvNsfpI52LkAfbmI/W/4vKi/38ktEQ
	iz9ed78LdFJjHBL2Ug0trJfJFe8AL2ROu411jGMSzhO+YyVbuehq144TuNTw+lBWil5m61tm6C4
	hRtDx14nmFVdHs9ClaDo0AVGvXALJ5FduWDeC0q451Y+icyyGT4KeCqDDo95E8LCUgAlTvX7/Dl
	wp2oxVHfnXwROVELRaBGGzvJJLrkDCsjH8kXYfbDEcJtiSRIkMveZ80YRt320J49SICL9McaW3V
	fVEZtAnj1DtPwY+/p0Cn3S3mBw5w2kSWA4lRBcZlUu4ENtwm337AH/JhF9qnOk4fkAnou7Sp3Bk
	XNVxu5TaYsA==
X-Received: by 2002:a05:6402:2406:b0:6b8:9d20:1371 with SMTP id 4fb4d7f45d1cf-6be65dfbd38mr2156423a12.14.1796839628008;
        Wed, 09 Dec 2026 10:07:08 -0800 (PST)
Received: from xeon ([188.163.112.66])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be6665f7a8sm885245a12.24.2026.12.09.10.07.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 10:07:06 -0800 (PST)
From: Svyatoslav Ryhel <clamor95@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Svyatoslav Ryhel <clamor95@gmail.com>
Cc: linux-kernel@vger.kernel.org,
	mfd@lists.linux.dev
Subject: [PATCH v2 0/6] mfd: max8907: for Lee
Date: Wed,  9 Dec 2026 20:06:39 +0200
Message-ID: <20261209180645.22996-1-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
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

These are all MFD related patches collected from my MAX8907 related
patchsets.

---
Changes in v2:
- rebased on top of 15908e5a31434
  (tag: next-20261209, next/master, next/HEAD)
  "Add linux-next specific files for 20261209"
---

Svyatoslav Ryhel (6):
  mfd: max8907: Remove platform_data based probing
  mfd: max8907: Switch to resource-managed versions of helpers
  mfd: max8907: Convert to use device managed poweroff handler
  mfd: max8907: Add restart handler
  mfd: max8907: Add ADC client support
  mfd: max8907: Add ADC cell

 drivers/mfd/max8907.c                 | 243 +++++++++++++++-----------
 drivers/regulator/max8907-regulator.c |   8 +-
 include/linux/mfd/max8907.h           |  57 +++++-
 3 files changed, 193 insertions(+), 115 deletions(-)


base-commit: 15908e5a31434d8e401f705a065ad534c8a6b22a
-- 
2.53.0


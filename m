Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795977921;
	b=Pvat3LfcCMbJPtfZImkxmK7L4EijJmqBZHXPcrANu3Af0a7OmG+HLYqITqtnntz8jM5H
	 PGwk5UNksVgy39Msz1HFCdZX6E7Z5TBU/hlQneTSrDxOpuoSbm1qCddLNUEe4kTmryfAw
	 sg2gyMBY34YXxaAZEJJgfU3Ep5IGuE7GA8RTOQrp31p3RHjNHFHI1t33/znIilgXXeaWD
	 GM97UzDGRVr41WNAmFY6HIyvpUSHZ18NcfxX5WZSfLcmlX0rT+N/fysfyRWKIhmFcs6HE
	 +mVew77VZgla7X4g6R+JfEYGsmZjLa86P4H5yD2oeXDZmQFGWbSgSvRzi4RIxr+pCMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795977921;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Bw2fxQs9i9ueOuUsAY9FcOn7p3khLe8Oo91XtuncmLA=;
	b=31kQ6zcOiWM90lZ7/oLzahclxIePNmE6fYWf53ye7AP6MJ4c9L+9awrkeJmGdwbDbm1p
	 tJfK5Y4US4BDjLVAeF/dvAAU7vHFP+D8U0qnn+CF4vjqE9ZYZLuzdLuQYStwwAS4Q13Yp
	 jHyz1Pi2ajSkY3nDamPc5ajwxJ8VMnnpg5MNYm+DRAGu52X/LiZqoGEdjQNXMhiIjFs77
	 owd/SUlvrKmurCA9qXut0WFcipa6eeI54S0xglsJehemTsl7DyvzTATkdaxEDoMyp6XT9
	 0HGADZv20BTjoD6tjh+Od5PJxSRID24C7nfHya45sSZLYzP85er0K9LOwfXNwFM19UQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x12OLJwi;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47DB8606A323
	for <mfd@lists.linux.dev>; Sun, 29 Nov 2026 18:45:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47DB8606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x12OLJwi
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c5126505cb3so1280788466b.0
        for <mfd@lists.linux.dev>; Sun, 29 Nov 2026 10:45:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795977920; x=1796582720; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Bw2fxQs9i9ueOuUsAY9FcOn7p3khLe8Oo91XtuncmLA=;
        b=x12OLJwieN0k9xLftO/nNf3+bgtG/fX+6cE7N2lkZ+3ihSlvTjtb9NxhRwo2/s531i
         AdsLFDpPtPJOfot4fESaJmOLQzuJvYRsV/o2MQJfzSDB9ZKFjODi8Bts+T/ZkaP4uaFD
         +2XV+DBx6B48CHscpT0olhjzP/85cl3xt1/L8SRiyr4ER4/od/o/E1Rdn7p/SPgDpXFa
         yksyNysPyAfH0sTrdQ+O+9/8BRT3IXbMlrElLZuy5UaxpVsX69nG0FAE/xH6umDf6AGN
         askDGOlpXi1Eg3A4MI10Ny9xUCUOG09YS66kLJLjcALHZldIzfz4a3gvZ5r0clDL9LIE
         3UPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795977920; x=1796582720;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Bw2fxQs9i9ueOuUsAY9FcOn7p3khLe8Oo91XtuncmLA=;
        b=RQWF1hIMAkpvIAcdeQXmSj/ybc/Bt5cILPXqZtOrR8FWGJULwt9LGB6xfielKK2K1a
         VRdFNLVv+YwRITACdQz/Ew4xQ9txISRnymfZOczPPwUGET9ZDZbOxwy9bDGX4+edaGkU
         ThH4PXo/hwWFWDOsfaB/Plw2suyoRQA2wJhBdyWCpgM7Z2jYSjcft0Wf3zvo5baDZUwg
         rqVbH8BQtaB/1/Hb5+maP5rjUysJLKyqfWAIRqpCVHkwsy3MlP7dUo+1nEZowS7+7CYW
         npbyPLboys0p7VKteBDd3VQs+a8Q7IXpZLOGSwxL9rKgLPz6ykRUUAuu+XxFOCkFTTzs
         hHKw==
X-Forwarded-Encrypted: i=1; AL+hErELtoVCZS0gq2811Iyb5egEsdmjsCbPAx1x6ZivwCdP20qosqqGOMqN2IZ8g93OOMDgYnE=@lists.linux.dev
X-Gm-Message-State: APuU4Z+9Hz/a0G1GGAHmgiyuao34cFvLuDkdDV+A3IZVJXq6cJrpzZRW
	YDgPX50XTO1srfdMJFxdz8xviMa2lwUzi0RnhBcEetY+faQeDNnGQozC
X-Gm-Gg: AZFdTZcoowcORcLg8SHrMWKSZJQoKufZTRz7GTy6yITC1jlQzFuGVDE7o5p0WmNxDr2
	XFyCyEtk1JF4tJg8vjppHylaxjdw9Or+JHcSZ/BpnwFlhrVf+6/F24blRH6br80fyVrKQEMj7tC
	/eToDEnVloiEYHVxq9hrOnpd6KkcSP6ZtAvoiUI7MXN9MoolUoGB1sGeIpfq/zW5wX1wPrQrXTT
	fPdenxmRTGZngDa8K6xwBNSSFPQGuMnDCkMjQJs6uD81Zaw8kcXHwnD41GwaK4ZG9vth7Z0ZCJv
	qGQhoUMSQUpHwzXIOIw8Cvh7iY9cTMfrcaUTGmFLY+e1P12V4oOrrtvfH/s+thV2lhVwtVjtrft
	xTz75hvK+tQHmkwaFsEVx+hA8flW/P4XgacxItz3c7ybhwqj5++b3+tN0A2pjik0l4QPML2E3mv
	Q9LkkOTr/dAZRkJVdP9sm9ZuZA5T0eiFz6xVDxmaBzHntAqxveiy0xZq55dRtmd3OxDNeLb1Sfx
	B9VaJNY6xD4a641PmM1fCc2CeO4hR76y7CL+fPLnG2ljZL+wYDk21RXt+XQBf+jtzx3VXiyOoyF
	o0RQXWhktHJGQ3QFlQIcyxzv8QUBei4YD/DGiFlmVfCXI1xq64/Tp6hYfLszEMELSwPKNQGBCOd
	LTLd6hHVWDA==
X-Received: by 2002:a17:907:d30c:b0:c51:b939:c993 with SMTP id a640c23a62f3a-c51b939cdb0mr1043920866b.27.1795977919589;
        Sun, 29 Nov 2026 10:45:19 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ad010a6sm1093595266b.7.2026.11.29.10.45.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 10:45:19 -0800 (PST)
From: Svyatoslav Ryhel <clamor95@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Lee Jones <lee@kernel.org>,
	Svyatoslav Ryhel <clamor95@gmail.com>
Cc: devicetree@vger.kernel.org,
	mfd@lists.linux.dev
Subject: [PATCH v1 0/3] mfd: asus-transformer-ec: Adjust TF701T and fix
Date: Sun, 29 Nov 2026 20:44:51 +0200
Message-ID: <20261129184454.183355-1-clamor95@gmail.com>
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

Add separate TF701T configuration and fix devm_kzalloc_obj() not applied.

Svyatoslav Ryhel (3):
  dt-bindings: embedded-controller: asus,tf201-ec-pad: Move TF701T EC
    into separate compatible
  mfd: asus-transformer-ec: Add separate configuration for TF701T
  mfd: asus-transformer-ec: Convert to devm_kzalloc_obj()

 .../asus,tf201-ec-pad.yaml                    |  2 +-
 drivers/mfd/asus-transformer-ec.c             | 27 +++++++++++++++++--
 2 files changed, 26 insertions(+), 3 deletions(-)

-- 
2.53.0


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796055412;
	b=L5YHnRQ2eiZyAra7G6pM6XJf9l2E7kupdhqRusm/qkttciHP5n0oQ4clGNZWhQHMXHGG
	 sbZ5MGaU9zxqaDY7ofuen6wNCH9mxU0oXUv1k2iNTiQ4/GXkfbnjFZZoe2ZaqMtPgUILS
	 ppZuDzFiwSx/kDp0yU3pzsd1WCUrtGCHdINMDE6uKpIjKgJ6OtmeqcLmrUDnzlYJU3RoG
	 TDLxTamJnoxD5NJRH+ZjSp9u1UFcad3oUEGNv5t9cfdM9zMFfG7NX+lAoo9rVs/dkRE+9
	 mvnnRiNJ3bqtjPxW5hLnpHpz7JLKXndabfW0gkKr2PnrBKFajXP8bvS6Kilef8mvgzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796055412;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=29CJMrYZRBrVsogBplkp2mtw1xpXkKC871auUc1x37Y=;
	b=GC4UzLLHQCd+QK4AAYCU+i9dwpNdBqHR4clvIobRGRjwFGC6WLLkHhVNeD3jbZ/Q+pAJ
	 +iBkOWB81unGf8cToJhjnG0awX9W08vnLWV7gg9mW2jvLwBzatgj6viYbsmi6b+zUn5je
	 cQ1gPQV3F1l5odvihZDKVFavre50g8EQfcoJxOklKXu7grucVgmLtT6KpXRX5TfXHrxS2
	 tTgeq+qNKnvRpPLciSVYBfdYA0BnvA3w/YVDbC+8IArQl7/v+dYhMGWQZfW1ur6O5nosV
	 IXVOBNJuUBHEmypRnXFpx3GbWBEGxBG2WnO3DszUfl1fpeehYj5IH363qI4fH1thO8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bxvFEJLu;
	arc=none smtp.remote-ip=209.85.208.173
Received: from mail-lj1-f173.google.com (mail-lj1-f173.google.com [209.85.208.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60E62606A32A
	for <mfd@lists.linux.dev>; Mon, 30 Nov 2026 16:16:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60E62606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bxvFEJLu
Received: by mail-lj1-f173.google.com with SMTP id 38308e7fff4ca-3ace304021eso104787411fa.2
        for <mfd@lists.linux.dev>; Mon, 30 Nov 2026 08:16:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796055410; x=1796660210; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=29CJMrYZRBrVsogBplkp2mtw1xpXkKC871auUc1x37Y=;
        b=bxvFEJLuTJ/IaYzaxGDNpG/6+obyYgPeu38R1d3pmx1GyoeX/+XQKcxZZ1ZpSMmY3u
         Xq2jVEStSoNZ3nLQGmZWUuQGpNBGdp1nzFa+5+NuQHOTlS1BavHz9h2++AZ1FA80YQpv
         UeRNnB1/PNHuIpolw6Clb5qCXDoLmKAqFW9VSsbXyVozXPEny5Cd7VBskmxaqFi0JbW8
         5Zhb9uI/bQzrjyYxvx1+YqYIwphkCKy5HRI2HIHuIZLrLZ+3CNhQRcHCWKmMHSBIJ6d4
         sAk6kanMSOuiDoUNcsz7z3S0JUsaQPzmEw3efVTno6V9hP7K/GOAFHWn8LJtcgQ0DhQX
         Wnxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796055410; x=1796660210;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=29CJMrYZRBrVsogBplkp2mtw1xpXkKC871auUc1x37Y=;
        b=lszMLp/gFfhaqGLR4QMFlvNKf5InzR/J6gBrCXrWV9/0v29yqjxu3/S9e0r0eJwlKZ
         aIOzxPLu7SAxwxD02+jBHYDrXoSjy5XErVvHttyy26VofDpFZeAoKNaYSwGAx6slWe0Q
         uPiXSgmlzrvmPqxrHz7TNcO3PVO0qMCdA+axMR2j9ZwzIqAhIyVL0pkmetWi2w62OVpq
         QdY0iTILVf1YCe/8SVe0PUOcXr5o6MuqbvmLVgdlgzUXlrbgO9UIS2dP+tvQAqkdSgri
         FsQCjbKoG+LTzyZdHSzHcQBvojc9ZxHg+b+usjwBkEGDU/fTE2dgHLMKy1wKFpfViith
         vihw==
X-Forwarded-Encrypted: i=1; AL+hErGqos0/p7U2/eXcoGMwlzu2Qe8f0arZ8QHsLJsreqHagU2du45X8rAw8mJTPDrhpAskMlg=@lists.linux.dev
X-Gm-Message-State: APuU4Z+PXD3IX1lg6ovB9v13ICRRm/5d2YQqco7PJSWBZhsciYKM0ODW
	f+kfpUCjy/2y69nUMZcjmU/0+NuZwOZCq9VAkzo6sdSK437+FoevSVlm
X-Gm-Gg: AZFdTZeA3pOjBYt4YFeN/KMYXerRxF7RgfezuZFFAy08Oh/sa2SkI1PXUapueKc+Bhl
	0kpKMUqBVcK0QlTrmTN6PhYn4UK9pFNUQScpFtB1G53vAslTVOLQCHQn/OvsTuGea+oUiUnljLm
	CRVUVTWNNB23zSbCXv+bmC+O1ZKruEBOsXaEMNUOmw77RZYfWNPzoSNRixSuPdX/FkJStlXfo5M
	uGj5ChBXobSHoj497DkgR0cR8BKr2ayAo+yFBYI5Adc0ztHoCnUDHxx+lSvsvWlVLuLKW349eXZ
	jpDUmGqZRnthgyw8KjcEBvbCnQZBqycz0YdYtnzC+A2W97Lr5dbnVISasWg3udDcxD9nUzU9IdJ
	PKmk/HJakhGjaGV5QecxCqp3nW1+3OkuwTSlXFRjPXPKar/28mJ4vX2AeG8IWcMf2hYpyJ7M3BH
	7z6a1O5O2tlME1UiryKOZRLvftx0U6vwqZiTtWnIn1+M/4yB5wAbWqeI9tOGYVuBmj7GbyZZPb1
	Fpzt9rdwzt2ut6kL81CGMgET5DQ2iGlPhSN83v+lCFspxIwmsSPzz3itN/EOhdUi5i1rr9y22p0
	zOfVSZGYeQUksvHSX9ddc6Qid530zFB15PbtTDgL44cYXdwosvQMIQbJzg0CGOe8QdrTxdLJnRA
	JfFRvTkGOpzQBu9596ul5RXGQIrhGpC54nSsEZTLWrN3KrVhLYh8MJXyPqLVBbR0GVO+y1zIp7N
	QOdJmuDwUZNFZIBlsRTs+B4wic72kqDfs=
X-Received: by 2002:a05:651c:a1ab:b0:3ab:2a19:8624 with SMTP id 38308e7fff4ca-3ae7f9b1f9emr83739731fa.5.1796055410290;
        Mon, 30 Nov 2026 08:16:50 -0800 (PST)
Received: from kompukter-Systems ([193.25.177.41])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3ae804ee572sm85462171fa.10.2026.11.30.08.16.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:16:49 -0800 (PST)
From: Andrey Derkach <gabin278@gmail.com>
To: David Heidelberg <david@ixit.cz>
Cc: Fenglin Wu <fenglin.wu@oss.qualcomm.com>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Lee Jones <lee@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Subbaraman Narayanamurthy <subbaraman.narayanamurthy@oss.qualcomm.com>,
	Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
	Casey Connolly <casey@connolly.tech>,
	linux-arm-msm@vger.kernel.org,
	linux-input@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	mfd@lists.linux.dev,
	phone-devel@vger.kernel.org
Subject: Re: [PATCH v8 3/9] Input: qcom-pmi8998-haptics - Add Qualcomm PMI8998 haptics driver
Date: Mon, 30 Nov 2026 18:16:34 +0200
Message-ID: <20261130161634.1162156-1-gabin278@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <527f2976-fdd2-41bd-8fa1-f6f155520d51@ixit.cz>
References: <20261130-qcom-pmi8998-haptics-v8-0-a64ecd72d3bb@ixit.cz> <20261130-qcom-pmi8998-haptics-v8-3-a64ecd72d3bb@ixit.cz> <20261130152157.1120287-1-gabin278@gmail.com> <527f2976-fdd2-41bd-8fa1-f6f155520d51@ixit.cz>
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

On Mon, 30 Nov 2026 17:11:33 +0100, David Heidelberg wrote:
> but maybe that applies only to the pmi8998? [1]

On PM660 that bit does not exist. The driver writes 2, but the
register reads back 0. When I write 3, it reads back 1. So PM660 can
only do 400 or 800 mA.

I don't have a PMI8998 phone. Someone with one can check it by reading
0xc052 after the driver loads.

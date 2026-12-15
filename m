Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797351064;
	b=y0bVZFawelVfazZHVvmvs/tBZ5AB8m+RLLTlhdYnnP3NUvz9pUSgwddKJHHRhPkeKWQN
	 7adE+Cj6k5PStoFhcyvOiDvefUKtpd/7uAQGlcyFEmHg4TvwS8MNJMc/R4LqZPo641Gu9
	 /piwLaVje40bcMgTLI+0fpTr8mu2bQaPBdtj0golzKAQ2tepkP4rZg5KWbCe34R+/gJkv
	 64RXree4Pt/Dk5CGISyQInCMOKlbo3W555Aso4GeHM9s5wfX3xhYgwQ2RxV7nvNW1nFde
	 C27ky4O3bITdVuwj/f41xAh9+RCxllhyoKgg4RaladpD7Ni6qrPn1Ayg5QW0D6yoKeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797351064;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=J6xIoW7YjxReQWkLL78Ng3LcP6kgTmTXrhPQzgbsp7U=;
	b=iiVX5aV6gLApla3q+UtWOCpjUDRuU8qLiDpeda1+d3M1qpMVduWofX49Lm3IftOrIHGe
	 UPO1tlEG/yrCiAu/pKsxVq7D+wsGgDVPp03uwwZzLryLNYkf9ePjwLKCkc5x1JYB5LFDg
	 xGSP36n9ZF4bmblPOW4KVk4RfcHJoCZLDhySk6td/jJGKU1bj0owisZVonn7byMPHGCLy
	 buyRPogcO1epSy/gOSBU+KsoO/+0GCA9y3xJQAbmx5zoaA2g5AasJwN4g1lE8E2Des4Xy
	 G3/XcZkSuw5hpAEMn57Fw8psDMJzlDLAp6FN5s1GS6Rc6NZo4XtPR/zFacFDpYTelOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fXMx67l0;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27D79606A68E
	for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 16:11:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27D79606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fXMx67l0
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-386bd881d39so1866886eec.1
        for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 08:11:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797351063; x=1797955863; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J6xIoW7YjxReQWkLL78Ng3LcP6kgTmTXrhPQzgbsp7U=;
        b=fXMx67l0fSxDj5/lDEW9oyZbZTO2alpEtEN1fQr6BVTT04wdP2oqJr4Aa3WGhp7Cme
         6TBfxvWIlVy8x4uie95lxD5U+2FG2GSS/DzXau9vYAmHY/UVvT2LxCQH2gj5srZyM7Ku
         KBbNlqwFlheXUj3CLF/UoR8gUwtx6Q9ivx9acOCzEY9jMnatg00E0eHph902jsJIkoKA
         IXFWWerfyaXJiAh9b4LoxRrz43S4xNqc4yxbIExARb22M9GKHCl5bFHCJlnXNDcPD6vz
         Sdt8Sx+7BTuHiOWLTmA8w/8JCoVKGobXEP4EIW/YXnLkXfdjBEAT4FFZDU0Q/B23aCCx
         +pOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797351063; x=1797955863;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=J6xIoW7YjxReQWkLL78Ng3LcP6kgTmTXrhPQzgbsp7U=;
        b=TBSSfc34QGJnwaDr+WpjwrIbDmdtq/iA5IjBp2JlakauCWdFkY9eWL7VANyNYXbM2I
         MEwm4xqeuyGwXCf3o/fjLEQBY5d8f/H/au0MiXNx/pADQMgFmSAZlKfrFT9k0x4kOyUV
         2OsGwubaV963+oiWnIiFfQ7FDY1spWFF9nGlxWCwfsTL16Ayq/JV9KjexxZO7NXzqKMt
         Iu7tcwZ0jdDLWEECY6kQEpls6BHu8ABFsRadgVELUfWjm99cZ5G2ASw9Ro4TPdKNjv3w
         RWNAgPbimiN5XFCSU/MOqoB5ozDenhIeZehsfbiNWC4+YEjlwJdHfCdh2KxYePPOLteT
         XlQw==
X-Forwarded-Encrypted: i=1; AL+hErGOhiQWQCwm6sqm/4ySWjq8mnFq+UGb+FyS+ZTMNwjoT8+ol32UW9ippg/R+JIwJ/e+lFY=@lists.linux.dev
X-Gm-Message-State: AB4q+uGGkGUY2cFz/Idk9v+tozbR5/KxhSe0XxgJP4+P4OnANnx095rl
	Rl5QA9aCPo9HdWZ66wuzeMk42ABKvnPtOKvq/wSCm2wgfNi9H6MtUUNtV87Hnprd
X-Gm-Gg: AZFdTZd+GMMfDmmgz3avKDi4eMT4lyX69Mmowp2SzwOeMNCICUHqZNvBywvjSfER+VG
	2ZL5H8zVamLoOgd3/oo9nx4/GWu3hfENnDb6hlpeajzhSHmX0uG4F8QmUjs4Px1kC0rx1GjZKDP
	SFv2iDwyIGNdaDrTiQTzz8kis/lsQ3NCaiqhBciescpz7itriSWDY3nBpLGB2qITP6ILu3xKBwt
	F5TG27lgrPbWo8SexOnB+za2BsHUyTGnKzPoq/EPNidMEI+nVjWQtBKhvgy2nMAYJ46lL/EelzJ
	crKFbhbOPOAuZg7088pLzCFtGbuNGL8fTzWtgeGpDnaa1gQRpL+kmbwf+RtChxHv/J0Nhoc99si
	o0rIddkcoLpWcGT1nHct6MNbaGEizvm4sDB5KKrUhMiS+H3JpzOCkGuQkocSzl0ob8BiHg+Utx8
	Q16ZZ3vUp6PTquOheIQbjPoNU1YfCXiRAcHKC+Qf4I9irQjk1DFdeXuq2NmMnuVLKXYAYvviJro
	pDwMKf94fH7XEnxmCYvo8qzSE2IkvzYLzTaU6ae+gz4C0/mmiGrwCqfhe0ceq1LTVn09oINYkQE
	QyHpOC1uNDDgol0aGJKpCY+aFtP5EcSsHOleh41MWNQRWFnzLbbZGvjxIzaC3XETewMZreE+QgY
	=
X-Received: by 2002:a05:7300:2215:b0:36d:3c0f:cc6f with SMTP id 5a478bee46e88-389fc803c93mr13903524eec.3.1797351063112;
        Tue, 15 Dec 2026 08:11:03 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a4bf343b5sm2060113eec.15.2026.12.15.08.11.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 08:11:01 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Jun Yan <jerrysteve1101@gmail.com>
Cc: Weihong Guan <weihong.guan@gmail.com>,
	Lee Jones <lee@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	mfd@lists.linux.dev,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v3 8/8] regulator: bq257xx: Add platform device ID table
Date: Tue, 15 Dec 2026 16:10:19 +0000
Message-ID: <20261215161023.2055073-5-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261215141210.617139-9-jerrysteve1101@gmail.com>
References: <20261215141210.617139-1-jerrysteve1101@gmail.com> <20261215141210.617139-9-jerrysteve1101@gmail.com>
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

Hi Jun,

bq257xx_regulator autoloads on the RK3588 laptop, with both
"southchip,sc8886" and "ti,bq25703a". The devicetree has no regulators
node, so only the load and the probe were tested.

Tested-by: Weihong Guan <weihong.guan@gmail.com> # SC8886, RK3588 laptop

Thanks,
Weihong

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797768379;
	b=TRri0NfhS9dRya1PTaWGENjU34L+Ln1f8zmRT4bqSBdzC6Ak7d4ZrGnaGNNv5OVPpJzm
	 vBBoghkp/dyH+bSt+LGptrWNfj0++ReSdcg8ile5ExmD2ekeF/f2ueMm6NdZOiUpZNwqu
	 bBx+rcJSt1wzw8xqV2tYYql2ZWxi34bqvCkb8DdwmPvwGvJQGCDyhtPR+F3Z2sZK386se
	 yEJc5NBA9ch0M9cMtDmrIuzvwmchVFrMaU+UAgyGOMdk/u2zmtm5TLN6oc2WM+Qtc3wrR
	 xC7QY5TdxK+kagFcKKpKVKq2MpGVA04UFvL/+6ATYuLHc3morFftmC8dFD6sDeKFtZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797768379;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kns1tFrkSkJTc8BXDcsB8Bm+Jq7NEqIkFd/tanQxxHw=;
	b=WPFLXUDgSOtthV88sgK4y5dh9MA2XLc0yWyO8sGcj7649LhAZuysOg2DlphAfaqyTIfp
	 0mAXOnVRaVJGqEZgajLA9TGnwMdOjPwXC7hc7pwZY8+rY4LAlZmZqiLsO0wDVWeeNprLc
	 1r2bYYf3T8qKN5ACCQU9R6B28KgOJpDVD3OyPK1gEViefCt1zVSzJ5eDsp2YM90k7YhRF
	 8O4qsLR+xvXAFIFO5JHc5sN6YiBlDZ1ljUFL3WNKq8iVuREzU/FTClgW2UTT1/Yd6zDpI
	 gJhhToxT/SeApjd60BppjS5BrYQK08kX4k7ReFH6k25LKWFU8aqc3sBJkhMgDSPiGBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jy9etLhH;
	arc=none smtp.remote-ip=209.85.167.54
Received: from mail-lf1-f54.google.com (mail-lf1-f54.google.com [209.85.167.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D43FC606A325
	for <mfd@lists.linux.dev>; Sun, 20 Dec 2026 12:06:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D43FC606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jy9etLhH
Received: by mail-lf1-f54.google.com with SMTP id 2adb3069b0e04-5c39f43238fso1853811e87.3
        for <mfd@lists.linux.dev>; Sun, 20 Dec 2026 04:06:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797768377; x=1798373177; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kns1tFrkSkJTc8BXDcsB8Bm+Jq7NEqIkFd/tanQxxHw=;
        b=jy9etLhH3uH3DQjnFOeoIi9yys6MkPgvxuV+kkPfM5ubOycjGvBxvwxDSagIi5zXei
         5ZLGg9QdBBRkoT1Kl5Od7+bX9Frcab2dBi349cCoVrkkXk0oGMTGxR9tOdgup7V1ji1h
         fhNTEsqJnrUGtEyEQz5ib53URUHs4xPZUF0BA3DhFvqM9XY6kZUvqjoZSNiY6Xet+xJC
         hENQDA2p0cM+4/pLdonMnLScwSkWowYx9iKAo87Yg9tFX+diAMlyAeu6caYSaJWVkbMv
         3A9L4C5kARAM4Ok6n9emJJ8d5nPQCTbRm100XzP34f4UZ32sf2twnc76MiR5mKAb7rV2
         qn2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797768377; x=1798373177;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kns1tFrkSkJTc8BXDcsB8Bm+Jq7NEqIkFd/tanQxxHw=;
        b=fACNCBTNcBnv+Z8DNlnPNJmAQTBms2Ot0fFiDEevm1Yl7BrZI0e4b38f0rKNnUSYSa
         f50HIMKneQBI5Uv5tGFpdXXH0MoK+SugEOZQKHdwmpjLXsRPn+WkmWqYaetFIulPHheh
         hIk72MBS3N8BB5jZY0j50KCOXrx5r91nFtDKMXnSY479LXRQTFnnSVmsVFvCiSSSgkkJ
         o2dzovK//bPzrtffq055Gl3+SiLhqDDUxYHztTzUztxDjo5zTR3K9THhMvDlEmyv1G/F
         SGRhl+meRuDWbdTyrOPqCGW5m9hmMIek3Gw/ORvGhAWGFrD+HK8ToCSoq87XKZIrPjG0
         2OCA==
X-Forwarded-Encrypted: i=1; AL+hErE4co/a6lTT+K+CG/IonUnt3Pne8/Wt6MtoSEFP5HOSpbuCTYd6XTeiSOtvRijeb5P26XY=@lists.linux.dev
X-Gm-Message-State: AB4q+uGO9aItLiz6xfmpMYB9i72G59bgDayi/JKxfbK/eCshRIFAlIIn
	fnA2LvP7RV8FczKaeANBAVFX+C3kXttolfktBnRCQjOLgwsWhgjaRYVZ
X-Gm-Gg: AZFdTZcJCddQfj+s4veVHjIf3I/TVRgbgn8ZHTGm0df9zU7clgXUpCcArwReZVU88vO
	2d4m9WRVeZV1Rm2iFGgQ5tfm1btcQEVbjyhFUgy9ox/bYxc+EMC+0uVUkEctHkd99QR2/JQCPdw
	iQZHjiZgqYWuIaDsDLT+BWyXZI085y3EtYS9UiLqQrDnBvC/0macpfh2Puho4gsESrJ0Vyix8Ak
	ABhw5AaYkffnOUt2uvgcTX4OKCLIVjDt2576gt5fUbxeflvyL+5JN1TyLtIR66FDyQ6gJDJFnc2
	uQ5KFbmFLY42Vp8oYe8h4D6Cd6WOaIr/FhH20aQrqrmNLJcHIpHJ2i9w+wKRPmzFzAuSbvQ1dH5
	BluIebUgLTbH3qJax5YUZbw6ISToY/ZJxMM2XD88wFacnkDMkzlVNPUEpT9NO8HNAZYET+o1NYC
	45XxpmZsEn2w0h3H9VK2OygKzBVxPMBfUn7naJrgVeAz6YBUYoLOtyufk6McJFFBzw6etglykmh
	EbUeE7exoOvrmImkhZAdCg44AqUXA9IrPyIPoaNQL1so9tDIQIJr2lNMVMR76SQCROaPQ1JAmSF
	BJHoLieOouvQpATy6VnzyrufMHoOUgOGujkxgNSkQIvzf9pKUdOZsczk8cjZ+sRPtnJx3wDuKKr
	p3+rm09XccVDkqd7fooDddyssXoE6FJ778vHMRJ02gkkuMKvtSeG7y9F2qc7jOIo4zZFb9+KMMu
	Zd4/c7zoi7wEpJR9g8NiKX1nYgI+Is0k2g3jgrbkppkj/0oW4fKMCq
X-Received: by 2002:ac2:51c9:0:b0:5be:4754:2297 with SMTP id 2adb3069b0e04-5c580a593cbmr832176e87.58.1797768376612;
        Sun, 20 Dec 2026 04:06:16 -0800 (PST)
Received: from kompukter-Systems ([193.25.177.41])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57ea1b4e4sm900429e87.80.2026.12.20.04.06.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 04:06:16 -0800 (PST)
From: Andrey Derkach <gabin278@gmail.com>
To: David Heidelberg <david@ixit.cz>
Cc: Alexey Minnekhanov <alexeymin@minlexx.ru>,
	Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Lee Jones <lee@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	phone-devel@vger.kernel.org,
	mfd@lists.linux.dev
Subject: Re: [PATCH RFC 00/12] Qualcomm Type-C support for 1st generation
Date: Sun, 20 Dec 2026 14:05:57 +0200
Message-ID: <20261220120557.3030322-1-gabin278@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20260926-typec-v1-0-31adc19f32c6@ixit.cz>
References: <20260926-typec-v1-0-31adc19f32c6@ixit.cz>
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

On Sat, Sep 26, 2026 at 02:40:19PM +0200, David Heidelberg via B4 Relay wrote:
> VBUS support will be added in a follow-up series after this one is merged.
> Supporting VBUS will likely require refactoring parts of the SMBX charger
> support, which is why it is not included here.

With your PM660 VBUS regulator from linux-next (a56804a01dee and the
pm660_vbus node, 893c94f2df6b) on top of patches 1-7 and the
start_toggling change from my previous mail, the gen1 port also works as
a source and as a DRP on the Mi 9 SE (SDM712, PM660). The board DT has
pm660_vbus at 0.5-1.5 A and a connector with power-role "dual",
try-power-role "sink", vbus-supply = <&pm660_vbus>, one source PDO of
5 V 1.5 A, and data-role "dual" with the dwc3 role switch.

- Two bus-powered USB-C hubs, one with an SR9900 and one with a CH397
  Ethernet adapter: SRC_ATTACHED, VBUS on, the hub requests the 5 V
  1.5 A PDO and Discover Identity, SVIDs and Modes complete. The phone
  is the USB host and Ethernet runs without loss (the first hub in both
  plug orientations). The second hub also shows Ra, and TCPM turned
  VCONN on.
- A flash drive on a USB-C to USB-A adapter (no PD): Rp 1.5 A, 23 MB/s
  reads.
- Unplugging while sourcing turns VBUS off at once, back to toggling.
- A charger plugged into the first hub while the phone powers it: the
  hub detaches and comes back as a source with PD 5 V 3 A, the phone
  becomes the sink and the hub's DR_Swap makes it the host again, in
  under a second. With the charger removed from either hub, the phone
  is the source again within 1.5 s.
- Booting with a bus-powered hub attached: SRC_ATTACHED 6.3 s into the
  boot.
- A power-off while sourcing stays off, and the hub's charger coming
  back powers the phone on (PON reason USB_CHG).

On the SMBX side nothing was needed here. While the OTG boost drives
VBUS, the USBIN plugin bit (INT_RT_STS bit 4) stays clear and
POWER_PATH_STATUS has no USE_USBIN, so qcom_smbx reports offline and
discharging and never reruns APSD. The regulator sets 1.5 A once at
probe. Downstream qpnp-smb2 on PM660 also starts the boost with a slow
soft start (DC_ENG_SSUPPLY_CFG2) and at 250 mA until
BOOST_SOFTSTART_DONE (OTG_WA), but neither hub nor the drive tripped
over-current without that.

One timing detail in 06/12: each source attach first goes through
Try.SNK and back, toggles once more and attaches about 0.8 s later:

  state change SRC_ATTACH_WAIT -> SNK_TRY [delayed 200 ms]
  state change SNK_TRY -> SNK_TRY_WAIT [delayed 100 ms]
  state change SNK_TRY_WAIT -> SRC_TRYWAIT [rev3 NONE_AMS]
  state change SRC_TRYWAIT -> SRC_TRYWAIT_UNATTACHED [delayed 100 ms]
  state change SRC_TRYWAIT_UNATTACHED -> SNK_UNATTACHED [rev3 NONE_AMS]
  Start toggling
  state change TOGGLING -> SRC_ATTACH_WAIT [rev3 NONE_AMS]
  state change SRC_ATTACH_WAIT -> SRC_ATTACHED [delayed 200 ms]

No CC change reaches TCPM within SRC_TRYWAIT's 100 ms. I suspect the
gen1 attach debounce (get_cc waits for TYPEC_DEBOUNCE_DONE) is longer
than that. It's harmless here, but it may matter with hardware Try.SNK
also enabled in start_toggling.

Thanks,
Andrey

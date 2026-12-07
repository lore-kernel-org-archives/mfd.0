Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.153.233
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796639786;
	b=ptB4nkTNKddV2jSBNt3Jy94qa+1EYxDV2KCgJk/jLfVRQv2iZISuaqkZqo1hBtCXCDnW
	 f1CMH36gme/KBtcGPuwZwXmxbadA+IijPDd6UGaAId79rSmK+w+vVJ8B3L9UgRqqm/gxz
	 boc/GI6RHRilb1z9krhXc//ykVxs/Ouz505pNwnjEPMi6QhrVSSmu6AElk39iEiaTLoZs
	 zhJbYdNp6FEc6WQk3T96nlmxYXkdMqJFhse53ox2mJe9he50hQV+5lYtsGYDX0h1tuqCM
	 6pkP6qbUOncv23qrLCAhy/SwmWW2GGnONo0CjNxPMTSUA0j1s7VUfFdGjFfp4DYrMVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796639786;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-Amp-Result:Received:Received:Received:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-ID:To:Subject:CC:
	 From:X-Mailer:References:In-Reply-To;
	bh=EWF31UNewNgJEgpwmnUzQsYqIOLcIxZzXXsiOiVqfws=;
	b=CNmEaSjV51RMNODVBvWJrt4tMd4i7sGe0bMfMMPzsiLEv5Zw0WWvz2a+tuKrnLhzGPjK
	 n+uFSb0zb+Tc5xhzRK6fMBmJCH4Jk74J6rHVBk10C1PMot/Nejy5O9jVg/t6jOPS7qc4y
	 ENTQstvq8hFaEOB8Hlz84WHAcNprFAAL3aPwFZP1MVHdk8AmwQ48XEC2nss8Kzf5riqE0
	 RQwZUEE0LY2yGBStfJi9TOGhxx2zf9OTDrWL0v0bNTgT6SXcrQqP/52nfRwLQ9MI0GjvP
	 aSFfeGpJAX7UUswKivMH/ZgHkW2fOwUO7iF0yEzg2zvVj10irdFuitNzoZxM47k6iaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=0TGRXeBJ;
	arc=none smtp.remote-ip=68.232.153.233
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com [68.232.153.233])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A607606A32F
	for <mfd@lists.linux.dev>; Mon,  7 Dec 2026 10:36:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A607606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=0TGRXeBJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1796639786; x=1828175786;
  h=mime-version:content-transfer-encoding:date:message-id:
   to:subject:cc:from:references:in-reply-to;
  bh=OrFZu6RVughQLNWKMLvVHUOk6B4nvCWdmOfroz4Meu4=;
  b=0TGRXeBJRhHDakqXM3KzX+kupKAnPqQDqCR7nTCt+h7JmkoP4isOSUvN
   9elIkivr8Ou45mxXe/Hy3jSR3YpRMRsC4Lns6OQlgv/AkB9NWcW7Trvqo
   FGN2P/qYTkiGSzfFkKhL8BG8OIkkBSW2ek8zuARGiOdRx0SA67tuFqeQC
   l3awRYYFsdTBrGEfxXnleCjp8kKZ8E5fyYhf+zhqXNUToJHfvGSLkWfRa
   UWeSG/vNg/U2VSINPcwOVQIA4W5N5rE3+sPruJSnyhnBzjuxcSYyJqB64
   IZJudV3V5FADXsPL0ifc5eYB3lYKHTqs6KGHyRT9uNK2KqmQYR0ZiIU8D
   w==;
X-CSE-ConnectionGUID: 1wD3Aj4vTw+jhOrpAwtOyA==
X-CSE-MsgGUID: YQytC4xsRAWW1pe2WFmefA==
X-IronPort-AV: E=Sophos;i="6.29,83,1794898800"; 
   d="scan'208";a="67553680"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa3.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 03:36:25 -0700
Received: from chn-vm-ex02.mchp-main.com (10.10.87.72) by
 chn-vm-ex2.mchp-main.com (10.10.87.31) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Mon, 7 Dec 2026 03:36:24 -0700
Received: from localhost (10.10.85.11) by chn-vm-ex02.mchp-main.com
 (10.10.85.144) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.1.2507.58 via Frontend
 Transport; Mon, 7 Dec 2026 03:36:24 -0700
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="UTF-8"
Date: Mon, 7 Dec 2026 11:36:22 +0100
Message-ID: <DNEFNDZ21EP6.1EJ4JX4RARREB@microchip.com>
To: Alexander Stein <alexander.stein@ew.tq-group.com>, Colin Foster
	<colin.foster@in-advantage.com>, Lee Jones <lee@kernel.org>,
	<UNGLinuxDriver@microchip.com>, Rob Herring <robh@kernel.org>, "Krzysztof
 Kozlowski" <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, "Richard
 Cochran" <richardcochran@gmail.com>, <netdev@vger.kernel.org>
Subject: Re: [PATCH v2 3/5] dt-bindings: mfd: Add the Microchip LAN9645x
 switch family
CC: <mfd@lists.linux.dev>, <linux-kernel@vger.kernel.org>,
	<devicetree@vger.kernel.org>, =?utf-8?q?Jens_Emil_Schulz_=C3=98stergaard?=
	<jensemil.schulzostergaard@microchip.com>
From: =?utf-8?q?Jens_Emil_Schulz_=C3=98stergaard?=
	<jensemil.schulzostergaard@microchip.com>
X-Mailer: aerc 0.21.0
References: <20261204-mfd-ocelot-add-lan9645x-support-v2-0-d0b811aebfbf@microchip.com> <20261204-mfd-ocelot-add-lan9645x-support-v2-3-d0b811aebfbf@microchip.com> <2863005.mvXUDI8C0e@steina-w>
In-Reply-To: <2863005.mvXUDI8C0e@steina-w>

Hi Alexander,

On Mon Dec 7, 2026 at 8:37 AM CET, Alexander Stein wrote:

[...]

>> +  reg:
>> +    maxItems: 1
>> +
>> +  "#address-cells":
>> +    const: 1
>> +
>> +  "#size-cells":
>> +    const: 1
>
> These switches have a nRESET pin. Should a 'reset-gpios' property added h=
ere as well?

The chips do have an nRESET pin. On the boards I have, nRESET is driven
by a reset supervisor on the board reset line, so I cannot test driving
it from a host GPIO.

I can add an optional reset-gpios, even without driver support. Support
in the driver can follow when tested, so the delay after releasing
nRESET before the first SPI access is verified.

Thanks,
Emil

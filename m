Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796423657;
	b=h7s3vPqsfhQxhq1B5cohxiLJwOlJ0UL6yeJVT451N85KLt3Y5IJuzxJCA6TD90JkTijT
	 0f8hp8OGZIx9Ouh9Spdhqb33Nt8+XDda78qpjBpaCyMez3TOWZZmOoAafKLz2BduV9i84
	 Nwrf2krO4jQtsLUx3iHD+q9gAU+wIQYMkq9460+oB4IlHhlp6tWETYKbpi4V3HOjctUe5
	 PYQkNNSzi+6vraZeIDUkmm7aExkbMafur4HQjjMp7tNLN0Ht9YukaC/6MyhhMTTIWJcFW
	 IWEf0QxOsiLFecmwiXPZDyPEY/6wRFzVRAZiYDpxSbBkiD7iTAZjrPrFmwj9dIe3q6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796423657;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=6fdh9tbBAaOhFnGX8t+eLYuJ61+2kg8wmscRXUGtsP8=;
	b=k3ajP3VWGom3PRLpxqD8qI0jRyRryMzWcegMPYbDCOWMkMR7CfuoPcYYR9RcszIfVn7T
	 dG5hlEgB9ZqHToeuqxGDKuAN1awQp+sNeDmUe2q8bGo6lCZHBe7F78r0B1NUER0s2949N
	 uKx7UF7vA+w9VRao1JqFY3bZc7ML8Vu2XvPYJP/YbXRxT2d25eyplpQHikMiuq9KjvlZ9
	 r6y0BtNP1+rQ4rcgQLzrOqKFu5f/5nDZJdJszHQGu/HNzUOj321kUDlHYWF4ogsSC7u7n
	 1nyvPaZi46ifBikDqcbdEdgpcv/e7BeZUQoOfvkXRcdcytKMEerQc34isdneK14Efeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zp79w5GL;
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C21D606A32F
	for <mfd@lists.linux.dev>; Fri,  4 Dec 2026 22:34:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C21D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zp79w5GL
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1b59dfe466bso2136164c88.1
        for <mfd@lists.linux.dev>; Fri, 04 Dec 2026 14:34:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796423656; x=1797028456; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6fdh9tbBAaOhFnGX8t+eLYuJ61+2kg8wmscRXUGtsP8=;
        b=zp79w5GLLq7fmvAf8VC4a8SP9MBfRW36UhP838NazjvNePi2URbJm9ZnYdWtWtkITj
         dvKshEbL1uFrU9KKlzC1GU1knu8czRPVkRVjZHMyKUPQfdpqkmZd4///9iM2uCg+idxY
         oF2F8juZ7qm32w/eujyCqO00KOcaKB2eKldP5xD5aAY9zokw+KINMKmAhoqpfdyUm8Af
         yEYWHBX8vZTkAoZq/wfZ2LD+3mJ09+K2SqTJDnKt50/dAyZx7rF8Z8hGNRtlD36CXuxq
         RRmTy0bYBP6kAop+yJ+KmrHAGbp3DN1q1R9GTYLBP8yWFKtFEMUZ/zZKgmC5+Uy0y/wq
         mzEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796423656; x=1797028456;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6fdh9tbBAaOhFnGX8t+eLYuJ61+2kg8wmscRXUGtsP8=;
        b=puSQJ6ys3JsAywEhTgicxlEUWy0TfP77sk6va3LqVkDUMxM3MUxtxLI5l70DjehCV8
         f+WEc8/AYsdZ8re2gbrFzeu4GGak4/Dvxs/xW2xGJ04hJYC18MenPUvMYAOJFWl9zJSe
         SKRYx5LcZzP/btP1w+CkA3T4hkbTNGIp9iZNMy8FaTzUQPZKcRoewcKT38p/nApX5EFX
         iQ8uPipJ2rsLnuXq/YUSouOVW1hlT95vlzO/7lsXYuX/5E4ry7ledWkqTVc31sDdJvel
         y+JmY1nzVjA/98Eh+FESTMstAH8WAlWN8zmkiK+FOX3DFY1+2Qj6p+7iWEvxAXvVGpFB
         tZTg==
X-Forwarded-Encrypted: i=1; AL+hErFbKp0qrvPYktZnUFncJY7dxa9G/PP150q3nRLMUpBZ9xm0PE6qbIZx9z/oSdS8jIig91w=@lists.linux.dev
X-Gm-Message-State: APuU4Z9DsfncB+OAFJrb7it6RAm6Hl6QpV8KTSwM0eFxUD9C4J0kJgjX
	bPT9Hdy4vvbfr3zs+2V6baJNWyXheM8a9MI1Na6J74fLtoCHqIPU+d/n
X-Gm-Gg: AZFdTZfhsDjSl3XfiECj7U9M/fO52ehsBFQ43QEi7UdkyIwaQ9QlCS5SGoCRrdTIyMM
	H+lGZ5vtWN62SBc16yJOmIZYKs0nQVxPg2z1830u2wa7IesSKbsIMu9B7P+FqmSs3lZgJRTIgeu
	hzSq2sbqKPE4UNUzRdiB6s5SfiPrPYScdMM84LJritBg0e1W7r3KfXdNAJsRMSrxpL+bxaOE7Ax
	GHS02ws6SNRdhfmktxwPRH7D5jcKie19/t9LSbZlCVLqs0uifn6ZfmCyjZUPmHmASbc/59Yl9QA
	j+OpN9pfM1vcfk3MXeTLsbLRim9sp4x9A6PfJokp98IIMH9J8jXAW6HvU/xVWc5FqkrVnIv+gWw
	pFBx4esNO7dBsVxa5bADDEP/n2emVRWfxqXMrnbfe45EzmZVEakRpPFUw08NGuknaherm698Ns9
	3VxDw0gw/r9dIQgnjNCoyPIdC30yvejUm1EaV+XZIXpvfEe2h6llWW+YjREKuVA1efxmYG6yFEp
	VCuzRMwrYG+GMnkngsR3Jzx2vs+pt51Z2o3njlVB90/tNOg/ULYnHIW5TktQIqbqzzNhwKFDC3h
	0lLHIGsKfs1/mdK+7rqk4yD1nJYOrlZs3BPtyahLWwdATdQAJvhzDtT3Wc28ZO5eR6JTAA==
X-Received: by 2002:a05:7023:e51:10b0:1b5:10cf:c402 with SMTP id a92af1059eb24-1b5d70cef24mr2797332c88.10.1796423656186;
        Fri, 04 Dec 2026 14:34:16 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:17a1:4895:5021:5d36])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d644171bsm10154556c88.7.2026.12.04.14.34.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 14:34:15 -0800 (PST)
Date: Fri, 4 Dec 2026 14:34:11 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Julio Cesar Martinez Cibrian <cesarcibrian.ai@gmail.com>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
	Lee Jones <lee@kernel.org>, mfd@lists.linux.dev, 
	Heikki Krogerus <heikki.krogerus@linux.intel.com>, linux-i2c@vger.kernel.org, linux-acpi@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Danilo Krummrich <dakr@kernel.org>, 
	Bartosz Golaszewski <brgl@kernel.org>, Johan Hovold <johan@kernel.org>
Subject: Re: [PATCH] mfd: core: Remove software node after unregistering
 platform device
Message-ID: <axM_hLzQYrKp9OtS@google.com>
References: <20261204181605.22364-1-cesarcibrian.ai@gmail.com>
 <axMYwoqm-MtmhL6_@ashevche-desk.local>
 <8d70cb6010e7451c7ddbbfc448abd424@gmail.com>
 <axMgrE_z6sGNbMg2@ashevche-desk.local>
 <axMh5IiENa75aWem@google.com>
 <CABvj1E2Qu-LY+kFKtDa1+fE04xgQn1cPJqNpyiAeNPN5P6GQgw@mail.gmail.com>
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CABvj1E2Qu-LY+kFKtDa1+fE04xgQn1cPJqNpyiAeNPN5P6GQgw@mail.gmail.com>

Hi Cesar,

On Fri, Dec 04, 2026 at 02:29:14PM -0800, Julio Cesar Martinez Cibrian wrote:
> Hi Andy, Dmitry,
> 
> Thanks for the guidance. I applied Dmitry's series and tested the
> plain removal reorder in mfd_remove_devices_fn() (without the v1
> shared_fwnode workaround) on top of it on my Intel LPSS /
> i2c-designware system: 10 intel-lpss + 3 i2c_designware unbind/bind
> cycles, plus the platform-device-swnode, property-entry and
> software-node-links KUnit tests. Everything passes cleanly, with no
> sysfs duplicate-filename warnings and no -EBUSY on rebind.
> 
> Dmitry, feel free to add to your series:
> 
> Tested-by: Cesar Cibrian <cesarcibrian.ai@gmail.com>
> 
> Moving device_remove_software_node() after platform_device_unregister()
> strictly depends on Dmitry's patch 1/3: without it, a shared ACPI
> primary node is left with a dangling fn->secondary, leading to a
> use-after-free on rebind. So the two must not be applied out of order.
> 
> How would you prefer to handle it? Dmitry, would you like to carry it
> as 4/4 in your v2? Otherwise I can send it separately with the hard
> dependency stated in the commit message. Lee, do you have a preference
> from the MFD side?

I think it really depends if driver core folks are OK with the series
and how Lee wants to handle this as it would become a cross-subsystem
series then.

Thanks.

-- 
Dmitry

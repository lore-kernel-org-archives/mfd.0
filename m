Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796675095;
	b=kr5q3TCm1Lf9cz2dqqASqnzOjXMXV7ZGuDgeiFBKWogPYxceLnngebJRHdPO+cmxwyjm
	 pzcsV5WDCawPd/fqYD7wno8tNFlPvNlILkH9J1AQ0nvmjUI4rSy6dNvkj1A1YwhYF0F1B
	 4NfGmvkxvH2m92XHieiNoqimM566CmS0kYlLEQ3xcrr4weOAscUVjUMaypNA8Oe/MNb9B
	 igMMa8mjxbdjnjZk8HI+BBIQ2rKwkgrRdALaxf9FYKr6y7NBdImoFmfSXIHEoFNz1M1a/
	 zjoGTGvAEgwr5+O8WQQ1yYN1u8l7nwCnp3lKmkhxz1Nx2UNcSPRLMiK3bCMplyxwYPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796675095;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=G163AoQHGfs/gQ1x4cG/X782+TLqNOvZcho2REtU08o=;
	b=e9AONvgTBVJAtkZjIdHHKD2nlZCadp31iStIyCOSlj52pOgYRTIi7LQeVSIcIUzAOYiy
	 0GZAxn9xtLI7DDEYfRaE7IsgmELF84QJRhGwFXmEbNag6Lq3AF5dIfD5egmQAVE7EwhaV
	 5dsokU2pEuAXAt3BBSztw1pYdsahDWBHArDa8IQ/Ec9bNlknDlsS8lV5RxCd6P9E+BmLy
	 lwL11WaWsnu8/LZti6VTYbzM50TbMrF1POarR7YQyLMdHFFscFsjnhscDs0upbdZrk+jz
	 fh57rzV1eF1D0FP636heyHWBZkSNxYHDvEfxSeHEKp4JcO8zAdzc8YAGMrcbXr/ZSMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dbalint.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hPZAmXAJ;
	arc=none smtp.remote-ip=209.85.208.200
Received: from mail-lj1-f200.google.com (mail-lj1-f200.google.com [209.85.208.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59F6C606A32D
	for <mfd@lists.linux.dev>; Mon,  7 Dec 2026 20:24:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59F6C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dbalint.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hPZAmXAJ
Received: by mail-lj1-f200.google.com with SMTP id 38308e7fff4ca-3adfb8938f6so14523631fa.1
        for <mfd@lists.linux.dev>; Mon, 07 Dec 2026 12:24:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796675093; x=1797279893; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=G163AoQHGfs/gQ1x4cG/X782+TLqNOvZcho2REtU08o=;
        b=hPZAmXAJmyJQCsy4yt5yMPI4n4gx8Tv59OYJ3mNII0jE47t1SY49aNFH2irFt5cYd3
         b9sRegLwE0bbWBSs60HVHmzeqDdKqRHamcG3EgIvmD54BmRsWE5bHKRSNsGiUeSmH9V1
         Zese4g88cH7kLemuvRtN8P3OownyjlACn6FqJO0HrPvrkSC7QAP7AUKJ8lbsrtcEU2/n
         zwkJ0biaic61+eciwz/Ue/kgLTFRPDCkGd9fQwnryukJbH+hLzkLaVapP6tWUuIaoVYH
         ZWYYjxMGSPpg2WlyOPKnWmF6ijrVj/Xtt5lfmPqGrvQZ8Ww9Q40ygjsMdCbsjY0GL2nz
         a1kA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796675093; x=1797279893;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G163AoQHGfs/gQ1x4cG/X782+TLqNOvZcho2REtU08o=;
        b=qYrOpkwsF0Xa0C+VdVCGUMDMCWL5k1q4NVOv0NI1MNAHr0717tvXduUFHpmvst6l3h
         y8YgHbSh5td6VdSxpb9kogkzC4KHRavsaysUtLGmbtPXoqrpzYPnqi+946Kg/b5me9tS
         Y3xTGZ1b5aEwYYZAcrhr+hW+SHEJAVLC3IGskiYmYU2frPOV7mTJjQ8sw0XshpCq5QZk
         8EvmD+tIaoaHoEkfmhXWP6dVUzCfDsDDt9+AqP53xx2Y/slr3kNhKuD/stP0n64t+gcw
         XFSYGBhm/t+fedwsAyJSjCwhLgFhNaYQe9KCLejLJ6mtqWB5lWkdtO9NzZrwqsqUw3Sx
         yF0g==
X-Forwarded-Encrypted: i=1; AL+hErFmjU5kcxXz3ArVHQdg7OfbXEGCvmkxpkd7oUqUyYZsJjXdPvPy/aZML5BGERJQ3cwKNJs=@lists.linux.dev
X-Gm-Message-State: AB4q+uFOOIStPBKhYowi7JO67/ki8vWOx+62VTwYYJC2jY9xbiXjbyhj
	djmKLDpMGDClAkrEY92aA3FlsoT14hQfdP0jAuBiFSDplXPCz7sG5P+IFbnepQeknysK5RfLfgh
	THFeSElOXAQ==
X-Received: from lfru12.prod.google.com ([2002:a05:6512:20cc:b0:5c3:a740:a9dc])
 (user=dbalint job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6512:3c95:b0:5c3:a4ef:df16
 with SMTP id 2adb3069b0e04-5c3a4efe64amr758089e87.11.1796675093526; Mon, 07
 Dec 2026 12:24:53 -0800 (PST)
Date: Mon,  7 Dec 2026 20:24:48 +0000
In-Reply-To: <axbGs0ZZAqMAOyba@tzungbi-laptop>
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261130201635.3600292-1-dbalint@google.com> <20261130201635.3600292-2-dbalint@google.com>
 <axbGs0ZZAqMAOyba@tzungbi-laptop>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261207202448.2750422-1-dbalint@google.com>
Subject: Re: [PATCH v3 1/2] iio: adc: add cros_ec_pwrmon driver
From: Daniel Balint <dbalint@google.com>
To: Tzung-Bi Shih <tzungbi@kernel.org>
Cc: Daniel Balint <dbalint@google.com>, Jonathan Cameron <jic23@kernel.org>, Lee Jones <lee@kernel.org>, 
	Benson Leung <bleung@chromium.org>, Guenter Roeck <groeck@chromium.org>, 
	Gwendal Grignou <gwendal@chromium.org>, mwojtas@google.com, linux-iio@vger.kernel.org, 
	chrome-platform@lists.linux.dev, mfd@lists.linux.dev, 
	linux-hwmon@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Mon, Dec 07, 2026 at 10:46:11PM +0800, Tzung-Bi Shih wrote:
> More of an architectural question: why does this have to rely on MKBP
> events to retrieve the data?  Couldn't the EC gather the data and return
> it in a synchronous host command response?

Hi Tzung-Bi,

Thanks for the review!

Asynchronous delivery via MKBP is mandated by the existing EC power
monitoring interface (synced in commit b57af7f8d194 ("platform/chrome:
cros_ec: Sync host command header with EC")). During the architectural
review of the EC power monitoring subsystem, it was a specific
requirement from EC firmware owners that the EC has to avoid returning
all rails synchronously from the host command handler for latency
reasons: after EC_PWRMON_LATCH refreshes the power accumulators,
reading back up to 64 channels across multiple ADCs over I2C takes
non-trivial time and would block the EC host-command task, risking
host-command timeouts and stalling unrelated EC requests. Returning
immediately from EC_PWRMON_LATCH lets the EC sample/read the latched
rails asynchronously and emit each channel via MKBP.

Since this protocol is already fixed on the EC side, the driver collects
the async MKBP events triggered by EC_PWRMON_LATCH.

> `accumulated_energy` is never reset to 0.  Is it intended?

It is intentional. It exposes a free-running cumulative energy counter
in microjoules since probe, matching standard IIO_ENERGY accumulator
semantics. This is what userspace expects as it computes deltas between
consecutive timestamped buffer frames. I can add a brief comment in v4
about this.

> Consider using `mul_u64_u64_div_u64()` to avoid any potential overflow in
> the multiplication.

Switching to mul_u64_u64_div_u64() in v4.

> `st->lock` looks redundant:
> - This handler runs in a threaded IRQ, so it won't be called concurrently.
> - `cros_ec_pwrmon_stop()` is called via devm after IIO resources have been
>   cleaned up (LIFO), so it cannot race with this handler either.

Good catch. Dropping redundant st->lock in v4.

Thanks,
Daniel

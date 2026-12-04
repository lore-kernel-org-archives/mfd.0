Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796423370;
	b=EInN1GeuzrN5X9oXEX/H/9Kcg7R9zpZL/yPzRi8QWtFeTmOBfvKWoUM0WqjQRG98bfhE
	 qrJQLeXWs8OnEsnjBr6jXOFys7VdvMJHI/v1FqzMRlNNzlOeAD0o+gliwsTHkK71Mz4BV
	 ZANEJvu9vGVLUoj64GxtHAXq1U68c1I6stBbzDfssISkZcbzoe+czt5c37D1jqS4h7QPp
	 LZeoVP24XAPK3XuaPV+p5NNkNlaZS6MjuYX6VQykqCylwF+z547Mjy/Ej7kNxGY7GWCq2
	 9DBlRi5H+VgHiZ6w0STQOAa7qRNzDkjon1Um6ZYXqT0smjEUh1szFOjU10Cu9F6U1bA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796423370;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=ttOWhxL22hVP5eRNljPmuvp4Ru+aFlhUAdStXyJ//i0=;
	b=DXdhIyu6T3quriXl0MwouyXSvhT4BUC8oed9BcoqqD06U9YQgSRSQVlusUEml2o+Ee8p
	 MkId2QglylmGbEVPRNnOnu9t3rW+AU9sdCr0eHDSfnnafbd43ebgyiFMBZDTOI+33QHyF
	 GmshPAsLNHLcTjuoOK/t5+H+rVSBU1m6sueHKniDnk8W877eRUpvi3kNC5XnxKuPclzhV
	 i+zel6wAWKU/gRqNAvZTtysMaORgFSU4mKGu5EYyVH6yoxqVHIGZ3nVkcg0UwVZeWHwLo
	 MOy/zn+F2k5dAepgiSsTcwtDaIVWnJFRAbIaOosYoyEgC8X9KYv2Krumi2rN/f49QEA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZUDInUho;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34A5D606A32C
	for <mfd@lists.linux.dev>; Fri,  4 Dec 2026 22:29:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34A5D606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZUDInUho
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c516a574bffso245919566b.3
        for <mfd@lists.linux.dev>; Fri, 04 Dec 2026 14:29:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796423368; cv=none;
        d=google.com; s=arc-20260327;
        b=Aedxdjn/VseyQziEsF14L5OEiAnXSG8+TPJURLdqWNNUV5REJdHoFBy/r6IUVXv4hO
         DnMfSCuJWaH/TYoSgtUxcJCj0o2azOOWP172I5N8lRbVgZgAJ69VR/7KKZEm9wyVoNfE
         Do3jMZE39WQeDenVaXdzghYuqugqfRQX0pUrW2MiWHyGZa39L/BuU7GRGBA2I43DjEke
         2YyYQI/zfmvYLczURh/KISqvvVuspzSBFVZMve73RSpZGSgmsfP8OmGJ2oPIHUU9fX53
         YUMRMwrM3A/Kv9JgXkhXxfHfRbmNlSNlptAJ6NFQO9PaFiqd7gIyNKSj/vn5NufSGC6k
         fJ7Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=ttOWhxL22hVP5eRNljPmuvp4Ru+aFlhUAdStXyJ//i0=;
        fh=k7L9hLXzwSuDU7JIOCLs7InM10DkKoJ/DZUV9TleynA=;
        b=IEloBucRjsTaVZvWkhIvKParSL8dWsua35o3GRba7fr0aNtnMGbr7yCnl0FNVWgyil
         WJ0NUZe1ntWauPQpf7MmwGnssDgtHGfyCdJDeoILpZ8P5+ydz/LRbiM5x7eozEb+M7EL
         8wPA86en3/WflU12t1X0+ziKGwKzxaSm8VxXaHIogSZKhS51+24tBQMK+90WjCqEqNNS
         Yx76nm7kp5KgE5ruvc9V2NPgzKWslphfZ/ukM+3lAHAfzLQgN+ECPn1rNa6V2rrM6EnE
         yjDdBiYfm+8jCGXuKbDfGJtR6CgG6ME0PC85UD5FnsS4IGyfCeW3Dz0v/msKmxNEzitd
         jLVg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796423368; x=1797028168; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ttOWhxL22hVP5eRNljPmuvp4Ru+aFlhUAdStXyJ//i0=;
        b=ZUDInUhoORKHVMgROuPnq1/XSewLE4mfh9lbnwJbfJqbsbWtVjFoU6Jw3GfVsWaly7
         v5OlllD/YNEs7fEm+iRJq31CmkItNv9dl27UkVIXEzs+fR+oMEuX9MOmU84kd8KbeNeB
         rU53IveQHsjTnkt+zLr1N338mzmgUIPW5W0wNwaBHLKRTRYWv6Vk54QtzOImYMy3e5dT
         28CLv3PuoRjrWdsbzmvo4FFXY7yi1yja+0qZYeQQmSamtjAb+Q5megyhj0K1i43v0TL+
         TStKBb8isd94TOVPxwH1+WNWwMbdbx/9l26nDO0eZKmQQ26dS8PsGkLMKAW8Xby26hT2
         T89A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796423368; x=1797028168;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ttOWhxL22hVP5eRNljPmuvp4Ru+aFlhUAdStXyJ//i0=;
        b=zUcxXVqm/sKPy0OhoWuLaRI83elgNHpblIEyFjMuvz/AqovmIwKew65DdVzleOjD0k
         kmou1d6+FO4wTqoLNuW5izgR3QZN8cPHtKDK3zIm2PPD87tjuEctSVuS/C7USmSB0P1/
         PVKqJPXg0pRKz9Vn/USzDpICg5aWKTkyyEVAfRCKamu7lCAsgWg0EFimTwTkEkkm2jyU
         1eyGBYC4mrxKRZ2PmsvxbW0M6Wxa1GmUxO3D21XAg/CYZ0kEPmrkan5qKG8F0K6tU/Pv
         X6DoLEANnR0p9lp3Hl+KaiIm6EMefFU1aVnf0SeBr5cZvovUU94VgNWBIUkEOnrduWzf
         4pVQ==
X-Forwarded-Encrypted: i=1; AL+hErGyh4faj/61knuwx1Xx/lo8XinYDR6/TEvW0HjNKPMM7K6Bi+cgdf71d2U5C2Mw1/MZ0yk=@lists.linux.dev
X-Gm-Message-State: APuU4Z+h7G/wfd7CYmtuMtKDhlauQZCbbpqFciGnz5wWRb2tqR/8/n3q
	I6FC5FgPUW5++1e2/dJeltogOCphVmPO+nSros0eNR1+MLNWnlXy08yuO+cVY0jyqqwitBO5QMG
	0/Bs3vAAmaLcl/Unu+GBv0AsAxTlW8ZE=
X-Gm-Gg: AZFdTZeYk23MRgaWxEO5oDGScdQXovRW2aqL0RJBjTDrVJ4wtpw6uJc7mdsCpLoFNv1
	/larCRvaMb33sFGdeeZ9kQY9NoaMNSfs5vRi5SkOhwOsv2amhKRC9cpkpSA0buGp8XHyfc8AWoo
	dl+VJiBiHmEOLHfM0Zu5sLDYg7zItCBHJ5/QPDhK6I02qrUSr27mtwxtY8xFwVWV1OcuJya3ox1
	v5QqY+cNXriJHS5VhWdw1aduwIpOKscqLXh8xUUxSnS9wp65j0aFNdtftkfQ8yYXl6l3v+wnMYa
	OGFvt0nns3ep96vqGwVrURZ4CjKiq8vcn0wvmNfj/vtwUeh8YCFQD2kKFrRH/4cmxz7/22vFZ+O
	VD6JdPRA4+KGuWZIXIfkfaCdFMmO/TI4BHNDcoMOCXW7tXWQQTzw=
X-Received: by 2002:a17:906:ba97:b0:c3f:98d4:dfe2 with SMTP id
 a640c23a62f3a-c5262207725mr239937666b.18.1796423367575; Fri, 04 Dec 2026
 14:29:27 -0800 (PST)
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261204181605.22364-1-cesarcibrian.ai@gmail.com>
 <axMYwoqm-MtmhL6_@ashevche-desk.local> <8d70cb6010e7451c7ddbbfc448abd424@gmail.com>
 <axMgrE_z6sGNbMg2@ashevche-desk.local> <axMh5IiENa75aWem@google.com>
In-Reply-To: <axMh5IiENa75aWem@google.com>
From: Julio Cesar Martinez Cibrian <cesarcibrian.ai@gmail.com>
Date: Fri, 4 Dec 2026 14:29:14 -0800
X-Gm-Features: Aa3M54o-9BvIwezHjnz6ODQhH6x2OcEXf0RuhVsZth60K3j8EWtQz-MNQg0iW50
Message-ID: <CABvj1E2Qu-LY+kFKtDa1+fE04xgQn1cPJqNpyiAeNPN5P6GQgw@mail.gmail.com>
Subject: Re: [PATCH] mfd: core: Remove software node after unregistering
 platform device
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>, Lee Jones <lee@kernel.org>, 
	mfd@lists.linux.dev, Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
	linux-i2c@vger.kernel.org, linux-acpi@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Danilo Krummrich <dakr@kernel.org>, 
	Bartosz Golaszewski <brgl@kernel.org>, Johan Hovold <johan@kernel.org>
Content-Type: text/plain; charset="UTF-8"

Hi Andy, Dmitry,

Thanks for the guidance. I applied Dmitry's series and tested the
plain removal reorder in mfd_remove_devices_fn() (without the v1
shared_fwnode workaround) on top of it on my Intel LPSS /
i2c-designware system: 10 intel-lpss + 3 i2c_designware unbind/bind
cycles, plus the platform-device-swnode, property-entry and
software-node-links KUnit tests. Everything passes cleanly, with no
sysfs duplicate-filename warnings and no -EBUSY on rebind.

Dmitry, feel free to add to your series:

Tested-by: Cesar Cibrian <cesarcibrian.ai@gmail.com>

Moving device_remove_software_node() after platform_device_unregister()
strictly depends on Dmitry's patch 1/3: without it, a shared ACPI
primary node is left with a dangling fn->secondary, leading to a
use-after-free on rebind. So the two must not be applied out of order.

How would you prefer to handle it? Dmitry, would you like to carry it
as 4/4 in your v2? Otherwise I can send it separately with the hard
dependency stated in the commit message. Lee, do you have a preference
from the MFD side?

Best regards,
Cesar

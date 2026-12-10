Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796919642;
	b=yrVhHrisrCcfKpZOaC4xRPQfWfQ06lbnH8zSvHoaD1nsEWxa3fbG0mjPbHIMHb4OFsu9
	 ERODyVeLzy2GTPZWNvTUlxJE+FuG2RdCUoun398jXO7bGqP0/2qUwzcZV0uoFEGrYJJlt
	 cjFz8ZfSZveZaE8DJKiBgERssP1XZPvfAnqrFSImBK2d8ExcCpSgLu/sOecaDMEalPD+x
	 qyJV2OSmtdw4cGt+kMV9SvcxUWd4mlV8/JTRwVGcdwnqs4h1PxJ/VB/VKm2QXn4ScYfVS
	 +B26yqwsK9R8SY2WBhXJK+lhV2eEE1FAqkRVdoodJzuLRx0wO0ctdKs7ZR4u5Aa5uuQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919642;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=w+sEtWDXIZ1Khga2ZnYETvhtr64Wfb5ZyBBLK3kuPTM=;
	b=zYapEWMv1KFVNv5e6NEypq10hp0dWnnCCy/aoV2SBWnFkv0lj71RR6FlL/FmRqWGBUX2
	 LrZQnEc7NcfZUeT3WE3x3lZBHzsJwiAqp3Eg/l0T1bTOktvtYUfOV/JmdZuQAPyorX/r9
	 YvODdNweNRMCXqvkHklAo+uBoJG/nXNSTM99ktIZNW2QGxorBQ9rQIpe973crdYiXyLio
	 ZGKQnixHKbItXSTwcoAe4pkBSaF7/0Cod0F2oYE9u/lv0/8bWWOqFudXV9/piKyMlYUVH
	 mceKxNwaC7PyaSP3RmBhThRTfipmxrv9/Oy2Yi4kGXj4UyC41KOqv6MfHjQoOqK8wSg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="u/5W9Xog";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE139606A31A
	for <keys@linux.kernel.org>; Thu, 10 Dec 2026 16:20:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE139606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=u/5W9Xog
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c55410acdb0so322426466b.1
        for <keys@linux.kernel.org>; Thu, 10 Dec 2026 08:20:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796919640; cv=none;
        d=google.com; s=arc-20260327;
        b=holpvziUFkH6AkULz58xPhURZAr6U5qU//UsPprbCcYpFwlM9pbXl8SsCB1EvBhrrN
         XNncsiisENFN/KjjFrVtT7oPn0+WMgG/fyWFbx1ySohWO+2i1CoMeqi6rTWif2UzsofF
         2C3isulRxjR9I3EJCFXewLQW8kz12lImk3Xw+KoakXem4WJYr1pnL8tH+/+v5QSowe9k
         wa5eraA0qPTKBv9laaVYgn1J20YRIgriSIXDnGFzuTWV1D9+aWfcgCvK8MBeo2iaLJRg
         k9+P8A0ed0DoFhiTD2VooCFPtNgezfw+A6nw0nNQkvyiZ8knLFUr7RSNwAB6QM+kPj3s
         3zEA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=w+sEtWDXIZ1Khga2ZnYETvhtr64Wfb5ZyBBLK3kuPTM=;
        fh=ctcpBOpTz7QbWzw0IVgA79QFQ5SgBqkk/9ZTtARfrk4=;
        b=F8oHxbNCL4i/+ZVL2Tn/i+WpKyoaWALB0KWsz2uZ4Q11aTgv6RL8UJGV5Fvwt9Hvkr
         K3UsKXGpVPyMZhqZ3B6KFXaw7hW4qAHG8ztNAWe1f/fBY5y0QHfmVCoqE3RAI6WUKpPD
         ScXYuLb40gNy5bjwUOnn3q7ehJMKEuS1nNuaMgOZeIXw5glKv35U4URLz/eKc7LQrB7V
         M/eXsy8fAzep3AFWukCA9Fu7jPICgWkMfWaQWXQjA2554rteuwCn+prHGlvn7J8ozzkS
         n/eb/QJN/0lixuAZS7zDoHi7fFmgpiMgc7Q/mIXYaTbiu5k550qyvD1PPZGzeLqcvVpi
         T4RQ==;
        darn=linux.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796919640; x=1797524440; darn=linux.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=w+sEtWDXIZ1Khga2ZnYETvhtr64Wfb5ZyBBLK3kuPTM=;
        b=u/5W9XogeQCLqiCKW19lasLixg8QHCUkd7oLypxPHBxo/KhoJvoNwPPL7Kd6Psf+ex
         Me1w8W+hYhCxScOxbi0oURAaLDVetJMU8VeGP4SPeZr5q0VZ6VIEBGF8jt4dMjcoWx6O
         94KzjdnT8Fowp7hLsPZR6w4UghkbZ13pjstSHBVJI5hfS81SgEy35YbGURGfFzkfhkLL
         X09nfw2Ln0YSuQPZ7Z+RHPK9WgFJADaEwOzoTWrxNwa/YFgZXra5FiusQd/6Ityj0Jgn
         EF71xHpJlWfn4rx9S0vK7eEYXveCocv7gMzvy8OZcxezOtPSBfq5PlCslQoJdV3HWhFz
         C4Tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796919640; x=1797524440;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w+sEtWDXIZ1Khga2ZnYETvhtr64Wfb5ZyBBLK3kuPTM=;
        b=hSY879jPsCkQwKeo3K38mV+oFojmJWKEavcV77gPlWQW7XUtIYy9gdxdjzjc1ARl+m
         V68R552rNTcLmLLxfx3vsf4yTSrINLSLUjI2zuFhn69Pg+bcanh7gVIN1LRAN7ZNKbYY
         Sfx/YtTVNpByfWc23f/v04plGUFNJx5117W749hjxJthwIai1D6QB9qqQLaFi4qBSd7A
         dz1a/B4+Yn7SmkUV6I3zLB7ZvU5OzyLzRBxaLO9TH7JS8DSuP7az2mbOUadU7LBQ06aX
         AluE/AYNdVx+q7myGU4ID4MCbKMnNvzu5Tnwpib2mNitEFe8Mf1AfVXO8JjXYXISfZI5
         f9Rw==
X-Gm-Message-State: AB4q+uFpvJkwoC6m58XPFEMD9XbHv/KmP6+005JGtWEbzzC+raROP1QL
	+SrFtCPBN6+JITL7ppniE0iD2X6MCM7ijEdUhcjTFuElwEXZ/nkPutSTQVli5/hJcLe9jB7XzTE
	5fjyQkzIrxuyYGoy7elMsXGXaDlHdagR9jAb2XlUJM8iuUIqs93pirOE=
X-Gm-Gg: AZFdTZctXlO9FwV7bbGAbR2C80UDaaZcVf24G2txPYD7sE1C8Hm7lC+qbMcA2AHFwNy
	jqj+Stl0hcJoNeKWXgToB96HyG/4kn4QzGUW6WgGw0Xr49tpixszfRz5un0+0DE8Y7FATX3USpi
	fhUCTzqOHjjxmKMDj+OLGzT4tSrMpuVr1ehgfvJ2OCzrCgcrYsDB5enSmvXrPyvezVufUXHw2Nk
	NdYS2cHZkItzNugTHfaDNgW4ZCeWxSlIvAwfuODpAgBXTHkHHgDLrjINB1+5ekh6ZIka1SAl+lC
	XIdtlfaBTyaSGBASA83g6yCFNdaU5pIiPabRCb7EiYz5ScGLSXfIddH2pYYLCHKRsupHAA1wLIo
	r8SmNc2t/usGWM0Qyo6PGjDkO0XbZYKVm8eEmA7eYyTNLT8ucPJJED6ht9zJ7THXUSpznD8A=
X-Received: by 2002:a17:907:3fa3:b0:c50:e9b4:3c9f with SMTP id
 a640c23a62f3a-c5595f7b5f0mr490387066b.14.1796919639591; Thu, 10 Dec 2026
 08:20:39 -0800 (PST)
X-Mailing-List: keys@linux.kernel.org
List-Id: <keys.linux.kernel.org>
List-Post: <mailto:keys@linux.kernel.org>
List-Help: <mailto:keys+help@linux.kernel.org>
List-Subscribe: <mailto:keys+subscribe@linux.kernel.org>
List-Unsubscribe: <mailto:keys+unsubscribe@linux.kernel.org>
List-Owner: <mailto:keys+owner@linux.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAO_48GFaHhWHxovn-PrFnaJFvQ_YWTFcU8=NR2gkt_yvK36JhA@mail.gmail.com>
 <axq2xlm1muGO7nsY@monoceros>
In-Reply-To: <axq2xlm1muGO7nsY@monoceros>
From: Sumit Semwal <sumit.semwal@linaro.org>
Date: Thu, 10 Dec 2026 21:50:26 +0530
X-Gm-Features: Aa3M54rFTbDvWqnlfl_GOZjINjG-bKvdH-gM0xFNUudCiVUjSke7Y26xNiZJuDA
Message-ID: <CAO_48GGpUGy1=YL+OD_8pLAgyEVkAQzayT6wmuxkT9EHM43D2A@mail.gmail.com>
Subject: Re: key update request
To: =?UTF-8?Q?Uwe_Kleine=2DK=C3=B6nig?= <u.kleine-koenig@baylibre.com>
Cc: keys@linux.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hello Uwe,

On Thu, 10 Dec 2026 at 20:05, Uwe Kleine-K=C3=B6nig
<u.kleine-koenig@baylibre.com> wrote:
>
> Hello Sumit,
>
> On Thu, Dec 10, 2026 at 03:02:37PM +0530, Sumit Semwal wrote:
> > -----BEGIN PGP PUBLIC KEY BLOCK-----
> >
> > mQINBFEhAggBEAD2UxwVDqsqud2IJwRVWRgbN7+6EMSje0A7UfSW5aoZ7YyJ1wyf
> > lrJ6/cPQ6btp079SNFABRRDZIBzq5Vc2HuuWdSxYp2TcxfrefIyZkIc1GpGhiXkI
> > [...]
> > 9gNUubuEfYEkf8IbAvr9oiU4MXrUWiWwDJ9k5OrkFAYjG2j0ANVmDliw8fuA6QsP
> > JVzpQhL1m/7W/QWzEfOQdblVpS4GB7E7voJt10pV7FLkxmM=3D
> > =3DbNp9
> > -----END PGP PUBLIC KEY BLOCK-----
>
> `sq cert lint` is not happy about your certificate, it says:
>
>         Certificate 01BEFCD5AC2E7E5B contains a User ID (Sumit Semwal <su=
mit.semwal@linaro.org>) protected by SHA-1
>         Certificate 01BEFCD5AC2E7E5B, key BEF582D4ED5489F5 uses a SHA-1-p=
rotected binding signature.
>
> . Note that compared to the current crypto drama where influential guys
> cry "alert" and "danger" (preferable in all caps) if you're using
> rsa2048 or ECC P-256, SHA-1 is already frowned upon since longer (just
> not that loud and high-publicity).
>
> See
> https://lore.kernel.org/keys/fxotnlhsyl2frp54xtguy7ryrucuwselanazixeax3mo=
tyyoo3@7vf7ip6gxyvx/
> for the glory details and a manual way to fix that and/or use
> Konstantin's scripts in the pgpkeys repo to fix your certificate.

My apologies for this. I've fixed up the certificate. Here's the updated on=
e.

-----BEGIN PGP PUBLIC KEY BLOCK-----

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
aLtf2Y0tx031uztHAuLSP2tnZYZ6ixmNU4D4Avz/iNEjGIkh9NNxTQWvQzoCFJYb
dlgGnVN6pUu0k+VOXk/+c1vmJdk5I1JnYLw0QnIB5tAL+pp25sqK7X/qWeK3Ua8+
2CIMqVkuYpY43hJKCsnrOl9wfdIor4n20ZxRfzg3cHbrczIkNo41KYowZV429Wyg
YVoNgJngdTE0PAKfgMxZ0tc27DWLdhaSnSGpEPDSklM6nsDkKwM6xDXS8Uv+t0/y
5CtkMLw3rkX5+P3MA8GeT9Dfk3eiK3Ga8bDIGoYF9jMcD4CsDcmBEQtqw3mSRpvW
UWHeJ8pIzATlE7QmU3VtaXQgU2Vtd2FsIDxzdW1pdHMua2VybmVsQGdtYWlsLmNv
bT6JAk4EEwEKADgWIQT5KIuMOTBvk/F3YOMBvvzVrC5+WwUCaxpJOwIbAwULCQgH
AgYVCgkICwIEFgIDAQIeAQIXgAAKCRABvvzVrC5+WzlXEACjB/qDUHbJ4rz8YZFW
cfLA1OU7FhOWuy7VTK7iSf5ENwVNiKLNnT4aBIHVPYB5xw+KVbSfGEbIKEpVpDD4
WPTYPH2AO0znAbdbxhiBYq7/0qgW/KFHTQewheu138Ox4NDbQavvfyubn1jK0HJl
b5m9OgxGQ+rNanxArjRW/k5vJbNKEZC0zppYeJ1E0iFTf+upmnAwMwAXf3iGCTkF
KWbvonyLDvHBKk2VgWULhtjEfjniXNeJhAMBvdhUAMfYUuzEJMG57ry3JvPjVE2j
yLKaJTcmzqD20szi0P+hsQzinfhn/qa+3BDpV/lqgYWi2LD5Nccoy2QzLgjvFHyF
bZrh+sP7zr7Tik40xbz5w34mjMkbZISCmuNOkMJ/xP0CwnbnAd8RlmqRsEvg/58C
8adydhoGuwB1w/dNn7tMtTZVzzZTJsKd4FmtNh7nmOwyEXO7oVaF16CJPhBQ6UFg
4Rjn0srY1xzgVnI7Ze8a4rxVUpU5m8gMFBivft1VFPQfkgLvs53yV8Om5KJ0sa8L
/7WRI84FCdJChTjjyUPMhZvDpSMPRSOO0/Zbhfmyf+kJy48ZYhi8wQlTJrdTjjN3
ntuun+3OHP0lvqsYBHKU3fStIlWlzuY5vbppboMi/f/PiGqCtajGFn/IMio9+k5H
76J09RM3Nr6t+IddxD2j/BnPu7kCDQRRIQIIARAA0N9eax59lBgNblplQTUFkkyL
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
=3D03cX
-----END PGP PUBLIC KEY BLOCK-----

>
> Best regards
> Uwe

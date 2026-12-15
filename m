Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797326831;
	b=d/6fbY+yyZiST5OUNknRLhxzP4rRkCq/0OD0qlQHQ+lyAxHIw23vQ8q5iQAnB9adnVJm
	 Fd1aXRwqj1l3JQDYAycnolbgiPBeUh5WVM1f160TsYvWq5WKf9tIgHC9NNIc/kiv64ygh
	 9OWhTgW7Tf48jX3iqKKWSf7qNOtUzQhq2cTGQ+CPkwHSxhIPHNPELRK/lpUnSPE9Se4Kz
	 bIDNnkiNhZZ1t5EvZb1YzeCUWwSESjbHfF0UM24swkxAKLa4RChuL8sraWsZEKlVUWGHC
	 QhBXTdZnSniErRQfp/U/MeousXr6us9LxpE24GgQS8/uAbkZFG1cT1P4CC1L+BQPFrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797326831;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=Ry3hwGJ1ku4BVOTH9rhly2Q50wOksofRRmJaLtt170A=;
	b=Yi2GIvc2M6eWzAG22WA3fSHUYvIH7BWGqhAODQ415eOPj4O02tS2cU7l1Mu/JhSwVAug
	 k3NUfx1DgEL+FDy5PEwT4fKP8CYq4UCkoHs0cm/ABVjy1UZ8rETuF4GIC/22AZE92C3vG
	 OOfCt+u2UYyuECEpntwvNJbPmNuBRs7tQOoitAeW6/Cm2784OxehCXLHLcdFBOQcoFmmW
	 ff5V1kypw/QyU2ZSvav9/hH6uMKyFhKvjflkQCFpX2U0uSvRsNEKa1CMTz2N+yQk0DFaL
	 xZL87dXXO8/Iiu4jkLtQn8DXOkLtLnGSciQNC5o7GOhhuM9wNL4qR38BP9zVX+ynkuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=B9FX3Bs9;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51BC6606A339
	for <keys@linux.kernel.org>; Tue, 15 Dec 2026 09:27:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51BC6606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=B9FX3Bs9
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-492f0a1b685so441394f8f.0
        for <keys@linux.kernel.org>; Tue, 15 Dec 2026 01:27:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797326829; x=1797931629; darn=linux.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Ry3hwGJ1ku4BVOTH9rhly2Q50wOksofRRmJaLtt170A=;
        b=B9FX3Bs9BNd2y2EcxsTu3ehGpSuWb5ak9gpVkUxJFXMvbuUxsnfr0977nw2OqIBaJW
         fldRs//Gh6FgKVaqhrBL6edlHsTFX7f82Xv3jhtDNK5jF9nw9x0xUlKFR5EirmA1rK8j
         UiFB6e4BeE8rvtZWweTVh0QiuW2zOEG+D04TR5scsI1Z0vMVf672QJGu2qKmMc3tp6Q+
         ONPG0xKunzBFS0rzrGsRMD6EC7rvz6/WrWRqO1C7VAlXec6VYpMLY4jKpZn/d4xjyuHN
         cQmh4XzpOWwh+BVRlRoKK2tQOop0bwKAai14xD7YyVMEdupq4RiMAi+T4ijnKCZt3z1N
         qRPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797326829; x=1797931629;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ry3hwGJ1ku4BVOTH9rhly2Q50wOksofRRmJaLtt170A=;
        b=kk1+2GY7Qg6IQgaJJi32lOJUGMX7fK9/89+jxWCm+gh2UYXpJkZOweainNZmKYOHnM
         cQLtWcw2vWDUG14fQbDQhPURHyDwgYqFqNYK8bRk7/XUaHz/3so7i+EdiFBHSe4khWRz
         voqlGjN7meNvfHqsW3cfEOMCq4m1jVuycCc3h+uwVORDRehlHRjYc2vhA28wQNlEMsWV
         /T56CzHZDYLmT5W8AfVxXxn49L87iM/r0NLoYPwHA0oSZugaU1SVwrpP4NE3GimBxX4k
         B2OlXBYFvSeFcQmh4vbseMWxSpQHicsVbCJQYl0pmISMDqBcfzuRigWzWv8rFrwdnXmx
         CTHQ==
X-Gm-Message-State: AB4q+uFVz/uQvJhRvkkpSd4Bknmi21rGlZGEvWNvfps50QtWFBpIAm0k
	vKzcUJwgOc1rYbWlFfnkefDRTcSifa6xoDtmUe07PSpOb5SrX7hZpvlaE5l1L9SeZKNBwnAlsnU
	qszU3UCA=
X-Gm-Gg: AZFdTZfkVMoJYWXwSTfHV9gO1rfa0MQ1bXpBN9n5rU7jyGMQaT4zZ2RGLWdVh+kos2F
	mCWltXOiGZQXkHEcjdt8L4I5TH4mGoQ6SXNvGilthjtPBUx8FpQgMsfifLZK5qekKraflPx40p6
	8NMbJVhIh1YxtLkl0mYmvnZSex9chhYbp5Ad6kF6ImJ2hPJ9YAgqcMqHfwGBI8/Mfn3Y8+xXJuu
	LtV2mulvFRqmShr+NtzDMzbm92Yr6i/TszMLWEPL8HCPUv+11skyWHFm5xp0BiQjspGISS1yne5
	qwjpa6TOTdsZ5vXu2T4C5KccZbzDA1BhVKT59IKf+/FuVb9jG7G6Y2BnjnPUIB5JJBPyqUYKLWj
	hxnDP2obX6ZESk1lUgKOxwany7x4IEjpnK13HJnQGbwsxxx5AjD53fn0clMnfpLmtYTUJn+yUJJ
	XlbEorHq2WR5NUaJNw2lgUODIEsDlrHcPeNG4Zqd0NqTlPIw60vRHTUsDTzFXihiQNm8SmtbZ5t
	OpotvJ5NNMSSkeMHPT6QsfYbkzMIkXvap4chIngw3EsUGvcLCT9h+Jkz/OtwVMmC3V1CxC3T7ri
	YnxfyUX3R1Z99GJQ8TEjH5pRY89vfc1YUGc70Euk4+4OXYPvjfxca0yk0p+IEtAX9FWYah88o59
	tfVHb8a5ZAYWufWPXJoudaQIvx46MYxiBvbP8ug==
X-Received: by 2002:a05:6000:45cd:b0:48e:6812:5ef1 with SMTP id ffacd0b85a97d-4e9243abd06mr1998955f8f.25.1797326828670;
        Tue, 15 Dec 2026 01:27:08 -0800 (PST)
Received: from localhost (p200300f65f125a087f80a665a2553fee.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:7f80:a665:a255:3fee])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95ae5fe0esm2424405f8f.2.2026.12.15.01.27.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 01:27:07 -0800 (PST)
Date: Tue, 15 Dec 2026 10:27:05 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: clrkwllms@kernel.org
Cc: keys@linux.kernel.org
Subject: Re: clrkwllms@kernel.org
Message-ID: <ayEHgreNkdQjASfF@monoceros>
References: <6634de2a2776580ce53d06134a78af2b@kernel.org>
X-Mailing-List: keys@linux.kernel.org
List-Id: <keys.linux.kernel.org>
List-Post: <mailto:keys@linux.kernel.org>
List-Help: <mailto:keys+help@linux.kernel.org>
List-Subscribe: <mailto:keys+subscribe@linux.kernel.org>
List-Unsubscribe: <mailto:keys+unsubscribe@linux.kernel.org>
List-Owner: <mailto:keys+owner@linux.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="grhuszy374oppoqu"
Content-Disposition: inline
In-Reply-To: <6634de2a2776580ce53d06134a78af2b@kernel.org>


--grhuszy374oppoqu
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: clrkwllms@kernel.org
MIME-Version: 1.0

Hello,

this update brings new UID bindings relying on SHA512 instead of SHA1.
That's great! No other changes.

Best regards
Uwe

--grhuszy374oppoqu
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmshB+cACgkQj4D7WH0S
/k6z/QgAqNGjy/tQsWAKqY0yBVikM4CA6Y6+iwSwizZZXK7LXA1lCId2dOuGJCsn
Zl10QhkIu/fvDGUbrkuwWQpRHTKeJUKM+k4BV+QQIBaRkwprUMItTsHkcYeedOfr
T6wLRabZFN4rU7UofE5oASwzX5Zoi60LV4AAtt5Ef1JJ/p4KlvGQ13x26KFsiQC7
klyujPbnetT8lnGjlyh6kAXQU57UH5yJRlbieVDDxYO1rmOyw2EjKKLeQmd2URtu
xpAF0tHFIQNowQVmV3u9aPbG9CbIjoIW4hBCIcVE7roqJr3p4RSsvC0lcKSaENhg
Cw8SNndI/oq19O15fTvJv7q7uAmWkA==
=Tpua
-----END PGP SIGNATURE-----

--grhuszy374oppoqu--
